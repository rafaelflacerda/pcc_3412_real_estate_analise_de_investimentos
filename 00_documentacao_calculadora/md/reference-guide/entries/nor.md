---
id: "reference-guide/entries/nor"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > nor"
paginas: [127, 128]
palavras_chave: ["nor", "[ctrl]"]
categoria: null
anterior: "reference-guide/entries/nom.md"
proximo: "reference-guide/entries/norm.md"
---

<!-- p. 127 -->

# nor

BooleanExpr1 nor BooleanExpr2 returns Boolean expression BooleanList1 nor BooleanList2 returns Boolean list

<!-- p. 128 -->

BooleanMatrix1 nor BooleanMatrix2 returns Boolean matrix

Returns the negation of a logical or operation on the two arguments. Returns true, false, or a simplified form of the equation.

For lists and matrices, returns comparisons element by element.

Integer1 nor Integer2 ⇒ integer

Compares two real integers bit-by-bit using a nor operation. Internally, both integers are converted to signed, 64-bit binary numbers. When corresponding bits are compared, the result is 1 if both bits are 1; otherwise, the result is 0. The returned value represents the bit results, and is displayed according to the Base mode.

You can enter the integers in any number base. For a binary or hexadecimal entry, you must use the 0b or 0h prefix, respectively. Without a prefix, integers are treated as decimal (base 10).

<!-- p. 127 -->

[ctrl][=] keys

![p0127_i04.png](../../assets/reference-guide/p0127_i04.png)

*(exemplo não transcrito)*

<!-- p. 128 -->

[ctrl][=] keys

![p0128_i01.png](../../assets/reference-guide/p0128_i01.png)

*(exemplo não transcrito)*
