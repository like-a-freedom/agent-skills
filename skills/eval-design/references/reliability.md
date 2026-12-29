# Repeated trials and zero failures

Define success for the intended task: goal fulfillment and appropriate abstention/checkpoint can require separate measures. Repeated evaluation trials start from clean conditions. They do not authorize operational retries.

For n exchangeable repeats with s successes, choose 1≤k≤n.

- pass@k (at least one success): `1 - C(n-s,k)/C(n,k)`.
- pass^k (all k succeed): `C(s,k)/C(n,k)`.
- Let C(a,k)=0 when a<k. Report counts and k. Do not publish only the best of several trials.

Under conditionally iid repeats with task-specific success probability p, the corresponding probabilities are 1−(1−p)^k and p^k. Apply taskwise and then aggregate. Powers of a pooled mean answer another question. Dependent or adaptive rollouts do not inherit these probability guarantees. pass@k measures coverage with several attempts, not first-attempt reliability or free retry safety.

## Zero observed failures

For zero failures in n independent, representative Bernoulli opportunities, a one-sided 95% exact upper failure-probability bound is `1 - 0.05^(1/n)`. Thus 0/300 gives about 0.994%, not 0%. Other confidence levels or two-sided intervals differ.

This calculation cannot certify deployment risk from correlated, curated or adaptive attack cases. For those suites, say zero found within the stated corpus, threat model and budget. Absence of observed harm is not proof of universal safety.
