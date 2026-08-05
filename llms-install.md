# VPN.FAIL MCP installation notes

Use the remote Streamable HTTP endpoint:

```text
https://mcp.vpn.fail/mcp
```

If a client accepts a generic HTTP remote configuration, start with:

```json
{
  "mcpServers": {
    "vpnfail": {
      "type": "http",
      "url": "https://mcp.vpn.fail/mcp"
    }
  }
}
```

Client configuration keys vary. If a client distinguishes HTTP transports, select Streamable HTTP and use the endpoint above. Confirm `service_status` and `usage` before relying on `scrape`.

See [docs/client-setup.md](docs/client-setup.md) for verification status and [docs/tools.md](docs/tools.md) for the live tool contract.
