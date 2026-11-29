---
id: "reference-guide/entries/npr"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > nPr()"
paginas: [130, 131]
palavras_chave: ["nPr()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/not.md"
proximo: "reference-guide/entries/npv.md"
---

<!-- p. 130 -->

# nPr()

nPr(Expr1, Expr2) ⇒ expression

For integer Expr1 and Expr2 with Expr1 ≥ Expr2 ≥ 0, nPr() is the number of permutations of Expr1 things taken Expr2 at a time. Both arguments can be integers or symbolic expressions.

nPr(Expr, 0 ⇒ 1

nPr(Expr, negInteger) ⇒ 1 / ((Expr+1)· (Expr+2) ... (expression-negInteger))

nPr(Expr, posInteger) ⇒ Expr· (Expr-1) ... (Expr-posInteger+1)

nPr(Expr, nonInteger) ⇒ Expr! / (Expr-nonInteger)!

nPr(List1, List2) ⇒ list

Returns a list of permutations based on the corresponding element pairs in the two lists. The arguments must be the same size list.

<!-- p. 131 -->

nPr(Matrix1, Matrix2) ⇒ matrix

Returns a matrix of permutations based on the corresponding element pairs in the two matrices. The arguments must be the same size matrix.

<!-- p. 130 -->

Catalog > [Catalog]

![p0130_i02.png](../../assets/reference-guide/p0130_i02.png)

*(exemplo não transcrito)*

![p0130_i03.png](../../assets/reference-guide/p0130_i03.png)

*(exemplo não transcrito)*

<!-- p. 131 -->

Catalog > [Catalog]

![p0131_i01.png](../../assets/reference-guide/p0131_i01.png)

*(exemplo não transcrito)*
