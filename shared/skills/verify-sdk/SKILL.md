---
name: verify-sdk
description: Checks generated client methods, SDK arguments, request shapes and response handling against the version a project actually uses.
---

# Verify the call before sending it

Identify the dependency selected by the lockfile and the version imported by
the consumer. If they differ, establish which one the build or runtime uses.
Check that version's generated source, type definitions or discovery schema.
Use matching official documentation for constraints the types don't express.
Examples from another language or a newer release are leads, not proof.

## Trace one request and its result

- Verify the resource, method, argument names, path encoding, query fields and
  body shape. Check whether omission differs from an explicit null or false.
  Some fields are legal only in one mode.
- Follow the response through its caller. A download method may stream bytes
  while the metadata method returns an object. Check pagination, partial results
  and how the caller recognizes the end or an error.
- Construct a request offline with the real client where possible. Stop before
  sending it. If construction performs I/O, use the supported local transport
  boundary. Inspect the serialized request, not just the arguments to a fake.
- Try a meaningful invalid combination. Note whether the client rejects it or
  only the service can enforce it. A permissive stub accepting arbitrary named
  arguments cannot establish that a real method accepts them.

Run the relevant caller checks. Distinguish type checking, local serialization
and an authorized live response. Never send a mutation to find out whether the
syntax was right.
