# Discovery, resources and cache isolation

Applies to [MCP 2026-07-28 discovery](https://modelcontextprotocol.io/specification/2026-07-28/server/discover). Use the negotiated earlier contract for legacy clients.

## Choose the surface

- `server/discover` reports `supportedVersions`, capabilities and optional information. It does not enumerate tools. Allow direct valid calls. Declare only supported methods and capabilities. A [Server Card](extensions.md) is public metadata, never a caller's permission list.
- [Tools](https://modelcontextprotocol.io/specification/2026-07-28/server/tools) are model-selectable operations. Return the currently visible set in deterministic order where possible. Authorization can change visibility. Connection history and prior calls on that connection must not determine the catalog. Check permissions again on invocation.
- [Resources](https://modelcontextprotocol.io/specification/2026-07-28/server/resources) expose identifiable data via URIs. Use `resources/list` for concrete entries, `resources/templates/list` for parameterized families and `resources/read` for content. Validate the expanded URI and authorize every read. Servers must sanitize `file://` paths against traversal and enforce allowed roots. A tool may return a resource link that is absent from the listing. In this revision a missing resource requires `-32602`, never an empty `contents` success. Older servers may use `-32002`.
- [Prompts](https://modelcontextprotocol.io/specification/2026-07-28/server/prompts) expose user-selected templates via `prompts/list` and `prompts/get`. Validate arguments and keep returned instructions separate from trusted policy. A prompt or resource cannot confer permission to run a tool.

## Cacheable responses

Complete results of `server/discover`, `tools/list`, `prompts/list`, `resources/list`, `resources/templates/list` and `resources/read` **require** `resultType: "complete"`, integer `ttlMs >= 0` and `cacheScope` (`private` or `public`). These are [protocol fields](https://modelcontextprotocol.io/specification/2026-07-28/server/utilities/caching), even if caching is disabled. A valid private `tools/list` result fragment is

```json
{"resultType":"complete","ttlMs":0,"cacheScope":"private","tools":[]}
```

- Public permits reuse across callers, even behind authentication. Use private for filtered or sensitive results. Partition private entries by authorization context, including token changes, without exposing raw tokens. Key by server, revision, method and every result-affecting parameter including URI, cursor and relevant capabilities. Recheck permissions independently of cache state.
- TTL is a freshness hint. Zero means immediately stale. Avoid polling on TTL. Invalidate affected entries on relevant changes even within TTL. Never cache interim `input_required` results or responses to retries carrying `inputResponses` or `requestState`.
- For [paginated lists](https://modelcontextprotocol.io/specification/2026-07-28/server/utilities/pagination), follow opaque `nextCursor` as `params.cursor`, including `""`. Stop on absence, not falsiness. Bound repeated cursors and report incomplete enumeration. Keep scope identical across a list's pages. Each page has its own TTL. An invalid cursor should yield `-32602`. Discard stale pages and restart without a cursor. Changing lists can have gaps or duplicates even after a refresh.

## Invalidation stream

For [subscriptions](https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/subscriptions), open `subscriptions/listen` with a `notifications` filter, e.g. `toolsListChanged: true`, when supported. Send `notifications/subscriptions/acknowledged` first for that subscription. Check the acknowledged subset and only send requested types. Messages carry `_meta["io.modelcontextprotocol/subscriptionId"]` equal to the listen request ID. Route progress to its originating request. Reopen after disconnect and refresh affected data because missed invalidations cannot be replayed. For durable upstream occurrences consider [Events](extensions.md).

Test two callers sharing one connection and one caller changing credentials, a fresh entry invalidated by a notification, a second page with an empty-string cursor, an expired cursor and loss of the stream. Verify absence of cross-caller data in both the listing and the effect.
