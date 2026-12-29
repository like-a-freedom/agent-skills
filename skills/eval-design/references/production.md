# From production traces to a decision

Use the relevant section for error discovery, regression protection or estimating field impact. Keep real data and replays within the authorized boundary.

## Find a failure that can be tested

- Sample eligible episodes across normal traffic and important slices, including apparent successes, silent exits and censored cases. Keep complaints, flags and targeted incidents in a separate discovery sample. Count affected root episodes once per failure category, allowing multiple categories per episode. Record the sampling frame before quoting frequencies.
- Start with a brief description of what happened, the expected behavior and observable evidence. Group recurring descriptions into failure modes with inclusion/exclusion examples. Check ambiguous cases with a domain reviewer. Preserve unresolved disagreements and distinguish user impact from a suspected cause.
- Locate the earliest *supported* divergence. Inspect inputs, outputs, retrieved context, tool effects, scoring and missing telemetry. A product defect, ambiguous requirement and broken grader need different owners. Change one suspected factor in a controlled replay to test attribution. Prioritize by consequence, evidence of exposure and confidence. Retain rare severe incidents even when volume is low.

## Convert a finding into a regression check

1. Save a minimal example you have permission to use, the governing rule and an independent outcome check.
2. Reproduce the failure where possible. Show that a valid repair passes. Include a nearby case that requires the opposite action.
3. If a summary drops an exception, test the omission, a faithful paraphrase and a policy without that exception. If the judge rejected a correct paraphrase, repair the grader and regrade saved evidence first.
4. Name who investigates, what they inspect and when to escalate. Route content errors to the domain reviewer, scoring errors to the grader maintainer and unexplained gaps to the instrumentation owner. Record what ran and what evidence closes each issue.

Keep regression cases for existing promises and incidents used for tuning. Track open capabilities separately. After verifying repeatability and the grader, move solved cases into the regression suite. Replace discovery tasks that no longer distinguish systems. Retain critical checks and use fresh independent cases for release decisions.

## Estimate field effects

Specify who is eligible, what is assigned, the outcome window and the unit of analysis. Match randomization and uncertainty to repeat users and shared state. Randomize by account or team when users share treatment effects. If interference remains, narrow the claim or choose another design.

- Check units before computing any percentage. For example, 40 resolved tickets across 50 teams gives 0.8 resolutions per team. One team could account for all 40. Team coverage requires distinct teams with a resolution divided by eligible teams, retaining teams with zero events.
- Analyze all eligible units as assigned. Check assignment integrity, expected allocation at the randomization unit, crossovers, exposure, missing events and label maturity by arm. Trace imbalance through assignment → delivery → logging → joins → filters. Investigate unexplained mismatches before interpreting lift.
- Explain how the intervention can change who finishes. If harder cases drop out of one arm, its remaining users can look more successful even without any benefit. Random assignment does not preserve comparability after that filter. Keep that analysis diagnostic unless a design justifies it. Distinguish an observed non-completion from an unobserved outcome. Report mature cohorts separately and assess sensitivity to differential loss.
- Predefine a fixed horizon or a valid sequential design, material benefit, harm/cost limits and who can pause or revert. Separate emergency monitoring from repeated significance testing. Shadow runs can test feasibility and latency without estimating how exposed users respond. For observational comparisons identify plausible confounders and limit causal claims.
