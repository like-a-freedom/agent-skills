# Reusable workflows and Skills over MCP

Use a skill for recurring decision procedures across actions. Include triggers, prerequisites, decision points, concrete calls, stop conditions and evidence. Keep argument constraints in schemas, next steps in responses and enforcement in server code.

## Discovery and reads

For the optional [Skills extension](https://modelcontextprotocol.io/extensions/skills/overview), advertise `resources` plus `extensions["io.modelcontextprotocol/skills"]` in `server/discover`. Support `skills/list`, direct `skills/get` by URI even for unlisted skills, and `resources/read` for files. A complete list entry needs no second lookup. Never split one manifest across pages. Both list and get results need `resultType: "complete"`, `ttlMs` and `cacheScope`.

Key by originating server **and** skill URI. Do not select by name or scheme alone. Keep frontmatter intact, check name against the parent directory and resolve relative references inside that skill root on the same server. Read files only as needed, never prefetch on listing, connecting or approving. Use `resources/directory/read` only with `directoryRead: true`. A directory listing cannot expand a retained manifest.

## Integrity and approval

- Publish every stable file including `SKILL.md` with its URI, byte size and SHA-256 digest. Verify raw bytes before use and enforce membership in the retained manifest. Make cached bytes immutable or reverify them. Preserve origin and keep caches out of local skill discovery.
- Reject mismatches, refresh with `skills/get` and require fresh approval when any file is added, removed or changed. Persisted approval binds to the whole manifest. Integrity establishes consistency with a publisher, not trust in its instructions. Get separate per-skill consent for execution or permission grants and fresh consent for nested activation. Require explicit per-call approval naming both origins for cross-server reads.
- For generated content use `"resources":"dynamic"`. Hosts can decline it. Validate frontmatter if accepted and never extend approval to arbitrary future content.
- Test same-name publishers, unlisted URIs, changed supporting files, stale approval and unsupported hosts. Offer an available local procedure or documented fallback without claiming the remote skill loaded.
