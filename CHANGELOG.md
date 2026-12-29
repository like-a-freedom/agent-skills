# Changelog

## Unreleased

- `mcp-design` v2.8 checks MCP `2026-07-28` against dated schemas and separates core, legacy and extension behavior. Expand guidance and behavioral tests for HTTP errors, cache isolation, cancellation, OAuth, task input and file transfers.

- `eval-design` v1.2 adds guidance on incomplete retrieval labels, judge error, paired sample sizes, missing results, noninferiority and production experiments. Expand the behavioral suite from two to ten tasks and score decisions instead of file reads.

## 2.0.0 — 2026-12-13

- Move `mcp-design/` and `eval-design/` under `skills/` (`skills/mcp-design/`, `skills/eval-design/`) to match the canonical Agent Skills layout, enable `tome` sparse-checkout without full-clone fallback, and support `npx skills add`.
- Update `scripts/validate.sh` (`skills/*/SKILL.md`, `evals/evals.json` JSON validation) and `README.md` paths.
- Upgrade note for existing `tome` installs: full `tome update` migrates automatically; partial or targeted installs (`@<skill>`) should re-run `tome add like-a-freedom/agent-skills@<skill>`.

## 1.1.0 — 2026-12-13

- `mcp-design` v2.7: refine trigger `description` (elicitation/approval flows and client/runtime debugging exclusions), unify `metadata` (`version`, `knowledge-reviewed`, `tags`), remove repeated header boilerplate from four reference files, add `evals/evals.json`.
- `eval-design` v1.1: refine trigger `description` (concrete design/audit triggers and concept-explanation exclusions), unify `metadata` (`version`, `knowledge-reviewed`, `tags`), add `evals/evals.json`.
- `README.md`: document `agents/openai.yaml`, `evals/evals.json`, and repository vs. per-skill versioning.

## 1.0.0 — 2026-12-13

- `mcp-design` v2.6: tool design, protocol compatibility (dual-era MCP 2026-07-28), Tasks, Skills, elicitation, file transfer, security boundaries, verification.
- `eval-design` (knowledge-reviewed 2026-11-24): design contract, data and graders, statistics and comparisons, agents and tools, maintenance and sources, worked designs.

Extracted from `like-a-freedom/memory_mcp` (project-local skills retired in `13b787a3`).
