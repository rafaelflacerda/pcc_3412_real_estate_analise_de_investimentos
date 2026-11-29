---
id: "reference-guide/entries/iffn"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > ifFn()"
paginas: [94, 95]
palavras_chave: ["ifFn()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/if.md"
proximo: "reference-guide/entries/imag.md"
---

<!-- p. 94 -->

# ifFn()

ifFn(BooleanExpr,Value_If_true [,Value_If_false [,Value_If_unknown]]) ⇒ expression, list, or matrix

Evaluates the boolean expression BooleanExpr (or each element from BooleanExpr ) and produces a result based on the following rules:

- BooleanExpr can test a single value, a list, or a matrix.

- If an element of BooleanExpr evaluates to true, returns the corresponding element from Value_ If_true.

- If an element of BooleanExpr evaluates to false, returns the corresponding element from Value_ If_false. If you omit Value_If_false, returns undef.

- If an element of BooleanExpr is neither true nor false, returns the corresponding element Value_If_ unknown. If you omit Value_If_ unknown, returns undef.

- If the second, third, or fourth argument of the ifFn() function is a

<!-- p. 95 -->

single expression, the Boolean test is applied to every position in BooleanExpr.

Note: If the simplified BooleanExpr statement involves a list or matrix, all other list or matrix arguments must have the same dimension(s), and the result will have the same dimension(s).

<!-- p. 94 -->

Catalog > [Catalog]

![p0094_i02.png](../../assets/reference-guide/p0094_i02.png)

*(exemplo não transcrito)*

Test value of 1 is less than 2.5, so its corresponding

Value_If_True element of 5 is copied to the result list.

Test value of 2 is less than 2.5, so its corresponding

Value_If_True element of 6 is copied to the result list.

Test value of 3 is not less than 2.5, so its corresponding Value_If_False element of 10 is copied to the result list.

![p0094_i03.png](../../assets/reference-guide/p0094_i03.png)

*(exemplo não transcrito)*

Value_If_true is a single value and corresponds to any selected position.

<!-- p. 95 -->

Catalog > [Catalog]

![p0095_i01.png](../../assets/reference-guide/p0095_i01.png)

*(exemplo não transcrito)*

Value_If_false is not specified. Undef is used.

![p0095_i02.png](../../assets/reference-guide/p0095_i02.png)

*(exemplo não transcrito)*

One element selected from Value_If_true. One element selected from Value_If_ unknown.
