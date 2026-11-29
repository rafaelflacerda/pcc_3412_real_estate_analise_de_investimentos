---
id: "reference-guide/entries/texpand"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > tExpand()"
paginas: [192]
palavras_chave: ["tExpand()", "tCollect()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/tcollect.md"
proximo: "reference-guide/entries/text.md"
---

<!-- p. 192 -->

# tExpand()

tExpand(Expr1) ⇒ expression

Returns an expression in which sines and cosines of integer-multiple angles, angle sums, and angle differences are expanded. Because of the identity (sin (x))2+(cos(x))2=1, there are many possible equivalent results. Consequently, a result might differ from a result shown in other publications.

Sometimes tExpand() will accomplish your goals when the default trigonometric simplification does not. tExpand() tends to reverse transformations done by tCollect(). Sometimes applying tCollect() to a result from tExpand(), or vice versa, in two separate steps simplifies an expression.

Note: Degree-mode scaling by π/180 interferes with the ability of tExpand() to recognize expandable forms. For best results, tExpand() should be used in Radian mode.

Catalog > [Catalog]

![p0192_i01.png](../../assets/reference-guide/p0192_i01.png)

*(exemplo não transcrito)*
