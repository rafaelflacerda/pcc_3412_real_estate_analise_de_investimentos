---
id: "reference-guide/entries/taylor"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > taylor()"
paginas: [191]
palavras_chave: ["taylor()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/tanh-1.md"
proximo: "reference-guide/entries/tcdf.md"
---

<!-- p. 191 -->

# taylor()

taylor(Expr1, Var, Order[, Point]) ⇒ expression

Returns the requested Taylor polynomial. The polynomial includes non-zero terms of integer degrees from zero through Order in (Var minus Point). taylor() returns itself if there is no truncated power series of this order, or if it would require negative or fractional exponents. Use substitution and/or temporary multiplication by a power of (Var minus Point) to determine more general power series.

Point defaults to zero and is the expansion point.

Catalog > [Catalog]

![p0191_i01.png](../../assets/reference-guide/p0191_i01.png)

*(exemplo não transcrito)*
