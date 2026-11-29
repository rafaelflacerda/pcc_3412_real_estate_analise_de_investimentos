---
id: "reference-guide/entries/for"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > For"
paginas: [78]
palavras_chave: ["For", "g()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/fmin.md"
proximo: "reference-guide/entries/format.md"
---

<!-- p. 78 -->

# For

For Var, Low, High [, Step]  
Block

EndFor

Executes the statements in Block iteratively for each value of Var, from Low to High, in increments of Step.

Var must not be a system variable.

Step can be positive or negative. The default value is 1.

Block can be either a single statement or a series of statements separated with the ":" character.

Note for entering the example: For

instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

Catalog > [Catalog]

![p0078_i01.png](../../assets/reference-guide/p0078_i01.png)

**Exemplo (transcrito):**

```
Define g()=Func
    Local tempsum,step,i
    0→tempsum
    1→step
    For i,1,100,step
    tempsum+i→tempsum
    EndFor
    EndFunc ⇢ Done
g() ⇢ 5050
```
