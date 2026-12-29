# Long-running operations and Tasks

## Decide whether to defer

- Use [Tasks](https://modelcontextprotocol.io/extensions/tasks/overview) when work can exceed the request deadline, must survive a disconnect, or needs input mid-operation. Return the ordinary synchronous result for short work when appropriate.
- For the referenced Tasks extension revision, advertise it and check the client's per-request extension capability before returning a task. Persist the task before returning its ID; associate it with the caller and enforce authorization on polling, updates, and cancellation. Define TTL, polling interval, progress, terminal result, and error behavior.
- Resume with the same task ID after reconnect; keep terminal results stable until expiry. Cancellation is cooperative: acknowledge the request and report the actual eventual state. For writes, define idempotency across retries and task creation so a lost response cannot repeat the side effect.
- Test disconnect and resume, expiry, unauthorized access, failed and completed results, duplicate submissions, cancellation races, and extension `input_required` followed by `tasks/update`. Check a completed tool result for `isError`; `completed` alone does not mean the tool succeeded. If the client lacks Tasks, use a bounded synchronous path when possible. Under the referenced extension revision, if the operation cannot be serviced without Tasks, return JSON-RPC `-32021` with `data.requiredCapabilities.extensions["io.modelcontextprotocol/tasks"]` set to `{}` before starting work.

## Dual-era Tasks compatibility

Dual-era compatibility applies to the whole server. First apply [protocol compatibility](protocol-compatibility.md); the rules below cover Tasks specifically.

For Tasks, route by the negotiated protocol revision, advertised capability, and per-request opt-in; a client advertising an unrelated era's capability does not enable that era. Use the [2025-11-25 core](https://modelcontextprotocol.io/specification/2025-11-25/basic/utilities/tasks) or the [dated extension schema](https://github.com/modelcontextprotocol/ext-tasks/blob/main/schema/2026-07-28/schema.ts) as applicable. Earlier [proposal text](https://tasks.extensions.modelcontextprotocol.io/seps/2663-tasks-extension) contains pre-release dates. Check the published revision and extension separately.

| Request | Route and observable contract |
|---|---|
| `2025-11-25`, legacy Tasks supported, task requested according to tool negotiation | Legacy task flow: `tasks/get`, `tasks/result`, `tasks/cancel`, and `tasks/list` only if supported. Preserve legacy response and elicitation semantics. |
| Extension-capable revision, client declares `io.modelcontextprotocol/tasks` per request | Referenced extension: server chooses synchronous result or task; `tasks/get` carries the final result, and input uses `tasks/update`. `tasks/result` is unavailable; the old request `task` field is not an opt-in. |
| No capability valid for the negotiated revision | Use the documented bounded synchronous path or return an explicit limitation before starting work. |

For legacy tool calls, check `tasks.requests.tools.call` on the server, then `execution.taskSupport` on the tool. Missing defaults to forbidden. For optional support the client chooses via `params.task`. For required support, omission yields `-32601`. On legacy `input_required`, the client should call `tasks/result` to receive associated input requests.

For the 2026 extension, only `tools/call` is eligible. Advertise `capabilities.extensions["io.modelcontextprotocol/tasks"]` through discovery. Check `params._meta["io.modelcontextprotocol/clientCapabilities"].extensions["io.modelcontextprotocol/tasks"]` on the individual request.

- A creation result has `resultType: "task"` and top-level `taskId`, `status`, `createdAt`, `lastUpdatedAt` and `ttlMs`. Honor `pollIntervalMs` when supplied. No `tasks/list` or `tasks/result`.
- `tasks/get` returns `resultType: "complete"` even when **status** is `input_required`. Display outstanding `inputRequests` once per task key. Send `taskId` and keyed `inputResponses` via `tasks/update`. Keep keys unique for the task lifetime, ignore stale answers and keep them separate from [pre-task MRTR](elicitation.md).
- Update and cancel acknowledge receipt with a complete result. Check subsequent state before claiming a consequential operation stopped. A completed task carries `result`, possibly a tool error. A failed task carries a JSON-RPC `error`. Unknown or purged task IDs can return `-32602`. Expiry does not prove that no work occurred.

Preserve enough task metadata to route polling and cancellation correctly; store an era marker when the wire contract cannot otherwise be determined. Preserve access to eligible legacy tasks across upgrades. Test both flows end to end, mismatched capability/version combinations, missing legacy task opt-in, the extension's synchronous result, correct result retrieval, cancellation, and authorization. Do not claim support for either era based only on the SDK exposing similarly named types.
