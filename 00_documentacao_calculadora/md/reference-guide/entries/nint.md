---
id: "reference-guide/entries/nint"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > nInt()"
paginas: [126, 127]
palavras_chave: ["nInt()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/nfmin.md"
proximo: "reference-guide/entries/nom.md"
---

<!-- p. 126 -->

# nInt()

nInt(Expr1, Var, Lower, Upper) ⇒ expression

<!-- p. 127 -->

If the integrand Expr1 contains no variable other than Var, and if Lower and Upper are constants, positive ∞, or negative ∞, then nInt() returns an approximation of ∫(Expr1, Var, Lower, Upper). This approximation is a weighted average of some sample values of the integrand in the interval Lower<Var<Upper.

The goal is six significant digits. The adaptive algorithm terminates when it seems likely that the goal has been achieved, or when it seems unlikely that additional samples will yield a worthwhile improvement.

A warning is displayed ("Questionable accuracy") when it seems that the goal has not been achieved.

Nest nInt() to do multiple numeric integration. Integration limits can depend on integration variables outside them.

Note: See also ∫(), page 223.

<!-- p. 126 -->

Catalog > [Catalog]

![p0126_i03.png](../../assets/reference-guide/p0126_i03.png)

*(exemplo não transcrito)*

<!-- p. 127 -->

Catalog > [Catalog]

![p0127_i01.png](../../assets/reference-guide/p0127_i01.png)

*(exemplo não transcrito)*

![p0127_i02.png](../../assets/reference-guide/p0127_i02.png)

*(exemplo não transcrito)*
