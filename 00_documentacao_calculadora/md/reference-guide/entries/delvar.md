---
id: "reference-guide/entries/delvar"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > DelVar"
paginas: [53]
palavras_chave: ["DelVar", "stat.nn", "aa.a", "aa.b", "aa.c", "LibShortcut()", "getVarInfo()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/deltatmpcnv.md"
proximo: "reference-guide/entries/delvoid.md"
---

<!-- p. 53 -->

# DelVar

DelVar Var1[, Var2] [, Var3] ...

DelVar Var.

Deletes the specified variable or variable group from memory.

If one or more of the variables are locked, this command displays an error message and deletes only the unlocked variables. See unLock, page 199.

DelVar Var. deletes all members of the Var. variable group (such as the statistics stat.nn results or variables created using the LibShortcut() function). The dot (.) in this form of the DelVar command limits it to deleting a variable group; the simple variable Var is not affected.

Catalog > [Catalog]

![p0053_i01.png](../../assets/reference-guide/p0053_i01.png)

**Exemplo (transcrito):**

```
2→a ⇢ 2
(a+2)^2 ⇢ 16
DelVar a ⇢ Done
(a+2)^2 ⇢ (a+2)^2
```

![p0053_i02.png](../../assets/reference-guide/p0053_i02.png)

**Exemplo (transcrito):**

```
aa.a:=45 ⇢ 45
aa.b:=5.67 ⇢ 5.67
aa.c:=78.9 ⇢ 78.9
getVarInfo() ⇢ [aa.a "NUM" "[]"; aa.b "NUM" "[]"; aa.c "NUM" "[]"]   (matriz 3×3; a terceira coluna mostra a caixa de modelo vazia entre aspas)
DelVar aa. ⇢ Done
getVarInfo() ⇢ "NONE"
```
