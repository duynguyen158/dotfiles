---
name: product-decisions
description: Frames an ambiguous feature request or unsettled interaction before committing to an implementation.
---

# Turn an ambiguous request into a decision

Describe who is trying to do what, what prevents it and what success looks
like to them. Separate a reported problem from the proposed fix. Identify
which observations support the problem and which assumptions could change
what you build.

1. Follow the existing path. Find where the decision happens, who owns the
   resulting state and what the user can already undo or recover.
2. Recommend the smallest complete outcome. State an exclusion and a behavior
   that must survive the change. Point out a real trade-off, not a list of
   possible features.
3. Describe the starting state, action and visible result. Specify what is
   saved, what remains provisional and how users know the difference. Include
   keyboard access, cancellation, lost access and recovery where relevant.
4. Give one example that distinguishes the intended outcome from a plausible
   wrong one. Make it an acceptance check a second person can perform.

For example, restoring an archived draft should return it to the editable list
without publishing it. If access changed, the failure must not reveal its text.
The request to restore a draft alone says nothing about retention duration.

Use existing conventions for reversible details. Surface only decisions that
materially change cost, authority or the promised result. Return the brief in
the conversation unless another format was requested. A proposal is not an
instruction to file tickets, change policy or start a rollout.
