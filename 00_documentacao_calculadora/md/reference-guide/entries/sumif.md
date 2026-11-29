---
id: "reference-guide/entries/sumif"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > sumIf()"
paginas: [186, 187]
palavras_chave: ["sumIf()", "countIf()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/sum.md"
proximo: "reference-guide/entries/sumseq.md"
---

<!-- p. 186 -->

# sumIf()

sumIf(List,Criteria[, SumList]) ⇒ value

Returns the accumulated sum of all elements in List that meet the specified Criteria. Optionally, you can specify an alternate list, sumList, to supply the elements to accumulate.

List can be an expression, list, or matrix. SumList, if specified, must have the same dimension(s) as List.

Criteria can be:

- A value, expression, or string. For example, 34 accumulates only those elements in List that simplify to the value 34.

- A Boolean expression containing the symbol ? as a placeholder for each element. For example, ?<10 accumulates only those elements in List that are less than 10.

<!-- p. 187 -->

When a List element meets the Criteria, the element is added to the accumulating sum. If you include sumList, the corresponding element from sumList is added to the sum instead.

Within the Lists & Spreadsheet application, you can use a range of cells in place of List and sumList.

Empty (void) elements are ignored. For more information on empty elements, see page 253.

Note: See also countIf(), page 35.

<!-- p. 186 -->

Catalog > [Catalog]

![p0186_i03.png](../../assets/reference-guide/p0186_i03.png)

*(exemplo não transcrito)*

<!-- p. 187 -->

Catalog > [Catalog]
