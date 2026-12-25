---
name: cross-repo-changes
description: Plans a change across repositories when a producer and its readers ship separately or responsibility for stored data moves.
---

# Decide which version can ship first

The new exporter counts cents. It writes `1250` for a $12.50 sale. The old
reader still expects dollars, so the customer sees a $1,250 sale.

Start with a value like that. Trace it from the code that creates it to the
person who sees the result. Where does its meaning change? Who controls each
release? Check what each reader actually loads, including locked dependencies,
generated clients, queued jobs and cached files. Matching branch names tell
you nothing about which versions run together.

## Work out the order

Write down the old and new fields, units, defaults, errors and access rules.
Include absent values. For the example, give cents a distinct field rather
than asking a reader to guess the unit from the amount.

| Writer | Reader | What to check |
| --- | --- | --- |
| Old | Old | Record the amount the user sees today. |
| Old | New | Can the new reader still read yesterday’s file? |
| New | New | Does the reader show $12.50 exactly once? |
| New | Old | Can this happen during rollback? Keep the new writer off if it would misprice an order. |

If versions can overlap, release the reader that understands both formats
first. Decide which value wins if a file contains both, or reject conflicting
values. Wait for evidence that old readers have retired before switching the
writer. Retire old-format support only when stored records and rollback no
longer need it. If everything ships together, update all callers at once and
remove the old path.

## Protect writes during a transfer

Name one writer at each stage. Compare identifiers and values as well as row
counts. Account for writes that arrive during the copy. Before switching back,
ask what happens to records that exist only in the new store. Restoring an
old snapshot can make the service start and still lose a day’s orders.

Use the actual packaged writer and reader to check every pairing that can
occur, plus a partial or malformed record. Report revisions, rollout order,
stop conditions and which combinations you couldn’t run. Get permission to
publish or deploy in each repository separately.
