# agent-skills

[![CI](https://github.com/like-a-freedom/agent-skills/actions/workflows/ci.yml/badge.svg)](https://github.com/like-a-freedom/agent-skills/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Agent skills for designing MCP servers and evaluating AI systems, formatted for the [Agent Skills specification](https://agentskills.io).

Each skill keeps its `SKILL.md` entrypoint short (32–48 lines) and puts detailed rules into `references/`. Your agent reads only the branch a task needs instead of loading every specification and checklist up front.

## Skills

| Skill | Version | Reviewed | Covers |
|---|---|---|---|
| [`mcp-design`](mcp-design/SKILL.md) | 2.7 | 2026-12-13 | Tool names, schemas, structured responses, approval flows, protocol compatibility, security boundaries, verification |
| [`eval-design`](eval-design/SKILL.md) | 1.1 | 2026-11-24 | Decision-first eval specs, datasets and graders, statistics and sample sizes, agent/tool evals, benchmark audits |

<details>
<summary>Skill contents and reference map</summary>

- **mcp-design** (`mcp-design/SKILL.md` + 8 references + `evals/evals.json`)
  - [`tool-design.md`](mcp-design/references/tool-design.md): discoverability, schemas, `structuredContent`, writes, concurrency, latency
  - [`security.md`](mcp-design/references/security.md): auth, untrusted outputs, SSRF/path safety, static launch config review
  - [`protocol-compatibility.md`](mcp-design/references/protocol-compatibility.md): dual-era routing across MCP `2026-07-28` and legacy revisions
  - [`elicitation.md`](mcp-design/references/elicitation.md): form and URL-mode input and approval flows
  - [`tasks.md`](mcp-design/references/tasks.md): long-running operations and dual-era Tasks
  - [`skills.md`](mcp-design/references/skills.md): reusable workflows and the MCP Skills extension
  - [`file-transfer.md`](mcp-design/references/file-transfer.md): file uploads outside context and host tool search
  - [`verification.md`](mcp-design/references/verification.md): contract checks and transport-level test scenarios
- **eval-design** (`eval-design/SKILL.md` + 6 references + `agents/openai.yaml` + `evals/evals.json`)
  - [`design-contract.md`](eval-design/references/design-contract.md): decision-first specification, portable tasks, acceptance policy
  - [`data-and-graders.md`](eval-design/references/data-and-graders.md): datasets, labels, retrieval/generation scoring, judge validation
  - [`statistics-and-comparisons.md`](eval-design/references/statistics-and-comparisons.md): sample size, confidence intervals, model comparisons, release gates
  - [`agents-and-tools.md`](eval-design/references/agents-and-tools.md): multi-step agents, stateful side effects, MCP/cross-harness evals
  - [`maintenance-and-sources.md`](eval-design/references/maintenance-and-sources.md): freshness triggers, benchmark drift, production monitoring
  - [`worked-designs.md`](eval-design/references/worked-designs.md): concrete reference examples

</details>

## Install

Using [tome](https://github.com/like-a-freedom/tome) (installs into `~/.agents/skills/` for Claude Code, Codex, Cursor, OpenCode, and other compatible agents):

```bash
tome add like-a-freedom/agent-skills            # both skills
tome add like-a-freedom/agent-skills@mcp-design # one skill
tome update                                     # pull updates
```

<details>
<summary>Manual installation without tome</summary>

Copy either skill folder into your global (`~/.agents/skills/`) or project (`.agents/skills/`) skills directory:

```bash
git clone https://github.com/like-a-freedom/agent-skills.git
cp -R agent-skills/mcp-design agent-skills/eval-design ~/.agents/skills/
```

</details>

## Example prompts

Once installed, agents load a skill automatically from its `description` or when you invoke it directly:

- `Review our MCP tools: the agent keeps picking search_issues over find_issues and update_issue returns {}.`
- `Design a bulk status update tool for our MCP server, including confirmation before destructive changes.`
- `Audit this RAG benchmark report: accuracy jumped from 82% to 91% on 300 examples using an LLM judge.`
- `Write an evaluation spec to compare two support-bot configurations before rollout.`

## Repository structure and conventions

```text
<skill-name>/
├── SKILL.md            # Entrypoint with YAML frontmatter (name, description, metadata)
├── references/         # Topic-specific rules loaded on demand
├── agents/openai.yaml  # Optional UI metadata for Codex/OpenAI skill pickers
└── evals/evals.json    # Optional behavioral test prompts and assertions
```

- **Versioning**: [CHANGELOG.md](CHANGELOG.md) tracks repository releases with SemVer. Each `SKILL.md` tracks its own `metadata.version` (skill revision), `metadata.knowledge-reviewed` (date primary technical claims were verified), and `metadata.tags`.
- **Link isolation**: local links inside a skill must stay within that skill's directory.

## Validation and contributing

Run the validation script locally before opening a pull request:

```bash
bash scripts/validate.sh
```

[GitHub Actions](.github/workflows/ci.yml) runs the same script on every push and pull request to check frontmatter fields, directory-name matching, local link targets, `.DS_Store` files, merge-conflict markers, and `git diff --check`.

Issues and pull requests are welcome in the [issue tracker](https://github.com/like-a-freedom/agent-skills/issues).

## License

[MIT](LICENSE)
