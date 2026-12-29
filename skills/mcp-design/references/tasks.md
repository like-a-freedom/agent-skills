# Long-running operations and Tasks

## Decide whether to defer

Use [Tasks](https://modelcontextprotocol.io/extensions/tasks/overview) if work may exceed the deadline, must survive disconnects or needs input during execution. Prefer a synchronous result for short work.

Persist the task before returning its ID. Bind it to the caller. Authorize polling, updates and cancellation separately. Specify TTL, polling interval, progress, terminal results and errors.

Keep terminal results stable until expiry. Resume with the same ID after reconnect. Deduplicate task creation and writes across retries.

## Dual-era Tasks compatibility

Route by protocol revision, advertised capability and per-request opt-in. Ignore capabilities from another era. Check the [2025-11-25 core](https://modelcontextprotocol.io/specification/2025-11-25/basic/utilities/tasks) or [dated extension schema](https://github.com/modelcontextprotocol/ext-tasks/blob/main/schema/2026-07-28/schema.ts). Earlier [proposal text](https://tasks.extensions.modelcontextprotocol.io/seps/2663-tasks-extension) contains pre-release dates.

### Legacy protocol `2025-11-25`

Use `tasks/get`, `tasks/result` and `tasks/cancel`. Offer `tasks/list` only if supported. Preserve legacy responses and elicitation.

For legacy tool calls, check `tasks.requests.tools.call` on the server, then `execution.taskSupport` on the tool. Missing defaults to forbidden. For optional support the client chooses via `params.task`. For required support, omission yields `-32601`. On legacy `input_required`, the client should call `tasks/result` to receive associated input requests.

### 2026 extension `io.modelcontextprotocol/tasks`

The server chooses whether to return a task or a synchronous result. The old `task` field does not opt in. If the client lacks support, use a bounded synchronous path when possible. If Tasks are essential and the client did not declare support, return JSON-RPC `-32021` before starting work. Set `data.requiredCapabilities.extensions["io.modelcontextprotocol/tasks"]` to `{}`.

Only `tools/call` is eligible. Advertise `capabilities.extensions["io.modelcontextprotocol/tasks"]` through discovery. Check `params._meta["io.modelcontextprotocol/clientCapabilities"].extensions["io.modelcontextprotocol/tasks"]` on the individual request.

- A creation result has `resultType: "task"` and top-level `taskId`, `status`, `createdAt`, `lastUpdatedAt` and `ttlMs`. Honor `pollIntervalMs` when supplied. Poll `tasks/get` for the final result. The extension has no `tasks/list` or `tasks/result`.
- `tasks/get` returns `resultType: "complete"` even when **status** is `input_required`. Display outstanding `inputRequests` once per task key. Send `taskId` and keyed `inputResponses` via `tasks/update`. Keep keys unique for the task lifetime, ignore stale answers and keep them separate from [pre-task MRTR](elicitation.md).
- Update and cancel acknowledge receipt with a complete result. Check subsequent state before claiming a consequential operation stopped.
- For a completed task inspect `result` for `isError`. Status `completed` alone does not establish tool success. A failed task carries a JSON-RPC `error`. Unknown or purged task IDs can return `-32602`. Expiry does not prove that no work occurred.

## Verify recovery and migration

Cancellation is cooperative. Test disconnects, expiry, duplicate submissions, cancellation races, unauthorized access and failure. Exercise `input_required` followed by `tasks/update`.

Preserve enough task metadata to route polling and cancellation correctly. Store an era marker when the wire contract cannot otherwise be determined. Preserve access to eligible legacy tasks across upgrades. Test both flows end to end, including missing opt-in and mismatched capabilities. Check synchronous replies, result retrieval, cancellation and authorization. Do not claim support for either era based only on the SDK exposing similarly named types.
