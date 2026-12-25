---
name: github-cli-workflow
description: Checks the repository, branch, worktree and workflow run before using the GitHub CLI or diagnosing a failed check.
---

# Make sure you’re looking at the right run

> I found the failing job. It ran on yesterday’s version of the branch.
> The check for your latest change hasn’t started.

You can save a long debugging session by matching the failure to the revision
first. Use Git to identify the work on disk and the GitHub CLI to see what the
host ran.

## Which checkout and which repository?

```sh
git status --short --branch
git worktree list
git rev-parse HEAD
gh repo view --json nameWithOwner,defaultBranchRef
```

Compare the local branch, its upstream and the pull request’s source owner.
In a fork they can point to different places. Set `repo` to the intended
owner and repository and pass `--repo "$repo"` when the target is ambiguous.
A detached checkout identifies a revision, not a branch to publish.

Preserve pending edits. If the branch already belongs to an active worktree,
don’t reset it or take it over. Use a separate checkout at the intended
revision when you need isolation.

## Which check failed?

```sh
gh pr checks "$number" --repo "$repo"
gh run view "$run" --repo "$repo" --json event,headSha,attempt,jobs
```

Match the event, revision and attempt. A check may run on a proposed merge
rather than the branch tip. If the check never started, inspect its branch
and path filters. If it stopped early, distinguish cancellation from a failed
assertion. A skipped downstream job may only tell you that its prerequisite
failed.

Find the first failing step in the relevant attempt. Read just enough of its
log to identify the command and the error. Remove sensitive details before
sharing an excerpt. Give the next check that would explain the failure.

## When access fails

Check the target and the active identity without showing credentials. A
successful read proves only read access. Keep the configured authentication,
signing and branch protections. Ask the owner to restore missing access rather
than changing permissions to test a theory.

Don’t rerun jobs, post comments or change settings as a diagnostic. If an
authorized write times out, read the hosted state before trying again.
