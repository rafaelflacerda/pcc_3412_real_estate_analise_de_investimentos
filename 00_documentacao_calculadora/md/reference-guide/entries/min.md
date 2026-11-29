---
id: "reference-guide/entries/min"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > min()"
paginas: [119]
palavras_chave: ["min()", "fMin()", "max()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/mid.md"
proximo: "reference-guide/entries/mirr.md"
---

<!-- p. 119 -->

# min()

min(Expr1, Expr2) ⇒ expression  
min(List1, List2) ⇒ list  
min(Matrix1, Matrix2) ⇒ matrix

Returns the minimum of the two arguments. If the arguments are two lists or matrices, returns a list or matrix containing the minimum value of each pair of corresponding elements.

min(List) ⇒ expression

Returns the minimum element of List.

min(Matrix1) ⇒ matrix

Returns a row vector containing the minimum element of each column in Matrix1.

Note: See also fMin() and max().

Catalog > [Catalog]

![p0119_i02.png](../../assets/reference-guide/p0119_i02.png)

**Exemplo (transcrito):**

```
min(2.3,1.4) ⇢ 1.4
min({1,2},{⁻4,3}) ⇢ {⁻4,2}
```

![p0119_i03.png](../../assets/reference-guide/p0119_i03.png)

**Exemplo (transcrito):**

```
min({0,1,⁻7,1.3,0.5}) ⇢ ⁻7
```

![p0119_i04.png](../../assets/reference-guide/p0119_i04.png)

**Exemplo (transcrito):**

```
min([1,⁻3,7;⁻4,0,0.3]) ⇢ [⁻4,⁻3,0.3]
```
