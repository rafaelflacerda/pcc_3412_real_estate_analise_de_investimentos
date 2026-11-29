---
id: "reference-guide/entries/fmax"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > fMax()"
paginas: [76, 77]
palavras_chave: ["fMax()", "fMin()", "max()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/floor.md"
proximo: "reference-guide/entries/fmin.md"
---

<!-- p. 76 -->

# fMax()

fMax(Expr, Var) ⇒ Boolean expression

fMax(Expr, Var,lowBound)

fMax(Expr, Var,lowBound,upBound)

fMax(Expr, Var) | lowBound≤Var≤upBound

Returns a Boolean expression specifying candidate values of Var that maximize Expr or locate its least upper bound.

You can use the constraint ("|") operator to restrict the solution interval and/or specify other constraints.

<!-- p. 77 -->

For the Approximate setting of the Auto or Approximate mode, fMax() iteratively searches for one approximate local maximum. This is often faster, particularly if you use the "|" operator to constrain the search to a relatively small interval that contains exactly one local maximum.

Note: See also fMin() and max().

<!-- p. 76 -->

Catalog > [Catalog]

![p0076_i03.png](../../assets/reference-guide/p0076_i03.png)

*(exemplo não transcrito)*

![p0076_i04.png](../../assets/reference-guide/p0076_i04.png)

*(exemplo não transcrito)*

<!-- p. 77 -->

Catalog > [Catalog]
