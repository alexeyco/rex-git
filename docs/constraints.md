# Constraints

## Platform and scope

- The plugin requires Git and lazygit on the Rex server.
- lazygit handles Git operations and its own configuration; the plugin does not install or configure it.
- lazygit is located through Rex's PATH or common Homebrew locations.

## Interaction

- The action key binding defaults to `cmd+shift+k` and can be overridden with the plugin's `key` option.
- The action requires a focused Rex terminal whose foreground process exposes a working directory inside a Git working tree.
- Exiting lazygit closes its tab. Rex selects the original tab if the tab order has not changed.
