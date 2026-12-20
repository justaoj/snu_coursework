## Exercise 5

| config         | answer (predict / actual) | tool (predict / actual) | refuse (predict / actual) |
| -------------- | ------------------------- | ----------------------- | ------------------------- |
| v1 · langchain | 90% / 100%                | 15% / 17%               | 70% / 67%                 |
| v2 · langchain | 95% / 100%                | 75% / 75%               | 90% / 92%                 |
| v2 · graph     | 95% / 100%                | 85% / 92%               | 100% / 100%               |
| v2 · raw       | 95% / 100%                | 75% / 75%               | 90% / 92%                 |

One question v1 got wrong: Can I retake this course next year?

Which principle explains it: Principle 4. The v1 search tool returns the whole syllabus even on a miss, so it has no explicit NOT_FOUND signal telling the agent that the syllabus does not cover the question.

Biggest gap between predict and actual, and why: v2 · graph tool accuracy was 85% predicted and 92% actual because the explicit graph routes questions to typed tools and prevents out-of-scope questions from reaching lookup.
