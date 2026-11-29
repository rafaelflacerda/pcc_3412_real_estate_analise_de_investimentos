---
id: "reference-guide/entries/setwindow"
manual: "TI-Nspire CAS Reference Guide"
caminho: "TI-Nspire™ CX II - Draw Commands > SetWindow"
paginas: [254, 255]
palavras_chave: ["SetWindow", "Catalog > CXII"]
categoria: "Catalog >"
anterior: "reference-guide/entries/setpen.md"
proximo: "reference-guide/entries/usebuffer.md"
---

<!-- p. 254 -->

# SetWindow

SetWindow

xMin, xMax, yMin, yMax

Establishes a logical window that maps to the graphics drawing area. All parameters are required.

If the part of drawn object is outside the window, the output will be clipped (not shown) and no error message is displayed.

<!-- p. 255 -->

If xmin is greater than or equal to xmax or ymin is greater than or equal to ymax, an error message is shown.

Any objects drawn before a SetWindow command will not be re-drawn in the new configuration.

To reset the window parameters to the default, use:

SetWindow 0,0,0,0

<!-- p. 254 -->

Catalog > CXII [Catalog]

SetWindow 0,160,0,120

will set the output window to have 0,0 in the bottom left corner with a width of 160 and a height of 120

DrawLine 0,0,100,100

SetWindow 0,160,0,120

SetPen 3,3

DrawLine 0,0,100,100

<!-- p. 255 -->

Catalog > CXII [Catalog]

![p0255_i01.png](../../assets/reference-guide/p0255_i01.png)

*(exemplo não transcrito)*
