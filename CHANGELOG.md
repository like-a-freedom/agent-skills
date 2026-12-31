# Changelog

## Unreleased

### Added

- `homebrew-release` 1.0 covers formulas, casks, tap publication and verified release updates. Six scenarios test packaging, recovery, automation and scope.

## [2.1.0] - 2026-12-29

### Added

- `mcp-design` 2.8 covers discovery, cache isolation, subscriptions and OAuth for MCP `2026-07-28`. It separates core requirements, older revisions and optional extensions.
- `eval-design` 1.2 covers incomplete retrieval labels, judge calibration, paired sample sizes, missing outcomes, noninferiority and field experiments.
- The repository now includes 16 MCP scenarios and 10 evaluation scenarios. Each tests the answer against explicit criteria.

### Changed

- Both skills link directly to focused references. Load only the guidance needed for the decision.
- Repository validation now flags reference files missing from the skill entry point.

### Fixed

- `mcp-design` distinguishes protocol errors from tool failures, interrupted requests from cancelled tasks and consent to open a URL from completed authorization.
- `eval-design` distinguishes event counts from affected users and keeps missing outcomes visible in release decisions.

[2.1.0]: https://github.com/like-a-freedom/agent-skills/compare/3caa4f2bf0ac483c16733dc8971537712984fcd3...v2.1.0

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
