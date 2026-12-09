# rex-git

A [Rex](https://www.superlogical.com/rex) plugin that opens [lazygit](https://github.com/jesseduffield/lazygit) in a tab or an overlay for the focused terminal's Git working tree.

Install Git and lazygit on the Rex server before using the plugin.

## Installation

Install [Amber](https://github.com/rawnly/amber), then add the plugin to your Rex configuration (`~/.config/rex/init.lua` by default):

```lua
local amber = dofile(os.getenv("HOME") .. "/.local/share/rex/amber/amber.lua")

amber.setup({
  plugins = {
    { "alexeyco/rex-git", main = "rex_git", opts = { key = "cmd+shift+k" } },
  },
})
```

Use the path printed by the Amber installer if it differs from the example. If Amber is already configured, add the plugin entry to its existing `plugins` list.

Reload the configuration and install the plugin:

```sh
rex config reload
amber install
```

Amber records the installed revision in its lockfile. To update the plugin, run `amber update alexeyco/rex-git`.

To try a local checkout before publishing it, add `path` to the plugin entry and replace the example with the checkout's absolute path:

```lua
{ "alexeyco/rex-git", path = "/absolute/path/to/rex-git", main = "rex_git" }
```

Reload the Rex configuration after changing the checkout. Amber does not install or update plugins configured with a local path.

Press `cmd+shift+k` in a terminal inside a Git working tree to open lazygit in a new tab. Press `q` to exit lazygit and close the tab; Rex then selects the original tab if the tab order has not changed. Set `opts.key` to use a different Rex key binding.

## Overlay

By default lazygit opens in a new tab. Set `opts.overlay` to open it in an overlay instead: a floating pane shown in front of the original tab, centered and covering 80% of the tab's width and height.

```lua
{ "alexeyco/rex-git", main = "rex_git", opts = { key = "cmd+shift+k", overlay = true } },
```

The overlay takes focus. Press `q` to exit lazygit; the overlay closes and focus returns to the original terminal.

## Documentation

See the [behavior specifications](docs/spec/README.md), [design](docs/design.md), [constraints](docs/constraints.md), and [glossary](docs/glossary.md).

## Development

Install Docker, then run `make check` and `make test` to check Lua 5.1 syntax and the action scenarios.

See [CONTRIBUTING.md](CONTRIBUTING.md) and [LICENSE](LICENSE).
