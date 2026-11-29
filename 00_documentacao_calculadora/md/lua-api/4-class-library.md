---
id: "lua-api/4-class-library"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 4 Class Library + 4.1 class"
paginas: [29]
palavras_chave: ["Chapter 4 Class Library", "4.1 class", "platform.apiLevel", "class()", "init()", "Button()"]
anterior: "lua-api/3.16-setexpression.md"
proximo: "lua-api/5-clipboard-library.md"
---

<!-- p. 29 -->

# Chapter 4 Class Library

The class library implements basic object-oriented class definitions.

## 4.1 class

```
class([parent_class])
```

Returns a new class. If a parent class is specified, the new class inherits the methods of the parent class.

```
Widget = class()
function Widget:init() ... end
Button = class(Widget)
function Button:init() ... end
```

Listing 4.1: Class Library Example

With these definitions, when the script calls Button(), a new Button is created. The Button:init() function is called to initialize the button, and the newly minted Button object is returned as the function result of the call.

Class Button in this example inherits all the methods and class variables defined in class Widget.

Class Button can override any methods of its parent class.

Introduced in platform.apiLevel = '1.0'
