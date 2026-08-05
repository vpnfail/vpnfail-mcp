#!/usr/bin/env bash
set -euo pipefail

endpoint="${MCP_ENDPOINT:-https://mcp.vpn.fail/mcp}"
output="$(mktemp)"
trap 'rm -f "$output"' EXIT

"$(dirname "$0")/test-tools-list.sh"

for tool in service_status usage; do
  npx --yes @modelcontextprotocol/inspector@latest --cli "$endpoint" --transport http --method tools/call --tool-name "$tool" >"$output"
  test -s "$output"
done

npx --yes @modelcontextprotocol/inspector@latest --cli "$endpoint" --transport http --method tools/call --tool-name scrape --tool-arg url=https://example.com --tool-arg output=text >"$output"
grep -Eqi '"ok"[[:space:]]*:[[:space:]]*true|Example Domain' "$output" || {
  echo "Harmless scrape test did not return a successful result" >&2
  exit 1
}
if grep -Eqi '(authorization|api[_-]?key|password|secret)[[:space:]]*[:=]' "$output"; then
  echo "Unexpected potential secret in tool output" >&2
  exit 1
fi

echo "Remote MCP smoke test passed"
