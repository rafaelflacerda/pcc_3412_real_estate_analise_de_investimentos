---
id: "reference-guide/entries/lu"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > LU"
paginas: [115]
palavras_chave: ["LU", "[ctrl]", "[enter]"]
categoria: "Catalog >"
anterior: "reference-guide/entries/loop.md"
proximo: "reference-guide/entries/matto-list.md"
---

<!-- p. 115 -->

# LU

LU Matrix, lMatrix, uMatrix, pMatrix [,Tol]

Calculates the Doolittle LU (lower-upper) decomposition of a real or complex matrix. The lower triangular matrix is stored in lMatrix, the upper triangular matrix in uMatrix, and the permutation matrix (which describes the row swaps done during the calculation) in pMatrix.

lMatrix·uMatrix = pMatrix·matrix

Optionally, any matrix element is treated as zero if its absolute value is less than Tol. This tolerance is used only if the matrix has floating-point entries and does not contain any symbolic variables that have not been assigned a value. Otherwise, Tol is ignored.

- If you use [ctrl][enter] or set the Auto or Approximate mode to Approximate, computations are done using floating-point arithmetic.

- If Tol is omitted or not used, the default tolerance is calculated as: 5E-14·max(dim(Matrix))·rowNorm (Matrix)

The LU factorization algorithm uses partial pivoting with row interchanges.

Catalog > [Catalog]

![p0115_i01.png](../../assets/reference-guide/p0115_i01.png)

*(exemplo não transcrito)*

![p0115_i02.png](../../assets/reference-guide/p0115_i02.png)

*(exemplo não transcrito)*
