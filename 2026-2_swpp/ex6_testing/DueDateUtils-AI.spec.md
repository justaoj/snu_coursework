# Spec: `DueDateUtils.kt` - AI draft

> Post-conditions are the test oracle: write the expected behavior from intent, not from the code.
> Tag each post-condition [Unit] if its test runs on the JVM; otherwise tag it [Integration].
> End each valid case with `Tested by <test>` if an existing test checks it, or `Tip:` describing the test to write.

## `dueDateLabel(dueDate: LocalDate?, today: LocalDate, isCompleted: Boolean): String`

**Intent**: Return the task's D-day label from its completion state and calendar due date. Completed tasks use `CLEAR`, active tasks without a due date have no label, and active dated tasks show the number of days remaining or overdue.

**Pre-conditions**
- `today` is a valid `LocalDate`; `dueDate` is either a valid `LocalDate` or null.

**Post-conditions**
- Success cases
  - A completed task returns `CLEAR`, even with a due date. `[Unit]`
    - Tip: Given today is 2026-10-14 and due date is 2026-10-16 / When completed is true / Then return `CLEAR`.
  - A completed task with no due date returns `CLEAR`. `[Unit]`
    - Tip: Given today is 2026-10-14 and due date is null / When completed is true / Then return `CLEAR`.
  - An active task with no due date returns an empty string. `[Unit]`
    - Tip: Given today is 2026-10-14 and due date is null / When completed is false / Then return `""`.
  - An active task due today returns `D-Day`. `[Unit]`
    - Tip: Given today and due date are both 2026-10-14 / When completed is false / Then return `D-Day`.
  - An active task due one day later returns `D-1`. `[Unit]`
    - Tip: Given today is 2026-10-14 and due date is 2026-10-15 / When completed is false / Then return `D-1`.
  - An active task due one day earlier returns `D+1`. `[Unit]`
    - Tip: Given today is 2026-10-14 and due date is 2026-10-13 / When completed is false / Then return `D+1`.
- Error cases
  - None; all values represent valid inputs. `[Unit]`
    - Tip: Given valid `LocalDate` values or a null due date / When `dueDateLabel` is called / Then it returns a label and does not reject the input.
- Edge cases
  - A date exactly one calendar month later is counted as all calendar days, not as a day-of-month component. `[Unit]`
    - Tip: Given today is 2026-10-01 and due date is 2026-11-01 / When completed is false / Then return `D-31`.
  - A date one day before today across a year boundary is overdue by one day. `[Unit]`
    - Tip: Given today is 2027-01-01 and due date is 2026-12-31 / When completed is false / Then return `D+1`.

**Undefined behavior**
- None.
