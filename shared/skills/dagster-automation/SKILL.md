---
name: dagster-automation
description: Diagnoses missing Dagster materializations, partition mapping errors, run backlogs and scheduling pressure.
---

# Find where a partition stopped

Choose one expected partition and a neighboring success. Distinguish a run
that was never requested from one that is queued, waiting for a worker or
running without producing the expected materialization.

## No request

- Write out the key, time zone, inclusive start, exclusive end and schedule
  tick. Compare the tick to the window that was complete at that instant.
  Test the first partition and a clock change if local time matters.
- Inspect the actual upstream keys produced by the partition mapping. A daily
  window need not contain 24 hourly keys. Check whether the installed version
  supports the offsets in use for those definitions.
- Inspect the automation evaluation, missing upstream materializations, sensor
  cursor, tick history and run keys. A skipped evaluation is not a failed run.
  Verify that the intended definitions are loaded and automation is enabled.

## Requests outpace completions

Compare creation and completion rates over the same interval. Check the age
of the oldest queued run, coordinator limits and tag limits. Then inspect
worker placement, resource quotas and blocked downstream connections. A
finished main process can leave a worker occupied by a running sidecar.

Raising concurrency won't create worker capacity. Identify the bottleneck
before proposing a cap or a slower submission rate. Check ordinary work as
well as backfill progress after an approved change. Pausing automation,
cancelling runs and replaying partitions require separate authorization.
