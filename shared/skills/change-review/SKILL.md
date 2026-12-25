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
