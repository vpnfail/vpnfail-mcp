# Client setup

VPN.FAIL MCP is a remote Streamable HTTP server at `https://mcp.vpn.fail/mcp`.

## Verified client

The official MCP Inspector CLI has been used to connect to the endpoint, list tools, call `service_status` and `usage`, and scrape `https://example.com`.

## Other clients

Client formats change independently. The files in [examples](../examples/) are intentionally labeled as unverified templates. Do not treat their presence as a compatibility guarantee.

For any client:

1. Confirm that it supports remote Streamable HTTP MCP servers.
2. Add `https://mcp.vpn.fail/mcp` using that client’s current official configuration format.
3. Confirm the tool list includes `scrape`, `usage`, and `service_status`.
4. Call `service_status`, then `usage`.
5. Test `scrape` against `https://example.com`.

Open an issue with the client name, version, exact sanitized configuration, and results if you confirm compatibility.
