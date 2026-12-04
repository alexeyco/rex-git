# lazygit tab

## Purpose

Open lazygit in a new Rex tab for the focused terminal's Git working tree.

## Requirements

### Scenario: Use the default key binding

- WHEN no key option is configured
- THEN the action is bound to `cmd+shift+k`

### Scenario: Override the key binding

- WHEN the plugin is configured with a `key` option
- THEN the action is bound to that key

### Scenario: Open lazygit

- WHEN the user invokes the action from a terminal inside a Git working tree
- THEN lazygit starts in that terminal's working directory in a new tab
- AND the new tab becomes selected

### Scenario: Quit lazygit

- WHEN the user exits lazygit with its default `q` binding
- THEN the lazygit tab closes
- AND Rex selects the original tab if the tab order has not changed

### Scenario: lazygit is unavailable

- WHEN lazygit cannot be found
- THEN the action reports an error without opening a tab

### Scenario: No Git working tree

- WHEN the focused terminal is not inside a Git working tree
- THEN the action reports an error without opening a tab
