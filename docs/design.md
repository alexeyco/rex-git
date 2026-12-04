# Design

`rex-git` is an Amber-managed Lua plugin loaded by Rex. Its `setup` function registers one action and binds it to `cmd+shift+k` by default. Amber's `key` option overrides the binding.

## Action flow

The action reads the focused terminal's foreground working directory, checks that it is inside a Git working tree, and finds lazygit. It creates a terminal tab running lazygit in that directory and asks the client to select it.

The new tab is placed immediately before the original tab. Rex selects the following tab when an active tab closes, so exiting lazygit returns focus to the original tab while the tab order remains unchanged. The terminal closes on program completion.

## Module loading

The `rex_git` Lua module returns a table with a `setup` function for Amber.
