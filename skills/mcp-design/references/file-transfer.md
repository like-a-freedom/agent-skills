# Experimental file transfers

For a PDF, image or spreadsheet, consider the [experimental File Uploads extension](https://github.com/modelcontextprotocol/experimental-ext-file-uploads). Check host and server support. Pin the [reviewed draft](https://github.com/modelcontextprotocol/experimental-ext-file-uploads/blob/main/specification/draft/file-uploads.md) because it can change. If either side lacks support, offer an existing authorized upload path or explain the limitation. Never assume a server can read client-local paths.

## Check the target before transfer

- Keep targets and bytes out of model context. Keep signed URLs out of logs, `content` and `structuredContent`.
- With `credentials: "omit"` send no ambient credentials. Allow `include` only on an MCP path or same-origin URL under the draft's rules. Stdio accepts only URL targets with `omit`. Never forward caller tokens upstream.
- Reject redirects. Treat target 401/403 as transfer failures. For downloads check client support, enforce size and verify any supplied digest before use.

## Upload before creating a task

1. Request an out-of-band upload once. Return `input_required` with protected, expiring `requestState` and no `inputRequests`. A zero-byte file without data needs no target.
2. Put one target per requested file in `result._meta["io.modelcontextprotocol/files"].uploads`. Match `fileId` and exactly one of `url` or `path`. Bind each target to the call. It must expire no later than its state.
3. After every target returns 2xx, retry with a fresh ID, unchanged tool and arguments and exact state. Do not replay earlier input responses.
4. Verify `requestState` against the tool, arguments and authenticated principal. Confirm stored bytes, size, type and any required digest before execution or task creation. For unsafe-to-repeat calls, consume state atomically.
5. If the retry response is lost, the outcome is unknown. Do not repeat automatically unless you know the call never ran. Use an idempotency key for a new call when duplicates matter.

Authorize access and define retention and cleanup. Explain how to recover from rejected or expired files. Test missing bytes, changed arguments or principal, duplicate retries, unknown outcomes, limits, isolation and cleanup.
