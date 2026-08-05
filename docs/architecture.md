# Architecture

VPN.FAIL MCP is a hosted remote service. MCP clients connect to the public Streamable HTTP endpoint, invoke a tool, and receive a structured result.

```text
MCP client → public MCP endpoint → rotating proxy pool → requested public website
```

The service exposes the public tool contract documented in [tools.md](tools.md). It does not publish backend source code, proxy-source details, infrastructure credentials, or private operations endpoints.

The public endpoint is delivered through a managed edge. The `scrape` tool selects an available route at request time; route availability and geographic attributes are not guarantees.
