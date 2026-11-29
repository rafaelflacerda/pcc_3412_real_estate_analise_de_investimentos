---
id: "lua-api/2-touch-library"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 2 Touch Library + 2.1 Overview"
paginas: [19, 20]
palavras_chave: ["Chapter 2 Touch Library", "2.1 Overview", "platform.apiLevel", "on.keyboardUp", "on.keyboardDown", "on.mouseDown", "on.mouseUp", "on.mouseMove", "setScrollHeight()", "keyboardUp()", "keyboardDown()", "mouseDown()"]
anterior: "lua-api/1.3-string-library.md"
proximo: "lua-api/2.2-library-functions.md"
---

<!-- p. 19 -->

# Chapter 2 Touch Library

The touch library is added to the TI-Nspire™ platform with platform.apiLevel = '2.2'. It is visible on all platforms but may ignore calls to its functions if the platform running the script does not support touch.

The touch library offers a low-level interface, which enables script authors to develop scripts that run on all platforms equally. It also places the effort on the script writer to design and test the script for all different platforms if platform compatibility is desired.

## 2.1 Overview

The following will give an overview about system features and behavior that script authors need to be aware of to write successful scripts for touch platforms and scripts working well across all TI-Nspire™ platforms.

### 2.1.1 On-Screen Keyboard and Screen Resize Behavior

The TI-Nspire™ software features two keyboards - ABC and Function keyboard. The user can switch between both keyboards. The default keyboard for the scripting environment is the ABC keyboard.

There are different keyboard modes that might be supported on each touch platform - docked, undocked, and split keyboard. In any mode, no resize event will be sent to the script. If the keyboard is docked, the TI-Nspire™ platform will allow the user to pan the screen allowing access to content behind the keyboard - see setScrollHeight() for controlling scrolling by the script while a docked keyboard is onscreen. The new on.keyboardUp() event handler supports the script with the overlapping height of the on-screen keyboard.

Touch platforms usually support undocked and split on-screen keyboards to be panned; therefore, panning of the script is not needed.

### 2.1.2 Event Handling

All event handling is described Chapter 8. There is no change for touch platforms in Introduced in platform.apiLevel = '2.2' except for two new handlers, on-screen keyboard up and down detection --- see on.keyboardUp(keyboardOverlapHeight) and on.keyboardDown() event handler.

Please see Table 2.1 for the mapping between touch gestures and the existing event handlers.

Table 2.1: Gesture to event handler mapping

| Gesture | "on" handler | Comment |
|---|---|---|
| Single Tap | on.mouseDown() on.mouseUp() | It should be noted that the gesture recognizer adds a small delay between lifting the finger from the screen and sending the mouseUp event. |
| Double Tap | on.mouseDown() on.mouseUp() on.mouseDown() on.mouseUp() | Likewise due to the gesture recognizer the first mouseUp is received after the second tap is complete. The following down and up are send immediately. |
| Pan | on.mouseDown() on.mouseMove()'s ... on.mouseUp() | Same behavior as on a desktop platform when pressing the mouse button, dragging the mouse and releasing the mouse button again. When running on a non-touch platform, on.mouseMove() can be received while the mouse button is not pressed. |

<!-- p. 20 -->

| Long Press Move | on.mouseDown() on.mouseMove()'s on.mouseUp() | Same behavior as pan. There is no differentiation possible from the script |
|---|---|---|
| Other Gestures | on.mouseDown() [on.mouseMove()'s] on.mouseUp() | Will reliably generate a on.mouseDown() and on.mouseUp() event. One or multiple on.mouseMove() might be send. Multi-finger gestures will report coordinates below or between the fingers. |

Note: The behavior of the mapping described in Table 2.1 is slightly different for mouse handler registered with D2Editor:registerFilter(). In case of single and double tap will the first on.mouseDown() event be received after the gesture is fully recognized and the finger lifted up from the screen. Similar is true for the pan and long press gesture. The on.mouseDown() event is send when either the finger starts moving or the stays without moving for a particular time.

Another important aspect related to event handling is the return value of an event handler. The main use case in platform.apiLevel = '2.0' for event handler return values has been lter event handler registered for a 2D Editor - see D2Editor:registerFilter(). Every event handler may return a boolean to indicate if the event has been handled (true) or ignored (false). If an event handler does not return explicitly a value, the value will default to true. In the context of touch and on-screen keyboard, the return value of mouseDown while the keyboard is up plays an important role and can disturb the user experience when used incorrectly. While the keyboard is up, the user can pan the screen to see content behind the keyboard. If mouseDown returns true, or has no explicit return statement, the user will be prevented from panning the screen.
