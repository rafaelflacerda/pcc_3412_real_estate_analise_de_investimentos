---
id: "reference-guide/entries/sum"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > sum()"
paginas: [186]
palavras_chave: ["sum()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/sum-sigma.md"
proximo: "reference-guide/entries/sumif.md"
---

<!-- p. 186 -->

# sum()

sum(List[, Start[, End]]) ⇒ expression

Returns the sum of all elements in List.

Start and End are optional. They specify a range of elements.

Any void argument produces a void result. Empty (void) elements in List are ignored. For more information on empty elements, see page 253.

sum(Matrix1[, Start[, End]]) ⇒ matrix

Returns a row vector containing the sums of all elements in the columns in Matrix1.

Start and End are optional. They specify a range of rows.

Any void argument produces a void result. Empty (void) elements in Matrix1 are ignored. For more information on empty elements, see page 253.

Catalog > [Catalog]

![p0186_i01.png](../../assets/reference-guide/p0186_i01.png)

**Exemplo (transcrito):**

```
sum({1,2,3,4,5}) ⇢ 15
sum({a,2·a,3·a}) ⇢ 6·a
sum(seq(n,n,1,10)) ⇢ 55
sum({1,3,5,7,9},3) ⇢ 21
```

![p0186_i02.png](../../assets/reference-guide/p0186_i02.png)

**Exemplo (transcrito):**

```
sum([1,2,3;4,5,6]) ⇢ [5,7,9]
sum([1,2,3;4,5,6;7,8,9]) ⇢ [12,15,18]
sum([1,2,3;4,5,6;7,8,9],2,3) ⇢ [11,13,15]
```
