---
id: "reference-guide/entries/while"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > While"
paginas: [206]
palavras_chave: ["While"]
categoria: "Catalog >"
anterior: "reference-guide/entries/when.md"
proximo: "reference-guide/entries/xor.md"
---

<!-- p. 206 -->

# While

While Condition  
Block

EndWhile

Executes the statements in Block as long as Condition is true.

Block can be either a single statement or a sequence of statements separated with the ":" character.

Note for entering the example: For instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

![p0206_v04.png](../../assets/reference-guide/p0206_v04.png)

**Exemplo (transcrito):**

```
(figura sem exemplo: só a letra X, em itálico negrito)
```

Catalog > [Catalog]

![p0206_i02.png](../../assets/reference-guide/p0206_i02.png)

**Exemplo (transcrito):**

```
Define sum_of_recip(n)=Func
    Local i,tempsum
    1→i
    0→tempsum
    While i≤n
    tempsum+(1)/(i)→tempsum
    i+1→i
    EndWhile
    Return tempsum
    EndFunc ⇢ Done
sum_of_recip(3) ⇢ (11)/(6)
```
