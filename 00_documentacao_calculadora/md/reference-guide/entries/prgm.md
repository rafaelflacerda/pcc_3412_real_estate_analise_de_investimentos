---
id: "reference-guide/entries/prgm"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > Prgm"
paginas: [142]
palavras_chave: ["Prgm"]
categoria: "Catalog >"
anterior: "reference-guide/entries/powerreg.md"
proximo: "reference-guide/entries/prodseq.md"
---

<!-- p. 142 -->

# Prgm

Prgm

Block

EndPrgm

Template for creating a user-defined program. Must be used with the Define, Define LibPub, or Define LibPriv command.

Block can be a single statement, a series of statements separated with the ":" character, or a series of statements on separate lines.

Note for entering the example: For instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

Catalog > [Catalog]

Calculate GCD and display intermediate results.

![p0142_i01.png](../../assets/reference-guide/p0142_i01.png)

**Exemplo (transcrito):**

```
Define proggcd(a,b)=Prgm
    Local d
    While b≠0
    d:=mod(a,b)
    a:=b
    b:=d
    Disp a," ",b
    EndWhile
    Disp "GCD=",a
    EndPrgm ⇢ Done
```

![p0142_i02.png](../../assets/reference-guide/p0142_i02.png)

**Exemplo (transcrito):**

```
proggcd(4560,450)
    450 60
    60 30
    30 0
    GCD=30
    ⇢ Done
```
