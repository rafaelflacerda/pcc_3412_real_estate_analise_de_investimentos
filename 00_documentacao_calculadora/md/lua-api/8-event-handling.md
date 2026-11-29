---
id: "lua-api/8-event-handling"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 8 Event Handling + 8.1 activate + 8.2 arrowDown + 8.3 arrowKey + 8.4 arrowLeft + 8.5 arrowRight + 8.6 arrowUp + 8.7 charIn + 8.8 backspaceKey + 8.9 backTabKey + 8.10 clearKey + 8.11 construction + 8.12 contextMenu + 8.13 copy + 8.14 create + 8.15  createMathBox + 8.16 cut + 8.17 deactivate + 8.18 deleteKey + 8.19 destroy + 8.20 enterKey + 8.21 escapeKey + 8.22 getFocus"
paginas: [35, 36, 37, 38, 39, 40]
palavras_chave: ["Chapter 8 Event Handling", "8.1 activate", "8.2 arrowDown", "8.3 arrowKey", "8.4 arrowLeft", "8.5 arrowRight", "8.6 arrowUp", "8.7 charIn", "8.8 backspaceKey", "8.9 backTabKey", "8.10 clearKey", "8.11 construction"]
anterior: "lua-api/7-document-library.md"
proximo: "lua-api/8.23-getsymbollist.md"
---

<!-- p. 35 -->

# Chapter 8 Event Handling

Script applications respond to external stimuli by implementing event handlers. All the event handlers are grouped in the "on" module.

#### Example

For example, the application script implements on.paint(gc) to be notified when it is time to redraw its window. on.paint is passed a graphics context that it can use to call drawing routines on its window.

```
function on.paint(gc)
  gc:drawLine(...)
  :
end
```

Listing 8.1: Event Handler Example

#### Simplified Open Document Scenario

There are many scenarios that can be discussed in detail. All specifics about the behavior of particular events are discussed as part of the event description.

However the open document scenario will be discussed here to visualize options and the order of the events received. In reality there might be many more events involved due to painting the script in different contexts (page sorter).

Based on the API level of the script, either the routine on.construction or on.create is called. The idea of on.construction is first to separate the definition of variables classes (done in main) from constructing the app; secondly to separate the layout from construction (on.resize()). The main issue of on.create() is the missing ability to invalidate (subsection 14.7.2) and the mix of creation and layout. The latter might be impacted in some cases due to the missing capability of requesting to invalidate the screen. Another option is the call to on.restore(), which is only done when the script is saved and provided a state table (see section 8.41). The following figure shows this visually.

In addition, it is also important to understand that a script may not have a size before the on.resize() event is received. Calling width or height of the platform window (subsection 14.7.1) before on.resize() may return 0.

<!-- p. 36 -->

![p0036_i01.png](../assets/lua-api/p0036_i01.png)

Figure 8.1: Open Document Sequence Chart

## 8.1 activate

on.activate()

This routine is called when the script application is activated. The dimensions of the drawing window cannot be initialized at this point, so it is not a good place to create and position graphical elements if they depend on the window size.

Introduced in platform.apiLevel = '1.0'

## 8.2 arrowDown

```
on.arrowDown()
```

This routine is called when the user presses the down arrow key.

Introduced in platform.apiLevel = '1.0'

## 8.3 arrowKey

on.arrowKey(key)

<!-- p. 37 -->

This routine is called when the user presses an arrow key. The key parameter may be "up", "down", "left", or "right". This routine is not called if the script implements a specific arrow key handler (on.arrowDown for instance) for the particular arrow key type.

Introduced in platform.apiLevel = '1.0'

## 8.4 arrowLeft

```
on.arrowLeft()
```

This routine is called when the user presses the left arrow key.

Introduced in platform.apiLevel = '1.0'

## 8.5 arrowRight

```
on.arrowRight()
```

This routine is called when the user presses the right arrow key.

Introduced in platform.apiLevel = '1.0'

## 8.6 arrowUp

on.arrowUp()

This routine is called when the user presses the up arrow key.

Introduced in platform.apiLevel = '1.0'

## 8.7 charIn

on.charIn(char)

This routine is called when the user types a letter, digit, or other character. The parameter char is normally a one-byte string, but because it can contain a UTF-8 encoded character, it may be two or more bytes long. It may also contain the letters of a function name from one of the short-cut keys, such as "sin" from the trig menu.

Introduced in platform.apiLevel = '1.0'

## 8.8 backspaceKey

```
on.backspaceKey()
```

This routine is called when the user presses Backspace on the desktop keyboard or the Del key on the handheld keypad.

Introduced in platform.apiLevel = '1.0'

## 8.9 backTabKey

```
on.backtabKey()
```

This routine is called when the user presses Shift + Tab.

Introduced in platform.apiLevel = '1.0'

<!-- p. 38 -->

## 8.10 clearKey

```
on.clearKey()
```

This routine is called when the user presses the Clear key on the handheld keypad.

Introduced in platform.apiLevel = '1.0'

## 8.11 construction

on.construction()

This function is guaranteed to fire first before any other event.

Introduced in platform.apiLevel = '2.0'

## 8.12 contextMenu

on.contextMenu()

This routine is called when the user presses the context Menu key.

Introduced in platform.apiLevel = '1.0'

## 8.13 copy

on.copy()

This routine is called when the user selects the Copy command either from a menu or by pressing Ctrl + C.

#### Note

Copy is enabled/disabled by toolpalette.enableCopy(enable).

Introduced in platform.apiLevel = '1.0'

## 8.14 create

on.create()

For scripts with platform.apiLevel ≥ '2.0', use on.construction() instead.

This routine is called after resize and before paint when the script application is created. The window size and graphics context are valid at this point. The on.paint event handler will be called soon after this routine finishes.

It is best to think of this function as an initialization method that fires once automatically.

Introduced in platform.apiLevel = '2.0'

## 8.15 createMathBox

on.createMathBox()

This routine is called when the the user presses Ctrl + M or inserts a Math Box (Expression Box). The implementation for this callback should call the corresponding 2D editor to insert a math box if applicable.

Introduced in platform.apiLevel = '2.0'

<!-- p. 39 -->

## 8.16 cut

```
on.cut()
```

This routine is called when the user selects the Cut command either from a menu or by pressing Ctrl + X.

#### Note

Cut is enabled/disabled by toolpalette.enableCut(enable).

Introduced in platform.apiLevel = '1.0'

## 8.17 deactivate

```
on.deactivate()
```

This routine is called when the script is deactivated. This happens when the user moves the focus to another page or to another application on the same page.

Introduced in platform.apiLevel = '1.0'

## 8.18 deleteKey

```
on.deleteKey()
```

This routine is called when the user presses the Delete key on the desktop keyboard. This is not the Del key on the handheld keypad.

Introduced in platform.apiLevel = '1.0'

## 8.19 destroy

```
on.destroy()
```

This routine is called just before the script application is deleted. A script app is deleted when it is cut to the Clipboard and when the document that contains it is closed.

Introduced in platform.apiLevel = '1.0'

## 8.20 enterKey

```
on.enterKey()
```

This routine is called when the user presses the Enter key.

Introduced in platform.apiLevel = '1.0'

## 8.21 escapeKey

```
on.escapeKey()
```

This routine is called when the user presses the Esc key.

Introduced in platform.apiLevel = '1.0'

## 8.22 getFocus

```
on.getFocus()
```

<!-- p. 40 -->

This routine is called when the script receives user input focus.

Introduced in platform.apiLevel = '2.0'
