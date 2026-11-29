---
id: "reference-guide/entries/seqgen"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > seqGen()"
paginas: [164, 165]
palavras_chave: ["seqGen()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/seq.md"
proximo: "reference-guide/entries/seqn.md"
---

<!-- p. 164 -->

# seqGen()

seqGen(Expr, Var, depVar, {Var0, VarMax}[, ListOfInitTerms

[, VarStep[, CeilingValue]]]) ⇒ list

Generates a list of terms for sequence depVar(Var)=Expr as follows: Increments independent variable Var from Var0 through VarMax by VarStep, evaluates depVar(Var) for corresponding values of Var using the Expr formula and ListOfInitTerms, and returns the results as a list.

seqGen(ListOrSystemOfExpr, Var, ListOfDepVars, {Var0, VarMax} [ , MatrixOfInitTerms[, VarStep[, CeilingValue]]]) ⇒ matrix

Generates a matrix of terms for a system (or list) of sequences ListOfDepVars (Var)=ListOrSystemOfExpr as follows: Increments independent variable Var from Var0 through VarMax by VarStep, evaluates ListOfDepVars(Var) for corresponding values of Var using ListOrSystemOfExpr formula and MatrixOfInitTerms, and returns the results as a matrix.

<!-- p. 165 -->

The original contents of Var are unchanged after seqGen() is completed.

The default value for VarStep = 1.

<!-- p. 164 -->

Catalog > [Catalog]

Generate the first 5 terms of the sequence u (n) = u(n-1)2/2, with u(1)=2 and VarStep=1.

![p0164_i03.png](../../assets/reference-guide/p0164_i03.png)

*(exemplo não transcrito)*

Example in which Var0=2:

![p0164_i04.png](../../assets/reference-guide/p0164_i04.png)

*(exemplo não transcrito)*

Example in which initial term is symbolic:

![p0164_i05.png](../../assets/reference-guide/p0164_i05.png)

*(exemplo não transcrito)*

System of two sequences:

<!-- p. 165 -->

Catalog > [Catalog]

![p0165_i01.png](../../assets/reference-guide/p0165_i01.png)

*(exemplo não transcrito)*

Note: The Void (_) in the initial term matrix above is used to indicate that the initial term for u1(n) is calculated using the explicit sequence formula u1(n)=1/n.
