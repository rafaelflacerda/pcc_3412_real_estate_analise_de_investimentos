---
id: "reference-guide/entries/det"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > det()"
paginas: [56]
palavras_chave: ["det()", "[ctrl]", "[enter]"]
categoria: "Catalog >"
anterior: "reference-guide/entries/desolve.md"
proximo: "reference-guide/entries/diag.md"
---

<!-- p. 56 -->

# det()

det(squareMatrix[, Tolerance]) ⇒ expression

Returns the determinant of squareMatrix.

Optionally, any matrix element is treated as zero if its absolute value is less than Tolerance. This tolerance is used only if the matrix has floating-point entries and does not contain any symbolic variables that have not been assigned a value. Otherwise, Tolerance is ignored.

- If you use [ctrl][enter] or set the Auto or Approximate mode to Approximate, computations are done using floating-point arithmetic.

- If Tolerance is omitted or not used, the default tolerance is calculated as: 5E-14 ·max(dim (squareMatrix))·rowNorm (squareMatrix)

Catalog > [Catalog]

![p0056_i03.png](../../assets/reference-guide/p0056_i03.png)

*(exemplo não transcrito)*
