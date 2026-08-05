# Promotion report

| Target | Action | Status | Submission URL | Date | Notes |
| ------ | ------ | ------ | -------------- | ---- | ----- |
| Official MCP Registry | Publish `server.json` | Accepted | [Registry API result](https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.vpnfail%2Fvpnfail-mcp) | 2026-08-05 | Registry reports the `0.1.0` remote server as active; [OIDC workflow](https://github.com/vpnfail/vpnfail-mcp/actions/runs/30962624656) passed. |
| punkpeye/awesome-mcp-servers | Directory pull request | Submitted | [PR #11536](https://github.com/punkpeye/awesome-mcp-servers/pull/11536) | 2026-08-05 | Added under Search & Data Extraction after current-rule and duplicate checks; automated-agent disclosure included. |
| TensorBlock/awesome-mcp-servers | Directory submission | Submitted | [Issue #1571](https://github.com/TensorBlock/awesome-mcp-servers/issues/1571) | 2026-08-05 | Used the current Add MCP server intake fields; only MCP Inspector is listed as tested. |
| chatmcp/mcpso | Directory submission | Blocked | — | 2026-08-05 | No current contribution guide, issue form, or documented GitHub submission route was found. Human review is required before any submission. |
| sylviangth/awesome-remote-mcp-servers | Directory pull request | Submitted | [PR #85](https://github.com/sylviangth/awesome-remote-mcp-servers/pull/85) | 2026-08-05 | Added under Search & Data Extraction using the repository’s required hosted-server format and automated-agent disclosure. |
| Cline MCP Marketplace | Marketplace submission | Skipped | — | 2026-08-05 | Requires a real Cline compatibility test before submission. |

## Current verification

- Endpoint: `https://mcp.vpn.fail/mcp`
- `tools/list`: verified on 2026-08-05
- `service_status`: verified on 2026-08-05
- `usage`: verified on 2026-08-05
- `scrape` against `https://example.com`: verified on 2026-08-05
- Official MCP Registry validation: verified on 2026-08-05
- GitHub Actions metadata validation: [passed](https://github.com/vpnfail/vpnfail-mcp/actions/runs/30962613294)
- GitHub Actions remote smoke test: [passed](https://github.com/vpnfail/vpnfail-mcp/actions/runs/30962531046)
- Client verified: official MCP Inspector CLI

## Maintainer actions still required

- Confirm the open items in [PRIVACY.md](PRIVACY.md).
- Review any third-party directory submission before responding to changes requested.
- Pin `vpnfail/vpnfail-mcp` from the GitHub profile UI. GitHub’s current public API does not expose profile-pin writes.
- Run a real Cline test before considering a Cline Marketplace submission.
