#!/usr/bin/env bash
set -euo pipefail

python3 - <<'PY'
import json
import urllib.request
from pathlib import Path

try:
    import jsonschema
except ImportError as exc:
    raise SystemExit("Install jsonschema first: python3 -m pip install jsonschema") from exc

document = json.loads(Path("server.json").read_text())
with urllib.request.urlopen(document["$schema"], timeout=20) as response:
    schema = json.load(response)
jsonschema.validate(document, schema)
print("server.json validates against the official MCP Registry schema")
PY
