---
name: dagster-automation
description: Diagnoses missing Dagster materializations, unexpected partition keys, queues that keep growing and workers that can’t start.
---

# Where did yesterday’s run go?

There’s no daily report. Before you change a schedule, pick the exact date
that’s missing and a nearby date that worked. Did Dagster request a run? Did
it start? Did it produce the asset for the date you expected?

## No one requested the run

Write the partition key, time zone, start time and first instant outside the
window. Put the schedule tick on the same clock. Which window had actually
closed by then? Check the first partition and a daylight saving transition
when local time matters.

For example, a local day can contain 23 hourly partitions when the clocks
move forward. A check that waits for 24 can wait forever. List the upstream
keys the partition mapping actually selects. Check whether the installed
version supports your offsets for those definitions.

Inspect the loaded definitions, automation settings, evaluation result and
upstream materializations. For a sensor, compare its ticks, cursor and run
keys. If the sensor skipped a tick, a search for failed runs won’t explain why.

## Dagster requested it, but it hasn’t started

Compare arrivals and completions over the same interval. Look at the age of
the oldest queued run. A long queue that’s draining calls for a different
response from a short one that hasn’t moved all morning.

- If the coordinator hasn’t released the run, check the overall concurrency
  setting and limits on its tags. Is one backfill taking every available slot?
- If the coordinator released it, check worker placement, quotas and available
  resources. More simultaneous runs won’t help a cluster that can’t place one.
- If a worker looks busy long after the main process ended, check for a helper
  process that never exited. Check downstream connection limits, too.

## The run finished, but the report didn’t appear

Compare the asset key, partition and storage destination with the ones the
reader uses. A successful run for today doesn’t fill a gap yesterday.

Report the first point where the two dates differ. Get approval before
pausing automation, canceling runs or replaying partitions. After a change,
check that regular work finishes on time while the backlog shrinks.
