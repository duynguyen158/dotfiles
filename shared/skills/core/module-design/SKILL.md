---
name: module-design
description: Helps choose a simpler interface when callers repeat a rule, a change spans many layers or a refactor makes code harder to test.
---

# Find the rule every caller has to learn

To list a customer’s orders, three screens fetch one page at a time. Each
screen remembers the last cursor, asks for another page and decides when to
stop. Two stop if the server repeats a cursor. The third keeps asking forever.

Fixing the third screen solves today’s problem. To decide where the loop
belongs, ask who should have to remember that a cursor can repeat.

## Compare two real callers

Pick a change that was hard to make. Trace one ordinary use and one failure.
Write down what the caller needs to know besides the function signature:
which call comes first, who owns the result, which errors allow a retry, how
much work a call does and who cleans up.

Try removing a layer on paper. If all that moves is a call with the same
arguments, the wrapper may have little to offer. If the same tricky decision
lands in several places, you’ve found a job for that layer.

## Sketch the next call site

In the orders example, let one iterator fetch pages, enforce a limit and
report a repeated cursor. Let each screen choose which orders to display.
Make it clear that asking for another item can make a network request and
that an interrupted list may be incomplete.

Now try a fourth caller that needs only the first page. If your new interface
forces it to download a year of orders, you hid a cost the caller needs to
control. Revise the interface before moving the code.

Separate a real external dependency when that lets you exercise the failure
through the public interface. Don’t invent another implementation just to
justify an abstraction.

Show a caller before and after. Check ordinary results, early exit and an
interrupted operation. Judge the change by how many places need to understand
the next rule, not by the number of files you removed.
