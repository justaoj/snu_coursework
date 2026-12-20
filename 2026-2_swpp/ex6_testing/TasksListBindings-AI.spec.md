# Spec: `TasksListBindings.kt` - AI draft

> Post-conditions are the test oracle: write the expected behavior from intent, not from the code.
> Tag each post-condition [Unit] if its test runs on the JVM; otherwise tag it [Integration].
> End each valid case with `Tested by <test>` if an existing test checks it, or `Tip:` describing the test to write.

## `setDueDateLabel(textView: TextView, task: Task?)`

**Intent**: Show the due-date label for a task in the task list. A missing label should not be displayed.

**Pre-conditions**
- `textView` is a non-null view; `task` may be null.

**Post-conditions**
- Success cases
  - A completed task shows `CLEAR`. `[Integration]`
    - Tip: Given a completed task with due date 2026-10-16 / When its label is bound / Then the view displays `CLEAR` and is visible.
  - An active task due today shows `D-Day`. `[Integration]`
    - Tip: Given an active task due 2026-10-14 and today is 2026-10-14 / When its label is bound / Then the view displays `D-Day` and is visible.
  - An active task due one day later shows `D-1`. `[Integration]`
    - Tip: Given an active task due 2026-10-15 and today is 2026-10-14 / When its label is bound / Then the view displays `D-1` and is visible.
  - An active task due one day earlier shows `D+1`. `[Integration]`
    - Tip: Given an active task due 2026-10-13 and today is 2026-10-14 / When its label is bound / Then the view displays `D+1` and is visible.
  - An active task with no due date has no visible label. `[Integration]`
    - Tip: Given an active task with null due date / When its label is bound / Then the label is empty and the view is gone.
- Error cases
  - None; a null task is a supported input. `[Integration]`
    - Tip: Given a null task / When its label is bound / Then the label is empty and the view is gone.
- Edge cases
  - When a previously visible `CLEAR` label is rebound to an active task with no due date, the old text is cleared and hidden. `[Integration]`
    - Tip: Given a visible text view displaying `CLEAR` / When it is rebound to an active task with null due date / Then its text is empty and its visibility is `GONE`.

**Undefined behavior**
- None.
