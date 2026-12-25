---
name: interface-review
description: Checks a working interface for visual hierarchy, accessible interaction, honest status and recovery after navigation or failure.
---

# Review the interaction on the actual surface

Start with a task and a realistic amount of content. Identify the primary
action, what should stay visible and what the user should be able to ignore.
Compare to the supplied reference at the intended size. A screenshot can
show layout but not focus order, persistence or recovery.

## Follow a user through the change

- Enter through the normal route. Use keyboard and pointer. Check focus after
  opening, dismissing and returning. Make sure the selected item is not
  confused with the keyboard focus or a saved state.
- Try a long label, a narrow view, zoom and an empty result. Scroll to the
  beginning, middle and true end. Check that sticky controls don't hide the
  last action, clip focus or trap scrolling inside a panel.
- Change selection while a save is pending. Check slow, failed and out-of-order
  responses. A late reply must not replace a newer draft or claim it was saved.
  Retry should preserve the user's work without repeating the action.
- Check Back, reload and reopening. Verify the right document, selection and
  scroll position return. Check what happens if access changes mid-task.

Distinguish activity from progress and a saved draft from a completed task.
Use labels that remain clear without color. Remove duplicate status messages
before shrinking type or controls.

Use authorized test data. Record the starting state, action, observed result
and environment for each discrepancy. If you cannot run the interface, say
which visual and interactive claims remain untested.
