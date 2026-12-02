---
title: Getting started
lead: Install the package, see it run and write the first program.
---

## Install

Install the package with **RingPM**, the Ring package manager, in one step:

```bash
ringpm install ringlua from ringpackages
```

## Screen shot

![Screen Shot 1](img/ringlua_shot1.png)

## Quick start

```ring
load "lualib.ring"

oLua = new LuaState

# Execute Lua code
oLua.doString('print("Hello from Lua!")')

# Pass data from Ring to Lua
oLua.setString("name", "Ring")
oLua.setNumber("version", 1.28)

# Get data from Lua
oLua.doString('result = name .. " v" .. version')
? oLua.getString("result")            # Output: Ring v1.28

# Call Lua functions
oLua.doString('function add(a, b) return a + b end')
aResult = oLua.callFunction("add", [10, 20])
? aResult[1]                           # Output: 30

# Exchange tables and lists
oLua.setTable("colors", ["Red", "Green", "Blue"])
oLua.doString('table.insert(colors, "Yellow")')
? oLua.getTable("colors")

oLua.close()
```

## Quick functions

```ring
load "lualib.ring"

luaRun('print("Hello from Lua!")')
luaRunFile("script.lua")
? luaEval('for i = 1, 3 do print(i) end')
```


## Building the Extension

The package includes `ring_lua.dll` for Windows. To build the extension (on Linux and macOS, or after changing `lua.cf`), go to `ring/extensions/ringlua` and run:

| Platform | Commands |
|----------|----------|
| Windows (32-bit) | `gencode.bat` then `buildvc.bat` |
| Windows (64-bit) | `gencode.bat` then `buildvc_x64.bat` |
| Linux | `./gencode.sh` then `./buildgcc.sh` |
| macOS | `./gencode.sh` then `./buildclang.sh` |

The Windows build writes `ring/bin/ring_lua.dll`; the Linux and macOS builds write `libring_lua.so` and `libring_lua.dylib` to `ring/lib`.

To distribute a program using `ring2exe`, add the `-lua` option to copy the extension library.


