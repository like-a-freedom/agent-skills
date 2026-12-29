---
name: mcp-design
description: "Design or review MCP servers, tools, resources and prompts. Use for wrong tool selection, empty results, elicitation, approval flows, safe writes, MCP authorization, discovery and caching, protocol migrations, optional extensions and conformance reviews. Skip generic API design, client-only implementation and unrelated runtime debugging."
metadata:
  version: "2.8"
  knowledge-reviewed: "2026-12-29"
  tags: ["mcp", "ai-agents", "tool-design", "intent-driven", "conformance"]
---

# Design or review an MCP server

Start with the user's goal, host, permissions and existing contract. Preserve public behavior unless the task includes migration. Choose a tool for actions or queries, a resource for addressable context and a prompt for user-selected templates. Use a skill for reusable procedures. A local script may suffice for deterministic local work.

## Choose a reference

Open the closest match. Add another only when a separate decision requires it.

| Decision | Read |
|---|---|
| Tool selection, schemas, results, errors, safe writes or latency | [Tool design](references/tool-design.md) |
| Tool search, deferred loading or context cost | [Tool discovery cost](references/tool-search.md) |
| Request metadata, HTTP headers, cancellation or legacy migration | [Protocol compatibility](references/protocol-compatibility.md) |
| Resources, prompts, pagination, cache isolation or subscriptions | [Discovery and caching](references/discovery.md) |
| Permissions, untrusted data, external access or launch configuration | [Security](references/security.md) |
| Protected HTTP, OAuth, scope changes or proxy credentials | [Authorization](references/authorization.md) |
| Approval, missing inputs or multi round-trip requests (MRTR) | [Elicitation](references/elicitation.md) |
| Long-running work, polling, task input or cancellation | [Tasks](references/tasks.md) |
| Remote workflows and file integrity | [Skills](references/skills.md) |
| Interactive apps, upstream events, server cards or extension status | [Extensions](references/extensions.md) |
| Uploads or downloads | [File transfer](references/file-transfer.md) |
| Specification claims, conformance suites, real client checks or behavioral evals | [Verification](references/verification.md) |

## Check the contract

Pin the supported revisions, transport, optional capabilities and SDK settings. Separate protocol rules, recommendations, host behavior and local choices.

This review covers MCP `2026-07-28`. For current claims, migrations or conformance, resolve the [published specification](https://modelcontextprotocol.io/specification/latest). Compare the [changelog](https://modelcontextprotocol.io/specification/latest/changelog), dated schema and applicable sections. Check extensions separately. Report the date, conflicts and gaps. Keep draft changes out of a pinned contract.

For designs, give success and failure examples. Label the revision and distinguish full messages from result fragments. Enforce permissions, argument checks and write safety on the server. If support is missing, offer a safe fallback or explain the limit before acting. End a write or migration design with the untested client, transport or capability and the check it needs.

For audits, lead with the defect, consequence, smallest fix and regression test. Distinguish plans, schema checks and executed tests. When testing an implementation, use authorized isolated data over the target transport. Verify effects against authoritative state. Never repeat a consequential action to check its outcome.
