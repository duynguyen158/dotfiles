---
name: mcp-transport
description: Checks Model Context Protocol services when changing a transport, proxy, tool schema or client registration.
---

# Check the service the client reaches

Trace one tool from the server definition through the installed package,
transport, route and client configuration. Verify the negotiated protocol and
SDK versions. A health endpoint alone says nothing about tool availability.

## Check the transport

- For stdio, launch the packaged command from the client's working directory.
  Keep diagnostics off stdout and check shutdown when the client disconnects.
- For Streamable HTTP, check the effective route after prefix rewrites. Confirm
  the listener, allowed hosts and origins independently. Don't widen network
  access to fix a routing error.
- If a stream remains open, check that a second request can complete alongside
  it. Distinguish request capacity from the number of sessions allowed. Check
  buffering, timeouts and reconnection before changing concurrency.
- If a proxy transforms events, test split frames, both line endings and the
  final event. Preserve request IDs and handle unsupported encodings explicitly.

## Verify the contract

Start a fresh client. Complete initialization, list tools and invoke an
authorized read-only example. Compare the advertised schema to the client's
actual arguments and the result it renders. Check errors as well as success.

Keep identity scoped to the intended request or session. Apply access rules
at invocation as well as discovery. Test that an unavailable tool or invalid
argument is rejected before any side effect. Use isolated fixtures and keep
credentials out of traces. Changing a registration doesn't authorize deployment.
