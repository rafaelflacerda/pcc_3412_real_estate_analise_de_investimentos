---
id: "reference-guide/entries/copyvar"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > CopyVar"
paginas: [33]
palavras_chave: ["CopyVar", "stat.nn", "LibShortcut()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/constructmat.md"
proximo: "reference-guide/entries/corrmat.md"
---

<!-- p. 33 -->

# CopyVar

CopyVar Var1, Var2

CopyVar Var1., Var2.

CopyVar Var1, Var2 copies the value of variable Var1 to variable Var2, creating Var2 if necessary. Variable Var1 must have a value.

If Var1 is the name of an existing user-defined function, copies the definition of that function to function Var2. Function Var1 must be defined.

Var1 must meet the variable-naming requirements or must be an indirection expression that simplifies to a variable name meeting the requirements.

CopyVar Var1., Var2. copies all members of the Var1. variable group to the Var2. group, creating Var2. if necessary.

Var1. must be the name of an existing variable group, such as the statistics stat.nn results, or variables created using the LibShortcut() function. If Var2. already exists, this command replaces all members that are common to both groups and adds the members that do not already exist. If one or more members of Var2. are locked, all members of Var2. are left unchanged.

Catalog > [Catalog]

![p0033_i01.png](../../assets/reference-guide/p0033_i01.png)

*(exemplo não transcrito)*

![p0033_i02.png](../../assets/reference-guide/p0033_i02.png)

*(exemplo não transcrito)*
