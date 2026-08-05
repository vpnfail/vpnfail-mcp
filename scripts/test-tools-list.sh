#!/usr/bin/env bash
set -euo pipefail

endpoint="${MCP_ENDPOINT:-https://mcp.vpn.fail/mcp}"
output="$(mktemp)"
trap 'rm -f "$output"' EXIT

npx --yes @modelcontextprotocol/inspector@latest --cli "$endpoint" --transport http --method tools/list >"$output"

for tool in scrape usage service_status; do
  grep -Eq "[\"'[:space:]]${tool}[\"'[:space:]]" "$output" || {
    echo "Expected tool '$tool' was not returned by tools/list" >&2
    exit 1
  }
done

echo "Required MCP tools are available"
