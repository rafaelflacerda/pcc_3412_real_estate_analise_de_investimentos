---
id: "reference-guide/entries/passerr"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > PassErr"
paginas: [136]
palavras_chave: ["PassErr"]
categoria: "Catalog >"
anterior: "reference-guide/entries/pto-ry.md"
proximo: "reference-guide/entries/piecewise.md"
---

<!-- p. 136 -->

# PassErr

PassErr

Passes an error to the next level.

If system variable errCode is zero, PassErr does not do anything.

The Else clause of the Try...Else...EndTry block should use ClrErr or PassErr. If the error is to be processed or ignored, use ClrErr. If what to do with the error is not known, use PassErr to send it to the next error handler. If there are no more pending Try...Else...EndTry error handlers, the error dialog box will be displayed as normal.

Note: See also ClrErr, page 25, and Try, page 192.

Note for entering the example: For instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

Catalog > [Catalog]

For an example of PassErr, See Example 2 under the Try command, page 192.
