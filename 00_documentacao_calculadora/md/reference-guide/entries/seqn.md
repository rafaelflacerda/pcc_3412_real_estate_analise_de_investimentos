---
id: "reference-guide/entries/seqn"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > seqn()"
paginas: [165]
palavras_chave: ["seqn()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/seqgen.md"
proximo: "reference-guide/entries/series.md"
---

<!-- p. 165 -->

# seqn()

seqn(Expr(u, n[, ListOfInitTerms[, nMax[, CeilingValue]]]) ⇒ list

Generates a list of terms for a sequence u(n)=Expr(u, n) as follows: Increments n from 1 through nMax by 1, evaluates u (n) for corresponding values of n using the Expr(u, n) formula and ListOfInitTerms, and returns the results as a list.

seqn(Expr(n[, nMax[, CeilingValue]]) ⇒ list

Generates a list of terms for a non-recursive sequence u(n)=Expr(n) as follows: Increments n from 1 through nMax by 1, evaluates u(n) for corresponding values of n using the Expr (n) formula, and returns the results as a list.

If nMax is missing, nMax is set to 2500

If nMax=0, nMax is set to 2500

Note: seqn() calls seqGen( ) with n0=1 and nstep =1

Catalog > [Catalog]

Generate the first 6 terms of the sequence u (n) = u(n-1)/2, with u(1)=2.

![p0165_i02.png](../../assets/reference-guide/p0165_i02.png)

*(exemplo não transcrito)*

![p0165_i03.png](../../assets/reference-guide/p0165_i03.png)

*(exemplo não transcrito)*
