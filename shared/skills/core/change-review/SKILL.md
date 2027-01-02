---
name: change-review
description: Reviews a diff before publication or approval. Use for code, configuration, instructions and changes to a pull request’s base or head.
---

# Review what could go wrong for the reader or user

> **Blocker, `export.py:84`.** The exporter marks the job complete before it
> closes the file. If the disk fills on close, the reader gets a partial file
> and the next run skips it. Close the file before you record success. Test
> a failed close followed by a retry.

That’s a finding someone can act on. “Check error handling” leaves the author
to discover the problem a second time.

## Agree on what you’re reviewing

Write down what should change and what must still work. If you wrote the
code, do this before you reread it. Then follow a real caller through the
change. Read enough of the surrounding code, tests and instructions to know
what they promise.

For a local review, include staged, unstaged and relevant new files. For a
pull request, record the base and head revisions and review the changes since
their merge base. If there’s nothing to review, say so. Don’t substitute a
previous commit.

## Give each reviewer a different question

Follow the project’s rules first. For substantial agent-authored changes,
finish the prose edit, then give three independent reviewers the same fixed
comparison. If the changes aren’t committed, use a snapshot that includes
new files. Run the reviews in parallel when allowed.

Share the intended behavior, project constraints and sanitized check results.
Keep your own verdict to yourself. Ask reviewers to read only, without editing,
delegating, posting comments or approving the pull request.

1. **Saboteur: What if the work stops halfway?** Trace a bad input, two
   simultaneous attempts and a retry after success but before confirmation.
   Who loses work? Who sees a success message too early?
2. **New hire: Could I use this tomorrow?** Follow the instructions from a
   clean checkout. Identify the first assumption the author forgot to mention.
   Find the test that would catch a broken promise, not just a renamed function.
3. **Security auditor: Who can see or change this?** Follow a sensitive value
   through storage, logs and the final response. Check which actor authorizes
   each step and whether the change gives anyone more access than they need.

Ask for a concrete finding or the strongest assumption each reviewer checked
and how. Never set a quota. If you can only review your own work, say so.
Self-review doesn’t satisfy a requirement for independent review.

Every change that includes prose needs an editorial pass. Apply `write-clearly`
to the changed text, including rules and skills. Can a first-time reader tell
who does what and why? Check that the edit preserved each requirement. For
example, “Check before publishing” loses the requirement in “Get the owner’s
approval before publishing.” Flag the gap and suggest exact wording.

For a long rewrite, have someone else walk through the old version and account
for every rule. Reading only the new one won’t show what’s missing.

Read the whole change once for the intended audience. Check examples, links,
images, file names, branch and commit message for private details. For prose
alone, follow the instructions literally and check claims against the source.

## Give a verdict

Lead with scope and verdict. Combine duplicate findings. Order them by harm
and likelihood, not by how many people spotted them. Distinguish a failure you
observed from one you traced in the code.

- **BLOCK:** A required fix or mandatory review is missing. Stop publication.
- **CONCERNS:** A material risk remains. Fix it or record who accepted the
  specific risk and why. Nobody can waive privacy or access rules this way.
- **CLEAN:** No blockers or unresolved concerns. Label optional changes as such.

A useful clean review might end: “I checked that a retry produces only one
file. I couldn’t simulate a full disk.” Say what you didn’t test without
turning every untested possibility into a defect.

After a fix, rerun the affected checks. Ask the reviewer who raised a finding
to check how you resolved it. If the finding is wrong, show the evidence
instead of adding words to satisfy it. Recheck both revisions just before
publication. If either moved, repeat the review on the new comparison. If only
the title changed, check the wording and audience again.
