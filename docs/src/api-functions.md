---
title: Functions and LuaMultiState
lead: The quick functions, the pool of isolated states and the Lua C API.
---

## Quick Functions

`luaRun()`, `luaRunFile()` and `luaEval()` create a Lua state, run the code, then close the state.

| Function | Description |
|----------|-------------|
| `luaRun(cCode)` | Run a Lua code string; raises a Ring error if the code fails |
| `luaRunFile(cFileName)` | Run a Lua file; raises a Ring error if the file fails |
| `luaEval(cCode)` | Run a Lua code string and return the output of `print()` as a string |
| `luaPushValue(pLuaState, vValue)` | Push a Ring string, number or list onto the stack of a `lua_State` pointer (other values push `nil`); strings may contain `char(0)` |
| `luaStackValue(pLuaState, nIndex)` | Return the value at a stack index as a Ring value, without popping it |
| `luaPopValue(pLuaState)` | Return the value on the top of the stack and pop it |


## LuaMultiState Class

A pool of isolated Lua states.

| Method | Description |
|--------|-------------|
| `newState()` | Create a new `LuaState`, add it to the pool and return its index |
| `state(nIndex)` | Return the `LuaState` at an index; raises a Ring error for an invalid index |
| `closeState(nIndex)` | Close the state at an index (it stays in the pool) |
| `closeAll()` | Close all the states and empty the pool |
| `count()` | Return the number of states in the pool |
| `doStringAll(cCode)` | Run a Lua code string in every state; returns a list of error messages (`""` on success) |


## Lua C API

The Lua C API functions wrapped by the extension can be used directly with the pointer returned by `getPointer()`. Unlike the `LuaState` methods, some of the raw functions are not protected: an error inside them ends the program (Lua panic).


