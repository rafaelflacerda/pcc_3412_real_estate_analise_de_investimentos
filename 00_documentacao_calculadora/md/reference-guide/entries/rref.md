---
id: "reference-guide/entries/rref"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > rref()"
paginas: [161]
palavras_chave: ["rref()", "ref()", "[ctrl]", "[enter]"]
categoria: "Catalog >"
anterior: "reference-guide/entries/rowswap.md"
proximo: "reference-guide/entries/sec.md"
---

<!-- p. 161 -->

# rref()

rref(Matrix1[, Tol]) ⇒ matrix

Returns the reduced row echelon form of Matrix1.

Optionally, any matrix element is treated as zero if its absolute value is less than Tol. This tolerance is used only if the matrix has floating-point entries and does not contain any symbolic variables that have not been assigned a value. Otherwise, Tol is ignored.

- If you use [ctrl] [enter] or set the Auto or Approximate mode to Approximate, computations are done using floating-point arithmetic.

- If Tol is omitted or not used, the default tolerance is calculated as: 5E-14 ·max(dim(Matrix1)) ·rowNorm (Matrix1)

Note: See also ref(), page 148.

Catalog > [Catalog]

![p0161_i03.png](../../assets/reference-guide/p0161_i03.png)

*(exemplo não transcrito)*

![p0161_i04.png](../../assets/reference-guide/p0161_i04.png)

*(exemplo não transcrito)*
