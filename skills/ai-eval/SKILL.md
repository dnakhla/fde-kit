---
name: ai-eval
description: Measure an AI feature before and after a change, so the change ships on a number and not on a demo. Covers retrieval, RAG, agents, prompts and classifiers. Use when the user asks to improve answer quality, tune search, change a prompt or a model, or prove to a client that the system works.
---

# AI evaluation

Build the test set and the baseline before touching the system. A change with no before-and-after number is a guess.

## Build the test set from real needs

- Collect questions real users asked, and for each one write what a right answer must contain. For search, grade which documents answer it. Grainger, Turnbull, and Irwin (*AI-Powered Search*) call this a judgment list, "a list of relevance labels or grades, each indicating the relevance of a document to a query."
- Judge against the need, not the words. A document is relevant because it answers the need, not because it contains the query's words (Manning, Raghavan and Schütze, *Introduction to Information Retrieval*).
- Use enough questions. The same book's rule of thumb is a minimum of 50 information needs, because results vary a lot from one question to the next.
- Include questions the data cannot answer, and count how often the system answers anyway. (House practice, no book behind it.)

## Measure

1. Run the baseline and save it. Run it twice to see how much the score moves with no change.
2. Change one thing. Run the same set.
3. Report the difference beside that run-to-run noise. A gain smaller than the noise is not a gain.

Pick a measure that fits the data. Accuracy misleads when almost every document is irrelevant, because a system that returns nothing scores well. For ranked results use a rank-aware measure such as NDCG at k (Manning, Raghavan and Schütze).

## Find where it fails

- Check retrieval before blaming the model. In the ReAct paper's error analysis, searches that returned nothing useful made up 23% of that agent's failures, and reasoning with no retrieval hallucinated far more (Yao and others 2022).
- For each wrong answer, ask whether the right passage was retrieved. If it wasn't, fix search. If it was, fix the prompt or the model.

## Treat the knobs as hypotheses

- Chunk size and overlap have no settled answer. The book describes a three-way squeeze between context, specificity, and index size and gives no number. Test it on your set.
- Combining keyword and vector search helps most when the two result lists complement each other (*AI-Powered Search*, on reciprocal rank fusion).
- A reranker, a bigger model and a longer prompt each cost latency and money. Keep one only if the number moves.

## Rules

- Write down the experiments that lost, with their numbers, so nobody runs them again.
- A test set built from client data stays in the client's environment.
- Hand back the before number, the after number, the noise, the set size, and what you did not measure.
