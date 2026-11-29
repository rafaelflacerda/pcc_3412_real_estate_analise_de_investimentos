---
id: "reference-guide/entries/local"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > Local"
paginas: [110]
palavras_chave: ["Local", "rollcount()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/lnreg.md"
proximo: "reference-guide/entries/lock.md"
---

<!-- p. 110 -->

# Local

Local Var1[, Var2] [, Var3] ...

Declares the specified vars as local variables. Those variables exist only during evaluation of a function and are deleted when the function finishes execution.

Note: Local variables save memory because they only exist temporarily. Also, they do not disturb any existing global variable values. Local variables must be used for For loops and for temporarily saving values in a multi-line function since modifications on global variables are not allowed in a function.

Note for entering the example: For instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

Catalog > [Catalog]

![p0110_i01.png](../../assets/reference-guide/p0110_i01.png)

**Exemplo (transcrito):**

```
Define rollcount()=Func
    Local i
    1→i
    Loop
    If randInt(1,6)=randInt(1,6)
    Goto end
    i+1→i
    EndLoop
    Lbl end
    Return i
    EndFunc ⇢ Done
rollcount() ⇢ 16
rollcount() ⇢ 3
```
