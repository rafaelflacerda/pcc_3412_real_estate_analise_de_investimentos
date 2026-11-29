---
id: "reference-guide/entries/getvarinfo"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > getVarInfo()"
paginas: [91, 92]
palavras_chave: ["getVarInfo()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/gettype.md"
proximo: "reference-guide/entries/goto.md"
---

<!-- p. 91 -->

# getVarInfo()

getVarInfo() ⇒ matrix or string

getVarInfo(LibNameString) ⇒ matrix or string

getVarInfo() returns a matrix of information (variable name, type, library accessibility, and locked/unlocked state) for all variables and library objects defined in the current problem.

If no variables are defined, getVarInfo() returns the string "NONE".

getVarInfo(LibNameString)returns a matrix of information for all library objects defined in library LibNameString. LibNameString must be a string (text enclosed in quotation marks) or a string variable.

If the library LibNameString does not exist, an error occurs.

<!-- p. 92 -->

Note the example, in which the result of getVarInfo() is assigned to variable vs. Attempting to display row 2 or row 3 of vs returns an "Invalid list or matrix" error because at least one of elements in those rows (variable b, for example) revaluates to a matrix.

This error could also occur when using Ans to reevaluate a getVarInfo() result.

The system gives the above error because the current version of the software does not support a generalized matrix structure where an element of a matrix can be either a matrix or a list.

<!-- p. 91 -->

Catalog > [Catalog]

![p0091_i02.png](../../assets/reference-guide/p0091_i02.png)

*(exemplo não transcrito)*

<!-- p. 92 -->

Catalog > [Catalog]

![p0092_i01.png](../../assets/reference-guide/p0092_i01.png)

*(exemplo não transcrito)*
