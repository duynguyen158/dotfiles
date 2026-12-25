---
name: commit-changes
description: Prepares a focused commit, its subject and its explanation in a worktree that may contain unrelated edits.
---

# Make one change understandable in isolation

1. Identify the repository, branch and intended outcome. Separate existing
   staged changes, other work in the same files and new files that belong to
   this outcome. Use the project's selective commit workflow. Never clear the
   index or discard someone else's edits to simplify selection.
2. Read the exact candidate, not just a summary of the working tree. Include
   the behavior change, its callers, required lock updates, checks and guidance
   together. Split independent changes only at a boundary that still works.
3. Ask what a reader could learn from the patch, file names and message without
   access to the conversation. Remove private context and generated noise.
   Run the required checks and review against the version you intend to commit.

## Write the message

Use the project's subject convention. Otherwise lead with an imperative verb,
name the outcome and aim for eight words or fewer. Prefer “Keep drafts after a
failed save” to “Update save handler”.

After a blank line, explain the reason, compatibility cost or migration when
the subject isn't enough. Skip the implementation diary. Use trailers only for
applicable metadata and give credit or sign-off only when warranted.

Keep hooks and signing in place. Confirm the resulting revision and account
for remaining changes. A local commit does not authorize a push, history
rewrite or release.

## Choose the subject deliberately

Read recent subjects on the destination branch. Keep a required prefix, but
don't import a different project's tags or ticket format. When no convention
exists, use sentence case, an imperative verb and no trailing period. Count
the eight words after any required prefix.

| Intent | Weak | Prefer |
| --- | --- | --- |
| Fix | Fix retry bug | Prevent duplicate receipts after a timeout |
| Add | Implement export feature | Export selected rows as CSV |
| Refactor | Clean up parsing | Centralize date parsing without changing accepted formats |
| Breaking | Update schema | Require a currency on every invoice |

For a breaking change, explain the old behavior, the replacement and what a
caller must do before upgrading. For a revert, identify the reverted change
and the symptom that prompted it. Don't paste the PR checklist into history.

Try the split test: could a maintainer revert this commit without reverting
an unrelated fix? If not, separate the changes. Conversely, don't separate
a schema change from the migration needed to keep existing data readable.
