# Beta Readiness Metrics Plan

During alpha and beta testing, Team 7 will measure whether people can complete the app’s core tasks reliably and quickly, whether the service remains responsive under real use, and whether users find the experience understandable. We will review app and backend signals together so that a failed user journey can be traced to a client, network, or server problem.

## Product and user outcomes

- **Task success:** completion rate for each core journey, with a target above 90%; record time on task and errors to identify steps where users hesitate or fail.
- **Satisfaction:** collect short post-task feedback and a System Usability Scale (SUS) survey. Use 68 as a reference average and investigate scores below that level.
- **Engagement and adoption:** track sessions per active user per week and first use of important features.
- **Retention:** measure the share of test users who return after 7 and 30 days.

## App quality

- **Stability:** crash-free user rate, crash rate, Android not responding (ANR) rate, and failed API calls.
- **Responsiveness:** cold-start time and slow or frozen frames.
- **Device pressure:** memory, battery, storage, and network use during core journeys.

## Backend health

- **Latency:** API response-time percentiles (p50, p95, p99), with failed requests reviewed separately.
- **Traffic:** request rate and usage by core API route.
- **Errors:** HTTP 5xx rate, timeouts, and responses that succeed technically but return incorrect content.
- **Saturation:** CPU, memory, and database connection-pool use.

## Review and release gates

Review the metrics at least weekly during alpha and beta, alongside tester feedback and reproducible bug reports. Before a wider rollout, target more than 99.5% crash-free sessions and a cold launch under 1.5 seconds, resolve all P0/P1 blockers, and pass the release test suite. Roll out gradually (for example, 10% before increasing exposure), monitor the signals after each increase, and pause or roll back if stability or task success degrades.

## Privacy

Use aggregate counts and fixed event identifiers for analytics. Do not log names, email addresses, typed text, or other personal information. Limit access to analytics data to the project team and use it only to improve the app during testing.
