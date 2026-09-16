#!/usr/bin/env bash
#
# Cloud Agent install script for antd 0.10.4 (2015-era React 0.14 codebase).
#
# This project is pinned to Node.js 4 (see .travis.yml). Modern Node/npm cannot
# run its babel 5 / webpack 1 toolchain, so we install Node 4 via nvm and use its
# bundled npm 2 for a compatible dependency resolution.
#
# The script is idempotent: it can be re-run safely against a warm or partially
# prepared workspace.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"

NODE_VERSION="4.9.1"
export NVM_DIR="$HOME/.nvm"

# 1. Install nvm (only if missing) and Node 4.
if [ ! -s "$NVM_DIR/nvm.sh" ]; then
  echo "==> Installing nvm"
  curl -fsSL -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
fi
# shellcheck disable=SC1091
. "$NVM_DIR/nvm.sh"
nvm install "$NODE_VERSION"

# Put Node 4 ahead of any other node on PATH (the base image ships a newer node).
export PATH="$NVM_DIR/versions/node/v$NODE_VERSION/bin:$PATH"
echo "==> Using node $(node -v) / npm $(npm -v)"

# 2. Install dependencies.
#
# Two devDependencies point at git repos that were deleted upstream (GitHub 404):
#   - eslint-plugin-markdown -> github.com/ant-design/eslint-plugin-markdown (gone)
#   - lesshint               -> github.com/ant-design/lesshint (gone)
# They are used only by the lint scripts (`npm run lint` / `mdlint` / `lesshint`),
# not by the dev server, webpack build, or jest tests. We strip them so `npm install`
# can complete, then restore the committed package.json (npm 2 install does not
# rewrite package.json without --save, so node_modules is unaffected by the restore).
cp package.json .cursor/.package.json.bak
node .cursor/strip-dead-deps.js
trap 'mv -f .cursor/.package.json.bak package.json 2>/dev/null || true' EXIT

echo "==> Running npm install"
npm install

mv -f .cursor/.package.json.bak package.json
trap - EXIT

# 3. jsdom (pulled in by the ancient jest-cli@0.6.1) resolves tough-cookie@2.5.x,
# whose `psl` dependency uses spread syntax that Node 4 cannot parse. Pin the nested
# tough-cookie to 2.3.4, which bundles its own public-suffix list (no `psl`).
JSDOM_DIR="node_modules/jest-cli/node_modules/jsdom"
if [ -d "$JSDOM_DIR" ]; then
  TC_VERSION="$(node -e "try{console.log(require('./$JSDOM_DIR/node_modules/tough-cookie/package.json').version)}catch(e){console.log('none')}")"
  if [ "$TC_VERSION" != "2.3.4" ]; then
    echo "==> Pinning tough-cookie@2.3.4 for Node 4 compatibility (was $TC_VERSION)"
    ( cd "$JSDOM_DIR" && npm install tough-cookie@2.3.4 )
  fi
fi

echo "==> install.sh complete"
