---
id: "reference-guide/entries/round"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > round()"
paginas: [160]
palavras_chave: ["round()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/rotate.md"
proximo: "reference-guide/entries/rowadd.md"
---

<!-- p. 160 -->

# round()

round(Expr1[, digits]) ⇒ expression

Returns the argument rounded to the specified number of digits after the decimal point.

digits must be an integer in the range 0-12. If digits is not included, returns the argument rounded to 12 significant digits.

Note: Display digits mode may affect how this is displayed.

round(List1[, digits]) ⇒ list

Returns a list of the elements rounded to the specified number of digits.

round(Matrix1[, digits]) ⇒ matrix

Returns a matrix of the elements rounded to the specified number of digits.

Catalog > [Catalog]

![p0160_i01.png](../../assets/reference-guide/p0160_i01.png)

**Exemplo (transcrito):**

```
round(1.234567,3) ⇢ 1.235
```

![p0160_i02.png](../../assets/reference-guide/p0160_i02.png)

**Exemplo (transcrito):**

```
round({π,√(2),ln(2)},4) ⇢ {3.1416,1.4142,0.6931}
```

![p0160_i03.png](../../assets/reference-guide/p0160_i03.png)

**Exemplo (transcrito):**

```
round([ln(5),ln(3);π,e^1],1) ⇢ [1.6,1.1;3.1,2.7]
```
