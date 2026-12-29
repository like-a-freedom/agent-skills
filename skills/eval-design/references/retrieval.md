# Retrieval and answer quality

Score retrieval and the final answer separately to diagnose failures. Test the complete workflow before claiming a benefit to users. Specify the expected response to missing, stale or conflicting sources and unanswerable requests.

## Compare retrievers with incomplete labels

1. Freeze query intent, accessible corpus version, chunk-to-source mapping and rank or context budget.
2. Count distinct required facts or sources. Duplicate chunks must not inflate coverage.
3. Check how reviewers chose the original pool. Judging only the incumbent's results can penalize a new retriever.
4. Report unjudged@k for each system. Pool candidates from both systems, remove duplicates and hide their origin from reviewers.
5. If review time is short, sample unjudged items under a documented plan or bound their impact.
6. Rescore both systems on the same updated labels. Keep the official benchmark score reproducible separately. Unless the pool is complete, recall measures coverage of known items only.

## Trace a wrong answer

Follow decisive evidence from the corpus through retrieval and the context the model actually saw. Check whether reranking or truncation dropped it, or the model ignored it. Replay with sufficient evidence to test the generator separately. Keep assisted results out of the end-to-end score.

Report both supported-claim precision and coverage of task-required conclusions. A silent or always-abstaining system must not get perfect grounding from making zero claims: mark that precision not applicable, and score task coverage/utility separately. Correct refusal can be a positive outcome on designated cases without masking unnecessary refusal on feasible cases.
