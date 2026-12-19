#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

node --check router.js
bash -n live-check.sh
python3 -m json.tool claude-glm.settings.json >/dev/null
python3 -m json.tool package.json >/dev/null
npm test
