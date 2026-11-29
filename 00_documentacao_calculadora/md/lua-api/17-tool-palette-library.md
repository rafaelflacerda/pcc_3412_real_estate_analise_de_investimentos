---
id: "lua-api/17-tool-palette-library"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 17 Tool Palette Library + 17.1 register + 17.2 enable + 17.3 enableCut + 17.4 enableCopy + 17.5 enablePaste"
paginas: [63, 64]
palavras_chave: ["Chapter 17 Tool Palette Library", "17.1 register", "17.2 enable", "17.3 enableCut", "17.4 enableCopy", "17.5 enablePaste", "toolpalette.register", "platform.apiLevel", "toolpalette.enable", "toolpalette.enableCut", "toolpalette.enableCopy", "toolpalette.enablePaste"]
anterior: "lua-api/16-timer-library.md"
proximo: "lua-api/18-variable-library.md"
---

<!-- p. 63 -->

# Chapter 17 Tool Palette Library

The tool palette provides a menu from which the user can select commands that invoke functionality of the script app.

## 17.1 register

```
toolpalette.register(menuStructure)
```

The script app uses this routine to register its tool palette with the TI-Nspire™ framework. The menu structure is a table describing the name of each toolbox, the menus that appear in each tool box, and the function to call when the user invokes the menu item.

The function toolpalette.register() can be called once in the top level flow of the script app. Once registered, the tool palette is managed automatically by the TI-Nspire™ framework. Up to 15 toolboxes can be created with up to 30 menu items each.

When the user chooses an item from a tool box, the associated function is called with two parameters: the name of the toolbox and the name of the menu item.

A call to toolpalette.register() within the paint context might be ignored and should therefore be avoided.

Beginning with apiLevel '2.0' toolpalette.register() can be called multiple times in the program flow to change dynamically at runtime.

Calling toolpalette.register(nil) deactivates the toolpalette.

Listing 17.1 demonstrate the layout of a tool palette's menu structure.

Introduced in platform.apiLevel = '1.0'

Extended in platform.apiLevel = '2.0'

```
menu = {
 {"Mode", -- Tool box "Mode"
  {"Decimal", setDec}, -- Menu item "Decimal" calls setDec()
  {"Hexadecimal", setHex},
  "-", -- Section divider
  {"Signed", setSigned},
  {"Unsigned", setUnsigned},
 },
 {"Boolean",
  {"And", binopAnd},
  {"Or", binopOr},
 },
} toolpalette.register(menu)
```

Listing 17.1: Registering a Tool Palette

## 17.2 enable

```
toolpalette.enable(toolname, itemname, enable)
```

This routine enables or disables a menu item in the tool palette. Parameter toolname is a string containing the name of the top level tool box. Parameter itemname is a string containing the name of the menu item. Parameter enable is a Boolean value that enables the menu item if true or disables the menu item if false.

<!-- p. 64 -->

This routine returns true if the menu item was properly enabled or disabled. It returns nil if the toolname / itemname pair cannot be found in the registered menu items.

#### Note

toolpalette.register() must be called prior to toolpalette.enable().

Introduced in platform.apiLevel = '1.0'

## 17.3 enableCut

toolpalette.enableCut(enable)

This routine enables or disables the Edit > Cut menu command. Parameter enable is a Boolean value that enables the command if true or disables the menu item if false.

Introduced in platform.apiLevel = '1.0'

## 17.4 enableCopy

toolpalette.enableCopy(enable)

This routine enables or disables the Edit > Copy menu command. Parameter enable is a Boolean value that enables the command if true or disables the menu item if false.

Introduced in platform.apiLevel = '1.0'

## 17.5 enablePaste

toolpalette.enablePaste(enable)

This routine enables or disables the Edit > Paste menu command. Parameter enable is a Boolean value that enables the command if true or disables the menu item if false.

Introduced in platform.apiLevel = '1.0'
