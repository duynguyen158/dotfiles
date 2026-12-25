---
name: session-retrospective
description: Use when the user thanks you, says they are done/wrapping up, says to continue next session, or otherwise signals the conversation is ending. Review the current session and update AGENTS.md/skills with durable lessons when appropriate.
condition: User says thanks, wrap up, done, continue next session, ship it, good enough, or otherwise signals the session is ending.
---

# What should the next person do differently?

When the user says “thanks,” “that’s all,” “ship it” or “let’s continue
next session,” review the conversation before you sign off. Look for a
decision someone working in this repo will face again.

“I fixed the rebuild” won’t help them. “On Air, use the direct rebuild
command to keep the locked inputs” tells them when to act and why.
If the Mac skill already says that, don’t add it again.

## Goals

1. Preserve useful dotfiles/process learning from the session.
2. Keep future agents from rediscovering the same pitfalls.
3. Keep `AGENTS.md` concise and high-signal.
4. Keep the skill set small, well-organized, and non-overlapping.

## What to capture

Only persist lessons that are likely to recur and are actionable, such as:

- machine-specific Nix/Home Manager conventions for `air/`, `caro/`, `lab/`, or `spectre/`
- rebuild/stow/deployment gotchas and validation commands
- config interactions that caused surprising behavior across tmux, Ghostty, OMP, Zed, Neovim, or shell startup
- user-stated preferences for how dotfiles changes should be made or verified
- cross-file update requirements that are easy to miss, especially duplicated `air`/`caro` modules
- known-bad approaches that were tried and should not be repeated

Do **not** persist:

- one-off task details with no future value
- secrets, credentials, tokens, host-private values, or contents of `~/.secrets/`
- anything the `privacy` skill keeps out of the repo
- generic coding advice
- noisy chronological summaries
- instructions already clearly covered elsewhere
- failed experiments unless the failure changes future implementation choices

## Organization rules

Be aggressive about consolidation. Do not let the repo grow a large collection of tiny, overlapping skills.

1. Prefer updating an existing skill over creating a new one.
2. Create a new skill only when there is a distinct recurring workflow with enough substance to justify it.
3. If two skills overlap, refactor them so each has a clear responsibility.
4. Remove or merge redundant bullets when adding new ones.
5. Keep `AGENTS.md` as an index plus critical repo-wide rules, not a dumping ground.
6. Put detailed checklists in skills, not in `AGENTS.md`.
7. If a lesson affects multiple skills, add it to the most specific skill and cross-reference only if necessary.

## Update process

1. Review the current session for durable lessons.
2. Inspect `AGENTS.md` and existing `.agents/skills/*/SKILL.md` files before editing.
3. Decide one of:
   - no docs/skill update needed
   - update an existing skill
   - update `AGENTS.md` only for critical repo-wide guidance or skill routing
   - consolidate/refactor skills
   - create a new skill, only if justified
4. Make small, targeted edits.
5. Run `adversarial-reviewer`, including its privacy pass, on what you wrote.
6. Summarize what changed and why.
7. If no update was warranted, say so briefly.

## Where lessons go

`AGENTS.md` lists the skills and when each applies. Put a lesson in the skill that
owns the area (`lab`, `macos`, `omp-upgrade`, `ide-theme-change`, `privacy`)
rather than in `AGENTS.md` or a new skill.
