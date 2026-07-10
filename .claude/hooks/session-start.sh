#!/bin/bash
# SessionStart hook for Claude Code on the web.
# Installs Python dependencies so the FastAPI app, and any linters/tests,
# are ready to run inside the remote session.
set -euo pipefail

# Only run inside the Claude Code remote (web) environment.
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

echo "[session-start] Installing Python dependencies from requirements.txt ..."
python3 -m pip install --upgrade pip >/dev/null 2>&1 || true
python3 -m pip install -r requirements.txt

echo "[session-start] Dependency installation complete."
