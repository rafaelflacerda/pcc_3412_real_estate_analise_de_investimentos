---
id: "reference-guide/entries/max"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > max()"
paginas: [116]
palavras_chave: ["max()", "fMax()", "min()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/matto-list.md"
proximo: "reference-guide/entries/mean.md"
---

<!-- p. 116 -->

# max()

max(Expr1, Expr2) ⇒ expression

max(List1, List2) ⇒ list

max(Matrix1, Matrix2) ⇒ matrix

Returns the maximum of the two arguments. If the arguments are two lists or matrices, returns a list or matrix containing the maximum value of each pair of corresponding elements.

max(List) ⇒ expression

Returns the maximum element in list.

max(Matrix1) ⇒ matrix

Returns a row vector containing the maximum element of each column in Matrix1.

Empty (void) elements are ignored. For more information on empty elements, see page 253.

Note: See also fMax() and min().

Catalog > [Catalog]

![p0116_i01.png](../../assets/reference-guide/p0116_i01.png)

**Exemplo (transcrito):**

```
max(2.3,1.4) ⇢ 2.3
max({1,2},{⁻4,3}) ⇢ {1,3}
```

![p0116_i02.png](../../assets/reference-guide/p0116_i02.png)

**Exemplo (transcrito):**

```
max({0,1,⁻7,1.3,0.5}) ⇢ 1.3
```

![p0116_i03.png](../../assets/reference-guide/p0116_i03.png)

**Exemplo (transcrito):**

```
max([1,⁻3,7;⁻4,0,0.3]) ⇢ [1,0,7]
```
