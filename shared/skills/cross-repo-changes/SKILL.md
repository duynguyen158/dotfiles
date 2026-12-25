---
name: cross-repo-changes
description: Coordinates changes when a producer and its consumers ship independently or ownership moves between repositories.
---

# Change a contract without stranding a consumer

Trace a concrete request, event or artifact from its producer to the final
reader. For every boundary identify the owner, source of truth, published
version and what the consumer actually loads. Include generated clients,
background jobs and caches. A matching branch name does not imply matching
contents or deployment.

## Choose the transition

- Write down the old and new shapes, including absent fields, defaults, units,
  error behavior and who can see the result. Identify incompatible pairs.
- If releases can overlap, make the receiving side accept the new shape before
  turning on the sender. Keep the old path only as long as a real consumer
  needs it. Specify the evidence for removal. For an atomic change, update
  all callers and remove the obsolete path together.
- For a transfer of state, name one writer at each stage. Verify record identity,
  counts and writes made during the transition. A rollback that restores a stale
  snapshot can lose data even if it restarts the old service successfully.

## Prove both sides

Exercise the real producer output through the reader. Check the old and new
pairings that can run during rollout and rollback. Include a malformed or
partial response. Verify the packaged artifact and locked dependency, not
only the producer's checkout.

Report each revision, dependency order, evidence and stop condition. Keep
publication and deployment approvals separate for each repository. Mark a
consumer you could not exercise as unverified, not compatible by assumption.
