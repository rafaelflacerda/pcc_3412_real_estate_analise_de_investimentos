---
id: "reference-guide/entries/dim"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > dim()"
paginas: [57]
palavras_chave: ["dim()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/diag.md"
proximo: "reference-guide/entries/disp.md"
---

<!-- p. 57 -->

# dim()

dim(List) ⇒ integer

Returns the dimension of List.

dim(Matrix) ⇒ list

Returns the dimensions of matrix as a two-element list {rows, columns}.

dim(String) ⇒ integer

Returns the number of characters contained in character string String.

Catalog > [Catalog]

![p0057_i02.png](../../assets/reference-guide/p0057_i02.png)

**Exemplo (transcrito):**

```
dim({0,1,2}) ⇢ 3
```

![p0057_i03.png](../../assets/reference-guide/p0057_i03.png)

**Exemplo (transcrito):**

```
dim([1,⁻1;2,⁻2;3,5]) ⇢ {3,2}
```

![p0057_i04.png](../../assets/reference-guide/p0057_i04.png)

**Exemplo (transcrito):**

```
dim("Hello") ⇢ 5
dim("Hello "&"there") ⇢ 11
```
