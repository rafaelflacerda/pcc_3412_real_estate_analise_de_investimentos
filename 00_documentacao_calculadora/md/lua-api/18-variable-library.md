---
id: "lua-api/18-variable-library"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 18 Variable Library + 18.1 list + 18.2 makeNumericList + 18.3 monitor + 18.4 recall + 18.5 recallAt + 18.6 recallStr + 18.7 store + 18.8 storeAt + 18.9 unmonitor"
paginas: [65, 66]
palavras_chave: ["Chapter 18 Variable Library", "18.1 list", "18.2 makeNumericList", "18.3 monitor", "18.4 recall", "18.5 recallAt", "18.6 recallStr", "18.7 store", "18.8 storeAt", "18.9 unmonitor", "var.list", "platform.apiLevel"]
anterior: "lua-api/17-tool-palette-library.md"
proximo: "lua-api/19-physics-library.md"
---

<!-- p. 65 -->

# Chapter 18 Variable Library

A symbol table is used by the TI-Nspire™ math engine to calculate and store variables. This library gives scripts access to the variables stored in the symbol table.

Not all variables in the symbol table have compatible types in Lua, but many important variable types are supported: real and integer numbers, strings, and lists of numbers and strings, matrices (represented in Lua as lists of lists), and boolean constants true and false.

## 18.1 list

```
var.list()
```

This function returns a list of names of variables currently defined in the symbol table.

Introduced in platform.apiLevel = '1.0'

## 18.2 makeNumericList

```
var.makeNumericList(name)
```

Creates a list in the symbol table with the given name. The list is optimized to hold numeric values. Routines storeAt and recallAt operate much more efficiently on lists that are created with this function.

#### Usage Note

This function cannot be used to create a numeric matrix. Routines var.recallAt and var.storeAt documented below will work with matrices but only if they are created by some other means (see Listing 18.1).

```
var.store("mat", {{1,2}, {3,4}}) -- creates matrix mat
var.storeAt("mat", 13.3, 1, 1)
val = var.recallAt("mat", 1, 1)
```

Listing 18.1: Example for Accessing a Matrix via the Variable Library

Introduced in platform.apiLevel = '2.0'

## 18.3 monitor

```
var.monitor(name)
```

Turns on monitoring of the math variable with given name. When another application changes the math variable, this script application's on.varChange handler is called. See the description of on.varChange below. Any other return value from 0 is an error value.

Introduced in platform.apiLevel = '1.0'

## 18.4 recall

```
var.recall(name)
```

<!-- p. 66 -->

Returns the value of a math variable with the given name. If the type of the named variable has no compatible Lua type, then nil and an error message are returned.

Introduced in platform.apiLevel = '1.0'

## 18.5 recallAt

```
var.recallAt(name, col [,row])
```

Recalls a value from a cell of a list or matrix in the symbol table. col is a 1-based column number of the matrix or list. row is a 1-based row number. row is only required when recalling a value from a matrix.

This function is optimized to work with numeric values and normally returns a number. If the value of the recalled cell is not numeric, this function returns nil and an error message string.

Introduced in platform.apiLevel = '2.0'

## 18.6 recallStr

```
var.recallStr(name)
```

Returns the value of a math variable with the given name as a string. Some math types have no compatible Lua type but all math types can be represented as a string. If the value cannot be recalled even as a string, this function returns nil and an error message.

Introduced in platform.apiLevel = '1.0'

## 18.7 store

```
var.store(name, value)
```

Stores value as a math variable with the given name. If the value cannot be stored, an error message is returned; otherwise, nil is returned.

Introduced in platform.apiLevel = '1.0'

## 18.8 storeAt

```
var.storeAt(name, numericValue, col [, row])
```

Stores a numeric value into an element of a math list or matrix with the given name. col is a 1-based column number of the matrix or list. row is a 1-based row number. row is only required when storing a value into a matrix.

The value must be numeric. Any other type raises an error.

New values can be appended to a list by storing to one column past the end of the list. This function is useful particularly as an optimization when adding new values to a list during a simulation.

Returns nil on success or "cannot store" if the value cannot be stored at the given index.

Introduced in platform.apiLevel = '2.0'

## 18.9 unmonitor

```
var.unmonitor(name)
```

Turns off monitoring of the named math variable.

Introduced in platform.apiLevel = '1.0'
