-- Position and size of the lazygit overlay, as [x, y, w, h] fractions of the original tab.
local OVERLAY_BOUNDS = { 0.1, 0.1, 0.8, 0.8 }

local function current_directory(ctx)
  if not ctx or not ctx.session_id or not ctx.block_id then
    error("Git requires a focused Rex terminal", 0)
  end
  local process, err = rex.call("block.method", {
    session_id = ctx.session_id,
    block_id = ctx.block_id,
    method = "process",
    args = {},
  })
  if not process then
    error("Could not read the focused terminal: " .. tostring(err), 0)
  end
  local cwd = process.foreground and process.foreground.cwd
  if not cwd or cwd == "" then
    error("Could not read the focused terminal's working directory", 0)
  end
  return cwd
end

local function lazygit_command()
  for _, command in ipairs({ "lazygit", "/opt/homebrew/bin/lazygit", "/usr/local/bin/lazygit" }) do
    local result = rex.exec({ command, "--version" }, { timeout = 2, stdout = false, stderr = false })
    if result and result.ok then return command end
  end
  error("lazygit was not found; install it and ensure it is available to Rex", 0)
end

local function lazygit_layout(command, cwd)
  return rex.layout.block({
    flavor = "com.superlogical.terminal.shell",
    options = { command = { command }, cwd = cwd, exit = { on_completion = true } },
  })
end

local function open_tab(ctx, command, cwd, origin_window_id)
  local window, window_err = rex.session.new_window({
    session_id = ctx.session_id,
    window_label = "lazygit",
    layout = lazygit_layout(command, cwd),
  })
  if not window then
    error("Could not open lazygit: " .. tostring(window_err), 0)
  end
  local moved, move_err = rex.session.move_window({
    session_id = ctx.session_id,
    window_id = window.window_id,
    before_window_id = origin_window_id,
  })
  if not moved then
    rex.session.close_window({ session_id = ctx.session_id, window_id = window.window_id })
    error("Could not position the lazygit tab: " .. tostring(move_err), 0)
  end
  -- Let the client receive the new window before selecting it.
  rex.exec({ "sleep", "0.3" }, { timeout = 5, stdout = false, stderr = false })
  rex.client.queue("session.select", { session_id = ctx.session_id, window_id = window.window_id })
end

-- The floating layer closes with its terminal, and Rex then focuses the terminal that had focus before.
local function open_overlay(ctx, command, cwd, window_id)
  local layer, layer_err = rex.session.new_layer({
    session_id = ctx.session_id,
    window_id = window_id,
    bounds = OVERLAY_BOUNDS,
    focus = true,
    layout = lazygit_layout(command, cwd),
  })
  if not layer then
    error("Could not open lazygit: " .. tostring(layer_err), 0)
  end
end

local function run(ctx, overlay)
  local cwd = current_directory(ctx)
  local origin, err = rex.session.describe_block({ session_id = ctx.session_id, block_id = ctx.block_id })
  if not origin or not origin.block or not origin.block.window_id then
    error("Could not identify the focused terminal's tab: " .. tostring(err or "no window"), 0)
  end
  local git, git_err = rex.exec({ "git", "rev-parse", "--is-inside-work-tree" }, { cwd = cwd, timeout = 10 })
  if not git or not git.ok or not git.stdout:match("^true%s*$") then
    error("Could not open a Git repository: " .. tostring(git_err or (git and git.stderr) or "Git failed"), 0)
  end
  local command = lazygit_command()
  if overlay then
    open_overlay(ctx, command, cwd, origin.block.window_id)
  else
    open_tab(ctx, command, cwd, origin.block.window_id)
  end
end

local M = {}

-- Register the action; opts.key and opts.overlay are optional.
function M.setup(opts)
  local overlay = (opts and opts.overlay) or false
  rex.action({
    name = "rex_git",
    title = "Open lazygit",
    description = overlay and "Open lazygit in an overlay over the current tab" or "Open lazygit in a new tab",
    run = function(ctx)
      run(ctx, overlay)
    end,
  })
  rex.bind((opts and opts.key) or "cmd+shift+k", "rex_git")
end

return M
