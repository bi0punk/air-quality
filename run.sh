#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

HOST="${AIR_QUALITY_HOST:-0.0.0.0}"
PORT="${AIR_QUALITY_PORT:-8000}"

python3 -m uvicorn app.main:app --host "$HOST" --port "$PORT" --reload
