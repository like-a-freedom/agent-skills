# Tool design

## Discoverability and names

- Map representative requests to tools. Keep independent capabilities separate when their permissions, ownership, or discovery needs differ. Group a deterministic sequence when doing so reduces calls without hiding needed choices.
- Prefer typed discrete tools over a server-side code-execution or generic `call_tool` proxy. A server-side execution tool can add escaping layers, limit cross-server composition and hide individual calls from host approval. For an explicitly required execution surface, evaluate a separate sandbox, least privilege, egress controls and review of actual effects. A popular SDK is no safety guarantee.
- For recurring local batches, prefer a CLI or script if people can inspect, version and replay it without per-step inference.
- Use specific verb–object names and a consistent vocabulary. Avoid synonyms that conceal meaningful differences. The [2026-07-28 recommendations](https://modelcontextprotocol.io/specification/2026-07-28/server/tools) favor unique case-sensitive names of 1–128 ASCII letters, digits, underscores, dots or hyphens. Check stricter host limits separately.
- Choose prefixes based on how target hosts expose and aggregate tools. Avoid redundant prefixes when the host namespaces them. Retain disambiguating prefixes when hosts flatten names or users already depend on them. Measure tool selection instead of assuming one naming convention fits every client.
- A public rename can break clients, stored operation identities, audit records, and alerts. Inventory consumers and persisted identifiers. Plan aliases or migration when needed. Keep idempotency identities stable across renames. Name the clients or historical calls still to be verified.
- When names overlap, show a request that selects each tool and one that should select neither. If both tools perform the same operation, preserve compatibility during consolidation instead of inventing a difference. Document which spelling new callers should select, mark any visible legacy alias as compatibility-only and test authorization and deduplication through both paths.

## Descriptions and schemas

- Explain what a tool does, when to choose it, meaningful boundaries, and available alternatives. Reference only tools that exist. When proposing a schema, show field types, required fields and bounds, including nested array items. Specify defaults and enums where relevant. Add cross-field rules where the agent can see them.
- Set and measure description and discovery budgets for the actual host. Eager and deferred loading have different costs. No universal character limit or tool count applies.
- Use simple schemas, including arrays or nested objects when relationships require them. Specify bounds and unknown-field behavior. Avoid changing accepted inputs without a compatibility plan.
- Under [2026-07-28](https://modelcontextprotocol.io/specification/2026-07-28/basic), require JSON Schema 2020-12 support and use it by default. Honor an explicit `$schema` or report the unsupported dialect.
- The descriptor needs a non-null `inputSchema` with `type: "object"` at its root, even with `oneOf` or `$ref`. Keep common property types at the root and use branches for presence constraints. Check that a wrong type cannot satisfy an alternate branch. When supplied, `tools/call.params.arguments` is an object. For no arguments, consider `{"type":"object","additionalProperties":false}`.
- Do not automatically fetch network `$ref`s, even relative paths under a remote `$id`. Reject unresolved schemas rather than weakening them. Bound validation cost and check HTTP header annotations when present.
- Use the actual domain vocabulary for enums. When it is unavailable, mark sample values as illustrative and flag the missing source. Align runtime validation with the schema. Document distinctions between similarly named fields and ensure any shared filter and result vocabulary is consistent.

## Annotations

| Hint | Use it when |
|---|---|
| `readOnlyHint` | The operation changes nothing. |
| `destructiveHint` | The update can have destructive effects. |
| `idempotentHint` | Repeating the same arguments adds no further effect. |
| `openWorldHint` | The tool interacts with external entities. |

Check how each client interprets these hints. A read can expose sensitive data. An idempotent write can still require approval. Enforce authorization and validation on the server.

## Implementation boundaries

- Keep business operations independent of transport so stdio and HTTP adapters share the same validation and authorization rules.
- Check the installed SDK version and its documentation before choosing registration or transport APIs. Preserve the project's language and dependencies unless migration is in scope.

## Results and errors

A tool that lists domain records still runs through `tools/call`. Its name does not make it an MCP list method. Apply mandatory cache fields to the protocol methods that require them, such as `tools/list`.

- Return the data needed for the next decision, with status, provenance, pagination, or guidance where useful. Follow the negotiated MCP result and error contract, particularly for task handles. Preserve existing response compatibility.
- Return `structuredContent` backed by an `outputSchema` for tools whose outputs clients filter, aggregate, or pass to later calls. Programmatic and Codemode hosts consume JSON directly. Prose-only replies force fragile text parsing.
- Keep response shapes identical across empty, small, and maximum-size results. Agents often inspect a few items before running a batch script. Changing fields or format with result size can break that script.
- Make guidance specific to the returned result and refer only to available actions. Explain partial results and continuation semantics. Do not advertise unpopulated fields. When historical data is legitimately absent, distinguish unknown from empty according to the documented contract.
- Give numeric results the denominator, time range, or freshness needed to interpret them. Do not add unrelated metadata to every result.

## Wire compatibility and failure recovery

- Modern `CallToolResult` requires `content` and `resultType: "complete"`. `structuredContent` can be any JSON value. When `outputSchema` is declared, deliver conforming structured results. Clients should validate them. If errors also need machine-readable detail, design a compatible failure branch so they cannot look like empty success.
- For backward compatibility, include a serialized JSON text block (recommended). The [2025-11-25 contract](https://modelcontextprotocol.io/specification/2025-11-25/server/tools) has object-shaped structured content. For a common interface prefer an object envelope such as `{"items":[]}` and keep legacy wire fields revision-appropriate. Test actual host rendering and parsing.
- Return a JSON-RPC error for an unknown method (`-32601`), malformed call envelope, unknown tool (`-32602`) or internal protocol failure. For a known tool, report invalid values, business conflicts or upstream failures with `isError: true` and actionable content. Keep authentication challenges at the HTTP layer.

This modern result fragment assumes no output schema.

```json
{"resultType":"complete","isError":true,"content":[{"type":"text","text":"Order 42 changed since preview. No change applied. Refresh the order and review the new price."}]}
```

## Writes, concurrency and latency

- Distinguish no matches, accepted work, verified updates, partial failures and unknown outcomes. For bulk writes specify atomicity, per-item results, duplicate IDs, maximum batch size, version checks and retry policy. Enforce authorization and domain transitions on the server for every item, including aliases. For a lost response reconcile committed items before retrying. Never claim nothing changed unless the backend guarantees it.
- When offering preview and apply, perform the same relevant validation and conflict checks. Revalidate on apply because state may change after preview. Bind approvals to the proposed action where needed.
- For retryable writes with possible duplicate effects, use a stable idempotency key or equivalent guarantee. Document scope, retention, replay behavior, and conflicting reuse. Do not derive durable operation identity solely from a public tool name.
- Design read and query tools for concurrent fan-out from programmatic hosts (for example, `Promise.all` or `Promise.allSettled`). Keep failures scoped to the individual call and its error layer. Avoid shared mutable session state across concurrent calls, and document rate or concurrency limits.
- Measure representative and worst realistic inputs against the target client's deadline. Inspect query plans when needed. Choose indexes for actual predicates and workloads rather than prescribing one database strategy. Log timing and bounded, non-sensitive metadata.
