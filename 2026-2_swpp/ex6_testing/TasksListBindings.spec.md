# Spec: `TasksListBindings.kt`

> Post-conditions are the test oracle: write the expected behavior from intent, not from the code.
> Tag each post-condition [Unit] if its test runs on the JVM; otherwise tag it [Integration].
> End each valid case with `Tested by <test>` if an existing test checks it, or `Tip:` describing the test to write.

## `setDueDateLabel(textView: TextView, task: Task?)`

**Intent**: Bind the task's due-date label to its list TextView. A non-empty label is shown and visible; an empty label clears the TextView and hides it, including when a recycled view previously displayed a label.

**Pre-conditions**
- `textView` is a non-null TextView on the UI thread. `task` may be null.
- The current calendar date is the reference date for an active task's due date.

**Post-conditions**
- Success cases
  - A completed task with a due date displays `CLEAR` and is `VISIBLE`. `[Integration]`
    - Tip: Given today is 2026-10-14 and a completed task has due date 2026-10-16 / When bound to a TextView / Then its text is `CLEAR` and visibility is `VISIBLE`.
  - A completed task without a due date displays `CLEAR` and is `VISIBLE`. `[Integration]`
    - Tip: Given today is 2026-10-14 and a completed task has null due date / When bound to a TextView / Then its text is `CLEAR` and visibility is `VISIBLE`.
  - An active task due today displays `D-Day` and is `VISIBLE`. `[Integration]`
    - Tip: Given today is 2026-10-14 and an active task is due 2026-10-14 / When bound to a TextView / Then its text is `D-Day` and visibility is `VISIBLE`.
  - An active task due one day later displays `D-1` and is `VISIBLE`. `[Integration]`
    - Tip: Given today is 2026-10-14 and an active task is due 2026-10-15 / When bound to a TextView / Then its text is `D-1` and visibility is `VISIBLE`.
  - An active task due one day earlier displays `D+1` and is `VISIBLE`. `[Integration]`
    - Tip: Given today is 2026-10-14 and an active task is due 2026-10-13 / When bound to a TextView / Then its text is `D+1` and visibility is `VISIBLE`.
  - An active task without a due date has empty text and is `GONE`. `[Integration]`
    - Tip: Given today is 2026-10-14 and an active task has null due date / When bound to a TextView initially showing `OLD` / Then its text is empty and visibility is `GONE`.
- Error cases
  - None; a null task is a supported input and produces no label. `[Integration]`
    - Tip: Given today is 2026-10-14 and the task is null / When bound to a TextView initially showing `OLD` / Then its text is empty and visibility is `GONE`.
- Edge cases
  - Rebinding a recycled TextView from a completed task with no date to an active task with no date clears `CLEAR` and hides the view. `[Integration]`
    - Tip: Given the TextView displays visible `CLEAR` after binding a completed task with null due date / When rebound to an active task with null due date / Then its text is empty and visibility is `GONE`.
  - Rebinding a recycled TextView from a dated task to a null task clears the old date label and hides the view. `[Integration]`
    - Tip: Given today is 2026-10-14 and the TextView displays visible `D-1` / When rebound to a null task / Then its text is empty and visibility is `GONE`.
  - Month-boundary due dates use the full calendar-day distance in the displayed label. `[Integration]`
    - Tip: Given today is 2026-10-01 and an active task is due 2026-11-01 / When bound to a TextView / Then its text is `D-31` and visibility is `VISIBLE`.

**Undefined behavior**
- None.
