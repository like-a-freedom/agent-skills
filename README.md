# agent-skills

[![CI](https://github.com/like-a-freedom/agent-skills/actions/workflows/ci.yml/badge.svg)](https://github.com/like-a-freedom/agent-skills/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Use these [Agent Skills](https://agentskills.io) to design an MCP server, evaluate AI systems or publish a project with Homebrew.

| Skill | Version | Reviewed | Use it to |
|---|---|---|---|
| [`mcp-design`](skills/mcp-design/SKILL.md) | 2.8 | 2026-12-29 | Design tools, resources and prompts. Check permissions, protocol compatibility and extensions. |
| [`eval-design`](skills/eval-design/SKILL.md) | 1.2 | 2026-12-29 | Design evaluations, audit reported gains, calibrate judges and set release criteria. |
| [`homebrew-release`](skills/homebrew-release/SKILL.md) | 1.0 | 2026-12-31 | Package a formula or cask, verify downloads and update a tap after releases. |

Each `SKILL.md` links directly to the reference for each decision. For example, a question about [retrieval labels](skills/eval-design/references/retrieval.md) needs no [judge calibration](skills/eval-design/references/judges.md). A [tool search](skills/mcp-design/references/tool-search.md) question can skip the [file transfer](skills/mcp-design/references/file-transfer.md) rules.

## Install

[tome](https://github.com/like-a-freedom/tome) installs skills into `~/.agents/skills/` for Claude Code, Codex, Cursor, OpenCode and other compatible agents.

```bash
tome add like-a-freedom/agent-skills            # all skills
tome add like-a-freedom/agent-skills@mcp-design # one skill
tome update                                     # pull updates
```

<details>
<summary>Alternative installation (skills CLI or manual copy)</summary>

To install with the [skills CLI](https://github.com/vercel-labs/skills), run this command.

```bash
npx skills add like-a-freedom/agent-skills
```

For manual installation, copy the desired skill folders to `~/.agents/skills/` or your project's `.agents/skills/` directory.

```bash
git clone https://github.com/like-a-freedom/agent-skills.git
mkdir -p ~/.agents/skills
cp -R agent-skills/skills/* ~/.agents/skills/
```

</details>

## Example prompts

Invoke a skill by name or let a compatible agent choose from the descriptions.

- `Package our CLI for Homebrew and update our existing tap when a stable release is ready.`
- `Review our MCP tools: the agent keeps picking search_issues over find_issues and update_issue returns {}.`
- `Design a bulk status update tool for our MCP server, including confirmation before destructive changes.`
- `Audit this RAG benchmark report: accuracy jumped from 82% to 91% on 300 examples using an LLM judge.`
- `Write an evaluation spec to compare two support-bot configurations before rollout.`

## Edit and test a skill

Keep the trigger in the `description` field of `skills/<skill-name>/SKILL.md`. Put shared instructions in the body. For each file in `references/`, link it directly from the entry point and say when to read it. Local links must stay inside the skill. Use `agents/openai.yaml` for optional picker metadata.

[CHANGELOG.md](CHANGELOG.md) tracks repository releases with SemVer. Each skill tracks its own revision in `metadata.version`, the date of its last technical review in `metadata.knowledge-reviewed` and topics in `metadata.tags`.

Run the same structural checks as [GitHub Actions](.github/workflows/ci.yml) before submitting changes.

```bash
bash scripts/validate.sh
```

The script checks frontmatter, skill names, links, reference coverage, eval files and repository hygiene. It does not run models.

For behavior changes, compare answers to the same [MCP cases](skills/mcp-design/evals/evals.json), [evaluation cases](skills/eval-design/evals/evals.json) or [Homebrew cases](skills/homebrew-release/evals/evals.json). Give the agent only the prompts and the skill. Grade each answer against the saved assertions. Check which references the agent needed.

[Report an issue](https://github.com/like-a-freedom/agent-skills/issues) or open a pull request.

## License

[MIT](LICENSE)
