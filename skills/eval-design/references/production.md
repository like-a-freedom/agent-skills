# From production traces to a decision

Use the relevant section for error discovery, regression protection or estimating field impact. Keep real data and replays within the authorized boundary.

## Find a failure that can be tested

- Sample eligible episodes across normal traffic and important slices, including apparent successes, silent exits and censored cases. Keep complaints, flags and targeted incidents in a separate discovery sample. Count affected root episodes once per failure category, allowing multiple categories per episode. Record the sampling frame before quoting frequencies.
- Start with a brief description of what happened, the expected behavior and observable evidence. Group recurring descriptions into failure modes with inclusion/exclusion examples. Check ambiguous cases with a domain reviewer. Preserve unresolved disagreements and distinguish user impact from a suspected cause.
- Locate the earliest *supported* divergence. Inspect inputs, outputs, retrieved context, tool effects, scoring and missing telemetry. A product defect, ambiguous requirement and broken grader need different owners. Change one suspected factor in a controlled replay to test attribution. Prioritize by consequence, evidence of exposure and confidence. Retain rare severe incidents even when volume is low.

## Convert a finding into a regression check

Deliver each regression with a failure response (who investigates, which evidence they inspect and when to escalate). Preserve a minimized, permission-safe fixture, the governing rule and an independent outcome check. Reproduce the original failure where feasible, then show that a valid repair passes. Include a nearby case where the opposite action is correct to catch blanket fixes. For example, route content errors to the domain reviewer, scoring errors to the grader maintainer and unexplained gaps to the instrumentation owner. Record what actually ran and what evidence closes each issue.

For example, if a summary drops a required exception, test the missing clause, a faithful paraphrase and a policy where the exception does not apply. If the original summary was correct but the judge rejected a paraphrase, repair the grader and regrade saved evidence first.

Keep a stable regression suite for promises already met, a capability suite for open problems and fresh independent evidence for release decisions. Track them separately. Promote solved cases after verifying repeatability and the oracle. Rotate saturated discovery tasks while retaining critical regression checks. Keep incidents used for tuning as regression checks. Use unseen cases to confirm an improvement.

## Estimate field effects

Specify who is eligible, what is assigned, the outcome window and the unit of analysis. Match randomization and uncertainty to repeat users and shared state. Randomize by account or team when users share treatment effects. If interference remains, narrow the claim or choose another design.

- Reconcile units **before computing even a diagnostic percentage**. For example, 40 resolved tickets across 50 teams gives 0.8 resolutions per team. One team could account for all 40. Team coverage requires distinct teams with a resolution divided by eligible teams, retaining teams with zero events.
- Define a primary analysis over eligible units as assigned. Check assignment integrity, expected allocation at the randomization unit, crossovers, exposure, missing events and label maturity by arm. Trace imbalance through assignment → delivery → logging → joins → filters. Investigate unexplained mismatches before interpreting lift.
- Conditioning on a post-assignment action such as finishing a chat can select different populations. Keep that analysis diagnostic unless a design justifies it. Distinguish an observed non-completion from an unobserved outcome. Report mature cohorts separately and assess sensitivity to differential loss.
- Predefine a fixed horizon or a valid sequential design, material benefit, harm/cost limits and who can pause or revert. Separate emergency monitoring from repeated significance testing. Shadow runs can test feasibility and latency without estimating how exposed users respond. For observational comparisons identify plausible confounders and limit causal claims.
