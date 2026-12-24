---
description: Run the adversarial and privacy reviews before committing or pushing
condition: "\\bgit\\b[^\\n;&|]*?\\s(commit|push)\\b|\\bcommit\\.draft\\("
scope: "tool:bash, tool:eval"
interruptMode: tool-only
repeatMode: after-gap
---

This repo is public. Before committing or pushing, read `skill://adversarial-reviewer`
and `skill://privacy` and run both on the full diff, new files and commit message.
If you already did that for exactly these changes, carry on.
