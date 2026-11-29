---
id: "reference-guide/entries/when"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > when()"
paginas: [205, 206]
palavras_chave: ["when()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/warncodes.md"
proximo: "reference-guide/entries/while.md"
---

<!-- p. 205 -->

# when()

when(Condition, trueResult [, falseResult][, unknownResult]) ⇒ expression

Returns trueResult, falseResult, or unknownResult, depending on whether Condition is true, false, or unknown. Returns the input if there are too few arguments to specify the appropriate result.

Omit both falseResult and unknownResult to make an expression defined only in the region where Condition is true.

<!-- p. 206 -->

Use an undef falseResult to define an expression that graphs only on an interval.

when() is helpful for defining recursive functions.

<!-- p. 205 -->

Catalog > [Catalog]

![p0205_i02.png](../../assets/reference-guide/p0205_i02.png)

**Exemplo (transcrito):**

```
when(x<0,x+3)|x=5 ⇢ undef
```

<!-- p. 206 -->

Catalog > [Catalog]

![p0206_i01.png](../../assets/reference-guide/p0206_i01.png)

**Exemplo (transcrito):**

```
when(n>0,n·factoral(n−1),1)→factoral(n) ⇢ Done
factoral(3) ⇢ 6
3! ⇢ 6
```
