---
id: "reference-guide/entries/seq"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > seq()"
paginas: [164]
palavras_chave: ["seq()", "[ctrl]", "[enter]"]
categoria: "Catalog >"
anterior: "reference-guide/entries/send.md"
proximo: "reference-guide/entries/seqgen.md"
---

<!-- p. 164 -->

# seq()

seq(Expr, Var, Low, High[, Step]) ⇒ list

Increments Var from Low through High by an increment of Step, evaluates Expr, and returns the results as a list. The original contents of Var are still there after seq() is completed.

The default value for Step = 1.

Catalog > [Catalog]

![p0164_i01.png](../../assets/reference-guide/p0164_i01.png)

**Exemplo (transcrito):**

```
seq(n^2,n,1,6) ⇢ {1,4,9,16,25,36}
seq((1)/(n),n,1,10,2) ⇢ {1,(1)/(3),(1)/(5),(1)/(7),(1)/(9)}
sum(seq((1)/(n^2),n,1,10,1)) ⇢ (1968329)/(1270080)
```

Note: To force an approximate result,

Handheld: Press [ctrl] [enter].

Windows®: Press Ctrl+Enter.

Macintosh®: Press ⌘+Enter.

iPad®: Hold enter, and select [≈]

.

![p0164_i02.png](../../assets/reference-guide/p0164_i02.png)

**Exemplo (transcrito):**

```
sum(seq((1)/(n^2),n,1,10,1)) ⇢ 1.54977
```
