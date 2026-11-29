---
id: "reference-guide/entries/paintbuffer"
manual: "TI-Nspire CAS Reference Guide"
caminho: "TI-Nspire™ CX II - Draw Commands > PaintBuffer"
paginas: [252]
palavras_chave: ["PaintBuffer", "Catalog > CXII"]
categoria: "Catalog >"
anterior: "reference-guide/entries/getplatform.md"
proximo: "reference-guide/entries/plotxy.md"
---

<!-- p. 252 -->

# PaintBuffer

PaintBuffer

Paint graphics buffer to screen

This command is used in conjunction with UseBuffer to increase the speed of display on the screen when the program generates multiple graphical objects.

See Also: UseBuffer

Catalog > CXII [Catalog]

UseBuffer For n,1,10 x:=randInt(0,300) y:=randInt(0,200) radius:=randInt(10,50) Wait 0.5 DrawCircle x,y,radius EndFor PaintBuffer This program will display all the 10 circles at once. If the "UseBuffer" command is removed, each circle will be displayed as it is drawn.
