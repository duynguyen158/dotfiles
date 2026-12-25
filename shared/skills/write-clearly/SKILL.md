---
name: write-clearly
description: Edits replies, documentation, instructions and review comments for readers who lack the original context.
---

# Write for the next reader

Decide what the reader should understand or do in one sentence. Lead with
that sentence. If the answer is no, say no and explain what would change it.

## Draft for the audience

- In a reply, give the result, the evidence that matters and any decision left
  to the reader. When there are alternatives, recommend one and name its cost.
- In a guide, start where the reader starts. Give prerequisites, the shortest
  working sequence, the expected result and how to recognize the common failure.
- In a code comment, explain the constraint a future edit might violate. Leave
  out descriptions that repeat the next line. Remove obsolete advice with code.
- In a review, distinguish a required change from a suggestion. Point to the
  line, identify the consequence and propose the smallest fix.
- In instructions for agents, put the trigger in the description. Give each
  decision one owner and a way to tell when the work is complete.

## Edit in a separate pass

Read the draft without the conversation. Replace “as above” and “the config”
with a safe link, command or file name. Replace “mostly passed” with the count,
what failed and what that leaves unverified. Keep uncertainty beside the claim.

Cut the warm-up, repeated conclusion, process diary and closing offer. Prefer
short complete sentences, familiar verbs and one name per concept. Omit the
serial comma unless needed for clarity or required by house style. Use a list
for choices, numbers for steps and a table only for real comparisons.

Check what the audience may see, including link labels and examples. Remove
private context and time-sensitive details that don't affect the decision.

## Cut in this order

1. Delete the first sentence if it announces the answer instead of giving it.
   Drop “I went ahead and”, “as requested” and “here's a breakdown”.
2. Circle every adjective doing the work of evidence. Replace “robust” with
   the failure handled, “faster” with comparable timings and “comprehensive”
   with the scope actually checked. Without evidence, cut the claim.
3. Replace passive phrasing when responsibility matters. “Approval is needed”
   leaves the reader guessing. “The release owner must approve the migration”
   names the next actor.
4. Cut “leverage”, “utilize”, “going forward” and “best practices”. Say what
   to use, when and why. Don't turn strong verbs into nouns like “perform an
   evaluation of”. Prefer “evaluate”.
5. Remove duplicate headings, bold labels on every bullet and the paragraph
   that repeats the table. Keep the caveat that changes the decision.
6. Read just the first sentence of each paragraph. If the decision or blocker
   is still buried, move it up. Read commands, identifiers and numbers against
   the source one last time.

## Examples

**Status.** Avoid “The rollout appears to be working well overall, with a
couple of minor issues.” Write “Eight of ten workers loaded the new rules.
Two still serve the old version. Hold the rollout until both reload.”

**Failure.** Avoid “Build red. Version skew. CI TBD.” Write “The build failed
because the compiler and runtime used different releases. I pinned both to the
same release. The local build passed. CI hasn't run.”

**Review.** Avoid “Could we improve error handling here?” Write “blocking:
A failed save clears the draft. Keep it until the server confirms the write.”

**Instructions.** Avoid “Always validate thoroughly.” Write “Open the exported
file in a second reader and compare the last row with the input. A successful
download can still contain a truncated file.”

If the reader asked a yes-or-no question, start with yes or no when the
evidence permits. Don't turn a short answer into a report.
