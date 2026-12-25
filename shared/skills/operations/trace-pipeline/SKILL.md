---
name: trace-pipeline
description: Finds the first point where a data pipeline loses, duplicates, delays or changes a record.
---

# Follow the missing record

Tuesday’s report says the store sold nothing. Did nobody buy anything, or did
an empty file stand in for a failed download?

Choose one record you expected to see and a nearby one that arrived. Identify
the environment, run, time window and revision that produced the report. Keep
queries narrow and read-only. Compare safe identifiers and counts without
printing private records. If no run started, check the schedule first.

## Find the last place the record was right

1. **At the source.** Did the record exist by the cutoff? An order placed at
   11:58 p.m. may not have arrived until 12:03 a.m. Check which clock the
   report uses. Confirm the reader fetched the last page.
2. **On arrival.** Compare source and landing counts, schema and timestamps.
   Look at the fetch result before you interpret an empty table as zero sales.
3. **At the filter.** Follow parsing, missing fields and eligibility rules.
   Compare the key before and after cleanup. If `0012` and `12` became the
   same key, did the pipeline discard a real order as a duplicate?
4. **At the write.** Check the edges of a batch and the order of the write
   and checkpoint. If the worker saved its place before writing the order,
   a retry can skip it. If it wrote first, the retry can count it twice.
5. **In the total.** Check late arrivals, missing time windows and joins. Count
   distinct order IDs as well as rows. A join can repeat one order for every
   item in the basket.
6. **At delivery.** Open the generated report and compare it with the copy the
   reader received. Check the version and delivery receipt. Today’s file can
   be correct while the link still serves yesterday’s.

When the records part ways, test your explanation on the smallest safe input.
Report the boundary: “I found the order in the raw file. The date filter
excluded it because it arrived after midnight.”

A replay can overwrite newer data or send a second receipt. Get authorization
first. Limit the affected range, isolate outbound effects and check whether
a retry is safe. Verify the corrected report and the days on either side.
