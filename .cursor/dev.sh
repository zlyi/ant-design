#!/usr/bin/env bash
#
# Launches the antd documentation / component demo dev server (nico + webpack
# middleware) on http://127.0.0.1:8000. Run as a long-lived terminal so its logs
# and live-reload watcher stay visible.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"

NODE_VERSION="4.9.1"
export NVM_DIR="$HOME/.nvm"
export PATH="$NVM_DIR/versions/node/v$NODE_VERSION/bin:$PATH"

exec npm start
