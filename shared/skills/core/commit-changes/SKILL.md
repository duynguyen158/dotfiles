---
name: commit-changes
description: Prepares a focused commit and writes its subject, explanation and trailers when other work may share the checkout.
---

# Give a future maintainer one change to keep or undo

Suppose you fixed a rounding error and renamed a menu item. Someone who needs
to undo the rename shouldn’t have to bring back the error. Make two commits.
A schema change and the migration that keeps old records readable belong
together if neither works alone.

## Choose what goes in

1. Confirm the repository and branch. Separate your work from existing staged
   changes, other edits in the same files and unrelated new files. Follow the
   project’s selective commit procedure. Preserve other people’s work and the
   state of their index.
2. Read the exact patch you’ll commit. Include affected callers, tests,
   instructions and required lockfile changes. Check for generated noise and
   details that don’t belong in a permanent public record.
3. Ask whether the commit works on its own. A passing test in a checkout with
   an uncommitted dependency can mislead you. Check the candidate and run the
   project’s review before committing.

## Write for someone scanning history

Check the repository’s rules and recent subjects. Keep any required prefix.
Otherwise start with an imperative verb, use sentence case and aim for eight
words or fewer after the prefix. Leave off the period.

| Instead of | Try |
| --- | --- |
| Fix retry bug | Prevent duplicate receipts after a timeout |
| Implement export feature | Export selected rows as CSV |
| Clean up parsing | Centralize date parsing without changing accepted formats |
| Update schema | Require a currency on every invoice |

Put a blank line after the subject. Add a body when the reason, cost or
migration won’t be obvious from the diff. For example:

    Keep leading zeros in postal codes

    The importer treated postal codes as numbers. It turned 02139 into
    2139 before the label printer saw it. Read the column as text.
    Reimport old addresses from the original file to recover lost zeros.

For a revert, identify the original change and the symptom that prompted you
to undo it. Use trailers for applicable metadata. Give credit or sign-off
only when warranted. Use a closing keyword only for an issue the change
should close.

Keep signing and hooks in place. Confirm the new revision and account for
remaining edits. Permission to commit locally doesn’t include publishing,
rewriting shared history or cutting a release.
