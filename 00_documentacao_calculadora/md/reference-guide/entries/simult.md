---
id: "reference-guide/entries/simult"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > simult()"
paginas: [170, 171]
palavras_chave: ["simult()", "linSolve()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/sign.md"
proximo: "reference-guide/entries/to-sin.md"
---

<!-- p. 170 -->

# simult()

simult(coeffMatrix, constVector[, Tol]) ⇒ matrix

Returns a column vector that contains the solutions to a system of linear equations.

Note: See also linSolve(), page 103.

<!-- p. 171 -->

coeffMatrix must be a square matrix that contains the coefficients of the equations.

constVector must have the same number of rows (same dimension) as coeffMatrix and contain the constants.

Optionally, any matrix element is treated as zero if its absolute value is less than Tol. This tolerance is used only if the matrix has floating-point entries and does not contain any symbolic variables that have not been assigned a value. Otherwise, Tol is ignored.

- If you set the Auto or Approximate mode to Approximate, computations are done using floating-point arithmetic.

- If Tol is omitted or not used, the default tolerance is calculated as: 5E-14 ·max(dim(coeffMatrix)) ·rowNorm(coeffMatrix)

simult(coeffMatrix, constMatrix[, Tol]) ⇒ matrix

Solves multiple systems of linear equations, where each system has the same equation coefficients but different constants.

Each column in constMatrix must contain the constants for a system of equations. Each column in the resulting matrix contains the solution for the corresponding system.

<!-- p. 170 -->

Catalog > [Catalog]

Solve for x and y:

x + 2y = 1

3x + 4y = -1

![p0170_i04.png](../../assets/reference-guide/p0170_i04.png)

*(exemplo não transcrito)*

The solution is x=-3 and y=2.

<!-- p. 171 -->

Catalog > [Catalog]

Solve:

ax + by = 1

cx + dy = 2

![p0171_i01.png](../../assets/reference-guide/p0171_i01.png)

*(exemplo não transcrito)*

Solve:

x + 2y = 1 3x+4y=-1

x + 2y = 2

3x + 4y = -3

![p0171_i02.png](../../assets/reference-guide/p0171_i02.png)

*(exemplo não transcrito)*

For the first system, x=-3 and y=2. For the second system, x=-7 and y=9/2.
