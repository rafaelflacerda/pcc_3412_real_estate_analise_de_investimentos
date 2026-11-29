---
id: "reference-guide/entries/mod"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > mod()"
paginas: [120]
palavras_chave: ["mod()", "remain()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/mirr.md"
proximo: "reference-guide/entries/mrow.md"
---

<!-- p. 120 -->

# mod()

mod(Expr1, Expr2) ⇒ expression  
mod(List1, List2) ⇒ list

mod(Matrix1, Matrix2) ⇒ matrix

Returns the first argument modulo the second argument as defined by the identities:

mod(x,0) = x mod(x,y) = x - y floor(x/y)

When the second argument is non-zero, the result is periodic in that argument. The result is either zero or has the same sign as the second argument.

If the arguments are two lists or two matrices, returns a list or matrix containing the modulo of each pair of corresponding elements.

Note: See also remain(), page 150

Catalog > [Catalog]

![p0120_i01.png](../../assets/reference-guide/p0120_i01.png)

*(exemplo não transcrito)*
