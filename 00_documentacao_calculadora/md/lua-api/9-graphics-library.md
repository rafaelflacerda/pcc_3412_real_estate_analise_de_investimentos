---
id: "lua-api/9-graphics-library"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 9 Graphics Library + 9.1 clipRect + 9.2 drawArc + 9.3 drawImage + 9.4 drawLine + 9.5 drawPolyLine + 9.6 drawRect + 9.7 drawString + 9.8 fillArc + 9.9 fillPolygon + 9.10 fillRect + 9.11 getStringHeight + 9.12 getStringWidth + 9.13 setColorRGB + 9.14 setFont + 9.15 setPen"
paginas: [45, 46, 47]
palavras_chave: ["Chapter 9 Graphics Library", "9.1 clipRect", "9.2 drawArc", "9.3 drawImage", "9.4 drawLine", "9.5 drawPolyLine", "9.6 drawRect", "9.7 drawString", "9.8 fillArc", "9.9 fillPolygon", "9.10 fillRect", "9.11 getStringHeight"]
anterior: "lua-api/8.23-getsymbollist.md"
proximo: "lua-api/10-image-library.md"
---

<!-- p. 45 -->

# Chapter 9 Graphics Library

A graphics context is a module that has a handle to the script's graphics output window and a library of graphics routines that are used to draw on the window. A graphics context is supplied to the script on.paint event handler each time the window needs to be redrawn.

The graphics context employs a pixel-based coordinate system with the origin in the upper left corner of the drawing window.

## 9.1 clipRect

```
gc:clipRect(op[, x, [y, [width, [height]]]])
```

Sets the clipping rectangle for subsequent graphics operations.

Parameter op takes one of the strings "set," "reset," "intersect," or "null".

| Operation | Description |
|---|---|
| reset | Sets the clipping rectangle to include the entire window. The remaining parameters are ignored and can be left out. |
| set | Sets the clipping rectangle to the x, y coordinates with the specified width and height. Unspecified parameters default to the system window location and size. |
| intersect | Removed in platform.apilevel = '2.0'. |
| null | Sets the clipping rectangle to empty. All subsequent graphics commands are ignored. |

Typically the "set" operation is called before drawing, such as for a text string. It is important to call the "reset" operation after drawing the last clipped graphic so that you do not leave a lingering clipping rectangle as a side effect.

Introduced in platform.apiLevel = '1.0'

## 9.2 drawArc

```
gc:drawArc(x, y, width, height, startAngle, arcAngle)
```

Draws an arc in the rectangle with upper left corner (x,y) and pixel width and height. Both the width and height must be ≥ 0. The arc is drawn beginning at startAngle degrees and continues for endAngle degrees. Zero degrees points to the right, and 90 degrees points up (standard mathematical practice but worth mentioning since the y axis is inverted).

To draw a circle, the width and height must be equal in length, and the start and end angles must be 0 and 360. If the width and height are different lengths, this routine draws an oval.

Introduced in platform.apiLevel = '1.0'

## 9.3 drawImage

```
gc:drawImage(imageHandle, x, y)
```

Draws an image at (x, y). The image must have been created by a previous call to image.new(...).

Introduced in platform.apiLevel = '1.0'

<!-- p. 46 -->

## 9.4 drawLine

```
gc:drawLine(x1, y1, x2, y2)
```

Draws a line from (x1,y1) to (x2,y2).

Introduced in platform.apiLevel = '1.0'

## 9.5 drawPolyLine

```
gc:drawPolyLine({x1, y1, x2, y2, ..., xn, yn})
```

Draws a series of lines connecting the (x, y) points. The polygon is not closed automatically. The first x-y coordinate pair must be repeated at the end of the array of points to draw a closed polygon.

Introduced in platform.apiLevel = '1.0'

## 9.6 drawRect

```
gc:drawRect(x, y, width, height)
```

Draws a rectangle at (x, y) with the given pixel width and height. Both width and height must be ≥ 0.

Introduced in platform.apiLevel = '1.0'

## 9.7 drawString

```
gc:drawString("text", x, y [,vertalignment])
```

Draws text on the window beginning at pixel location (x,y). Vertical alignment may be "baseline", "bottom", "middle", or "top". This aligns the text in the height of the characters' bounding rectangle.

Prior to platform.apiLevel = '2.3' "none" was used to specify unspecified alignment. The vertical alignment "none" has been deprecated. Specifying no alignment defaults to "top" and so does "none".

Returns the x pixel position after the text.

Introduced in platform.apiLevel = '1.0'

Extended in platform.apiLevel = '2.3'

## 9.8 fillArc

```
gc:fillArc(x, y, width, height, startAngle, endAngle)
```

Fills an arc with the preset color. Both width and height must be ≥ 0. See setColorRGB to set the fill color.

Introduced in platform.apiLevel = '1.0'

## 9.9 fillPolygon

```
gc:fillPolygon({x1, y1, x2, y2, ... xn, yn})
```

Fills a polygon with the preset color. The array of points bounds the polygon. To set the fill color, see setColorRGB.

Introduced in platform.apiLevel = '1.0'

<!-- p. 47 -->

## 9.10 fillRect

```
gc:fillRect(x, y, width, height)
```

Fills a rectangle with the preset color. Both the width and height must be ≥ 0. To set the fill color, see setColorRGB.

Introduced in platform.apiLevel = '1.0'

## 9.11 getStringHeight

```
gc:getStringHeight("text")
```

Returns the pixel height of the text. The pixel height is determined by the font setting previously set by a call to setFont.

Introduced in platform.apiLevel = '1.0'

## 9.12 getStringWidth

```
gc:getStringWidth("text")
```

Returns the pixel width of text. The pixel width is calculated using the font setting previously set by a call to setFont.

Introduced in platform.apiLevel = '1.0'

## 9.13 setColorRGB

```
gc:setColorRGB(red, green, blue)
```

```
gc:setColorRGB(0xRRGGBB) -- API Level > '1.0'
```

Sets the color for subsequent draw and fill routines. The red, green, and blue components of the color are values in the range of 0 to 255. Black is 0,0,0 and white is 255,255,255. Alternately, a single value can be passed in. The components of this single value are blue + 255 * (green + 255 * red).

Introduced in platform.apiLevel = '1.0'

Extended in platform.apiLevel = '2.0'

## 9.14 setFont

```
gc:setFont(family, style, size)
```

Sets the font for drawing text and measuring text size. Family may be "sansserif" or "serif". Style may be "r" for regular, "b" for bold, "i" for italic, or "bi" for bold italic.

The point size of the font is restricted on the TI-Nspire™ CX and older handhelds. Choose one of these sizes: 7, 9, 10, 11, 12, or 24. Any font size supported by Windows® or Mac OS® can be used on the desktop software.

Returns the font family, style, and size previously in effect.

Introduced in platform.apiLevel = '1.0'

## 9.15 setPen

```
gc:setPen([thickness[, style]])
```

Sets the pen for drawing lines and borders. Thickness may be "thin", "medium", or "thick". If the thickness is not specified, it defaults to "thin". The style can be "smooth", "dotted", or "dashed". If the style is not specified, it defaults to "smooth".

Introduced in platform.apiLevel = '1.0'
