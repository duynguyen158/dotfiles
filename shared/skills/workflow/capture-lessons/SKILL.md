---
name: capture-lessons
description: Decides what to remember after a correction, a verified surprise, a substantial handoff or a session wrap-up.
---

# What would you do differently next time?

“I spent an hour figuring out why the fix didn’t work” belongs in a conversation.
Here’s the part worth keeping:

> Before testing a deployed fix, compare the version serving the request with
> the one you meant to test. If they differ, say which version you reached.

That tells the next person when to act, what to check and why the answer matters.
It will still help after everyone forgets the incident.

## Decide whether to write anything

Review a standing correction when the user makes it. Before handing off
substantial work, ask whether you learned something that changes a future
action. A closing remark is another chance to ask that question. It doesn’t
give you permission to change instructions.

One verified finding can justify a local correction. Keep explicit standing
preferences, too. Skip unexplained failures, one-off requests, routine lookups
and anything the existing instructions already cover. If nothing qualifies,
leave the files alone.

## Put the lesson where someone will need it

| What happened | Where it belongs |
| --- | --- |
| A project’s build wrapper supplies a required flag. | The instructions for building that project. |
| Two unrelated projects accepted truncated exports. | A proposed example in the shared verification guide. |
| A useful shortcut depends on private machine details. | Private guidance, if the user wants it saved. |
| A test passed on the second try for no known reason. | The task record, not a standing rule. |

Read the project instructions and the skill that owns the decision. Keep
project-wide rules and directions to relevant skills in the project instructions.
Put the detailed procedure in one place. If two skills would fire for the same
decision, consolidate where authorized. Create a skill only for a distinct,
recurring workflow. Don’t make local safeguards depend on a personal installation.

## Propose a shared change

Look for independent cases or an explicit general preference. Two checkouts
of the same repository count once. Remove private examples and local assumptions.
If the advice no longer works, keep it local.

> I’d add this to the export check in `verify-behavior`: “Put a recognizable
> value in the last row and look for it in a second reader.” Two exporters
> passed their download checks with missing rows. This catches a missing tail,
> but you still need a count to catch a missing row in the middle.

Give the wording and destination instead of editing outside your authority.
Change the source, never an installed copy. Review and verify any edit under
the same rules as the rest of the work.

Treat an idea for improving the workflow as an experiment. Compare one change
on the original safe case and a second case it must not break. Decide in advance
what would make you revert. An inconclusive result isn’t a new user preference.
