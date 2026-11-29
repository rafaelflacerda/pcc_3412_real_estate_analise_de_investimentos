---
id: "reference-guide/ti-nspiretm-cx-ii-draw-commands/default-view-and-settings"
manual: "TI-Nspire CAS Reference Guide"
caminho: "TI-Nspire™ CX II - Draw Commands > Default View and Settings + Graphics Screen Errors Messages + Invalid Commands While in Graphics Mode"
paginas: [243, 244]
palavras_chave: ["Default View and Settings", "Graphics Screen Errors Messages", "Invalid Commands While in Graphics Mode"]
anterior: "reference-guide/ti-nspiretm-cx-ii-draw-commands/ti-nspiretm-cx-ii-draw-commands.md"
proximo: "reference-guide/empty-void-elements/empty-void-elements.md"
---

<!-- p. 243 -->

# Default View and Settings

- The status icons in the top bar (battery status, press-to-test status, network indicator etc.) will not be visible while a graphics program is running.

- Default drawing color: Black (0,0,0)

- Default pen style - normal, smooth

- Thickness: 1 (thin), 2 (normal), 3 (thickest)

- Style: 1 (smooth), 2 (dotted), 3 (dashed)

- All drawing commands will use the current color and pen settings; either default values or those which were set via TI-Basic commands.

- Text font is fixed and cannot be changed.

- Any output to the graphics screen will be drawn within a clipping window which is the size of the graphics screen drawing area. Any drawn output that extends outside of this clipped graphics screen drawing area will not be drawn. No error message will be displayed.

- All x,y coordinates specified for drawing commands are defined such that 0,0 is at the top left corner of the graphics screen drawing area.

- Exceptions:

- DrawText uses the coordinates as the bottom left corner of the bounding box for the text.

- SetWindow uses the bottom left corner of the screen

- All parameters for the commands can be provided as expressions that evaluate to a number which is then rounded to the nearest integer.

<!-- p. 244 -->

## Graphics Screen Errors Messages

If the validation fails, an error message will display.

Error Message

Description

View

![p0244_i01.png](../../assets/reference-guide/p0244_i01.png)

Error

Syntax

If the syntax checker finds any syntax errors, it displays an error message and tries to position the cursor near the first error so you can correct it.

![p0244_i02.png](../../assets/reference-guide/p0244_i02.png)

Error

Too few arguments

The function or command is missing one or more arguments

![p0244_i03.png](../../assets/reference-guide/p0244_i03.png)

Error

Too many arguments

The function or command contains and excessive number of arguments and cannot be evaluated.

![p0244_i04.png](../../assets/reference-guide/p0244_i04.png)

Error

Invalid data type

An argument is of the wrong data type.

## Invalid Commands While in Graphics Mode

Some commands are not allowed once the program switches to graphics mode. If these commands are encountered while in graphics mode and error will be displayed and the program will be terminated.

| Disallowed Command | Error Message |
|---|---|
| Request | Request cannot be executed in graphics mode |
| RequestStr | RequestStr cannot be executed in graphics mode |
| Text | Text cannot be executed in graphics mode |

The commands that print text to the calculator - disp and dispAt - will be supported commands in the graphics context. The text from these commands will be sent to the Calculator screen (not on Graphics) and will be visible after the program exits and the system switches back to the Calculator app
