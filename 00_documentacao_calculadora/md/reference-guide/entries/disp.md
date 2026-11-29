---
id: "reference-guide/entries/disp"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > Disp"
paginas: [57]
palavras_chave: ["Disp"]
categoria: "Catalog >"
anterior: "reference-guide/entries/dim.md"
proximo: "reference-guide/entries/dispat.md"
---

<!-- p. 57 -->

# Disp

Disp exprOrString1 [, exprOrString2] ...

Displays the arguments in the Calculator history. The arguments are displayed in succession, with thin spaces as separators.

Useful mainly in programs and functions to ensure the display of intermediate calculations.

Note for entering the example: For instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

Catalog > [Catalog]

![p0057_i05.png](../../assets/reference-guide/p0057_i05.png)

**Exemplo (transcrito):**

```
Define chars(start,end)=Prgm
    For i,start,end
    Disp i,"  ",char(i)
    EndFor
    EndPrgm ⇢ Done
chars(240,243)
    240 ð
    241 ñ
    242 ò
    243 ó
    ⇢ Done
```
