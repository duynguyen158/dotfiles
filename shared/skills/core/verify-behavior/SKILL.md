---
name: verify-behavior
description: Chooses checks for changes where a successful build, request or test double could hide a broken result.
---

# Check what the person at the other end gets

> I downloaded the report. The first 100 rows were right. The last 17 were
> missing, even though the download said “Complete.”

A status code couldn’t tell you that. Start with what the reader expects to
see or do. Pick a small input that makes a wrong result obvious. Then follow
it through the shortest real path that includes the change.

## Decide what would count as a pass

For each requested path, record who acts, where they start, what they do and
what should happen. Include one adjacent behavior that must stay the same.
Use existing evidence where it still applies. Track each case as passed,
failed, blocked or not run.

| Try this | Look for this |
| --- | --- |
| Export rows with a comma, a line break and a distinctive final row. | Open the file in another reader. Compare fields, order and the last row. |
| Request two moments from a video with a visible scene change. | Decode both frames. Check what’s in them, not just their size. |
| Go just below, exactly to and just over a limit. | Check the unit, whether the boundary counts and what remains after rejection. |
| Interrupt a write after it takes effect but before the reply. | Retry and count how many records or deliveries actually resulted. |
| Edit again while a save is pending. Let the older reply arrive last. | Reopen the document. The newer text should still be there. |
| Try the same action with two approved test roles. | Check what each person can see and what changed on disk. |

Use approved fixtures. Keep private data and live writes out of local tests.
Clean up what you created. Never edit the result to make a test look successful.

## Follow the result across boundaries

If a function returns a different value, check the caller that displays,
stores or forwards it. If you changed a setting, check the value the running
program reads after profile selection and overrides.

For a service, identify the environment and serving revision first. Confirm
the client can discover the feature, use it and open the result. For a job
that runs later, connect the submission to the worker and the worker to the
specific file. A queue receipt proves only that the queue accepted the job.

## When a check fails

Find the last place the input was still correct. In the report example,
compare the number of records the reader requested, the writer received and
the file contains. If the writer got 100, start with the page boundary. If
it got 117, inspect the write and the download.

After the edits settle, rerun the failing case, the nearest unaffected case
and checks for callers. Reuse earlier results only if the inputs and relevant
code haven’t changed. Keep a regression test if it can catch a real failure
without copying the implementation.

Say exactly how far you got. “I verified all 117 rows in the local export.
I couldn’t reach the hosted report” tells the reader which risk remains.
