---
name: pr-authoring
description: Prepares, updates or checks a pull request, including stacked branches and changes to the comparison base.
---

# Publish the intended comparison

Confirm repository, head owner, branch and base. Look for an open request for
that exact head before creating one. A closed request with the same branch
name is history, not the current review. For a stack, compare each branch to
its parent and explain the dependency.

## Prepare the review

- Read the changes since the merge base, not just the latest commit. Check the
  target branch for drift and run the project's verification and review gates.
  Make sure the proposed head contains what was checked.
- Follow the local template. Otherwise give the reason, what users can do
  differently, what was verified and what was not. Explain rollout order or
  rollback only if it matters. Name the outcome in the title.
- Link related work only where both the label and destination are safe for the
  audience. Use a closing keyword only when merging should resolve that issue.
  Do not create a ticket, request reviewers or post comments by default.

## Check the published result

Use the authorized branch and draft status. Preserve human edits when updating
the description. Read back the URL, displayed body, title, base and head after
publication. If the comparison differs, review the actual one before claiming
coverage. Distinguish local checks, pending automation and deployment evidence.

Opening a request is not approval to merge. For an authorized merge, confirm
the latest reviewed head, base, required checks and permitted strategy. Bind
the operation to that head where supported. Report a queue entry as queued,
not merged. Never bypass branch rules to meet a requested format.
