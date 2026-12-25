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

## Inspect a GitHub comparison

Set `repo` to the destination owner and repository, `base_ref` to the fetched
target ref and `head` to the source branch. Check the fork owner separately.

```sh
gh pr list --repo "$repo" --state open --head "$head" \
  --json number,url,baseRefName,headRefName,headRepositoryOwner,headRefOid
git rev-parse "$base_ref" HEAD
git log --oneline "$base_ref..HEAD"
git diff --stat "$base_ref...HEAD"
git diff "$base_ref...HEAD"
```

If an unrelated commit appears, resolve the base or branch selection before
explaining the diff. For a stack A → B → C, review B against A and C against B.
After A merges, fetch the new base and inspect B again. A squash can leave the
old commits in the comparison even though their changes already landed.

## Default body

```md
## Why
What failed or was impossible, for whom and under what condition?

## What changed
Describe the visible result first. Explain only the decisions a reviewer
would otherwise have to reconstruct.

## Verification
Give the command or action, observed result and any untested boundary.

## Risks and rollout
Include only when order, compatibility or recovery affects the reviewer.
```

Replace the prompts with evidence. For example, “Close the editor during a
save, reopen it and confirm the draft survives” is a test plan. “I closed the
editor during a save and recovered the draft after reopening” is a result.
Don't switch tenses without running the check.

After an authorized create or edit, read the published request back:

```sh
gh pr view "$number" --repo "$repo" \
  --json url,title,body,isDraft,baseRefName,headRefName,headRefOid
```

Compare the head ID to the reviewed commit. Check the rendered lists and code
blocks, especially when the body came through a shell. Use a body file or
quoted heredoc so backticks stay text.
