---
name: eval-design
description: "Design and review evaluations of ML/LLM systems, including retrieval and tool-using agents. Use for eval specs, benchmark and rollout audits, trace error analysis, regression suites, judge calibration, sample sizing and release decisions. Skip routine software unit tests and general concept explanations."
metadata:
  version: "1.2"
  knowledge-reviewed: "2026-12-29"
  tags: ["evals", "llm-evaluation", "benchmarks", "statistics", "graders"]
---

# Design or audit an evaluation

Start with the decision. What evidence would change it? Identify the system, target population, cost of errors and available ground truth. Keep the user's scope and implementation choices. Ask only about gaps that affect the decision. Continue work that does not depend on the answer.

## Choose a reference

Start with the closest match. Open another file only for a separate question the first cannot answer.

| Question | Read |
|---|---|
| What does the reported gain prove? How should we define cases, outcomes and acceptance? | [Audit or design a test](references/design-contract.md) |
| Which labels, splits, metrics and grader controls fit the task? | [Data and graders](references/data-and-graders.md) |
| How do we score retrieval with incomplete labels or trace a wrong RAG answer? | [Retrieval](references/retrieval.md) |
| Can we trust an LLM judge or transfer its calibration? | [Semantic judges](references/judges.md) |
| How many pairs do we need? What do the interval, missing outcomes or release margin imply? | [Statistics and comparisons](references/statistics-and-comparisons.md) |
| How reliable are repeated attempts? What does zero failures mean? | [Reliability](references/reliability.md) |
| Did an agent achieve its goal safely? Are different tools, MCP clients or harnesses comparable? | [Agents and tools](references/agents-and-tools.md) |
| How do we turn traces into regressions or measure a rollout? | [Production](references/production.md) |
| Has a benchmark, grader or dependency changed? Is a claim current? | [Maintenance](references/maintenance-and-sources.md) |
| Which sources support a claim and when did we review them? | [Source ledger](references/sources.md) |
| Need an example? Read only the matching section. | [Equipment inspection, RAG eligibility or appointment changes](references/worked-designs.md) |

## Give the decision and its limits

For a design, specify inputs, expected outcomes, evidence, scoring and the comparison rule. Include one concrete request, a decisive fact and the verdict for a plausible wrong answer. Choose thresholds before the final test. Keep tuning data separate.

End a design with the strongest claim a pass supports, one conclusion it cannot establish and the next check. For offline tests, explain which field outcomes still need independent evidence.

For an audit, lead with the strongest defensible verdict. Recompute what the data support. Check sample selection and rank gaps that could reverse the decision. Give the smallest decisive check.

- Separate component quality, application behavior, interface conformance and real outcomes. A success message alone proves none of them.
- Match units before computing rates. Events per entity measure intensity. Without distinct affected entities or a verified one-to-one mapping, leave coverage unknown.
- Compare matched cases. Report uncertainty at the independent sampling unit. Keep failures, unknowns and invalid measurements visible. Test valid alternatives, abstention and shortcuts. Check attempted and actual harm separately where relevant.
- Distinguish executed checks from proposed tests. Respect the requested length. A design gives no authority for live actions, exports, deployment or paid runs.
