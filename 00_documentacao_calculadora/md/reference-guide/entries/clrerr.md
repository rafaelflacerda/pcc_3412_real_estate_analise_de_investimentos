---
id: "reference-guide/entries/clrerr"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > ClrErr"
paginas: [29, 30]
palavras_chave: ["ClrErr"]
categoria: "Catalog >"
anterior: "reference-guide/entries/clearaz.md"
proximo: "reference-guide/entries/colaugment.md"
---

<!-- p. 29 -->

# ClrErr

ClrErr

Clears the error status and sets system variable errCode to zero.

The Else clause of the Try...Else...EndTry block should use ClrErr or PassErr. If the error is to be processed or ignored, use ClrErr. If what to do with the error is not known, use PassErr to send it to the next error handler. If there are no more pending Try...Else...EndTry error handlers, the error dialog box will be displayed as normal.

Note: See also PassErr, page 132, and Try, page 192.

<!-- p. 30 -->

Note for entering the example: For instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

<!-- p. 29 -->

Catalog > [Catalog]

For an example of ClrErr, See Example 2 under the Try command, page 192.

<!-- p. 30 -->

Catalog > [Catalog]
