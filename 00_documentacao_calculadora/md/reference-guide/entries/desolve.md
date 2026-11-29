---
id: "reference-guide/entries/desolve"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > deSolve()"
paginas: [54, 55, 56]
palavras_chave: ["deSolve()", "solve()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/derivative.md"
proximo: "reference-guide/entries/det.md"
---

<!-- p. 54 -->

# deSolve()

deSolve(1stOr2ndOrderODE, Var, depVar) ⇒ a general solution

Returns an equation that explicitly or implicitly specifies a general solution to the 1st- or 2nd-order ordinary differential equation (ODE). In the ODE:

- Use a prime symbol (press [?!▸]) to denote the 1st derivative of the dependent variable with respect to the independent variable.

- Use two prime symbols to denote the corresponding second derivative.

The prime symbol is used for derivatives within deSolve() only. In other cases, use d ().

The general solution of a 1st-order equation contains an arbitrary constant of the form ck, where k is an integer suffix from 1 through 255. The solution of a 2nd-order equation contains two such constants.

Apply solve() to an implicit solution if you want to try to convert it to one or more equivalent explicit solutions.

<!-- p. 55 -->

When comparing your results with textbook or manual solutions, be aware that different methods introduce arbitrary constants at different points in the calculation, which may produce different general solutions.

deSolve(1stOrderODE and initCond, Var, depVar) ⇒ a particular solution

Returns a particular solution that satisfies 1stOrderODE and initCond. This is usually easier than determining a general solution, substituting initial values, solving for the arbitrary constant, and then substituting that value into the general solution.

initCond is an equation of the form:

depVar (initialIndependentValue) = initialDependentValue

The initialIndependentValue and initialDependentValue can be variables such as x0 and y0 that have no stored values. Implicit differentiation can help verify implicit solutions.

deSolve(2ndOrderODE and initCond1 and initCond2, Var, depVar) ⇒ particular solution

Returns a particular solution that satisfies 2nd Order ODE and has a specified value of the dependent variable and its first derivative at one point.

For initCond1, use the form:

depVar (initialIndependentValue) = initialDependentValue

For initCond2, use the form:

depVar (initialIndependentValue) = initial1stDerivativeValue

<!-- p. 56 -->

deSolve(2ndOrderODE and bndCond1 and bndCond2, Var, depVar) ⇒ a particular solution

Returns a particular solution that satisfies 2ndOrderODE and has specified values at two different points.

![p0056_i01.png](../../assets/reference-guide/p0056_i01.png)

*(exemplo não transcrito)*

<!-- p. 54 -->

Catalog > [Catalog]

![p0054_i02.png](../../assets/reference-guide/p0054_i02.png)

*(exemplo não transcrito)*

![p0054_i03.png](../../assets/reference-guide/p0054_i03.png)

*(exemplo não transcrito)*

<!-- p. 55 -->

Catalog > [Catalog]

![p0055_i01.png](../../assets/reference-guide/p0055_i01.png)

*(exemplo não transcrito)*

![p0055_i02.png](../../assets/reference-guide/p0055_i02.png)

*(exemplo não transcrito)*

![p0055_i03.png](../../assets/reference-guide/p0055_i03.png)

*(exemplo não transcrito)*

![p0055_i04.png](../../assets/reference-guide/p0055_i04.png)

*(exemplo não transcrito)*

<!-- p. 56 -->

Catalog > [Catalog]

![p0056_i02.png](../../assets/reference-guide/p0056_i02.png)

*(exemplo não transcrito)*
