# The documentation of RingLua, made with ringdoc:
#
#     cd docs
#     ringdoc build
#     ringdoc pdf
#     ringdoc check

aDocProject = [
	:name = "RingLua",
	:tagline = "Lua 5.5 for Ring",
	:logo = "L",
	:description = "Embed the Lua 5.5 scripting engine in Ring programs: run Lua code and files, pass data between Ring and Lua and call Lua functions",
	:footer = "RingLua - Lua 5.5 for Ring, made with ringdoc.",
	:source = "src",
	:output = "site",
	:root = "..",
	:pages = [
		["index","Overview","Start"],
		["getting-started","Getting started","Start"],
		["samples","Samples","Start"],
		["api-luastate","LuaState","API reference"],
		["api-functions","Functions and LuaMultiState","API reference"]
	]
]
