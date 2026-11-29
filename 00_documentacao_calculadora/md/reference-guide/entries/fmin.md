---
id: "reference-guide/entries/fmin"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > fMin()"
paginas: [77]
palavras_chave: ["fMin()", "fMax()", "min()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/fmax.md"
proximo: "reference-guide/entries/for.md"
---

<!-- p. 77 -->

# fMin()

fMin(Expr, Var) ⇒ Boolean expression

fMin(Expr, Var,lowBound)

fMin(Expr, Var,lowBound,upBound)

fMin(Expr, Var) | lowBound≤Var≤upBound

Returns a Boolean expression specifying candidate values of Var that minimize Expr or locate its greatest lower bound.

You can use the constraint ("|") operator to restrict the solution interval and/or specify other constraints.

For the Approximate setting of the Auto or Approximate mode, fMin() iteratively searches for one approximate local minimum. This is often faster, particularly if you use the "|" operator to constrain the search to a relatively small interval that contains exactly one local minimum.

Note: See also fMax() and min().

Catalog > [Catalog]

![p0077_i01.png](../../assets/reference-guide/p0077_i01.png)

*(exemplo não transcrito)*
