---
id: "reference-guide/entries/centraldiff"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > centralDiff()"
paginas: [25]
palavras_chave: ["centralDiff()", "avgRC()", "d()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/ceiling.md"
proximo: "reference-guide/entries/cfactor.md"
---

<!-- p. 25 -->

# centralDiff()

centralDiff(Expr1,Var [=Value][,Step]) ⇒ expression

centralDiff(Expr1,Var [,Step])|Var=Value ⇒ expression

centralDiff(Expr1,Var [=Value][,List]) ⇒ list

centralDiff(List1,Var [=Value][,Step]) ⇒ list

centralDiff(Matrix1,Var [=Value] [,Step]) ⇒ matrix

Returns the numerical derivative using the central difference quotient formula.

When Value is specified, it overrides any prior variable assignment or any current "|" substitution for the variable.

Step is the step value. If Step is omitted, it defaults to 0.001.

When using List1 or Matrix1, the operation gets mapped across the values in the list or across the matrix elements.

Note: See also avgRC() and d().

Catalog > [Catalog]

![p0025_i03.png](../../assets/reference-guide/p0025_i03.png)

*(exemplo não transcrito)*
