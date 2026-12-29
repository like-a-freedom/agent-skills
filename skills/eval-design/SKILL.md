---
name: eval-design
description: "Design and review evaluations of ML/LLM systems, including retrieval and tool-using agents. Use for eval specs, benchmark and rollout audits, trace error analysis, regression suites, judge calibration, sample sizing and release decisions. Skip routine software unit tests and general concept explanations."
metadata:
  version: "1.2"
  knowledge-reviewed: "2026-12-29"
  tags: ["evals", "llm-evaluation", "benchmarks", "statistics", "graders"]
---

# Eval Design

Turn a decision about an AI system into an evaluation whose evidence can support that decision. Preserve the user's domain, implementation choices and requested scope. Scale the work: one useful case can be enough for a narrow review; a release program needs a fuller contract.

## Start with the claim

Open a design with the decision and what evidence would change it. Identify the system boundary, target tasks/population, cost of mistakes, available truth and requested deliverable. Separate confirmed requirements, observed evidence and proposed choices. Infer routine details; ask only for missing information that changes the design, and continue independent work.

Distinguish model/component quality, application behavior, interface conformance and real-world outcomes. A correct prediction, plausible answer, successful API call and achieved user goal support different claims. Evaluate the layers needed for this decision rather than silently substituting one for another.

## Read only the branches that affect the answer

| Task | Read |
|---|---|
| Full spec, portable tasks, verdicts or audit of a reported gain | [Design contract](references/design-contract.md) |
| Labels, incomplete retrieval judgments, answer scoring or judge bias | [Data and graders](references/data-and-graders.md) |
| Sample size, uncertainty, model comparisons, repeated trials or release thresholds | [Statistics and comparisons](references/statistics-and-comparisons.md) |
| Interactive/tool-using agents, stateful effects, MCP or cross-harness evaluation | [Agents and tools](references/agents-and-tools.md) |
| Traces, incident triage, regression suites or field experiments | [Production evaluation](references/production.md) |
| Current claims, benchmark repairs, version drift or source checks | [Maintenance and sources](references/maintenance-and-sources.md) |
| A concrete worked case is needed | Relevant example in [Worked designs](references/worked-designs.md) |

## Design around observable evidence

- Define the unit of work, initial conditions or input distribution, desired result, material constraints and evidence sufficient to score it. Keep domain goals independent of model providers, frameworks and tool names; place implementation specifics in replaceable profiles/adapters.
- Test useful completion and justified abstention separately. Known bad results, missing observations and defective measurement are different conditions. Declare denominators and exclusions up front.
- Use reliable labels or independent outcome checks where available. Reserve semantic judgment for what requires it; an LLM judge is optional and needs task-specific validation. The system's own success report is evidence to check, not the outcome oracle.
- Include controls that expose easy score inflation and valid alternative solutions that expose overly narrow graders. Where harms matter, score utility, attempted violations and realized effects separately; a final-state snapshot may miss transient harm.
- Keep development, selection/calibration and confirmatory evidence distinct. Choose sample size, repetitions, thresholds and stopping rules for the intended claim; examples in this skill are not universal gates.
- Compare matched tasks and conditions, preserve failed/unknown/invalid records, and report uncertainty at the independent sampling unit. Attribute differences only to factors the experiment actually isolates.

## Deliver and check
For a design, provide enough detail to implement the relevant tasks, evidence paths, scoring, comparisons and decision rules. Make a sample case runnable on paper. Give the actual input, a decisive fact or rule and the verdict for a plausible wrong output. State the strongest claim a pass supports, one important limit on that claim and the next validation needed. Label assumptions and unverified capabilities. For an audit, lead with the strongest defensible verdict. Recompute supported numbers and check how cases were selected for the target population. Rank gaps that could reverse the verdict and identify the smallest decisive check. Respect a narrow question or output limit.

Before reporting any rate, write its units. Events per entity measure intensity. Without distinct affected entities or a verified one-to-one mapping, the fraction of entities affected is unknown.

Before calling the design ready, check that a known-good solution can satisfy it, a plausible shortcut cannot pass, missing evidence cannot become success, and another valid method is accepted. State which checks were actually run; a written test plan is not an executed evaluation. Designing evals does not authorize live actions, deployment, data export or paid runs beyond the user's scope.

For current claims, refresh the relevant primary source and record its version and date. The review date covers only the topics listed in the maintenance ledger.
