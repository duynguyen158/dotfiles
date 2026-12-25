---
name: verify-sdk
description: Checks SDK calls and generated clients against the version the application uses. Use for method, payload, dependency or response changes.
---

# Find out what the client will actually send

Say a test double accepts `download=True` and returns a photo. The real client
sends `download` as a query parameter the service ignores. Your app saves a
description of the photo as `portrait.jpg`. The test still passes.

To catch a mistake like this, follow one request all the way to the reader.

## Find the right version

Compare the dependency in the lockfile with the one the application imports.
If they differ, identify the build or environment you’re changing. Inspect its
generated client, types or discovery schema. Consult the official documentation
for that version when the signature doesn’t tell you which combinations work.
An example in another language can suggest where to look, not what to type.

## Build the request without sending it

Use the real client’s request builder. If construction starts I/O, use the
client’s supported local transport for tests. Keep live credentials and real
writes out of this check.

1. Compare the resource, method, path encoding and query fields with the
   contract. A dedicated download method may select a different response type
   from a flag on the metadata method.
2. Inspect the serialized body. Try leaving a field out, then setting it to
   `null` or `false` where appropriate. In an update, those can mean “leave
   alone,” “clear” and “turn off.” Check which meanings this service uses.
3. Try an invalid combination. Does the client reject it, or would the service
   have to decide? A fake that takes arbitrary arguments can hide a misspelling.

## Open what came back

Follow the response through the caller. Does it expect bytes, a stream or an
object? For a list, try a partial page with a next-page token. Check what
signals the end and what a midstream error leaves behind.

Run the caller checks. Report each kind of evidence separately. For example:
“I verified the client builds the download request and the viewer opens the
sample bytes. I didn’t contact the service, so I can’t confirm live access.”
Never send a mutation just to see whether the syntax works.
