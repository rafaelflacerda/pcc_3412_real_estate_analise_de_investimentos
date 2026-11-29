---
id: "reference-guide/entries/ref"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > ref()"
paginas: [152, 153]
palavras_chave: ["ref()", "rref()", "[ctrl]", "[enter]"]
categoria: "Catalog >"
anterior: "reference-guide/entries/to-rect.md"
proximo: "reference-guide/entries/refreshprobevars.md"
---

<!-- p. 152 -->

# ref()

ref(Matrix1[, Tol]) ⇒ matrix

Returns the row echelon form of Matrix1.

Optionally, any matrix element is treated as zero if its absolute value is less than Tol. This tolerance is used only if the matrix has floating-point entries and does not contain any symbolic variables that have not been assigned a value. Otherwise, Tol is ignored.

- If you use [ctrl][enter] or set the Auto or Approximate mode to Approximate, computations are done using floating-point arithmetic.

- If Tol is omitted or not used, the default tolerance is calculated as: 5E-14 ·max(dim(Matrix1)) ·rowNorm (Matrix1)

Avoid undefined elements in Matrix1. They can lead to unexpected results.

For example, if a is undefined in the following expression, a warning message appears and the result is shown as:

![p0152_i01.png](../../assets/reference-guide/p0152_i01.png)

*(exemplo não transcrito)*

The warning appears because the generalized element 1/a would not be valid for a=0.

You can avoid this by storing a value to a beforehand or by using the constraint ("|") operator to substitute a value, as shown in the following example.

![p0152_i02.png](../../assets/reference-guide/p0152_i02.png)

*(exemplo não transcrito)*

<!-- p. 153 -->

Note: See also rref(), page 157.

<!-- p. 152 -->

Catalog > [Catalog]

![p0152_i03.png](../../assets/reference-guide/p0152_i03.png)

*(exemplo não transcrito)*

![p0152_i04.png](../../assets/reference-guide/p0152_i04.png)

*(exemplo não transcrito)*

<!-- p. 153 -->

Catalog > [Catalog]
