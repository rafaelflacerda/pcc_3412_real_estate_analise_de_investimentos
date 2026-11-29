---
id: "reference-guide/entries/libshortcut"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > libShortcut()"
paginas: [102]
palavras_chave: ["libShortcut()", "la.clearmat", "la.gauss2", "la.gauss1"]
categoria: "Catalog >"
anterior: "reference-guide/entries/left.md"
proximo: "reference-guide/entries/linregbx.md"
---

<!-- p. 102 -->

# libShortcut()

libShortcut(LibNameString, ShortcutNameString [, LibPrivFlag]) ⇒ list of variables

Creates a variable group in the current problem that contains references to all the objects in the specified library document libNameString. Also adds the group members to the Variables menu. You can then refer to each object using its ShortcutNameString.

Set LibPrivFlag=0 to exclude private library objects (default) Set LibPrivFlag=1 to include private library objects

To copy a variable group, see CopyVar on page 29.

To delete a variable group, see DelVar on page 49.

Catalog > [Catalog]

This example assumes a properly stored and refreshed library document named linalg2 that contains objects defined as clearmat, gauss1, and gauss2.

![p0102_i03.png](../../assets/reference-guide/p0102_i03.png)

**Exemplo (transcrito):**

```
getVarInfo("linalg2") ⇢ [clearmat,"FUNC","LibPub ";gauss1,"PRGM","LibPriv ";gauss2,"FUNC","LibPub "]
libShortcut("linalg2","la") ⇢ {la.clearmat,la.gauss2}
libShortcut("linalg2","la",1) ⇢ {la.clearmat,la.gauss1,la.gauss2}
```
