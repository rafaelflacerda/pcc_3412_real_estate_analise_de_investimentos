---
id: "reference-guide/entries/augment"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > augment()"
paginas: [20]
palavras_chave: ["augment()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/arctanh.md"
proximo: "reference-guide/entries/avgrc.md"
---

<!-- p. 20 -->

# augment()

augment(List1, List2) ⇒ list

Returns a new list that is List2 appended to the end of List1.

augment(Matrix1, Matrix2) ⇒ matrix

Returns a new matrix that is Matrix2 appended to Matrix1. When the "," character is used, the matrices must have equal row dimensions, and Matrix2 is appended to Matrix1 as new columns. Does not alter Matrix1 or Matrix2.

Catalog > [Catalog]

![p0020_i01.png](../../assets/reference-guide/p0020_i01.png)

**Exemplo (transcrito):**

```
augment({1,⁻3,2},{5,4}) ⇢ {1,⁻3,2,5,4}
```

![p0020_i02.png](../../assets/reference-guide/p0020_i02.png)

**Exemplo (transcrito):**

```
[1,2;3,4]→m1 ⇢ [1,2;3,4]
[5;6]→m2 ⇢ [5;6]
augment(m1,m2) ⇢ [1,2,5;3,4,6]
```
