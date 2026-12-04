package.path = "./lua/?.lua;" .. package.path

local plugin = require("rex_git")

assert(type(plugin) == "table")
assert(type(plugin.setup) == "function")
plugin.setup({})

print("rex_git module loaded successfully")
