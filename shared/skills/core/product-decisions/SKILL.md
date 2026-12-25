---
name: product-decisions
description: Turns an unclear request into a feature or interaction someone can try. Use before deciding what to build.
---

# What would success look like to the person asking?

“Can I undo that?” could mean “Put my draft back,” “Take my message out of
the recipient’s inbox” or “Let me fix the spelling before anyone sees it.”
The same button would make three very different promises.

Start with the last action the person took and the first result they didn’t
want. Follow the current path. Who can change the result now? Has anyone else
seen it? Separate what the person reported from your guess about a solution.

## Describe the smallest complete change

Tell the requester what they’ll see, what the system will save and what will
stay as it was. Recommend one approach and explain the trade-off. For example:

> I’d put Undo beside the archive notice. Choose it and the draft goes back
> to your list, still unpublished. That gives you a quick way to correct a
> slip without adding a confirmation to every archive. You can still restore
> older drafts from the archive.

That recommendation assumes the archive already supports recovery. Check it.
If the choice of a recovery period changes what the system must retain, raise
that decision. Don’t ask the requester to choose a button color the rest of
the interface has already settled.

## Give someone else a way to tell

- Start with a draft containing an unsaved edit. Archive it using the keyboard.
  Can you reach Undo? Where does focus go afterward? Specify whether the edit
  should survive before treating the result as correct.
- Restore it. Check the text and publication status, not just the item count.
- Cancel or let the notice disappear. Check the promised recovery path.
- If access expires before recovery, say the draft is unavailable without
  displaying its contents.

Return the recommendation, exclusions, checks and any blocking choice in the
conversation. A proposed interaction doesn’t authorize a policy change, ticket
or rollout.
