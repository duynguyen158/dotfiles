---
name: privacy
description: Run before every commit and push, and whenever writing anything tracked in this public repo (docs, AGENTS.md, skills, code comments, config, commit messages, retrospective lessons). Always part of adversarial-reviewer.
---

# What could a stranger learn from this change?

Assume anyone can read every tracked file, commit message and branch name
forever. Read examples as carefully as settings. A sample command can tell
someone how to reach a machine even when you’ve removed the password.

## Keep out of the repo

- **How to get in:** IP addresses, private hostnames, alternate or fallback SSH
  aliases, open or closed ports, firewall rules, recovery or break-glass steps.
- **How privilege is obtained:** where passwords or keys live, secret-manager item
  names, IDs or references, what an agent or script can do to gain root.
- **Accounts and providers:** cloud provider, plan or tier, billing and allowances,
  instance size or identifiers, account emails or names, organization names.
- **Personal and work context:** employer, clients, work projects, what was deleted
  or backed up, and where backups are.
- **Secrets:** credentials, tokens, key material, anything from `~/.secrets/`.

Also leave out anything that only makes sense as a record of this session.

## What belongs here

Package and module configuration, and setup steps that work on any machine with
placeholders for host-specific values. A lesson that needs a private detail to be
useful does not go in the repo: tell the user in chat and let them store it.

## With the adversarial review

This is the privacy pass of `adversarial-reviewer`; run the two together. A hit
here is **CRITICAL** and blocks the commit.

1. Read the full diff, including new files, and the commit message against the
   list above.
2. When unsure, leave it out and ask.
3. If something sensitive is already pushed, say so. Deleting it does not remove
   it from history; rewrite history only with the user's approval.

Do not copy a removed detail into the commit message, this skill, or a note
explaining why it was removed.
