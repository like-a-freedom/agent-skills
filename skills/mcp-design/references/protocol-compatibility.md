# Dual-era protocol compatibility

Use the [versioning rules](https://modelcontextprotocol.io/specification/2026-07-28/basic/versioning), [dated changes](https://modelcontextprotocol.io/specification/2026-07-28/changelog) and [schema](https://github.com/modelcontextprotocol/modelcontextprotocol/blob/main/schema/2026-07-28/schema.ts). The examples below target `2026-07-28`. Check the exact revision the caller supports. Keep domain operations shared and put wire differences in adapters. Verify what the installed SDK handles, drops or synthesizes.

## Modern entry

On every request send `params._meta` with `io.modelcontextprotocol/protocolVersion` and `io.modelcontextprotocol/clientCapabilities` (an empty object is valid). Clients should include `io.modelcontextprotocol/clientInfo`. Servers should identify themselves via `io.modelcontextprotocol/serverInfo` in discovery result metadata. Identity metadata is self-reported, never authentication. For tracing use the reserved unprefixed `traceparent`, `tracestate` and `baggage` keys with W3C formats. Keep secrets out of propagated context. There is no initialization handshake or protocol session. Servers must implement `server/discover` but clients can call a supported method directly. Return cross-call state as explicit handles in results and require them as subsequent arguments. Scope access by principal, publish expiry and define recovery. Treat anonymous bearer handles as secrets with high entropy and bounded lifetime. See [discovery](discovery.md) for required cache fields and notification streams.

A complete JSON-RPC request and response for an illustrative read-only tool with an object output schema follow. On HTTP the request additionally needs the headers below with `Mcp-Method: tools/call` and `Mcp-Name: list_orders`.

```json
{"jsonrpc":"2.0","id":7,"method":"tools/call","params":{"_meta":{"io.modelcontextprotocol/protocolVersion":"2026-07-28","io.modelcontextprotocol/clientCapabilities":{},"io.modelcontextprotocol/clientInfo":{"name":"example","version":"1"}},"name":"list_orders","arguments":{"limit":5}}}
```

```json
{"jsonrpc":"2.0","id":7,"result":{"resultType":"complete","content":[{"type":"text","text":"{\"items\":[]}"}],"structuredContent":{"items":[]}}}
```

Use a string or integer ID unique among outstanding requests, echo it on the response and keep durable operation identity separate. Every modern result needs a recognized `resultType`. Clients interpret an absent discriminator from older servers as `complete` and must reject unrecognized values. See [MRTR](elicitation.md) and [Tasks](tasks.md) for other result types. Never send independent JSON-RPC requests from server to client in this revision.

## Admission and failure layers

Apply [base protocol](https://modelcontextprotocol.io/specification/2026-07-28/basic) and [Streamable HTTP](https://modelcontextprotocol.io/specification/2026-07-28/basic/transports/streamable-http) rules before invoking a tool. Distinguish an unknown RPC method from an unknown tool within a known RPC. Test each defect in isolation.

| Modern request defect | Expected server response |
|---|---|
| Invalid Origin when present | HTTP 403. Validate Origin on incoming connections. |
| Required mirrored header missing, invalid or mismatched | HTTP 400, JSON-RPC `-32020` HeaderMismatch |
| Required body metadata absent | HTTP 400, `-32602` Invalid params |
| Required client capability not declared | HTTP 400, `-32021` with `error.data.requiredCapabilities` |
| Unsupported protocol version with matching header and body | HTTP 400, `-32022` with `error.data.supported` and `requested` |
| RPC method not implemented | HTTP 404, `-32601` Method not found |
| Known `tools/call`, malformed envelope or unknown tool | Protocol error (e.g. `-32602` for unknown name). See [tool execution errors](tool-design.md). |

On stdio omit HTTP status and header checks. Do not assign new private codes inside the JSON-RPC reserved range. An intermediary rejecting a request may lack an RPC body.

## Transport checks

- **[stdio](https://modelcontextprotocol.io/specification/2026-07-28/basic/transports/stdio)** uses one JSON-RPC message per line. Keep logs off stdout. To cancel an outstanding request send `notifications/cancelled` with its request ID.
- **Streamable HTTP** sends one JSON-RPC request or notification per POST with `Content-Type: application/json`, `Accept: application/json, text/event-stream`, `MCP-Protocol-Version` and `Mcp-Method`. Require `Mcp-Name` for `tools/call` and `prompts/get` (name), and `resources/read` (URI). Compare to the body, case-insensitive header names and case-sensitive string values. Support JSON and SSE responses to requests. An accepted client notification gets HTTP 202 without a body. Modern-only endpoints should return 405 for GET and DELETE and ignore `Mcp-Session-Id` without minting or echoing one. A long-lived listen stream uses POST.
- **Parameter mirroring** is optional to design. An `x-mcp-header` value must be an HTTP field-name token, unique ignoring case across the schema. Only annotate string, boolean or safe integer fields reachable solely via `properties`. Exclude paths through arrays, composition, conditionals and references. HTTP clients exclude invalid tool definitions and keep valid siblings. Stdio clients may ignore this annotation. Mirror present annotated values as `Mcp-Param-{Name}`, omit absent ones. Avoid secrets. For unsafe text or literal sentinel collisions in these headers or `Mcp-Name`, use the specified `=?base64?...?=` UTF-8 encoding and decode before comparing. Validate recognized mirrors before dispatch. After a definitive parameter header rejection, clients should refresh `tools/list` for schema drift before correcting and retrying. Do not trust unverified headers for authorization.
- **[Cancellation](https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/cancellation)** on closing the HTTP SSE response cancels that request. Stop as soon as practical and send no further messages for it. No modern SSE event-ID resumption or HTTP cancellation notification. A disconnect cannot prove rollback or cancel a separately persisted task. Reconcile ambiguous effects before any retry. A safe reissue uses a fresh RPC ID while retaining the same operation identity.
- **Removed vs deprecated**. `ping`, `logging/setLevel` and `notifications/roots/list_changed` are removed. Roots, Sampling and Logging are deprecated but still defined. For existing Sampling omit `includeContext` or use `"none"`. For existing protocol logging use request metadata `io.modelcontextprotocol/logLevel` and emit no log notifications without it. Prefer explicit authorized parameters, application model calls and out-of-band logs for new designs.

## Legacy and migration

- Route by per-request metadata or established legacy context before enforcing era-specific fields. A legacy `initialize` selects a supported handshake revision, followed by `notifications/initialized`. Do not negotiate a no-handshake revision inside that response. Route subsequent calls via their legacy context. Keep concurrent users and capabilities separate. Never infer permissions or modern support from an unrelated extension key.
- For [2025-11-25 HTTP](https://modelcontextprotocol.io/specification/2025-11-25/basic/transports) preserve version headers after initialization and any issued session ID. If the version header and all other version evidence are missing on that legacy path, the server should assume `2025-03-26`. An expired session returning 404 requires a new initialization. The standalone GET stream, server requests and session DELETE belong to that contract. A disconnected stream alone does not cancel a legacy request. If the server supports resumption and issued event IDs, reconnect via GET with `Last-Event-ID` set to the last received ID. Replay is optional and restricted to that stream. Do not reissue the tool call to resume delivery. Check earlier fallbacks against the exact supported revision.
- Dual-era clients should probe stdio with `server/discover` before ambiguous calls. An unrecognized error or timeout permits legacy initialization. On HTTP inspect a 400 body before fallback. An empty or unrecognized 400 body permits legacy initialization. A recognized modern error calls for correcting the request or selecting a mutually supported version. Do not downgrade on auth failures or blindly retry writes. Treat the deprecated 2024-11-05 HTTP+SSE binding as a separate opt-in.
- Verify direct modern calls, legacy entry, negative rows above, interleaved clients, reconnect, scoped application handles and real results per claimed client × transport × revision. Check [Tasks](tasks.md#dual-era-tasks-compatibility) separately. Neither an SDK type nor a successful handshake proves that a host implements an extension.
