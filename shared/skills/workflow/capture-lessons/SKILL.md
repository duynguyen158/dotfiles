---
name: capture-lessons
description: Identifies durable guidance after a standing correction, a verified surprise, a substantial handoff or a session wrap-up.
---

# Decide what the next person should do differently

A correction or a closing remark is a reason to review, not permission to
rewrite instructions. Follow the project's retrospective and editing rules.
Skip routine lookups unless a new fact changes a future decision.

1. State the trigger, the action to take next time and the evidence for it.
   Keep an explicit standing preference or one verified lesson. Leave out
   unexplained failures, task history, private examples and one-off requests.
2. Find the existing owner of the decision. Correct the smallest relevant
   passage instead of appending a competing rule. Keep project-wide constraints
   in project instructions and procedures in the skill that uses them.
3. Consider a shared rule only if it recurs in independent projects or reflects
   an explicit general preference. Two worktrees of one project don't count.
   Remove assumptions about local tools and access. If removing private detail
   makes the rule useless, keep it private.
4. Propose the exact wording and destination when a change is outside the
   authorized scope. Never edit an installed copy or promote a lesson globally
   from an unrelated task. Review authorized source changes like any other diff.

Treat an improvement idea as a hypothesis, not a user preference. Compare one
change against the previous behavior on the same safe example and a different
case it must not break. Name the result that would make you revert. Do not adopt
an inconclusive experiment as policy.

If nothing changes the next action, leave the guidance alone.

## Route the lesson

| Observation | Destination |
| --- | --- |
| A project wrapper supplies an essential build flag | The project's build instructions |
| A second unrelated reader silently accepts truncated exports | The existing shared verification skill, as a proposal |
| A personal workflow depends on private machine details | Private guidance, never the public library |
| A test failed once and passed without explanation | The task record, not standing instructions |

Before proposing a new skill, compare its trigger to existing descriptions.
If both would fire for the same decision, consolidate. If the same warning
appears in three places, choose one owner and remove redundant wording only
where authorized. Keep mandatory local gates usable without global skills.

Use this promotion note in the conversation:

    Trigger: When will the next person need this?
    Evidence: Which independent cases or explicit preference support it?
    Proposed edit: Which source section changes, and what exact words replace it?
    Counterexample: When would the instruction be wrong?
    Check: What would the next person do differently?

For example, replace “watch out for stale builds” with “Before testing a
deployed fix, compare the serving revision with the candidate. If they differ,
report the old revision rather than attributing its behavior to the patch.”
Don't preserve the incident ID or turn the finding into a mandatory deployment.
