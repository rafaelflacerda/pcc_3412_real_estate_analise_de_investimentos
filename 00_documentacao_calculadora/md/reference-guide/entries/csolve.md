---
id: "reference-guide/entries/csolve"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > cSolve()"
paginas: [42, 43, 44, 45]
palavras_chave: ["cSolve()", "solve()", "cZeros()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/csch-1.md"
proximo: "reference-guide/entries/cubicreg.md"
---

<!-- p. 42 -->

# cSolve()

cSolve(Equation, Var) ⇒ Boolean expression

cSolve(Equation, Var=Guess) ⇒ Boolean expression

cSolve(Inequality, Var) ⇒ Boolean expression

Returns candidate complex solutions of an equation or inequality for Var. The goal is to produce candidates for all real and non-real solutions. Even if Equation is real, cSolve() allows non-real results in Real result Complex Format.

Although all undefined variables that do not end with an underscore (_) are processed as if they were real, cSolve() can solve polynomial equations for complex solutions.

<!-- p. 43 -->

cSolve() temporarily sets the domain to complex during the solution even if the current domain is real. In the complex domain, fractional powers having odd denominators use the principal rather than the real branch. Consequently, solutions from solve() to equations involving such fractional powers are not necessarily a subset of those from cSolve ().

cSolve() starts with exact symbolic methods. cSolve() also uses iterative approximate complex polynomial factoring, if necessary.

Note: See also cZeros(), solve(), and zeros ().

cSolve(Eqn1andEqn2 [and…], VarOrGuess1, VarOrGuess2 [, … ]) ⇒ Boolean expression

cSolve(SystemOfEqns, VarOrGuess1, VarOrGuess2 [, …]) ⇒ Boolean expression

Returns candidate complex solutions to the simultaneous algebraic equations, where each varOrGuess specifies a variable that you want to solve for.

Optionally, you can specify an initial guess for a variable. Each varOrGuess must have the form:

variable - or - variable = real or non-real number

For example, x is valid and so is x=3+i.

<!-- p. 44 -->

If all of the equations are polynomials and if you do NOT specify any initial guesses, cSolve() uses the lexical Gröbner/Buchberger elimination method to attempt to determine all complex solutions.

Complex solutions can include both real and non-real solutions, as in the example to the right.

Simultaneous polynomial equations can have extra variables that have no values, but represent given numeric values that could be substituted later.

You can also include solution variables that do not appear in the equations. These solutions show how families of solutions might contain arbitrary constants of the form ck, where k is an integer suffix from 1 through 255.

For polynomial systems, computation time or memory exhaustion may depend strongly on the order in which you list solution variables. If your initial choice exhausts memory or your patience, try rearranging the variables in the equations and/or varOrGuess list.

If you do not include any guesses and if any equation is non-polynomial in any variable but all equations are linear in all solution variables, cSolve() uses Gaussian elimination to attempt to determine all solutions.

<!-- p. 45 -->

If a system is neither polynomial in all of its variables nor linear in its solution variables, cSolve() determines at most one solution using an approximate iterative method. To do so, the number of solution variables must equal the number of equations, and all other variables in the equations must simplify to numbers.

A non-real guess is often necessary to determine a non-real solution. For convergence, a guess might have to be rather close to a solution.

<!-- p. 42 -->

Catalog > [Catalog]

![p0042_i03.png](../../assets/reference-guide/p0042_i03.png)

*(exemplo não transcrito)*

<!-- p. 43 -->

Catalog > [Catalog]

![p0043_i01.png](../../assets/reference-guide/p0043_i01.png)

*(exemplo não transcrito)*

In Display Digits mode of Fix 2:

![p0043_i02.png](../../assets/reference-guide/p0043_i02.png)

*(exemplo não transcrito)*

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.

<!-- p. 44 -->

Catalog > [Catalog]

![p0044_i01.png](../../assets/reference-guide/p0044_i01.png)

*(exemplo não transcrito)*

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.

![p0044_i02.png](../../assets/reference-guide/p0044_i02.png)

*(exemplo não transcrito)*

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.

![p0044_i03.png](../../assets/reference-guide/p0044_i03.png)

*(exemplo não transcrito)*

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.

![p0044_i04.png](../../assets/reference-guide/p0044_i04.png)

*(exemplo não transcrito)*

<!-- p. 45 -->

Catalog > [Catalog]

![p0045_i01.png](../../assets/reference-guide/p0045_i01.png)

*(exemplo não transcrito)*

![p0045_i02.png](../../assets/reference-guide/p0045_i02.png)

*(exemplo não transcrito)*

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.
