---
id: "reference-guide/entries/d-derivative"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Symbols > d() (derivative)"
paginas: [226, 227]
palavras_chave: ["d() (derivative)", "d()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/append.md"
proximo: "reference-guide/entries/integral-2.md"
---

<!-- p. 226 -->

# d() (derivative)

d(Expr1, Var[, Order]) ⇒ expression

d(List1, Var[, Order]) ⇒ list

d(Matrix1,Var[, Order]) ⇒ matrix

Returns the first derivative of the first argument with respect to variable Var.

Order, if included, must be an integer. If the order is less than zero, the result will be an anti-derivative.

Note: You can insert this function from the keyboard by typing derivative (...).

d() does not follow the normal evaluation mechanism of fully simplifying its arguments and then applying the function definition to these fully simplified arguments. Instead, d() performs the following steps:

1. Simplify the second argument only to the extent that it does not lead to a non-variable.

2. Simplify the first argument only to the extent that it does recall any

<!-- p. 227 -->

stored value for the variable determined by step 1.

3. Determine the symbolic derivative of the result of step 2 with respect to the variable from step 1.

If the variable from step 1 has a stored value or a value specified by the constraint ("|") operator, substitute that value into the result from step 3.

Note: See also First derivative, page 5; Second derivative, page 6; or Nth derivative, page 6.

<!-- p. 226 -->

Catalog > [Catalog]

![p0226_i03.png](../../assets/reference-guide/p0226_i03.png)

*(exemplo não transcrito)*

<!-- p. 227 -->

Catalog > [Catalog]
