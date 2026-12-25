---
name: github-cli-workflow
description: Resolves GitHub repository, worktree and workflow-run context before diagnosing a failed check or acting on a branch.
---

# Verify what a GitHub command will affect

Use Git for local history and worktrees. Use the GitHub CLI for hosted state.
A local branch, its upstream and a pull request's source can belong to three
different repositories.

## Separate local and remote state

- Inspect the working tree, branch tracking and `git worktree list`. A branch
  may belong to another checkout. Preserve pending work and start from a known
  revision when isolation is needed. Don't reset or repurpose an active tree.
- Check `gh repo view --json nameWithOwner,defaultBranchRef` and use `--repo`
  explicitly for an ambiguous target. Check the head owner for forks. Treat a
  detached checkout as a revision, not a branch to publish.
- Use the configured authentication and signing setup. Check identity without
  displaying secrets. Read access is not evidence of write permission. If an
  operation is denied, distinguish the wrong target from missing authorization
  before requesting any change.

## Trace a failed check

Match the workflow run to the event, revision and attempt. A merge candidate
can differ from the branch tip. Use `gh run view` to find the first failing
job and step. Inspect only the relevant log excerpt and remove sensitive data
before sharing. Distinguish a skipped path filter, cancelled job, stale result
and actual assertion failure.

Report the specific failing command and next useful check. Don't rerun a job,
post a comment or change repository settings merely to diagnose access. If a
write times out, inspect hosted state before deciding whether to repeat it.
