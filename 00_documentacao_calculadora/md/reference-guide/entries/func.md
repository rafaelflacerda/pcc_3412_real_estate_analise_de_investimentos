---
id: "reference-guide/entries/func"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > Func"
paginas: [81, 82]
palavras_chave: ["Func"]
categoria: "Catalog >"
anterior: "reference-guide/entries/ftest-2samp.md"
proximo: "reference-guide/entries/gcd.md"
---

<!-- p. 81 -->

# Func

Func

Block

<!-- p. 82 -->

EndFunc

Template for creating a user-defined function.

Block can be a single statement, a series of statements separated with the ":" character, or a series of statements on separate lines. The function can use the Return instruction to return a specific result.

Note for entering the example: For instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

<!-- p. 81 -->

Catalog > [Catalog]

Define a piecewise function:

<!-- p. 82 -->

Catalog > [Catalog]

![p0082_i01.png](../../assets/reference-guide/p0082_i01.png)

**Exemplo (transcrito):**

```
Define g(x)=Func
    If x<0 Then
    Return 3·cos(x)
    Else
    Return 3−x
    EndIf
    EndFunc ⇢ Done
```

Result of graphing g(x)

![p0082_i02.png](../../assets/reference-guide/p0082_i02.png)

**Exemplo (transcrito):**

```
(gráfico de f1(x)=g(x): senoide para x<0 e reta decrescente para x≥0; eixos x de ⁻8 a 8 e y de ⁻6 a 6)
```
