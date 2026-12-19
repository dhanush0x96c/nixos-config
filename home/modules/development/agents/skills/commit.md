---
name: commit
description: Create formatted conventional commits.
---

# Commit Workflow

Complete the commit in **2 tool calls**: one to gather all VCS state, and one to format and commit.

## Call 1: Inspect VCS state

Run a single command to detect the VCS and gather status, recent history (last 10), and full diff in structured sections:

```sh
if jj root >/dev/null 2>&1; then
  echo "=== VCS: jj ==="
  echo "=== STATUS ==="
  jj status
  echo "=== LOG ==="
  jj log -n 10
  echo "=== DIFF ==="
  jj diff
else
  echo "=== VCS: git ==="
  echo "=== STATUS ==="
  git status
  echo "=== LOG ==="
  git log -n 10
  echo "=== DIFF ==="
  git diff
  echo "=== DIFF STAGED ==="
  git diff --staged
fi
```

From the output:

- Abort the commit if there are unrelated changes.
- Identify all modified files that need formatting.
- Draft the commit message using **Conventional Commits**: `<type>(<optional scope>): <description>`.
  - Types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`.
  - Keep subject concise (<= 72 chars), imperative mood, lowercase, no trailing period.
  - Add a body only when necessary to explain non-obvious reasoning or motivation.

## Call 2: Format and commit

Chain formatting and committing in a single command with `&&` so the commit only runs if formatting succeeds:

- **Format changed files**: Formatter tools must **always** be executed on-demand via `nix run` (never invoke formatter binaries directly or globally). Format all modified files before committing (e.g. `nix run nixpkgs#nixfmt-rfc-style -- <files>`, `nix run nixpkgs#ruff -- format <files>`, `nix run nixpkgs#gofmt -- -w <files>`, `nix run nixpkgs#prettier -- --write <files>`).
- **Commit**:
  - `jj`: `<formatter cmd(s)> && jj commit -m "<message>"`
  - `git`: `<formatter cmd(s)> && git commit -m "<message>"` (stage formatted files first if needed)
