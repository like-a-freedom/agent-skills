---
name: mcp-design
description: "Design or review MCP servers, tools, resources and prompts. Use for wrong tool selection, empty results, elicitation, approval flows, safe writes, MCP authorization, discovery and caching, protocol migrations, optional extensions and conformance reviews. Skip generic API design, client-only implementation and unrelated runtime debugging."
metadata:
  version: "2.8"
  knowledge-reviewed: "2026-12-29"
  tags: ["mcp", "ai-agents", "tool-design", "intent-driven", "conformance"]
---

# MCP server design

Start from the user job and the actual host, transport, permissions and existing contract. Preserve public behavior unless migration is in scope. Use a tool for an action or query, a resource for addressable context, a prompt for a user-selected template and a skill for a reusable procedure. Prefer a local script for deterministic local work when that fits the request.

## Establish the contract

- Pin the supported revisions, optional capabilities, SDK version/configuration and host. Separate protocol requirements, recommendations, host behavior and local design choices. A modern SDK alone proves none of the negotiated behavior.
- Reviewed against MCP `2026-07-28`. For “latest”, migrations or conformance claims, resolve the [published specification](https://modelcontextprotocol.io/specification/latest), compare the [changelog](https://modelcontextprotocol.io/specification/latest/changelog), dated schema and applicable sections. Check extension status separately. Report the date, conflicts or unavailable evidence. Do not silently import draft behavior or upgrade a pinned client.
- For wire examples, give the targeted revision and distinguish a full message from a result fragment. Keep authorization, argument validation and write safety on the server. Missing support must lead to a usable fallback or an explicit limitation before work starts.

## Read only the relevant branches

| Decision | Guidance |
|---|---|
| Tool selection, schemas, result compatibility, errors, safe writes, performance | [Tool design](references/tool-design.md) |
| Requests, HTTP headers, cancellation, errors by layer, modern and legacy clients | [Protocol compatibility](references/protocol-compatibility.md) |
| Discovery, resources, prompts, pagination, cache isolation, change streams | [Discovery and caching](references/discovery.md) |
| OAuth, external access, untrusted data or static launch review | [Security](references/security.md) |
| Approval, missing inputs, multi round-trip requests (MRTR) | [Elicitation](references/elicitation.md) |
| Long-running work, polling, task input or cancellation | [Tasks](references/tasks.md) |
| Remote workflows and file integrity | [Skills](references/skills.md) |
| Interactive apps, upstream events, server cards or extension maturity | [Extensions](references/extensions.md) |
| Uploads, downloads, tool search or context cost | [Files and context](references/file-transfer.md) |
| Evidence, conformance suites, real client checks or behavioral evals | [Verification](references/verification.md) |

## Deliver and verify

For a design, give concrete contracts and success and failure examples. End a proposed migration or write design with the specific unverified client, transport or capability and the check needed. Do this even if the answer is brief. For an audit, prioritize the observed defect, its consequence, the smallest fix and a test that would catch recurrence. Keep narrow answers narrow.

When implementation testing is in scope, exercise the supported transport and compare effects with authoritative state using authorized isolated data. Distinguish proposed tests, schema checks and executed scenarios. Name untested hosts and versions. Never replay a consequential operation merely to check whether it succeeded.
