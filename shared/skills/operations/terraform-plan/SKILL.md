---
name: terraform-plan
description: Reviews Terraform or OpenTofu plans when a resource moves, a replacement appears or live state differs from configuration.
---

# You renamed a resource. Why does the plan want to delete it?

A name in a configuration, an address in state and the identity of a live
object can change independently. Before you approve a replacement, find out
which of the three the author meant to change.

## Establish what the plan describes

Identify the root module, project wrapper, workspace, backend, variable sources
and locked versions. Don’t pick a live environment from the current directory
alone. A shared module may affect several roots.

Trace the value in question from its input through local expressions, module
calls and rendered templates. Check formatting and validate each affected root.
For a fresh directory where you only need validation, use the project’s
equivalent of `init -backend=false` when appropriate. Don’t upgrade dependencies
or migrate a backend just to make a check pass.

## Account for every deletion

Read the full authorized plan. A targeted plan may omit a dependency. Separate
the author’s edits from changes someone already made to the live object.
Follow values that won’t be known until apply into anything that depends on them.

- **Only the address changes.** Prefer a declarative `moved` block where the
  tool supports it. Look for the old address moving to the new one without a
  destroy and create. If you still see a replacement, identify the field that
  requires it.
- **Another configuration takes ownership.** Identify the new owner and verify
  the exact live object it will manage. Removing a state entry doesn’t copy
  data, transfer ownership or prove the other configuration can find it.
- **The object really must change.** Check whether the old object goes away
  first or both must coexist. Can both use the same name? When can readers
  switch? How will you keep writes made after the switch if you roll back?

Report the strongest result you have: “I validated both roots. I couldn’t read
remote state, so I don’t know yet whether the rename would replace anything.”
After an approved rollout, check what the consuming application actually uses.

Keep state, plans and sensitive inputs out of Git. Planning doesn’t authorize
an apply, import, state edit, lock removal or deletion.
