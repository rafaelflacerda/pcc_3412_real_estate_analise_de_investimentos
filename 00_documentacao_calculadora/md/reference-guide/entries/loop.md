---
id: "reference-guide/entries/loop"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > Loop"
paginas: [114]
palavras_chave: ["Loop", "rollcount()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/logisticd.md"
proximo: "reference-guide/entries/lu.md"
---

<!-- p. 114 -->

# Loop

Loop

Block

EndLoop

Repeatedly executes the statements in Block. Note that the loop will be executed endlessly, unless a Goto or Exit instruction is executed within Block.

Block is a sequence of statements separated with the ":" character.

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
