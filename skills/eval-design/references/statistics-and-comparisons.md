# Compare systems and decide whether to release

## Define the quantity before choosing the test

Specify whether the claim concerns a fixed suite, a sampled task population, a workload stratum or an operational distribution. Hand-curated regression cases support scoped behavioral evidence. Their failure fraction is not a deployment incident probability. Separate representative and adversarial distributions.

Record primary metrics, unit, eligible population, baselines, grouping, repetitions, budgets, thresholds/margins, exclusions, uncertainty method and stopping policy before the confirmatory run. Treat post-hoc slices as exploratory. Constrain or account for multiplicity when making several confirmatory claims.

Use pilot or domain variance estimates to plan sample size for a meaningful effect or margin and target precision. No universal number of tasks or repeats is appropriate. More repeats estimate execution variation, not missing population diversity. Do not tune the final design repeatedly on the same holdout and retain an unseen-test claim.

## Turn a budget into an estimate

Precision and power answer different questions. To plan the precision of a paired binary comparison, use independent pairs and proportions.

1. For each case set D = candidate − baseline. D takes values −1, 0, +1.
2. Estimate the discordant fraction q and mean difference d from a pilot. Marginal success rates alone cannot identify q. The plug-in variance of D is q − d².
3. For a rough two-sided 95% interval with half-width h, plan `ceil(1.96² * (q - d²) / h²)` independent pairs. With q=.20, d=0 and h=.04, this gives 481 pairs before losses.
4. Sparse discordance or a tiny pilot can invalidate the approximation. Vary uncertain inputs and validate the plan.

For power, specify the null boundary, plausible alternative, alpha, sidedness and desired power. Simulate independent roots with paired outcomes, within-root dependence, missingness and the planned analysis. Vary the number of roots until false approvals at the boundary and power at the alternative meet the design targets. A zero-variance pilot cannot justify zero cases. With a fixed budget, report attainable precision or detectable effect and which claim must narrow.

## Independent unit and aggregation

Repeated calls, turns, paraphrases and shared-source variants are not automatically independent observations. Preserve hierarchical grouping (for example source/root episode → instance → repeat). Choose the independent resampling unit accordingly. Simple row bootstrap can understate uncertainty.

Prespecify macro/micro/workload weighting. With multiple job labels, assign one primary family or weights summing to one instead of counting one task several times. Report important slices and base counts so an aggregate cannot hide a material regression. Use deployment weights only when their source supports that distribution.

For predictive ML, use measures appropriate to prevalence, decision costs, probability quality and units. Precision/recall, calibration and utility answer different questions. A synthetic positive fraction does not establish production positive predictive value. For repeated entities or temporal dependence, use a sampling/validation design that respects that dependence.

## Fair comparisons and attribution

Pair baseline and candidate on the same tasks/data/initial states, permissions and environment conditions. Randomize/interleave execution order where drift or provider load matters. Pin versions/settings where possible. Unknown versions and provider drift remain limitations. Identical model seeds across providers do not guarantee matched randomness.

Change one factor for attribution, or use a declared factorial design. Comparing different model+harness+interface bundles estimates a bundle difference, not a pure model or MCP effect. Compare common capabilities separately from new coverage. Retain unsupported counts. A reference driver checks feasibility, not autonomous-agent usefulness.

Match compute, time, context, calls and assistance budgets. Account for concurrency, cold or warm caches and external waits. Tool-call counts differ with interface granularity. They are not interchangeable units of work. Count discovery, retries, helper agents and human corrections. Report semantic-grader/eval infrastructure cost separately from the evaluated workflow.

Use actual token/billing telemetry where available and mark unknown usage. Do not convert schema bytes into unmeasured tokens or price.

## Intervals and missingness

Use uncertainty methods that fit the sampling design and outcome: appropriate proportion intervals, paired differences or grouped/cluster resampling. Exact McNemar applies to one prespecified binary outcome per independent matched pair, not every repeated rollout or tool call. A paired bootstrap must retain within-cluster pairs/repeats. Few independent clusters can make a nominal interval unreliable. Narrow the conclusion or collect more independent data.

Maintain a scheduled ledger. Inconclusive/invalid/unsupported records cannot disappear from a headline denominator because one condition produced more of them.

For eligible cases use N=S+F+U. Count verified safe successes in S, known non-successes in F and genuinely unknown outcomes in U. Show S/N and, when useful, identification bounds [S/N,(S+U)/N]. Those bounds are not confidence intervals. Known violations/non-successes do not become unknown due to another grader's error.

For two arms on the same eligible cases, bound the change directly. A known binary outcome has identical lower and upper values, an unknown has [0,1]. Average `candidate_low − baseline_high` and `candidate_high − baseline_low` with the prespecified weights. These are worst/best cases given only those ranges. Report the assumptions needed to narrow them. If even the observed-data range crosses a gate, resolving sampling error alone cannot settle it.

Complete-case comparisons may be biased by condition-specific invalids. Resolve missing pairs or perform a predeclared missingness sensitivity analysis before a final noninferiority claim. Report evaluable-only rates as explicitly conditional secondary results. Keep originals when rerunning and apply a prespecified retry policy rather than selecting successful runs.

## Decisions

Choose utility targets, noninferiority margins, risk limits and precision requirements before locked testing. A statistically detectable difference may be practically irrelevant. A useful point estimate may remain too uncertain for the intended decision. Preserve material safety constraints separately from average utility.

For higher-is-better quality let Δ = candidate − baseline. Let m > 0 be the largest tolerable loss. Match the planned sidedness and confidence level.

| Evidence | Decision under a strict noninferiority rule |
|---|---|
| Lower bound above −m | Quality clears this gate. Check each other mandatory constraint separately. |
| Interval crosses or touches −m | Inconclusive, even if the difference from zero lacks statistical significance. |
| Upper bound below −m | Evidence of unacceptable loss. |

For lower-is-better costs, reverse the sign or check the upper bound against +m. Equivalence requires both bounds inside the agreed margins.

If a pilot changes a budget, threshold, oracle or selection rule, version the experimental condition and record comparability. Do not label a newly favorable retrospective threshold as a passed preregistered release gate.
