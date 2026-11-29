---
id: "reference-guide/entries/frequency"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > frequency()"
paginas: [80, 81]
palavras_chave: ["frequency()", "countIf()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/freqtableto-list.md"
proximo: "reference-guide/entries/ftest-2samp.md"
---

<!-- p. 80 -->

# frequency()

frequency(List1,binsList) ⇒ list

Returns a list containing counts of the elements in List1. The counts are based on ranges (bins) that you define in binsList.

If binsList is {b(1), b(2), …, b(n)}, the specified ranges are {?≤b(1), b(1)<?≤b (2),…,b(n-1)<?≤b(n), b(n)>?}. The resulting list is one element longer than binsList.

Each element of the result corresponds to the number of elements from List1 that are in the range of that bin. Expressed in terms of the countIf() function, the result is { countIf(list, ?≤b (1)), countIf(list, b(1)<?≤b(2)), …, countIf (list, b(n-1)<?≤b(n)), countIf(list, b(n)>?)}.

Elements of List1 that cannot be "placed in a bin" are ignored. Empty (void) elements are also ignored. For more information on empty elements, see page 253.

<!-- p. 81 -->

Within the Lists & Spreadsheet application, you can use a range of cells in place of both arguments.

Note: See also countIf(), page 35.

<!-- p. 80 -->

Catalog > [Catalog]

![p0080_i01.png](../../assets/reference-guide/p0080_i01.png)

*(exemplo não transcrito)*

Explanation of result:

- 2 elements from Datalist are ≤2.5

- 4 elements from Datalist are >2.5 and ≤4.5

3 elements from Datalist are >4.5

The element "hello" is a string and cannot be placed in any of the defined bins.

<!-- p. 81 -->

Catalog > [Catalog]
