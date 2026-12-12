# rex-git

A Lua plugin for [Rex](https://www.superlogical.com/rex) that opens lazygit in a
tab or an overlay for the focused terminal's Git working tree. Install and usage
live in [README.md](README.md), the contributor workflow in
[CONTRIBUTING.md](CONTRIBUTING.md), and the behavior contract in
[docs/spec/](docs/spec/index.md).

## Working in this repository

- Target Lua 5.1 and keep the plugin module under `lua/`.
- Consult the Rex documentation before using its APIs; do not invent Rex APIs.
- Pass commands as argument arrays and preserve file paths literally.
- Write repository documentation in English.
- `docs/spec/` is the behavior contract: record a behavior change in the spec in
  the same change as the code, and keep each requirement backed by a test.
- The `rex_git` module returns a table with a `setup` function, as Amber
  expects; everything else stays local to the module.
- Rex mechanics the action relies on: the new tab is created immediately before
  the original one and shown through a client select; Rex selects the following
  tab when an active tab closes, which is what returns focus to the original tab
  when lazygit exits. The overlay is a floating layer of the original tab
  created with `session.new_layer` — centered, 80% of the tab, focused — so no
  client select is needed; it closes with its last terminal.

## Checks

- Run `make check` before reporting a change as verified; CI runs the same
  target. It runs `make lint` (Lua 5.1 syntax), `make test` (action scenarios),
  `make format-check` (Markdown formatting), and `make spec-check`
  (specification format). The Lua checks need Docker; they run through the
  `akorn/lua:5.1-alpine` image.

## Git boundaries

- Never stage, commit, or push unless the user explicitly asks for that action.
