---
id: "lua-api/1-standard-libraries"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 1 Standard Libraries + 1.1 Basic Library Functions + 1.2 Module Library"
paginas: [17]
palavras_chave: ["Chapter 1 Standard Libraries", "1.1 Basic Library Functions", "1.2 Module Library"]
anterior: "lua-api/00-capa-e-sumario.md"
proximo: "lua-api/1.3-string-library.md"
---

<!-- p. 17 -->

# Chapter 1 Standard Libraries

The TI-Nspire™ software integrates most Lua standard libraries that come with the Lua distribution. This chapter provides an overview about the supported Lua library functions as well as restrictions to these functions.

See the (Lua 5.1 Reference Manual) for definitions and details of the standard functions.

## 1.1 Basic Library Functions

For further details, please follow this link to the "Basic Functions" section in the Lua 5.1 Reference Manual.

| assurt | collectgarbage | error | _G | getfenv | getmetatable |
|---|---|---|---|---|---|
| ipairs | load1 | loadstring1 | next | pairs | pcall |
| print2 | rawequal | rawget | rawset | select | setfenv |
| setmetatable | tonumber | tostring | type | unpack | _VERSION |
| xpcall |  |  |  |  |  |

#### 1.1.1 Coroutine Sub-Library

For further details, please follow this link to the "Coroutine Manipulation" section in the Lua 5.1 Reference Manual. The following functions are defined inside the coroutine table. Heavy use of coroutines might be difficult to debug inside the TI-Nspire™ Editor.

1

2

create

resume

running

status

wrap

yeild

## 1.2 Module Library

The implementation of this module is very limited. Please consult the Module Library chapter for more details.
