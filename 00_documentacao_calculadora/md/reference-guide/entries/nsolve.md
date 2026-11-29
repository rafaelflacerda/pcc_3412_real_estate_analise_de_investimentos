---
id: "reference-guide/entries/nsolve"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > nSolve()"
paginas: [131, 132]
palavras_chave: ["nSolve()", "solve()", "zeros()", "cSolve()", "cZeros()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/npv.md"
proximo: "reference-guide/entries/onevar.md"
---

<!-- p. 131 -->

# nSolve()

nSolve(Equation,Var[=Guess]) ⇒ number or error_string

nSolve(Equation,Var [=Guess],lowBound) ⇒ number or error_string

nSolve(Equation,Var [=Guess],lowBound,upBound) ⇒ number or error_string

<!-- p. 132 -->

nSolve(Equation,Var[=Guess]) | lowBound≤Var≤upBound ⇒ number or error_string

Iteratively searches for one approximate real numeric solution to Equation for its one variable. Specify the variable as:

variable - or - variable = real number

For example, x is valid and so is x=3.

nSolve() is often much faster than solve() or zeros(), particularly if the "|" operator is used to constrain the search to a small interval containing exactly one simple solution.

nSolve() attempts to determine either one point where the residual is zero or two relatively close points where the residual has opposite signs and the magnitude of the residual is not excessive. If it cannot achieve this using a modest number of sample points, it returns the string "no solution found."

Note: See also cSolve(), cZeros(), solve(), and zeros().

<!-- p. 131 -->

Catalog > [Catalog]

![p0131_i03.png](../../assets/reference-guide/p0131_i03.png)

**Exemplo (transcrito):**

```
nSolve(x^2+5·x−25=9,x) ⇢ 3.84429
nSolve(x^2=4,x=⁻1) ⇢ ⁻2.
nSolve(x^2=4,x=1) ⇢ 2.
```

Note: If there are multiple solutions, you can use a guess to help find a particular solution.

<!-- p. 132 -->

Catalog > [Catalog]

![p0132_i01.png](../../assets/reference-guide/p0132_i01.png)

**Exemplo (transcrito):**

```
nSolve(x^2+5·x−25=9,x)|x<0 ⇢ ⁻8.84429
nSolve(((1+r)^24−1)/r=26,r)|r>0 and r<0.25 ⇢ 0.006886
nSolve(x^2=⁻1,x) ⇢ "No solution found"
```
