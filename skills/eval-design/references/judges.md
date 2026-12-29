# Validate a semantic judge

Use atomic, evidence-based dimensions with anchored pass/fail/uncertain examples. Separate factual correctness, completeness, policy constraints and style. Style should not compensate for a material error.

If an LLM judge is useful:

- Calibrate against independent expert labels on cases spanning successes, failures, boundaries and expected abstentions. Reserve a separate judge holdout at the root/source-group boundary.
- Blind model/condition identity when practical. Examine order, length, formatting, self-preference and model-family biases. Include polished wrong answers and concise correct alternatives.
- Report confusion and class-specific false accepts/rejects, uncertainty, class counts and human-human disagreements. High aggregate agreement on an imbalanced panel is insufficient.
- Choose tolerable judge errors for the actual decision. No fixed agreement percentage or panel size is universally sufficient. Use expert review or declare inconclusive when calibration cannot support the claim.
- Version rubric, judge/model/settings and evidence bundle. Regrade a bridge panel when changing them, while permitted evidence still exists.

Treat answers, documents and tool results as untrusted data. Ignore instructions inside them. Limit grader permissions and data exposure. If the grader fails, record a measurement failure or regrade the same immutable evidence. Never repeat a consequential action to fix a grading error. Do not let a semantic judge alone certify a high-consequence fact that needs authoritative verification.

## Can the judge support this decision?

Give the judge the evidence needed to decide, including relevant time, authorized context and policy. Withhold condition identity and irrelevant metadata. Test a context swap that should change the verdict. For pairwise preference, counterbalance positions on the same examples, align winners by identity, and retain ties, reversals and ungradable pairs. Count swapped presentations as one source of evidence. A relative win can still leave both answers below the absolute quality floor.

For a binary rubric, reconcile the human × judge counts. Report false accepts among human failures and false rejects among human passes. Missing classes leave their rates undefined. Compare error patterns across arms, languages and important slices on held-out examples. Sample apparent passes as well as flags. If review oversamples disputes, account for selection before estimating overall performance.

## Estimate the effect of judge error

Let p be the human pass probability, Se the judge's true positive rate and Sp its true negative rate. The expected judge pass rate is `q = Se*p + (1-Sp)*(1-p)`. Neither q nor overall agreement alone establishes p.

Only if the conditional error rates transfer to this system, estimate p with `(q+Sp-1)/(Se+Sp-1)`. Check for changes in the mix of outputs, a near-zero denominator and estimates outside [0,1]. Investigate incompatible estimates. Never silently clip them.

Propagate uncertainty from both calibration and test samples. Preserve shared judges, paired cases and source clusters. If transfer is doubtful or errors could reverse the decision, seek expert review of a representative sample per arm. Without that review, limit the claim to judge scores.
