---
id: "lua-api/6-cursor-library"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 6 Cursor Library + 6.1 set + 6.2 hide + 6.3 show"
paginas: [31, 32, 33]
palavras_chave: ["Chapter 6 Cursor Library", "6.1 set", "6.2 hide", "6.3 show", "on.activate", "on.deactivate", "cursor.set", "platform.apiLevel", "cursor.hide", "cursor.show", "activate()", "deactivate()"]
anterior: "lua-api/5-clipboard-library.md"
proximo: "lua-api/7-document-library.md"
---

<!-- p. 31 -->

# Chapter 6 Cursor Library

This cursor library controls the appearance of the mouse pointer. The visibility of the cursor can only be controlled on a handheld.

Touch platforms do not support the concept of a mouse cursor, therefore any call to this library will be ignored on touch platforms.

A good practice is to request the expected cursor appearance within on.activate(). Calls on the cursor library are ignored while deactivated (after on.deactivate() is received).

## 6.1 set

cursor.set(cursorname)

Parameter cursorname is a string that contains the name of the cursor shape to use for the mouse pointer. It can be one of the following strings:

| Cursor icon | Cursor name | SmartClick? | Usage Notes |
|---|---|---|---|
| ![p0031_i06.png](../assets/lua-api/p0031_i06.png) | "default", "pointer" | N | Used to show the position of the cursor. |
| ![p0031_i07.png](../assets/lua-api/p0031_i07.png) | "hand pointer" | Y | Used to indicate that the underlying object can be selected or activated with a click. |
| ![p0031_i08.png](../assets/lua-api/p0031_i08.png) | "crosshair" | Y | Used for fine control of a selection - often used to indicate the bounds of a rectangular region selection. |
| ![p0031_i09.png](../assets/lua-api/p0031_i09.png) | 'hand open" | Y | Indicates that the underlying object can be grabbed. |
| ![p0031_i10.png](../assets/lua-api/p0031_i10.png) | "hand closed" | N | Indicates that the underlying object has been grabbed. |
| ![p0031_i11.png](../assets/lua-api/p0031_i11.png) | "drag grab" | N | Typically used to indicate that a pan type of operation is in progress. |
| ![p0031_i01.png](../assets/lua-api/p0031_i01.png) | "rotation" | Y | Indicates that the underlying object can be rotated and is also used to indicate that the rotation operation is ongoing. |
| ![p0031_i02.png](../assets/lua-api/p0031_i02.png) | "translation" | Y | Indicates that the underlying object can be translated and is also used to indicate that the translation operation is ongoing. |
| ![p0031_i03.png](../assets/lua-api/p0031_i03.png) | "dilation" | Y | Indicates that the underlying object can be dilated and is also used to indicate that the dilation operation is ongoing. |
| ![p0031_i04.png](../assets/lua-api/p0031_i04.png) | "diag resize" | Y | Indicates that a grab at this location will initiate a diagonal resize operation. A hand closed should be used during the resize operation. |
| ![p0031_i05.png](../assets/lua-api/p0031_i05.png) | "resize column" | Y | Indicates that a grab at this location will initiate a resize column or horizontal resize operation. A hand closed should be used during the resize operation. |

<!-- p. 32 -->

| Cursor icon | Cursor name | SmartClick? | Usage Notes |
|---|---|---|---|
| ![p0032_i01.png](../assets/lua-api/p0032_i01.png) | "resize row" | Y | Indicates that a grab at this location will initiate a resize row or vertical resize operation. A hand closed should be used during the resize operation. |
| ![p0032_i02.png](../assets/lua-api/p0032_i02.png) | "zoom in" | Y | Indicates that a click will result in a zoom in. |
| "zoom out" ![p0032_i03.png](../assets/lua-api/p0032_i03.png) |  | Y | Indicates that a click will result in a zoom out. |
| "zoom ![p0032_i04.png](../assets/lua-api/p0032_i04.png) | box" | Y | Indicates that a click will initiate a zoom box operation. |
| "pencil" ![p0032_i05.png](../assets/lua-api/p0032_i05.png) |  | Y | Indicates that a click will result in the next step in some kind of construction or drawing operation. |
| "hide" ![p0032_i06.png](../assets/lua-api/p0032_i06.png) |  | Y | Indicates that a click will hide the underlying object. |
| "show" ![p0032_i07.png](../assets/lua-api/p0032_i07.png) |  | N | Indicates that a click will show the underlying object. |
| "clear" ![p0032_i08.png](../assets/lua-api/p0032_i08.png) |  | N | Indicates that a click will delete the underlying object. |
| "animate ![p0032_i09.png](../assets/lua-api/p0032_i09.png) |  | Y | Indicates that a click will animate the underlying object. |
| "interrogate" ![p0032_i10.png](../assets/lua-api/p0032_i10.png) |  | N |  |
| "text" ![p0032_i11.png](../assets/lua-api/p0032_i11.png) | N |  | Indicates that the underlying object is text and that a click will initiate an edit of that text. |
| "link select" ![p0032_i12.png](../assets/lua-api/p0032_i12.png) |  | N | Used as part of a linking operation to indicate that the underlying object is available to be linked to. |
| "unavailable" ![p0032_i13.png](../assets/lua-api/p0032_i13.png) |  | N | The current operation is unavailable for the underlying object. |
| "wait busy" ![p0032_i14.png](../assets/lua-api/p0032_i14.png) |  | N | Used by the system to indicate that the handheld is busy doing work. |
| "writing" ![p0032_i15.png](../assets/lua-api/p0032_i15.png) |  | N | Deprecated. |
| "hollow pointer" ![p0032_i16.png](../assets/lua-api/p0032_i16.png) |  | Y | Used when you need a SmartClick mouse pointer. Indicates that the object under the cursor can be selected. |
| "arrow" ![p0032_i17.png](../assets/lua-api/p0032_i17.png) |  | N | No standard usage. |
| "dotted ![p0032_i18.png](../assets/lua-api/p0032_i18.png) | arrow" | Y | No standard usage. |
| "excel ![p0032_i19.png](../assets/lua-api/p0032_i19.png) | plus" | Y | Used to indicate the location suitable for initiation of a drag to fill operation. |
| "mod ![p0032_i20.png](../assets/lua-api/p0032_i20.png) | label" | Y | Deprecated. |

What is SmartClick?

- SmartClick improves the user experience by making it easier to center click on an object.

How does it work?

<!-- p. 33 -->

- When the application displays a SmartClick cursor it is an indication that the next user operation will likely be a center click. Therefore, when a SmartClick cursor is displayed, any click (button press) on the touchpad will result in a center click event being sent to the active application. In this context the user does not have to worry about positioning the finger in the very center of the touchpad - even clicking on the edge of the touchpad will result in a center click.

Introduced in platform.apiLevel = '1.0'

## 6.2 hide

cursor.hide()

This routine hides the mouse pointer on a handheld.

Note: Calls to this routine are ignored if not executed on a handheld.

Introduced in platform.apiLevel = '1.0'

## 6.3 show

cursor.show()

This routine makes the mouse pointer visible on a handheld.

Note: Calls to this routine are ignored if not executed on a handheld.

Introduced in platform.apiLevel = '1.0'
