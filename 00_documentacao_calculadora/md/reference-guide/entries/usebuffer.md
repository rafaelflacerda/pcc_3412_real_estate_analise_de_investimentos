---
id: "reference-guide/entries/usebuffer"
manual: "TI-Nspire CAS Reference Guide"
caminho: "TI-Nspire™ CX II - Draw Commands > UseBuffer"
paginas: [256]
palavras_chave: ["UseBuffer", "Catalog > CXII"]
categoria: "Catalog >"
anterior: "reference-guide/entries/setwindow.md"
proximo: null
---

<!-- p. 256 -->

# UseBuffer

UseBuffer

Draw to an off screen graphics buffer instead of screen (to increase performance)

This command is used in conjunction with PaintBuffer to increase the speed of display on the screen when the program generates multiple graphical objects.

With UseBuffer, all the graphics are displayed only after the next PaintBuffer command is executed.

UseBuffer only needs to be called once in the program i.e. every use of PaintBuffer does not need a corresponding UseBuffer

See Also: PaintBuffer

Catalog > CXII [Catalog]

UseBuffer

For n,1,10

x:=randInt(0,300)

y:=randInt(0,200)

radius:=randInt(10,50)

Wait 0.5

DrawCircle x,y,radius

EndFor

PaintBuffer

This program will display all the 10 circles at once.

If the "UseBuffer" command is removed, each circle will be displayed as it is drawn.
