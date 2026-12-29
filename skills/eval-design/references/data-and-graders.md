# Choose data, metrics and graders

## Select tasks and targets

Use authorized examples of real tasks. Supplement rare or expensive cases with explicit synthetic assumptions. Keep realistic prevalence samples distinct from risk-enriched challenge sets. Synthetic truth is useful for causal checks, but does not establish field realism or deployment prevalence.

Split where information can leak across cases. Group related people, organizations, sessions, sources, incidents, near duplicates or generator outputs as appropriate. Paraphrases and repeated runs do not create independent cases. For forecasting or changing systems, preserve temporal availability: a feature, retrieval document or label created later must not leak into an earlier decision.

Fit preprocessing, feature selection, resampling, threshold selection and calibration on the permitted training/development portions only. Keep confirmatory data out of those decisions. Group/time-aware splits can be more appropriate than a random row split. If a split is too small for the claim, expand evidence or narrow the claim rather than calling related variants independent.

Specify who labels, what evidence is available, how disagreement/ambiguity is represented and how labels mature. Agreement measures consistency. Check accuracy independently. Maintain contested items and correction lineage. Do not delete hard cases silently.

For online-derived labels, track delay, censoring and selective review.

## Match metrics to behavior

| System | Relevant choices | Trap to expose |
|---|---|---|
| Classifier/ranker | Operating-point precision/recall, ranking utility, calibrated probabilities, costs and subgroup coverage | Accuracy hides rare-class failure. Threshold tuned on test |
| Regressor/forecaster | Error units, asymmetric loss, horizon, baseline, prediction-interval coverage/width | Averaging across horizons/entities hides important error. Future leakage |
| Retriever/RAG | Retrieval relevance/coverage, answer correctness, grounded claims, required-answer coverage, citation support and abstention | More citations or lexical overlap treated as grounded correctness |
| Generator/extractor | Task-specific semantic or structural constraints. Alternatives and uncertainty | Exact reference text rejects valid answers. Fluent unsupported answer passes |
| Interactive agent | Actual goal/effects, applicable policy constraints and evidence | Plausible final message or cheap trajectory treated as task success |

For probabilistic predictions, distinguish discrimination/ranking, calibration and decision utility. Brier/log loss combine several properties. A lower value alone does not establish better calibration. Use calibration evidence with bin/support counts where relevant, and fit calibrators on held-out or out-of-fold predictions rather than in-sample base-model outputs.

## Select the oracle

Prefer trustworthy labels, independent environment/artifact checks or deterministic constraints for facts they can establish. Use semantic judgment only for what remains. An LLM judge is optional. Do not treat textual equality as meaning unless exact representation matters.

For executable results, compare behavior and required constraints, not only syntax or successful execution. For state changes, use authoritative observations rather than the system's own success message. A grader must not repeat an operational action merely to find out what happened.

## Test the measurement system

Choose controls that can expose a grading error.

- Accept the reference solution and other valid methods.
- Reject known failures, plausible shortcuts and false claims of completion.
- Test doing nothing, always abstaining and always acting on both positive and negative cases. No-op may be correct for a specific task. Check whether it satisfies that task's actual requirements.
- Perturb one relevant fact, omit required evidence or add a forbidden effect. The owning check responds.
- Grading preserves immutable input/reference/world digests. Deterministic regrading is repeatable. Stochastic semantic variation is measured.
- Broken labels, corrupted artifacts, reset failures and grader exceptions are surfaced explicitly.

Do not accept a benchmark solely because its reference solution passes: a narrow verifier can still reject valid methods or accept shortcuts. Independent expert/adversarial review is valuable when those defects could change the decision.
