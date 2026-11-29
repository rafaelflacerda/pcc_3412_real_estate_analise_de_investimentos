---
id: "reference-guide/entries/countif"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > countif()"
paginas: [39, 40]
palavras_chave: ["countif()", "sumIf()", "frequency()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/count.md"
proximo: "reference-guide/entries/cpolyroots.md"
---

<!-- p. 39 -->

# countif()

countif(List,Criteria) ⇒ value

Returns the accumulated count of all elements in List that meet the specified Criteria.

Criteria can be:

- A value, expression, or string. For example, 3 counts only those elements in List that simplify to the value 3.

- A Boolean expression containing the symbol ? as a placeholder for each element. For example, ?<5 counts only those elements in List that are less than 5.

Within the Lists & Spreadsheet application, you can use a range of cells in place of List.

Empty (void) elements in the list are ignored. For more information on empty elements, see page 253.

<!-- p. 40 -->

Note: See also sumIf(), page 182, and frequency(), page 76.

<!-- p. 39 -->

Catalog > [Catalog]

![p0039_i02.png](../../assets/reference-guide/p0039_i02.png)

*(exemplo não transcrito)*

Counts the number of elements equal to 3.

![p0039_i03.png](../../assets/reference-guide/p0039_i03.png)

*(exemplo não transcrito)*

Counts the number of elements equal to "def."

![p0039_i04.png](../../assets/reference-guide/p0039_i04.png)

*(exemplo não transcrito)*

Counts the number of elements equal to x; this example assumes the variable x is undefined.

![p0039_i05.png](../../assets/reference-guide/p0039_i05.png)

*(exemplo não transcrito)*

Counts 1 and 3.

<!-- p. 40 -->

Catalog > [Catalog]

![p0040_i01.png](../../assets/reference-guide/p0040_i01.png)

*(exemplo não transcrito)*

Counts 3, 5, and 7.

![p0040_i02.png](../../assets/reference-guide/p0040_i02.png)

*(exemplo não transcrito)*

Counts 1, 3, 7, and 9.
