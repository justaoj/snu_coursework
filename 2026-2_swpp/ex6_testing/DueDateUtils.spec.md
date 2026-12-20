# Spec: `DueDateUtils.kt`

> Post-conditions are the test oracle: write the expected behavior from intent, not from the code.
> Tag each post-condition [Unit] if its test runs on the JVM; otherwise tag it [Integration].
> End each valid case with `Tested by <test>` if an existing test checks it, or `Tip:` describing the test to write.

## `dueDateLabel(dueDate: LocalDate?, today: LocalDate, isCompleted: Boolean): String`

**Intent**: Return `CLEAR` for completed tasks; otherwise return an empty label when no due date exists, `D-Day` when due today, `D-N` when due in N calendar days, or `D+N` when overdue by N calendar days. N is the total calendar-day distance, including across month, year, and leap-day boundaries.

**Pre-conditions**
- `today` is a valid `LocalDate`; `dueDate` is either a valid `LocalDate` or null.

**Post-conditions**
- Success cases
  - A completed task with a due date returns `CLEAR`, regardless of the date distance. `[Unit]`
    - Tip: Given today is 2026-10-14 and due date is 2026-10-16 / When `isCompleted` is true / Then return `CLEAR`.
  - A completed task without a due date returns `CLEAR`. `[Unit]`
    - Tip: Given today is 2026-10-14 and due date is null / When `isCompleted` is true / Then return `CLEAR`.
  - An active task without a due date returns an empty string. `[Unit]`
    - Tip: Given today is 2026-10-14 and due date is null / When `isCompleted` is false / Then return `""`.
  - An active task due today returns `D-Day`. `[Unit]`
    - Tip: Given today and due date are both 2026-10-14 / When `isCompleted` is false / Then return `D-Day`.
  - An active task due one day later returns `D-1`. `[Unit]`
    - Tip: Given today is 2026-10-14 and due date is 2026-10-15 / When `isCompleted` is false / Then return `D-1`.
  - An active task due one day earlier returns `D+1`. `[Unit]`
    - Tip: Given today is 2026-10-14 and due date is 2026-10-13 / When `isCompleted` is false / Then return `D+1`.
  - A due date 31 days after today across a month boundary returns `D-31`. `[Unit]`
    - Tip: Given today is 2026-10-01 and due date is 2026-11-01 / When `isCompleted` is false / Then return `D-31`.
- Error cases
  - None; every representable date and a null due date are valid. `[Unit]`
    - Tip: Given `today` is 2026-10-14 and `dueDate` is null / When `dueDateLabel` is called with either completion value / Then it returns a label and does not throw.
- Edge cases
  - Dates immediately on either side of the year boundary retain the one-day distance: 2026-12-31 to 2027-01-01 returns `D-1`, and 2027-01-01 to 2026-12-31 returns `D+1`. `[Unit]`
    - Tip: Given today/due date are 2026-12-31/2027-01-01 and then 2027-01-01/2026-12-31 / When `isCompleted` is false / Then return `D-1` and `D+1` respectively.
  - One day after today returns `D-1`, exactly today returns `D-Day`, and one day before today returns `D+1`. `[Unit]`
    - Tip: Given today is 2026-10-14 / When due date is respectively 2026-10-15, 2026-10-14, and 2026-10-13 / Then return `D-1`, `D-Day`, and `D+1` respectively.
  - The month rollover on either side of November 1 preserves the one-day distance. `[Unit]`
    - Tip: Given today/due date are 2026-10-31/2026-11-01 and then 2026-11-01/2026-10-31 / When `isCompleted` is false / Then return `D-1` and `D+1` respectively.
  - A leap-day boundary is counted in calendar days, including the day before and day after February 29. `[Unit]`
    - Tip: Given today/due date are 2028-02-28/2028-02-29, 2028-02-29/2028-02-29, and 2028-03-01/2028-02-29 / When `isCompleted` is false / Then return `D-1`, `D-Day`, and `D+1` respectively.
  - From February 28 to March 1 in a leap year, February 29 is included in the two-day distance. `[Unit]`
    - Tip: Given today is 2028-02-28 and due date is 2028-03-01 / When `isCompleted` is false / Then return `D-2`.

**Undefined behavior**
- None.
