# Check current claims and maintain evaluations

## Refresh only the relevant evidence

Check primary evidence when the user asks for current practice, a dependency changes, sources conflict or a decision turns on freshness. Use any available research tool. If retrieval fails, name the unverified claim and continue with the evidence you have.

Read the relevant part of the original paper, specification, official documentation or first-party engineering report. Distinguish requirements, findings, practitioner advice and your synthesis. A preprint can expose a failure mode without establishing a standard. Check whether a specification is a draft or a release.

Record the URL, title, version, status and claim each source supports. Separate publication or submission dates, when known, from retrieval and review dates. Archive evidence or keep a digest when reproduction requires it and access permits. Resolve conflicts by applicability and evidence as well as recency.

## Maintain an evaluation program

- Version separately what can change the result: task/data split, labels and maturity, environment, system/model/prompt/index, adapter/harness, grader/rubric, budget and aggregation policy. Preserve run manifests and actual settings, including provider versions that cannot be pinned.
- For [production evaluation](production.md), preserve selection probabilities, label maturity, data permissions and root IDs. Validate user ratings and downstream proxies before treating them as outcomes.
- Diagnose a falling score before attribution: product regression, distribution shift, changed ground truth, a broken dependency and an incorrect verifier imply different actions. Track eval invalidity and reference feasibility as well as system performance. Repeated peeking at a frozen holdout turns it into development evidence. Preserve new confirmatory evidence or use a justified sequential protocol.
- Repair defective tasks or graders with explicit lineage. Preserve original results. Determine whether saved evidence supports regrading or new execution is required. Bridge old/new versions on matched cases when comparability matters. Never backfill an improved score without identifying the changed measurement.
- Choose monitoring, review and refresh cadence from drift, consequence and label delay. There is no universal weekly/monthly cadence. Define who can revise truth, approve the gate and adjudicate disputes as functions, without assuming separate people.

An eval design alone does not authorize collecting new personal data, replaying production actions, exporting traces, scheduling jobs or making live changes. Distinguish observing already authorized work, an isolated replay, a shadow deployment and an interventional field experiment. Offline task success cannot by itself prove field impact. Choose controlled rollout/randomization or an explicitly limited observational design for that claim.

## Maintain this skill

Treat observed misrouting or poor decisions as evidence for a focused change. First preserve a realistic request and minimal raw artifacts that reproduce the problem. Check whether the cause is the trigger description, missing guidance, inaccessible evidence or a task-specific constraint. Do not turn every example into a universal rule.

Keep the entrypoint short, with one-level, conditional references. Test positive and plausible negative invocation cases, reference selection and a narrow request as well as a full design. Test substantially changed guidance with an independent consumer given the skill and raw request, without the intended answer or suspected fix. Review its actual output and resource reads. Heading/string matches are not behavioral validation.

Re-run the host's skill validator and local-link checks after edits. Test any executable helpers if added. Remove stale duplication and unused resources after checking their callers. Change `knowledge-reviewed` only after reviewing the relevant evidence, and state the scope of that review. Changing a date is not refreshing knowledge. Recheck affected examples after a substantive method change.
