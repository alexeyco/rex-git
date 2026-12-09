package.path = "./lua/?.lua;" .. package.path

local action, binding, created, moved, queued, closed, floated, unavailable, move_failure, layer_failure, waited

rex = {
  action = function(value) action = value end,
  bind = function(key, name) binding = { key, name } end,
  call = function(method, args)
    assert(method == "block.method" and args.block_id == "block")
    return { foreground = { cwd = "/work/repo" } }
  end,
  exec = function(argv, opts)
    if argv[1] == "sleep" then
      assert(moved and argv[2] == "0.3" and opts.timeout == 5)
      waited = true
      return { ok = true }
    end
    if argv[1] == "git" then
      assert(argv[2] == "rev-parse" and opts.cwd == "/work/repo")
      return { ok = true, stdout = "true\n", stderr = "" }
    end
    assert(argv[2] == "--version")
    return { ok = not unavailable }
  end,
  layout = { block = function(value) return value end },
  session = {
    describe_block = function(args)
      assert(args.session_id == "session" and args.block_id == "block")
      return { block = { window_id = "origin" } }
    end,
    new_window = function(value)
      created = value
      return { window_id = "git-window" }
    end,
    new_layer = function(value)
      floated = value
      if layer_failure then return nil, "layer failed" end
      return { layer_id = "git-layer", block_ids = { "git-block" } }
    end,
    move_window = function(value)
      moved = value
      if move_failure then return nil, "move failed" end
      return { revision = 1 }
    end,
    close_window = function(value) closed = value; return {} end,
  },
  client = { queue = function(name, args) assert(waited); queued = { name, args } end },
}

local plugin = require("rex_git")
plugin.setup({})
assert(binding[1] == "cmd+shift+k" and binding[2] == "rex_git")
assert(action.description == "Open lazygit in a new tab")
plugin.setup({ key = "alt+g" })
assert(binding[1] == "alt+g")

local ctx = { session_id = "session", block_id = "block" }
action.run(ctx)
assert(created.window_label == "lazygit")
assert(created.layout.options.command[1] == "lazygit")
assert(created.layout.options.cwd == "/work/repo")
assert(created.layout.options.exit.on_completion == true)
assert(moved.window_id == "git-window" and moved.before_window_id == "origin")
assert(queued[1] == "session.select" and queued[2].window_id == "git-window")
assert(floated == nil)

unavailable = true
local ok, err = pcall(action.run, ctx)
assert(not ok and err:find("lazygit was not found", 1, true))
unavailable = false
move_failure = true
ok, err = pcall(action.run, ctx)
assert(not ok and err:find("move failed", 1, true))
assert(closed.window_id == "git-window")
ok, err = pcall(action.run, {})
assert(not ok and err:find("focused Rex terminal", 1, true))

created, moved, queued, waited = nil, nil, nil, nil
plugin.setup({ overlay = true })
assert(binding[1] == "cmd+shift+k")
assert(action.description == "Open lazygit in an overlay over the current tab")
action.run(ctx)
assert(floated.session_id == "session" and floated.window_id == "origin")
assert(floated.bounds[1] == 0.1 and floated.bounds[2] == 0.1)
assert(floated.bounds[3] == 0.8 and floated.bounds[4] == 0.8)
assert(floated.focus == true)
assert(floated.layout.options.command[1] == "lazygit")
assert(floated.layout.options.cwd == "/work/repo")
assert(floated.layout.options.exit.on_completion == true)
assert(created == nil and moved == nil and queued == nil)

layer_failure = true
ok, err = pcall(action.run, ctx)
assert(not ok and err:find("layer failed", 1, true))
assert(created == nil)

print("lazygit action scenarios passed")
