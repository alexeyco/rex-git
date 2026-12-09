# Design

`rex-git` is an Amber-managed Lua plugin loaded by Rex. Its `setup` function registers one action and binds it to `cmd+shift+k` by default. Amber's `key` option overrides the binding, and its `overlay` option opens lazygit in an overlay instead of a tab.

## Action flow

The action reads the focused terminal's foreground working directory, checks that it is inside a Git working tree, and finds lazygit. It creates a terminal running lazygit in that directory, in a new tab or, with the `overlay` option, in an overlay over the original tab.

The new tab is placed immediately before the original tab, and the action asks the client to select it. Rex selects the following tab when an active tab closes, so exiting lazygit returns focus to the original tab while the tab order remains unchanged.

The overlay is a floating layer of the original tab, created with `session.new_layer`. It is centered, covers 80% of the tab, and takes focus, so the action asks the client for nothing: the tab is already the one shown.

The terminal closes when lazygit exits. An overlay closes with its last terminal, and Rex then focuses the terminal that had focus before.

## Module loading

The `rex_git` Lua module returns a table with a `setup` function for Amber.
