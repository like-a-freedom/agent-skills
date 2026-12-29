# Optional MCP extensions

The [official lifecycle registry](https://modelcontextprotocol.io/extensions/overview) on 2026-12-29 lists Apps and both authorization extensions as Stable, Tasks, Skills, Server Cards and Events as Beta, and File Uploads as Experimental. A final SEP or dated schema does not by itself establish the lifecycle stage. Recheck the registry, pin the extension revision and verify actual client support. A living overview may show examples from another protocol era.

For capability-negotiated features check the server declaration and the client signal required by that extension in the applicable era. Test advertised, absent and unsupported paths. Avoid assuming that extension negotiation uses one universal opt-in. Server Cards are out of band.

## Choose by lifetime and owner

- **[MCP Apps](https://modelcontextprotocol.io/extensions/apps/overview)** for interactive output. Check `io.modelcontextprotocol/ui` and supported MIME types. Link the descriptor's `_meta.ui.resourceUri` to a `ui://` resource serving `text/html;profile=mcp-app`. Keep a meaningful text/tool result for hosts without UI. Treat the embedded app as untrusted. Use host isolation, minimal CSP origins and permissions, validated bridge messages and server checks on each action. Rendering or opening the app grants no write approval.
- **[Server Cards](https://modelcontextprotocol.io/seps/2127-mcp-server-cards)** for public HTTP endpoint discovery. Exclude credentials, private endpoints and per-user tool lists. Verify live support via the protocol after connecting. Cards cannot replace protected resource metadata or authorize a caller.
- **Authorization extensions** for [machine-to-machine credentials](https://modelcontextprotocol.io/extensions/auth/oauth-client-credentials) or [enterprise-managed authorization](https://modelcontextprotocol.io/extensions/auth/enterprise-managed-authorization), when explicitly supported. Keep service identity distinct from end-user delegation.
- **[Tasks](tasks.md)** track work the caller started. **[Skills](skills.md)** deliver reusable instructions. **[File Uploads](file-transfer.md)** covers an experimental transfer design. Each has a separate fallback.

## Upstream Events

Use the [Events extension](https://modelcontextprotocol.io/extensions/events/overview) for filtered, payload-bearing events from another system, such as a new incident. Core list-change notifications invalidate caches and have no durable history.

1. For `2026-07-28` or later, check `io.modelcontextprotocol/events` and `events/list` for input/payload schemas and delivery options per type. Choose a mutually supported mode, not a presumed default. Poll with `events/poll`, push over `events/stream`, or register a renewable webhook with `events/subscribe`.
2. Start from now with a null cursor. Deduplicate by stable `eventId` within the subscription. Persist the opaque cursor after durable processing. Coordinate deduplication and downstream effects so recovery cannot repeat a write. Replay depends on retained upstream history. Null occurrence cursors have no replay. On `truncated: true` surface the gap and reconcile from the source if possible. Webhooks can arrive out of order.
3. Reauthorize at delivery and terminate on revocation. Keep payloads minimal and untrusted. Verify HTTPS callbacks, safe destinations and signatures per extension. Independently authorize any reaction. Test duplicate deliveries, downtime, revocation and unsupported modes. Without Events offer an existing authorized query or explain the gap.
