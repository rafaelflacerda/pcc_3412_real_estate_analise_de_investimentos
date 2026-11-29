---
id: "reference-guide/entries/varsamp"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > varSamp()"
paginas: [203, 204]
palavras_chave: ["varSamp()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/varpop.md"
proximo: "reference-guide/entries/wait.md"
---

<!-- p. 203 -->

# varSamp()

varSamp(List[, freqList]) ⇒ expression

Returns the sample variance of List.

Each freqList element counts the number of consecutive occurrences of the corresponding element in List.

Note: List must contain at least two elements.

<!-- p. 204 -->

If an element in either list is empty (void), that element is ignored, and the corresponding element in the other list is also ignored. For more information on empty elements, see page 253.

varSamp(Matrix1[, freqMatrix]) ⇒ matrix

Returns a row vector containing the sample variance of each column in Matrix1.

Each freqMatrix element counts the number of consecutive occurrences of the corresponding element in Matrix1.

If an element in either matrix is empty (void), that element is ignored, and the corresponding element in the other matrix is also ignored. For more information on empty elements, see page 253.

Note: Matrix1 must contain at least two rows.

<!-- p. 203 -->

Catalog > [Catalog]

![p0203_i02.png](../../assets/reference-guide/p0203_i02.png)

*(exemplo não transcrito)*

<!-- p. 204 -->

Catalog > [Catalog]

![p0204_i01.png](../../assets/reference-guide/p0204_i01.png)

*(exemplo não transcrito)*
