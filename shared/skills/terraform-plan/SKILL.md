---
name: terraform-plan
description: Reviews Terraform or OpenTofu changes, state moves, unexpected replacements and drift.
---

# Read the plan in the right context

Identify the root module, wrapper, workspace, backend, variable sources and
locked versions. A shared module can affect several roots. Don't infer the
target from the current directory or select a live environment by default.

1. Trace inputs through locals, module calls and rendered templates. Check
   formatting in the changed directories and validate each affected root.
   For a fresh validation-only directory, use the project's equivalent of
   `init -backend=false` when appropriate. Don't upgrade dependencies or
   migrate a backend to make validation pass.
2. For an authorized plan, inspect the complete comparison. Targeted plans
   can hide dependencies. Separate drift from the intended change. Follow
   unknown values into downstream replacements and review both orders of
   create and destroy. Keep plans, state and sensitive inputs out of Git.
3. For a rename, distinguish the configuration address from the live object.
   Prefer a declarative `moved` block where supported. Verify that the plan
   preserves the object instead of recreating it. Removing state ownership
   doesn't move data or establish a new owner.
4. For an actual replacement, identify which consumers depend on the old
   identity, when a replacement becomes usable and how to preserve new writes
   during rollback. Check the effective configuration after an approved rollout.

Report validation, plan and applied state separately. If you can't read state,
say what is unknown. A plan is not approval to apply, import, edit state,
remove a lock or destroy anything.
