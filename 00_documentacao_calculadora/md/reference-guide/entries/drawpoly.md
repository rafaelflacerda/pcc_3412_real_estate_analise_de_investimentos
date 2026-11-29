---
id: "reference-guide/entries/drawpoly"
manual: "TI-Nspire CAS Reference Guide"
caminho: "TI-Nspire™ CX II - Draw Commands > DrawPoly"
paginas: [247]
palavras_chave: ["DrawPoly", "Catalog > CXII"]
categoria: "Catalog >"
anterior: "reference-guide/entries/drawline.md"
proximo: "reference-guide/entries/drawrect.md"
---

<!-- p. 247 -->

# DrawPoly

The commands have two variants:

DrawPoly xlist, ylist

or

DrawPoly x1, y1, x2, y2, x3, y3...xn, yn

Note: DrawPoly xlist, ylist Shape will connect x1, y1 to x2, y2, x2, y2 to x3, y3 and so on.

Note: DrawPoly x1, y1, x2, y2, x3, y3...xn, yn xn, yn will NOT be automatically connected to x1, y1.

Expressions that evaluate to a list of real floats xlist, ylist

Expressions that evaluate to a single real float x1, y1...xn, yn = coordinates for vertices of polygon

Note: DrawPoly: Input size dimensions (width/height) relative to drawn lines.

The lines are drawn in a bounding box around the specified coordinate and dimensions such that the actual size of the drawn polygon will be larger than the width and height.

See Also: FillPoly

Catalog > CXII [Catalog]

xlist:={0,200,150,0}

ylist:={10,20,150,10}

DrawPoly xlist,ylist

![p0247_i02.png](../../assets/reference-guide/p0247_i02.png)

*(exemplo não transcrito)*

DrawPoly 0,10,200,20,150,150,0,10

![p0247_i03.png](../../assets/reference-guide/p0247_i03.png)

*(exemplo não transcrito)*
