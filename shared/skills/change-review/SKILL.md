---
name: change-review
description: Reviews a proposed diff or publication candidate for behavioral regressions, maintainability and unintended disclosure.
---

# Review the change a reader will receive

Write down the expected behavior and what must stay true before studying the
solution. Identify the actual comparison base and candidate. Include relevant
new files in a local review. If the comparison is empty, say so instead of
quietly reviewing the last commit.

## Try to disprove the change

1. Follow a changed behavior from its caller to the visible effect. Check empty
   input, repeated actions, a failure halfway through and retry after success
   but before acknowledgement. Look for lost work or a false success message.
2. Start from the documented entry point as a new maintainer. Find the owner
   of the rule and the test that would fail if it broke. Follow prose examples
   literally. Flag hidden prerequisites and two sources of truth.
3. Trace what crosses each boundary. Check what the caller is allowed to do,
   what gets stored and what a different audience can see in logs, examples,
   screenshots, links and history. Keep sensitive evidence out of the report.

Follow the project's required review process. Give independent reviewers the
same revisions and intended outcome, not a conclusion to confirm. An author
rereading the work is not independent review or a platform approval.

## Decide

Lead with blockers. For each finding give the location, triggering condition,
consequence and proposed fix. Merge duplicates and rank by impact, not votes.
If nothing failed, identify the strongest assumption checked and any gaps.
Don't manufacture findings or silently approve an unresolved risk.

Recheck the affected behavior after fixes. If the base or candidate changes,
review the new comparison before relying on the verdict.

## Gate substantial agent-authored changes

Before publication, freeze the base and head revisions. For pending edits use
an immutable patch including new files. Review the merge-base comparison for
a PR, not the difference between two branch tips. Finish prose edits first.

When delegation is available and permitted, run three independent read-only
reviews in parallel. Give each the same comparison, expected behavior, project
rules and sanitized check results. Withhold the author's conclusions and other
reviews. Reviewers don't edit, delegate, post comments or approve the PR.

| Reviewer | Required exercise |
| --- | --- |
| Saboteur | Interrupt a state transition on paper. Trace the next attempt, including duplicated effects and misleading success. |
| New Hire | Follow the documented happy path from a clean checkout. Identify the first unstated dependency and the regression check. |
| Security Auditor | Follow one sensitive value from input to storage, diagnostics and output. Check who can read it at each step. |

Require each reviewer to return a finding or the strongest assumption tested
and the evidence for it. Do a separate privacy pass over the public text,
file names, examples, branch and commit message. For prose alone, follow the
instructions literally and check the audience instead of inventing runtime
failure cases. Project gates still apply.

Use this report format:

    Scope: base, head, intended behavior
    Verdict: BLOCK | CONCERNS | CLEAN
    Findings: file:line — trigger, violated contract, consequence, fix
    Evidence: checks run, assumptions tested, gaps

- BLOCK for a required fix or missing mandatory review. Stop publication.
- CONCERNS for material unresolved risk. Fix it or record who accepted what
  risk and why. Acceptance cannot waive privacy or access rules.
- CLEAN when only optional improvements remain.

For example, “retry might fail” is not a finding. “The receipt is written
before the file closes. A failed close leaves the retry skipping an incomplete
file. Write the receipt after close and test that failure” is actionable.

If independent review isn't possible, disclose the limitation. Never label a
self-review independent. Recheck both revisions immediately before publishing.
If either moved, rerun the gate on the new comparison. A title-only edit needs
another prose check, not a new runtime review.
