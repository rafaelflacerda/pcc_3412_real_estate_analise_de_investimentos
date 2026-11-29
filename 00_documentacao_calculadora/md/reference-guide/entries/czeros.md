---
id: "reference-guide/entries/czeros"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > cZeros()"
paginas: [48, 49]
palavras_chave: ["cZeros()", "zeros()", "cSolve()", "solve()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/to-cylind.md"
proximo: "reference-guide/entries/dbd.md"
---

<!-- p. 48 -->

# cZeros()

cZeros(Expr, Var) ⇒ list

Returns a list of candidate real and non-real values of Var that make Expr=0. cZeros() does this by computing exp►list(cSolve(Expr=0,Var),Var). Otherwise, cZeros() is similar to zeros().

Note: See also cSolve(), solve(), and zeros ().

cZeros({Expr1, Expr2[, … ] },  
{VarOrGuess1,VarOrGuess2[, … ] })  
⇒ matrix

Returns candidate positions where the expressions are zero simultaneously. Each VarOrGuess specifies an unknown whose value you seek.

Optionally, you can specify an initial guess for a variable. Each VarOrGuess must have the form:

```
variable
- or -
variable = real or non-real number
```

For example, x is valid and so is x=3+i.

If all of the expressions are polynomials and you do NOT specify any initial guesses, cZeros() uses the lexical Gröbner/Buchberger elimination method to attempt to determine all complex zeros.

Complex zeros can include both real and non-real zeros, as in the example to the right.

Each row of the resulting matrix represents an alternate zero, with the components ordered the same as the VarOrGuess list. To extract a row, index the matrix by [row].

<!-- p. 49 -->

Simultaneous polynomials can have extra variables that have no values, but represent given numeric values that could be substituted later.

You can also include unknown variables that do not appear in the expressions. These zeros show how families of zeros might contain arbitrary constants of the form ck, where k is an integer suffix from 1 through 255.

For polynomial systems, computation time or memory exhaustion may depend strongly on the order in which you list unknowns. If your initial choice exhausts memory or your patience, try rearranging the variables in the expressions and/or VarOrGuess list.

If you do not include any guesses and if any expression is non-polynomial in any variable but all expressions are linear in all unknowns, cZeros() uses Gaussian elimination to attempt to determine all zeros.

If a system is neither polynomial in all of its variables nor linear in its unknowns, cZeros() determines at most one zero using an approximate iterative method. To do so, the number of unknowns must equal the number of expressions, and all other variables in the expressions must simplify to numbers.

A non-real guess is often necessary to determine a non-real zero. For convergence, a guess might have to be rather close to a zero.

<!-- p. 48 -->

Catalog > [Catalog]

In Display Digits mode of Fix 3:

![p0048_i01.png](../../assets/reference-guide/p0048_i01.png)

*(exemplo não transcrito)*

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.

![p0048_i02.png](../../assets/reference-guide/p0048_i02.png)

*(exemplo não transcrito)*

Extract row 2:

![p0048_i03.png](../../assets/reference-guide/p0048_i03.png)

*(exemplo não transcrito)*

<!-- p. 49 -->

Catalog > [Catalog]

![p0049_i01.png](../../assets/reference-guide/p0049_i01.png)

*(exemplo não transcrito)*

![p0049_i02.png](../../assets/reference-guide/p0049_i02.png)

*(exemplo não transcrito)*

![p0049_i03.png](../../assets/reference-guide/p0049_i03.png)

*(exemplo não transcrito)*

![p0049_i04.png](../../assets/reference-guide/p0049_i04.png)

*(exemplo não transcrito)*

![p0049_i05.png](../../assets/reference-guide/p0049_i05.png)

*(exemplo não transcrito)*
