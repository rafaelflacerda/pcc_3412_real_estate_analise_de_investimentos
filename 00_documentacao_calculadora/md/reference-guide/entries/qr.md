---
id: "reference-guide/entries/qr"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > QR"
paginas: [144, 145]
palavras_chave: ["QR", "[ctrl]", "[enter]"]
categoria: "Catalog >"
anterior: "reference-guide/entries/propfrac.md"
proximo: "reference-guide/entries/quadreg.md"
---

<!-- p. 144 -->

# QR

QR Matrix, qMatrix, rMatrix[, Tol]

Calculates the Householder QR factorization of a real or complex matrix. The resulting Q and R matrices are stored to the specified Matrix. The Q matrix is unitary. The R matrix is upper triangular.

Optionally, any matrix element is treated as zero if its absolute value is less than Tol. This tolerance is used only if the matrix has floating-point entries and does not contain any symbolic variables that have not been assigned a value. Otherwise, Tol is ignored.

- If you use [ctrl][enter] or set the Auto or Approximate mode to Approximate, computations are done using floating-point arithmetic.

- If Tol is omitted or not used, the default tolerance is calculated as: 5E-14 ·max(dim(Matrix)) ·rowNorm (Matrix)

<!-- p. 145 -->

The QR factorization is computed numerically using Householder transformations. The symbolic solution is computed using Gram-Schmidt. The columns in qMatName are the orthonormal basis vectors that span the space defined by matrix.

<!-- p. 144 -->

Catalog > [Catalog]

The floating-point number (9.) in m1 causes results to be calculated in floating-point form.

![p0144_i02.png](../../assets/reference-guide/p0144_i02.png)

*(exemplo não transcrito)*

<!-- p. 145 -->

Catalog > [Catalog]

![p0145_i01.png](../../assets/reference-guide/p0145_i01.png)

*(exemplo não transcrito)*
