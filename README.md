# agent-skills

Personal agent skills for designing MCP servers and evaluating AI systems.

| Skill | What it does |
|---|---|
| [`mcp-design`](mcp-design/SKILL.md) | Design, review, and improve MCP servers and tools: discoverability, schemas, responses, protocol compatibility, security boundaries, verification. |
| [`eval-design`](eval-design/SKILL.md) | Design and review evaluations of ML/LLM systems: specs, data and graders, statistics, agent/tool evaluation, benchmark maintenance. |

Both skills use progressive disclosure: the `SKILL.md` entrypoint is short, and details load from `references/` only when a task needs them.

## Install

With [tome](https://github.com/like-a-freedom/tome):

```bash
tome add like-a-freedom/agent-skills            # both skills
tome add like-a-freedom/agent-skills@mcp-design # one skill
tome update                                     # pull later revisions
```

`tome` installs into `~/.agents/skills/`, which every agent on the machine can read. Alternatively, copy a skill directory into your agent's skills folder manually.

## Conventions

- Each skill directory contains `SKILL.md` plus optional `references/` and `agents/` files.
- `metadata.version` (`mcp-design`) and `metadata.knowledge-reviewed` (`eval-design`) mark the knowledge baseline; bump them when content changes materially.
- Local links inside a skill must stay within that skill's directory.

## Validation

CI runs `scripts/validate.sh` on every push: frontmatter shape, local link and anchor resolution, no `.DS_Store`, no merge-conflict markers.

## License

[MIT](LICENSE)
