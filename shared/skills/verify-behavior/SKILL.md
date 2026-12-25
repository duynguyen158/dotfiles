---
name: verify-behavior
description: Chooses acceptance checks for a behavior change, especially when builds, service health or test doubles can give false confidence.
---

# Test the promise at the point of use

Turn each requested outcome into a starting state, action and observable
result. Add an adjacent behavior that must not change. Identify which existing
checks already exercise them and where a false positive could slip through.

## Pick evidence that distinguishes success from failure

- Use the narrowest real entry point that crosses the changed boundary. For a
  changed return value, check the caller that displays, stores or forwards it.
  For a configuration change, inspect the effective configuration the program
  reads, including overrides and the selected profile.
- Choose a small input with a known answer. Two identical frames can't prove
  time selection. A file name can't prove a download contains readable data.
  Open the artifact, check its contents and compare it to the requested input.
- Exercise the named limits and failure paths. Where state changes, check the
  state after rejection, retry or interruption, not just the response code.
- For a running service, identify the serving revision and environment first.
  Test discovery, a permitted operation and the final result separately. A
  healthy process may serve an old build or an empty catalog.

Keep external writes and real user data out of local checks. Use only approved
fixtures and clean up resources you created. Add a lasting regression test
when it would catch a plausible user-visible failure, not a copy of the code.

Run applicable checks on the integrated candidate. Report what actually ran,
what failed and what remains unknown. Never turn a simulation into a claim
about a live system.

## Build a finite acceptance matrix

Track one row per requested path. Record the actor, input, entry point,
expected result, evidence and status. Use passed, failed, blocked or not run.
Don't mark an entire feature passed because one route worked.

| Path | Distinguishing input | Evidence |
| --- | --- | --- |
| Export | Rows with a comma, a newline and a final sentinel | Parse with a second reader and compare fields, order and final row |
| Media | Two visually different moments | Decode the requested times and compare content, not file size |
| Limit | Just below, exactly at and just above the bound | Check the documented unit, result and absence of partial writes on rejection |
| Retry | Interrupt after persistence but before acknowledgement | Repeat the action and count durable effects |
| UI save | Edit again while the first save is pending | Deliver the older result last, reopen and check the newer value |
| Permissions | Same operation under two approved test roles | Check visible fields and persisted state, not only the status code |

For an asynchronous job, follow submission through execution to the object
the reader opens. Record the job and artifact relationship privately. A queued
job, a completed worker and a usable result are three different observations.

When a case fails, find the last correct boundary. Compare the same fixture at
the next boundary before changing code. After the fix, rerun the failing case
and the nearest unaffected case. Reuse earlier evidence only where neither
the relevant code nor its inputs changed.
