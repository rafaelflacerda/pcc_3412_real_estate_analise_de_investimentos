---
id: "reference-guide/entries/return"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > Return"
paginas: [156]
palavras_chave: ["Return"]
categoria: "Catalog >"
anterior: "reference-guide/entries/requeststr.md"
proximo: "reference-guide/entries/right.md"
---

<!-- p. 156 -->

# Return

Return [Expr]

Returns Expr as the result of the function. Use within a Func...EndFunc block.

Note: Use Return without an argument within a Prgm...EndPrgm block to exit a program.

Note for entering the example: For instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

Catalog > [Catalog]

![p0156_i02.png](../../assets/reference-guide/p0156_i02.png)

**Exemplo (transcrito):**

```
Define factorial (nn)=
    Func
    Local answer,counter
    1→answer
    For counter,1,nn
    answer· counter→answer
    EndFor
    Return answer
    EndFunc
factorial (3) ⇢ 6   (a definição aparece numa caixa de edição, com o cursor depois de "Return answer"; a chamada vem abaixo, numa faixa cinza)
```
