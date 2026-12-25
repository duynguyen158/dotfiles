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
