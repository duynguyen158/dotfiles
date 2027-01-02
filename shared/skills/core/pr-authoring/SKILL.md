---
name: pr-authoring
description: Prepares, edits or verifies a pull request. Use for stacked branches, changes to the comparison base and authorized merges.
---

# Help a reviewer decide whether to accept the change

Start with the problem a reader can recognize. “I moved the date conversion”
describes the patch. “A sale made at 11 p.m. appeared in tomorrow’s report”
tells the reviewer what to check.

## Check what the reviewer will see

Confirm the destination repository, source owner, branch and intended base.
Look for an open request from that exact source. Update the right one instead
of opening a duplicate. A closed request on a reused branch is history.

For GitHub, set `repo` to the destination owner and repository, `head` to the
source branch and `base_ref` to the freshly fetched target ref. Check the fork
owner in the result.

```sh
gh pr list --repo "$repo" --state open --head "$head" \
  --json number,url,baseRefName,headRefName,headRepositoryOwner,headRefOid
git rev-parse "$base_ref" HEAD
git log --oneline "$base_ref..HEAD"
git diff --stat "$base_ref...HEAD"
git diff "$base_ref...HEAD"
```

Read the whole comparison. If B builds on A and C builds on B, compare B to A
and C to B. Fetch and inspect B again when A merges. A squash can leave commits
in the comparison even when their changes already landed. Resolve an unexpected
base before trying to explain unrelated changes.

Run the project’s checks and required review against the candidate you intend
to publish. Record the base and head so you can tell if either moves.

## Write the request

Follow the project’s template and title convention. Otherwise put the outcome
in the title and use a body like this, substituting your own evidence:

> **Count late sales on the store’s business day**
>
> **Why**  A store closing at midnight lost the last hour of sales from its
> daily total. The report grouped orders by the date at the server.
>
> **What changed**  The report now uses the store’s local date. The order
> history still shows the original timestamp.
>
> **Verification**  I entered two sales a minute apart, one at 11:59 p.m. and
> one at midnight. Each appeared on the right day. I haven’t tested a clock
> change.
>
> **Risks and rollout**  The fix affects new reports. To correct a report
> you already downloaded, generate it again.

Omit sections that don’t help the decision. Keep plans separate from results.
Put instructions for this merge here, not in a file that outlives it. “Check
the number before merging” makes no sense to someone reading the file later.
Check that the audience can see any links and that the labels disclose nothing
private. Use a closing keyword only if merging should close the issue.

## Check the published request

Preserve human edits and the requested draft status. Use a body file or quoted
heredoc to keep shell syntax out of the way. Don’t create a ticket, request
reviewers or post a comment unless authorized. Read the result back:

```sh
gh pr view "$number" --repo "$repo" \
  --json url,title,body,isDraft,baseRefName,headRefName,headRefOid
```

Check the displayed lists and code blocks. Compare the published head and the
current base revision with the ones you reviewed. If either changed, review
the actual comparison before claiming it passed.

Opening a request doesn’t authorize a merge or deployment. Before an authorized
merge, recheck branch rules, required checks, head and strategy. Where supported,
bind the merge to the reviewed head. If the request entered a queue, say it’s
queued. Don’t report a merge until it happened.
