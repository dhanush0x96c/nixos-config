---
name: discover-docs
description: Discover configuration options and read upstream documentation for NixOS, Home Manager, Nixvim, and any application, daemon, CLI utility, or service in this repository.
---

# Discovering Configuration Options & Reading Documentation

Use this skill whenever you need to look up configuration options, syntax, defaults, or documentation for **NixOS**, **Home Manager**, **Nixvim**, or **any other application, daemon, CLI utility, window manager component, editor plugin, or service** configured across the repository.

1. **Check `~/.cache/docs` First**: Look under `~/.cache/docs/<repo-name>` for the upstream documentation or source repository:
   - **If it does not exist**: Shallow clone it:

     ```sh
     git clone --depth 1 <repo-url> ~/.cache/docs/<repo-name>
     ```

   - **If it already exists**: Fetch and update it to the latest commit:

     ```sh
     git -C ~/.cache/docs/<repo-name> fetch --depth 1 origin && git -C ~/.cache/docs/<repo-name> reset --hard FETCH_HEAD
     ```

   - Search inside the local clone using `rg` and `fd`.

2. **Web Search Fallback**: If the documentation or options are not available as a cloneable repository, fall back to web search.
3. **Never Run `nix eval`**: Never run local commands like `nix eval` to discover options.
4. **Prioritize Speed without Guessing**: Move quickly, but never guess option names, types, syntax, or default values—always verify against documentation or source definitions.
