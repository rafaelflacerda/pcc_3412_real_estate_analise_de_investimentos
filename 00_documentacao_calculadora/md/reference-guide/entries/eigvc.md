---
id: "reference-guide/entries/eigvc"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > eigVc()"
paginas: [64]
palavras_chave: ["eigVc()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/eff.md"
proximo: "reference-guide/entries/eigvl.md"
---

<!-- p. 64 -->

# eigVc()

eigVc(squareMatrix) ⇒ matrix

Returns a matrix containing the eigenvectors for a real or complex squareMatrix, where each column in the result corresponds to an eigenvalue. Note that an eigenvector is not unique; it may be scaled by any constant factor. The eigenvectors are normalized, meaning that:

if V = [x1, x2, … , xn] then x1 2 + x2 2 + … + xn 2 = 1

squareMatrix is first balanced with similarity transformations until the row and column norms are as close to the same value as possible. The squareMatrix is then reduced to upper Hessenberg form and the eigenvectors are computed via a Schur factorization.

Catalog > [Catalog]

In Rectangular Complex Format:

![p0064_i01.png](../../assets/reference-guide/p0064_i01.png)

*(exemplo não transcrito)*

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.
