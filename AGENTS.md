# AGENTS.md

## Cursor Cloud specific instructions

### Project overview

Ant Design v0.10.4 — a React 0.14.x UI component library. No backend services or databases required. Tech stack: Babel 5, Webpack 1, Less, Jest 0.6, ESLint 1.x, nico-jsx (static doc site).

### Node.js version

This project requires **Node.js 4.x** (per `.travis.yml`). Use `nvm use 4` before running any commands.

### Dependency installation caveats

Two `devDependencies` reference deleted GitHub repos (`ant-design/lesshint`, `ant-design/eslint-plugin-markdown`). To install:

1. Replace the git URLs in `package.json` temporarily with npm registry versions:
   - `"eslint-plugin-markdown": "1.0.0-beta.1"`
   - `"lesshint": "0.7.0"`
2. Run `npm install`
3. Restore the original `package.json` (from git: `git checkout package.json`)
4. After install, downgrade `tough-cookie` inside jest's jsdom to fix Node 4 compatibility:
   ```
   cd node_modules/jest-cli/node_modules/jsdom && npm install tough-cookie@2.3.4
   ```

### Commands (see `package.json` scripts)

| Task | Command | Notes |
|------|---------|-------|
| Lint (JS/JSX) | `eslint components test index.js --ext '.js,.jsx'` | Passes clean |
| Lint (markdown) | `npm run mdlint` | Fails due to npm registry `eslint-plugin-markdown` differing from deleted fork |
| Lint (Less) | `npm run lesshint` | Minor diff from deleted fork |
| Build | `npm run webpack` | Produces `dist/` bundles |
| Test | `npm run jest` | 2 test files, 3 tests |
| Dev server | `npm start` | nico doc site at `http://127.0.0.1:8000` |

### Known issues

- `npm run lint` (the combined lint script) fails because `mdlint` fails. The JS/JSX eslint step passes. This is a pre-existing issue caused by the npm registry version of `eslint-plugin-markdown` differing from the deleted ant-design fork.
- `lesshint` reports 1 warning about attribute quotes in `slick.less` — also a fork difference, not a code issue.
- Jest tests require the `tough-cookie@2.3.4` downgrade described above; without it, tests fail with `SyntaxError: Unexpected token ...` because the newer `tough-cookie` uses ES6 spread syntax unsupported by Node 4.
