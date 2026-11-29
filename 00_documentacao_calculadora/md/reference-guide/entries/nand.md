---
id: "reference-guide/entries/nand"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > nand"
paginas: [123, 124]
palavras_chave: ["nand", "[ctrl]"]
categoria: null
anterior: "reference-guide/entries/multregtests.md"
proximo: "reference-guide/entries/ncr.md"
---

<!-- p. 123 -->

# nand

BooleanExpr1 nand BooleanExpr2 returns Boolean expression BooleanList1 nand BooleanList2 returns Boolean list BooleanMatrix1 nand BooleanMatrix2 returns Boolean matrix

<!-- p. 124 -->

Returns the negation of a logical and operation on the two arguments. Returns true, false, or a simplified form of the equation.

For lists and matrices, returns comparisons element by element.

Integer1 nand Integer2 ⇒ integer

Compares two real integers bit-by-bit using a nand operation. Internally, both integers are converted to signed, 64-bit binary numbers. When corresponding bits are compared, the result is 0 if both bits are 1; otherwise, the result is 1. The returned value represents the bit results, and is displayed according to the Base mode.

You can enter the integers in any number base. For a binary or hexadecimal entry, you must use the 0b or 0h prefix, respectively. Without a prefix, integers are treated as decimal (base 10).

<!-- p. 123 -->

[ctrl][=] keys

![p0123_i01.png](../../assets/reference-guide/p0123_i01.png)

*(exemplo não transcrito)*

<!-- p. 124 -->

[ctrl][=] keys

![p0124_i01.png](../../assets/reference-guide/p0124_i01.png)

*(exemplo não transcrito)*
