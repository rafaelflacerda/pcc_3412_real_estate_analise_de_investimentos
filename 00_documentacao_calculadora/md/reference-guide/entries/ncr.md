---
id: "reference-guide/entries/ncr"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > nCr()"
paginas: [124, 125]
palavras_chave: ["nCr()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/nand.md"
proximo: "reference-guide/entries/nderivative.md"
---

<!-- p. 124 -->

# nCr()

nCr(Expr1, Expr2) ⇒ expression

For integer Expr1 and Expr2 with Expr1 ≥ Expr2 ≥ 0, nCr() is the number of combinations of Expr1 things taken Expr2 at a time. (This is also known as a binomial coefficient.) Both arguments can be integers or symbolic expressions.

```
nCr(Expr, 0) ⇒ 1
nCr(Expr, negInteger) ⇒ 0
nCr(Expr, posInteger) ⇒ Expr·
(Expr-1) ... (Expr-posInteger+1) /
posInteger!
nCr(Expr, nonInteger) ⇒ expression! /
((Expr-nonInteger)!·nonInteger!)
nCr(List1, List2) ⇒ list
```

<!-- p. 125 -->

Returns a list of combinations based on the corresponding element pairs in the two lists. The arguments must be the same size list.

nCr(Matrix1, Matrix2) ⇒ matrix

Returns a matrix of combinations based on the corresponding element pairs in the two matrices. The arguments must be the same size matrix.

<!-- p. 124 -->

Catalog > [Catalog]

![p0124_i02.png](../../assets/reference-guide/p0124_i02.png)

*(exemplo não transcrito)*

![p0124_i03.png](../../assets/reference-guide/p0124_i03.png)

*(exemplo não transcrito)*

<!-- p. 125 -->

Catalog > [Catalog]

![p0125_i01.png](../../assets/reference-guide/p0125_i01.png)

*(exemplo não transcrito)*
