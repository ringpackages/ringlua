---
title: LuaState
lead: The class that runs Lua code, exchanges data and calls Lua functions.
---

## LuaState Class

A Lua state with all the standard Lua libraries loaded. Both `new LuaState` and `new LuaState()` create the state.

The Lua state is a managed C pointer: when no variable refers to it, the Ring VM closes it and frees its memory (when it frees its temporary lists: at the latest when the function returns, regularly inside loops, or at program exit). Call `close()` to free the state at once.

Errors raised by Lua code, by metamethods (for example a strict `_G` that rejects unknown globals) and by invalid calls are raised as Ring errors starting with `Lua Error: `, and can be caught with `try/catch`. They never end the program.

Copies of a `LuaState` object (for example `oCopy = oLua`, or `oState = oMulti.state(1)`) share the same Lua state, which stays open while any copy exists. After `close()` on any copy, the other copies raise `Lua Error: The Lua state is closed` instead of using the freed state.

### Lifecycle

| Method | Description |
|--------|-------------|
| `close()` | Close the Lua state and free its resources now (calling it again does nothing) |
| `isOpen()` | Return true if the state is open |
| `version()` | Return the Lua version number (`505` for Lua 5.5) |
| `getPointer()` | Return the `lua_State` pointer, to use with the Lua C API functions (raises an error if the state is closed) |

### Code Execution

| Method | Description |
|--------|-------------|
| `doString(cCode)` | Run a Lua code string; raises a Ring error on failure |
| `doStringSafe(cCode)` | Run a Lua code string; returns the error message, or `""` on success |
| `doFile(cFileName)` | Run a Lua file; raises a Ring error on failure |
| `doFileSafe(cFileName)` | Run a Lua file; returns the error message, or `""` on success |
| `loadString(cCode)` | Compile a Lua code string and push it as a function; returns `LUA_OK` on success |
| `loadFile(cFileName)` | Compile a Lua file and push it as a function; returns `LUA_OK` on success |
| `eval(cCode)` | Run a Lua code string and return the output of `print()` (lines joined with new lines); errors are returned as `"Error: ..."` |

### Global Variables

| Method | Description |
|--------|-------------|
| `setValue(cName, vValue)` | Set a Lua global to a Ring string, number or list |
| `setString(cName, cValue)` | Set a Lua global string |
| `setNumber(cName, nValue)` | Set a Lua global number |
| `setBoolean(cName, lValue)` | Set a Lua global boolean |
| `setNil(cName)` | Set a Lua global to `nil` |
| `setTable(cName, aList)` | Set a Lua global table from a Ring list (see below) |
| `getValue(cName)` | Return a Lua global as a Ring value (string, number, list for tables, `NULL` for nil and other types) |
| `getString(cName)` | Return a Lua global string (numbers are converted; other types return `""`) |
| `getNumber(cName)` | Return a Lua global number (`0` if it is not a number) |
| `getBoolean(cName)` | Return a Lua global as a boolean (`1` or `0`) |
| `getTable(cName)` | Return a Lua global table as a Ring list (`[]` if it is not a table) |
| `getType(cName)` | Return the Lua type name of a global: `"nil"`, `"boolean"`, `"number"`, `"string"`, `"table"`, `"function"`, `"userdata"` or `"thread"` |

### Function Calling

| Method | Description |
|--------|-------------|
| `callFunction(cFunc, aArgs)` | Call a Lua global function and return a list of its return values; raises a Ring error on failure |
| `callFunctionSafe(cFunc, aArgs)` | Same as `callFunction()`; returns `[True, aResults]` on success or `[False, cError]` on failure |

### Table Fields

| Method | Description |
|--------|-------------|
| `createTable(cName)` | Create an empty Lua global table |
| `setTableField(cTableName, cFieldName, vValue)` | Set a field of a Lua global table; raises a Ring error if the global is not a table |
| `getTableField(cTableName, cFieldName)` | Return a field of a Lua global table (`NULL` if the global is not a table) |

### Garbage Collection

| Method | Description |
|--------|-------------|
| `gcCollect()` | Run a full garbage collection cycle |
| `gcStop()` | Stop the garbage collector |
| `gcRestart()` | Restart the garbage collector |
| `gcCount()` | Return the memory used by Lua in KB |
| `gcStep(nStepSize)` | Run an incremental garbage collection step |
| `gcIsRunning()` | Return true if the garbage collector is running |

### Stack (Advanced)

| Method | Description |
|--------|-------------|
| `stackSize()` | Return the number of values on the Lua stack |
| `pop(nCount)` | Pop values from the stack |
| `push(vValue)` | Push a Ring string, number or list |
| `pushNil()` | Push `nil` |
| `typeAt(nIndex)` | Return the Lua type name of the value at a stack index |
| `getAt(nIndex)` | Return the value at a stack index as a Ring value |
| `traceback(cMsg)` | Return a Lua stack traceback that starts with `cMsg` |

### Lists and Tables

Ring lists are converted to Lua tables as follows:

- Strings and numbers become sequence items: `["a", "b"]` becomes `{"a", "b"}`
- A sub-list of two items whose first item is a string or a number is a key/value pair: `[["host", "localhost"]]` becomes `{host = "localhost"}`
- Any other sub-list becomes a nested table: `[["ports", [80, 443]]]` becomes `{ports = {80, 443}}`

Lua tables are converted to Ring lists of `[key, value]` pairs (nested tables become nested lists):

```ring
oLua.doString('person = { name = "Sample User", tags = {"a", "b"} }')
? oLua.getTable("person")
# [ ["name", "Sample User"], ["tags", [ [1, "a"], [2, "b"] ]] ]
```

Lua booleans become `1` or `0`; functions, userdata and threads become their type name (for example `"function"`). A table that contains itself becomes the string `"table"`, and nesting is limited to 64 levels. A Ring list that contains itself (using `ref()`) becomes `nil` at the repeated place. Keys follow the order of Lua's `pairs()`, so the order of keys that are not sequence indexes is not guaranteed.


