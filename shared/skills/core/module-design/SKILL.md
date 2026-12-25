---
name: module-design
description: Evaluates a refactor when callers repeat policy, a change touches many layers or an interface is hard to use correctly.
---

# Put a decision where it can be made once

Start with a real change that was difficult. Trace one caller from input to
result and a second that handles the same rule differently. Find the knowledge
that travels between them, not just lines that look alike.

1. Describe what callers must know today. Include call order, ownership,
   defaults, timing, errors and cleanup as well as the function signature.
2. Ask what happens if the wrapper disappears. If nothing but forwarding moves
   to its caller, remove the layer. If several callers inherit the same tricky
   rule, keep the boundary and move that rule behind it.
3. Sketch the smallest interface a caller can use correctly. Compare a normal
   call and a failure before and after. Don't hide important costs, irreversible
   side effects or decisions the caller must make.
4. Separate policy from a real external dependency where doing so makes failure
   handling or testing clearer. Don't add interchangeable implementations for
   a hypothetical second use.

For example, if every caller requests another page, checks for a repeated
cursor and stops at a cap, put traversal in one iterator. Keep each caller's
choice of which records to retain outside it.

Test through the public behavior, including an interrupted operation. Measure
success by how many places must understand the next rule change, not by how
many files, classes or lines disappeared.
