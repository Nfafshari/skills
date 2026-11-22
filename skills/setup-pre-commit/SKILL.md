---
name: setup-pre-commit
description: Set up Husky pre-commit hooks that run lint-staged with Prettier, then lint, typecheck, and tests, in the current repo. Use for /setup-pre-commit, or when the user wants commit-time formatting, linting, type checking, or testing.
disable-model-invocation: true
---

# Setup pre-commit

Set up checks that run on every commit, so lint rules, types, and tests hold without anyone remembering to run them.

## What this sets up

- A Husky pre-commit hook.
- lint-staged, running Prettier on the staged files.
- A Prettier config, if the repo has none.
- The repo's lint, typecheck, and test scripts in the hook.

## Steps

### 1. Detect the package manager

Look for `package-lock.json` (npm), `pnpm-lock.yaml` (pnpm), `yarn.lock` (yarn), or `bun.lockb` (bun). Use the one present. If none is, use npm.

### 2. Install the dependencies

Install as dev dependencies:

```
husky lint-staged prettier
```

### 3. Initialise Husky

```bash
npx husky init
```

This creates `.husky/` and adds `"prepare": "husky"` to `package.json`.

### 4. Write `.husky/pre-commit`

Husky 9 and later need no shebang:

```
npx lint-staged
npm run lint
npm run typecheck
npm run test
```

Replace `npm` with the package manager from step 1. If `package.json` has no `lint`, `typecheck`, or `test` script, leave that line out and tell the user. A missing `lint` script means the module boundary rules from step 6 of a new project aren't running anywhere, so offer to add one.

lint-staged runs first because it only touches staged files. The full lint, typecheck, and tests run after it.

### 5. Write `.lintstagedrc`

```json
{
  "*": "prettier --ignore-unknown --write"
}
```

`--ignore-unknown` skips files Prettier can't parse, such as images.

### 6. Write `.prettierrc`, if missing

Only if the repo has no Prettier config. Use these defaults:

```json
{
  "useTabs": false,
  "tabWidth": 2,
  "printWidth": 80,
  "singleQuote": false,
  "trailingComma": "es5",
  "semi": true,
  "arrowParens": "always"
}
```

### 7. Verify

- [ ] `.husky/pre-commit` exists and is executable.
- [ ] `.lintstagedrc` exists.
- [ ] The `prepare` script in `package.json` is `"husky"`.
- [ ] A Prettier config exists.
- [ ] `npx lint-staged` runs without errors.

### 8. Commit

Show the user the diff, then ask before committing. The message is `Add pre-commit hooks with Husky, lint-staged, and Prettier`. The commit runs the new hook, which tests that it works.

Adapted from mattpocock/skills by Matt Pocock, MIT License.
