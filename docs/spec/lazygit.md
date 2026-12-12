# lazygit tab and overlay

## Purpose

Open lazygit for the focused terminal's Git working tree, in a new Rex tab by
default or in an overlay.

## Global Constraints

Terms are in the [glossary](../glossary.md).

- The plugin requires Git and lazygit on the Rex server.
- lazygit handles Git operations and its own configuration; the plugin does not
  install or configure it.
- lazygit is located through Rex's PATH or common Homebrew locations.

- The action key binding defaults to `cmd+shift+k` and can be overridden with
  the plugin's `key` option.
- lazygit opens in a new tab by default. The plugin's `overlay` option opens it
  in a floating pane over the original tab instead.
- The action requires a focused Rex terminal whose foreground process exposes a
  working directory inside a Git working tree.
- Exiting lazygit closes its tab. Rex selects the original tab if the tab order
  has not changed.
- Exiting lazygit closes its overlay, and focus returns to the original
  terminal.

- The plugin is Amber-managed: its `setup` function registers the action.
- The new tab is placed immediately before the original tab.

## Requirements

### Bind the action to one key

The plugin SHALL bind the action to `cmd+shift+k`, or to its `key` option when
one is configured.

#### No key option is configured

- **WHEN** no key option is configured
- **THEN** the action is bound to `cmd+shift+k`

#### A key option is configured

- **WHEN** the plugin is configured with a `key` option
- **THEN** the action is bound to that key

### Open lazygit in a new tab

The plugin SHALL start lazygit in the focused terminal's Git working tree in a
new tab and make that tab selected.

#### Invoke the action inside a Git working tree

- **WHEN** the user invokes the action from a terminal inside a Git working tree
- **THEN** lazygit starts in that terminal's working directory in a new tab
- **AND** the new tab becomes selected

#### Close lazygit

- **WHEN** the user exits lazygit with its default `q` binding
- **THEN** the lazygit tab closes
- **AND** Rex selects the original tab if the tab order has not changed

#### No focused terminal

- **WHEN** the action runs with no focused Rex terminal, or the terminal's
  foreground process exposes no working directory
- **THEN** the action reports an error without opening a tab or an overlay

#### No Git working tree

- **WHEN** the focused terminal is not inside a Git working tree
- **THEN** the action reports an error without opening a tab or an overlay

#### lazygit is unavailable

- **WHEN** lazygit cannot be found
- **THEN** the action reports an error without opening a tab or an overlay

### Open lazygit in an overlay

With the `overlay` option, the plugin SHALL open lazygit in a floating pane over
the original tab instead of a tab.

#### Invoke the action with the overlay option

- **WHEN** the plugin is configured with the `overlay` option
- **AND** the user invokes the action from a terminal inside a Git working tree
- **THEN** lazygit starts in that terminal's working directory in a floating
  pane over the original tab
- **AND** the pane covers 80% of the tab and is centered
- **AND** the pane takes focus

#### Close lazygit in an overlay

- **WHEN** the user exits lazygit opened in an overlay
- **THEN** the overlay closes
- **AND** focus returns to the original terminal
