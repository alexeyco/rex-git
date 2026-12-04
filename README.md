# rex-git

A Rex plugin for working with Git. The project currently contains a Lua module scaffold; Git operations are not implemented yet.

## Installation

Install [Amber](https://github.com/rawnly/amber), then add the plugin to your Rex configuration (`~/.config/rex/init.lua` by default):

```lua
local amber = dofile(os.getenv("HOME") .. "/.local/share/rex/amber/amber.lua")

amber.setup({
  plugins = {
    { "alexeyco/rex-git", main = "rex_git" },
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

## Development

Install Docker, then run `make check` and `make test` to check Lua 5.1 syntax and module loading.

See [CONTRIBUTING.md](CONTRIBUTING.md) and [LICENSE](LICENSE).
