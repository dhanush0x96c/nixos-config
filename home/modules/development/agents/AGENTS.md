# Agent Guidelines

## Version Control (VCS)

- **Never** run VCS commands unless the user prompt or an active skill very explicitly asks to.
- When VCS usage is requested, use `jj` over `git` in a Jujutsu repository (run `jj root` to detect); otherwise use `git`.

## Formatting Code

- Formatter tools must always be executed on-demand via `nix run` (e.g., `nix run nixpkgs#nixfmt-rfc-style -- <file>`, `nix run nixpkgs#prettier -- --write <file>`, `nix run nixpkgs#stylua -- <file>`).
