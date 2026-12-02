---
title: Overview
lead: Run Lua 5.5 code from Ring, pass data both ways and call Lua functions.
---

## Introduction

RingLua embeds the Lua 5.5 scripting engine in Ring programs. Use it to run Lua code and files, pass data between Ring and Lua, call Lua functions with arguments, and use the Lua standard library from Ring.

The package has two layers:

1. **C Extension** (`ring/extensions/ringlua`): `lua.cf` is processed by the Ring code generator to produce `ring_lua.c`, which wraps the Lua C API. The Lua 5.5 source code is bundled in the `lua55` folder and compiled with the extension, so there are no external dependencies.
2. **Ring Library** (`ring/libraries/lualib`): the `LuaState` and `LuaMultiState` classes and the quick functions.

## Features

- Lua 5.5 bundled and compiled into the extension
- Run Lua strings and files (`doString()`, `doFile()`)
- Pass strings, numbers, booleans and lists between Ring and Lua
- Nested Ring lists become nested Lua tables and back
- Whole Ring numbers are passed as Lua integers (Lua prints `30`, not `30.0`)
- Call Lua functions with arguments and get all the return values
- Errors raised as Ring errors, or returned as strings by the `Safe` methods
- Capture the output of Lua `print()` with `eval()`
- Read and write fields of Lua tables
- Control the Lua garbage collector
- Run several isolated Lua states with `LuaMultiState`
- Direct access to the Lua stack and the Lua C API for advanced usage

## Where to go next

- [Getting started](getting-started.html): install, the first program and how to build the extension.
- [Samples](samples.html): the 19 programs of the package.
- API reference: [LuaState](api-luastate.html), [Functions and LuaMultiState](api-functions.html).

## License

MIT License.
