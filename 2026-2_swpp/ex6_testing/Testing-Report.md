# Testing Tutorial Report

Forked repository: https://github.com/justaoj/SWPP-2026-Testing-Practice (fork of `snuhcs-course/SWPP-2026-Testing-Practice`)  
Branch: `feature/due-date`  
Local commits: `bbb7bd3` (tutorial tests/specs) and `f9118f8` (adjacent calendar-boundary cases)

## Spec refinement

The `*-AI.spec.md` files preserve the initial AI-generated drafts. The refinements and reasons are:

- `DueDateUtils.spec.md`: made the oracle precise for completed tasks, missing dates, D-Day, future and overdue labels; specified total calendar-day distance so month/year/leap-day transitions cannot be mistaken for the day component of a period; and added cases immediately on both sides of today, month/year rollovers, and leap day. This closes gaps that would let the seeded month-count bug pass or leave boundary behavior unclear.
- `TasksListBindings.spec.md`: specified text and visibility together; required empty/null input to clear stale text and hide the view; and added rebinding cases from `CLEAR` and a prior date label. These refinements make recycled-view state observable and directly target the stale-label bug.

Both refined specs follow the repository template, tag each case as unit or integration, state exact input/output values, and end each post-condition with a concrete Given/When/Then Tip.

## Tests and comparison with seeded bugs

Added JVM tests for `dueDateLabel`, the statistics cases, and the parameterized statistics exercise. Added instrumentation tests for due-date TextView binding/recycling, TaskDetail UI, and task-row navigation. Production code was left unchanged as required by the test-generation exercise.

Because `setDueDateLabel` reads `LocalDate.now()` internally, the instrumentation tests use dates relative to the device date and compute the one-month distance dynamically. The pure JVM tests cover the refined spec's fixed date examples. This keeps UI tests runnable without violating the instruction not to change production code.

`./gradlew --no-daemon testDebugUnitTest`: 19 tests ran; 18 passed and 1 failed. `DueDateUtilsTest.dueDateLabel_monthBoundaryCountsAllDays` expected `D-31` but got `D-Day`. `dueDateLabel` uses the day component of `Period.between`, so it loses whole months. This detects the seeded wrong D-day count bug.

`./gradlew --no-daemon connectedDebugAndroidTest`: 12 tests ran on the `Medium_Phone` API 36 emulator; 7 passed and 5 failed. The failures were the month-distance assertion and four null/empty/recycled-label assertions. `setDueDateLabel` leaves the old text and visibility unchanged when the computed label is empty, so `CLEAR`, `OLD`, or `D-1` can remain. This detects the stale-label bug. The TaskDetail and navigation tests passed.

These failures are expected evidence for this tutorial checkpoint. Production fixes were prohibited in the exercise. Android CI workflow configuration exists at `.github/workflows/android-tests.yml`, but no CI result is available because the branch could not be pushed. Commit `bbb7bd3` exists locally only. `git push origin feature/due-date` failed because Git could not read a GitHub username for this checkout; GitHub Desktop was attached to a different repository. Therefore no PR was opened and no CI workflow ran. Android Studio coverage was not generated.

## Personal verification and remaining steps

From the repository root, run:

```sh
./gradlew --no-daemon testDebugUnitTest
./gradlew --no-daemon connectedDebugAndroidTest
```

Open the project in Android Studio and select the `Medium Phone` emulator. Review the reports under `app/build/reports/tests/` and `app/build/reports/androidTests/connected/`; the failures should correspond to the two defects above. To publish the tutorial PR, sign in/configure GitHub authentication for this checkout, then run `git push origin feature/due-date`. Open a PR in the fork with base `main` and compare branch `feature/due-date`, and inspect the CI results and diff. Do not merge until a human review decides the evidence is sufficient. The expected seeded-bug test failures should remain documented.
