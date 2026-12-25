---
name: mcp-transport
description: Checks Model Context Protocol services after a change to the transport, proxy, tool schema or client registration.
---

# Can the client use the tool?

> The health check passed. I opened a fresh client and found the tool, but
> the first call waited until I closed the event stream.

That last detail tells you where to look. A server that can handle only one
request at a time may spend it holding the stream open.

Trace one tool from its definition through the installed package, route and
client registration. Note the SDK versions and the protocol the client and
server agreed to use. Use isolated fixtures and keep credentials out of traces.

## Follow a fresh connection

1. Start the actual client. Complete initialization and list the tools. If a
   tool is missing, check the selected profile, registration and access rules
   before changing the server.
2. Compare the advertised input schema with the arguments the client sends.
   Call a permitted read-only example. Check what the client displays as well
   as what the server returns.
3. Try an invalid argument and an unavailable tool in a controlled test.
   Confirm the server refuses both before anything changes. Hiding a tool in
   a list doesn’t prevent a direct call. Keep each identity within its intended
   request or session.

## Follow the transport you use

**Standard input and output.** Launch the packaged command from the client’s
working directory. If it starts in a terminal but fails in the client, compare
how each finds the executable. Send diagnostics to standard error so a startup
message can’t become the first protocol message. Close the input and check
that the child exits.

**Streamable HTTP.** Follow the route after the proxy rewrites the path.
Check the listener, permitted hosts and origins separately. Don’t widen access
to solve a path error. With a stream open, send a second request. Distinguish
the number of sessions allowed from the number of simultaneous requests.
Check buffering, timeouts and reconnection before changing capacity.

**A proxy that edits events.** Split a single event across reads. Send two in
one read. Try both common line endings and check the last complete event before
disconnect. Preserve request IDs and handle unsupported encodings explicitly.

Name the last step that worked. Changing a registration doesn’t authorize a
deployment.
