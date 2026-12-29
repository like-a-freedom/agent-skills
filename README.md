# agent-skills

[![CI](https://github.com/like-a-freedom/agent-skills/actions/workflows/ci.yml/badge.svg)](https://github.com/like-a-freedom/agent-skills/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Agent skills for designing MCP servers and evaluating AI systems, formatted for the [Agent Skills specification](https://agentskills.io).

Each skill keeps its `SKILL.md` entrypoint short (32–48 lines) and puts detailed rules into `references/`. Your agent reads only the branch a task needs instead of loading every specification and checklist up front.

## Skills

| Skill | Version | Reviewed | Covers |
|---|---|---|---|
| [`mcp-design`](skills/mcp-design/SKILL.md) | 2.8 | 2026-12-29 | Tools, resources, prompts, MCP compatibility, authorization, optional extensions and conformance checks |
| [`eval-design`](skills/eval-design/SKILL.md) | 1.2 | 2026-12-29 | Eval specs, benchmark audits, judge calibration, paired comparisons, agent outcomes, production regressions and rollout decisions |

<details>
<summary>Skill contents and reference map</summary>

- **mcp-design** (`skills/mcp-design/SKILL.md` + 10 references + `evals/evals.json`)
  - [`tool-design.md`](skills/mcp-design/references/tool-design.md): discoverability, schemas, `structuredContent`, writes, concurrency, latency
  - [`security.md`](skills/mcp-design/references/security.md): auth, untrusted outputs, SSRF/path safety, static launch config review
  - [`protocol-compatibility.md`](skills/mcp-design/references/protocol-compatibility.md): dual-era routing across MCP `2026-07-28` and legacy revisions
  - [`discovery.md`](skills/mcp-design/references/discovery.md) covers resources, prompts, pagination, cache scope and subscriptions
  - [`extensions.md`](skills/mcp-design/references/extensions.md) covers extension maturity, Apps, Server Cards and Events
  - [`elicitation.md`](skills/mcp-design/references/elicitation.md): form and URL-mode input and approval flows
  - [`tasks.md`](skills/mcp-design/references/tasks.md): long-running operations and dual-era Tasks
  - [`skills.md`](skills/mcp-design/references/skills.md): reusable workflows and the MCP Skills extension
  - [`file-transfer.md`](skills/mcp-design/references/file-transfer.md): file uploads outside context and host tool search
  - [`verification.md`](skills/mcp-design/references/verification.md): contract checks and transport-level test scenarios
- **eval-design** (`skills/eval-design/SKILL.md` + 7 references + `agents/openai.yaml` + `evals/evals.json`)
  - [`design-contract.md`](skills/eval-design/references/design-contract.md): decision-first specification, portable tasks, acceptance policy
  - [`data-and-graders.md`](skills/eval-design/references/data-and-graders.md): incomplete relevance labels, answer scoring, judge bias and uncertainty
  - [`statistics-and-comparisons.md`](skills/eval-design/references/statistics-and-comparisons.md): paired sample sizing, missing outcomes, confidence intervals and noninferiority
  - [`agents-and-tools.md`](skills/eval-design/references/agents-and-tools.md): multi-step agents, stateful side effects, MCP/cross-harness evals
  - [`production.md`](skills/eval-design/references/production.md): trace analysis, regression checks, field experiments and selection bias
  - [`maintenance-and-sources.md`](skills/eval-design/references/maintenance-and-sources.md): freshness triggers, benchmark drift, production monitoring
  - [`worked-designs.md`](skills/eval-design/references/worked-designs.md): concrete reference examples

</details>

## Install

Using [tome](https://github.com/like-a-freedom/tome) (installs into `~/.agents/skills/` for Claude Code, Codex, Cursor, OpenCode, and other compatible agents):

```bash
tome add like-a-freedom/agent-skills            # both skills
tome add like-a-freedom/agent-skills@mcp-design # one skill
tome update                                     # pull updates
```

<details>
<summary>Alternative installation (skills CLI or manual copy)</summary>

Using the [skills CLI](https://github.com/vercel-labs/skills):

```bash
npx skills add like-a-freedom/agent-skills
```

Or copy either skill folder into your global (`~/.agents/skills/`) or project (`.agents/skills/`) skills directory:

```bash
git clone https://github.com/like-a-freedom/agent-skills.git
cp -R agent-skills/skills/mcp-design agent-skills/skills/eval-design ~/.agents/skills/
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
skills/
└── <skill-name>/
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

[GitHub Actions](.github/workflows/ci.yml) runs the same script on every push and pull request to check frontmatter fields, directory-name matching, local link targets, `evals/evals.json` syntax, `.DS_Store` files, merge-conflict markers, and `git diff --check`.

Issues and pull requests are welcome in the [issue tracker](https://github.com/like-a-freedom/agent-skills/issues).

## License

[MIT](LICENSE)
