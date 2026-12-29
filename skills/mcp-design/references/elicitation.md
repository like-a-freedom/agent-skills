# Input and approval during work

Use [elicitation](https://modelcontextprotocol.io/specification/2026-07-28/client/elicitation) at the point where missing input matters. It is optional. Before a consequential write present the exact target, effect, scope and cost, bind approval to that proposal, and revalidate it before committing. A host may impose additional controls. Never equate a capability declaration, a tool annotation or a prior generic “yes” with approval.

## Modern multi round-trip requests

Under [MRTR](https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/mrtr), only `tools/call`, `resources/read` and `prompts/get` may return an interim `resultType: "input_required"`. No standalone server RPC. Return at least one of `inputRequests` (map keyed by server-assigned IDs) or opaque `requestState`. Use unique keys within the request. Ask only for supported modes. If a necessary capability is missing and no safe fallback exists, fail before acting with `-32021` and `data.requiredCapabilities`.

1. The client handles each requested input and retries the original method and arguments with a fresh JSON-RPC ID, current metadata and corresponding `params.inputResponses` keyed by those IDs. Echo the exact `params.requestState` only if supplied. Keep parallel calls separate. The host may abandon the flow.
2. Treat state and answers as untrusted. Protect consequential state integrity and reject invalid state. Bind to the principal, tool, arguments and expiry. Enforce single consumption server-side where required. Recheck permissions, version and proposal. On changed terms get a fresh decision. On decline, cancellation, timeout or unknown required input, do not perform the pending action.
3. Before task creation, finish prerequisite exchanges where possible. After a [Task](tasks.md) exists, respond to task input via `tasks/update`, not by replaying the original write. [2025-11-25](https://modelcontextprotocol.io/specification/2025-11-25/client/elicitation) uses its own server-initiated interaction.

## Choose a mode

- **Form** for non-secret structured data. Use a flat object with supported primitive or enum properties. Arrays are limited to multi-select enums. Keep complex proposals server-side. Validate responses against the requested schema.
- **URL** for third-party authorization or sensitive input outside the client. Use `{"method":"elicitation/create","params":{"mode":"url","message":"Link account","url":"https://example.org/link"}}` as a map value for a client declaring `elicitation.url`. The corresponding response value is an action such as `{"action":"accept"}` without form content. Show the full URL and obtain consent before secure navigation. Verify that the authenticated initiator is the person completing the interaction. Keep third-party credentials on the server. Never use URL elicitation for the MCP server's own [authorization](security.md).
- URL `accept` establishes consent to open the interaction only. On retry independently verify completion and its binding to the same user and action. Test abandonment, another browser identity and a changed price. Modern core removed `elicitationId`, `notifications/elicitation/complete` and the old `-32042` URL error.
