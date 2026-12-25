---
name: trace-pipeline
description: Traces missing, stale, duplicate or incorrect pipeline output to the first stage that diverged.
---

# Follow one record through the pipeline

Identify the expected output, environment, time window, run and producing
revision. Compare a failing example with a nearby success. Use bounded,
read-only inspection and safe identifiers rather than printing raw records.

## Locate the first difference

1. Did the source contain the record at the cutoff? Check event time against
   arrival time, pagination and whether the final page was consumed.
2. Did it land? Compare raw counts, schema and timestamps. An empty input and
   a failed fetch that returned an empty result need different fixes.
3. Was it eligible? Follow parsing, null handling, filters and deduplication.
   Compare the actual key before and after normalization.
4. Was it transformed once? Inspect batch edges, retries, partial writes and
   checkpoint order. A checkpoint ahead of a write can lose data. The reverse
   can duplicate it.
5. Did the aggregation include the right windows? Check late data, missing
   upstream slices and joins that multiply or drop rows.
6. Compare the final artifact with the delivery receipt. A correct file can
   still be stale at the reader. If no stage ran, inspect scheduling first.

Record the last known good boundary and the first unexpected result. Test the
explanation on the smallest safe example. A replay can overwrite newer data
or repeat an external delivery. Before an authorized repair, bound the affected
range, check repeatability and isolate outbound effects. Verify the repaired
output and that neighboring data stayed intact.
