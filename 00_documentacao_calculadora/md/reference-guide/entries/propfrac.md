---
id: "reference-guide/entries/propfrac"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > propFrac()"
paginas: [143, 144]
palavras_chave: ["propFrac()", "expand()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/product.md"
proximo: "reference-guide/entries/qr.md"
---

<!-- p. 143 -->

# propFrac()

propFrac(Expr1[, Var]) ⇒ expression

propFrac(rational_number) returns rational_number as the sum of an integer and a fraction having the same sign and a greater denominator magnitude than numerator magnitude.

propFrac(rational_expression,Var) returns the sum of proper ratios and a polynomial with respect to Var. The degree of Var in the denominator exceeds the degree of Var in the numerator in each proper ratio. Similar powers of Var are collected. The terms and their factors are sorted with Var as the main variable.

If Var is omitted, a proper fraction expansion is done with respect to the most main variable. The coefficients of the polynomial part are then made proper with respect to their most main variable first and so on.

For rational expressions, propFrac() is a faster but less extreme alternative to expand().

<!-- p. 144 -->

You can use the propFrac() function to represent mixed fractions and demonstrate addition and subtraction of mixed fractions.

<!-- p. 143 -->

Catalog > [Catalog]

![p0143_i03.png](../../assets/reference-guide/p0143_i03.png)

*(exemplo não transcrito)*

![p0143_i04.png](../../assets/reference-guide/p0143_i04.png)

*(exemplo não transcrito)*

<!-- p. 144 -->

Catalog > [Catalog]

![p0144_i01.png](../../assets/reference-guide/p0144_i01.png)

*(exemplo não transcrito)*
