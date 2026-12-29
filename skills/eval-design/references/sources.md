# Primary source ledger

The baseline review took place on 24 November 2026. The focused review on 29 December 2026 covers only the entries in the last section. Living documents have no asserted publication date. Dates are source dates where established, not a promise of future freshness. Use only the relevant rows for a given task.

| Source and status | Supports / limit |
|---|---|
| [scikit-learn: common pitfalls](https://scikit-learn.org/stable/common_pitfalls.html), official living documentation, retrieved 2026-11-24 | Leakage and train-only fitting of learned preprocessing/feature selection and independence of final testing. Does not prescribe one split for every deployment. |
| [scikit-learn: cross-validation](https://scikit-learn.org/stable/modules/cross_validation.html), official living documentation, retrieved 2026-11-24 | Tuning versus final testing and group/time-aware generalization. Fold choice depends on the claim and dependencies. |
| [scikit-learn: probability calibration](https://scikit-learn.org/stable/modules/calibration.html), official living documentation, retrieved 2026-11-24 | Calibration versus discrimination and held-out/out-of-fold calibration. Brier/log loss combine several properties. |
| [Anthropic: demystifying evals for AI agents](https://www.anthropic.com/research/demystifying-evals-for-ai-agents), first-party methodology, 2026-01-09 | Tasks, trials, graders and outcomes, repeated reliability and multiple legitimate solution paths. Agent methodology, not a requirement for all ML. |
| [OpenAI: evaluation best practices](https://platform.openai.com/docs/guides/evaluation-best-practices), official living guidance, reviewed 2026-11-24 | Task-specific criteria, grader calibration, comparative and continuous evaluation. Platform examples are optional implementations. |
| [NIST statistical handbook: binomial proportion intervals](https://www.itl.nist.gov/div898/handbook/prc/section2/prc241.htm), official reference, reviewed 2026-11-24 | Interval assumptions and small-sample cautions. A confidence bound is not proof of absence of risk. |
| [τ-bench](https://arxiv.org/html/2406.12045v1), primary paper, 2024-06 | Stateful outcomes and repeated-trial reliability. Its task distribution and measures do not automatically transfer to every domain. |
| [ToolSandbox](https://arxiv.org/html/2408.04682v1), primary paper, 2024-08 | Stateful interaction, milestones and constraints rather than an exact golden trace. |
| [Hugging Face: Agentic Evals](https://huggingface.co/blog/agentic-evals), first-party engineering guidance, 2026-11-23 | Reference feasibility, verifier controls, accepting valid alternatives and maintaining environments. Practitioner evidence, not a standard. |
| [Benchmarks as Software](https://arxiv.org/html/2611.08417v1), primary preprint, submitted 2026-11-05 | Dependency drift, verifier defects and versioned benchmark repair. Fresh research, not settled consensus or a source of universal thresholds. |
| [MCP tools specification, 2026-07-28](https://modelcontextprotocol.io/specification/2026-07-28/server/tools) and [authorization](https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization), official stable snapshot checked 2026-11-24 | Conditional interface conformance for the negotiated era. Separate normative text, non-normative advice and local policy. Refresh stable status when needed. |
| [Anthropic: skill authoring best practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices), official living guidance, retrieved 2026-11-24 | Concision, appropriate freedom, progressive disclosure and testing a skill with a separate consumer. Host-specific skill contracts still govern packaging. |

The statistical planning rules and portable contract in the other references are a synthesis, not a quotation or a new standard. These sources do not establish a universal sample size, score threshold, retry budget, tool taxonomy or required eval platform.

## Focused review, 2026-12-29

The following sources informed the revisions. The remaining November entries retain their original review dates.

| Evidence | Application and scope |
|---|---|
| [Adding Error Bars to Evals](https://arxiv.org/html/2411.00640v1), preprint, 2024-11-01 | Paired differences, clustered questions and power. The precision example is a planning approximation. |
| [Interpreting noninferiority trials](https://pmc.ncbi.nlm.nih.gov/articles/PMC4085087/), methodological review, 2014-05-06 | Interval direction and margins only. No domain thresholds transferred. |
| [How to Correctly Report LLM-as-a-Judge Evaluations](https://arxiv.org/html/2511.21140v4), ICML 2026, revision 2026-05-31 | Binary judge errors, calibration uncertainty and conditional stability under shift. |
| [Incomplete and biased retrieval judgments](https://www.nist.gov/publications/reliable-information-retrieval-evaluation-incomplete-and-biased-judgements), SIGIR, 2007-07-23, abstract | Bias against systems outside the original pool. Pooling again still need not yield exhaustive truth. |
| [Diagnosing sample ratio mismatch](https://www.microsoft.com/en-us/research/articles/diagnosing-sample-ratio-mismatch-in-a-b-testing/), Microsoft Research, 2020-09-14 | Assignment and filtering diagnostics for online experiments. |
| [Demystifying evals for AI agents](https://www.anthropic.com/research/demystifying-evals-for-ai-agents), Anthropic, 2026-01-09, revisited | Inspect trial evidence, distinguish capability from regression suites. |
| [Rechat examples of checks derived from observed failures](https://giftsofprometheus.com/talks/how-to-construct-domain-specific-llm-evaluation-systems?recId=03909919-cd6d-4b50-9f32-27f64dcea927&t=287) and [Lyft on applying error analysis to prompts and knowledge](https://giftsofprometheus.com/talks/build-evals-that-actually-matter-nick-ung-akshay-sharma-lyft?recId=03909919-cd6d-4b50-9f32-27f64dcea927&t=1921), practitioner transcripts | Examples of turning observed failures into changes. |
| [Spotify on including listening history in judge context](https://giftsofprometheus.com/talks/teaching-llms-to-speak-spotify?recId=03909919-cd6d-4b50-9f32-27f64dcea927&t=1016), practitioner transcript, 2026-06-30 | Task-specific evidence for personalized judgments. Local validation still required. |
