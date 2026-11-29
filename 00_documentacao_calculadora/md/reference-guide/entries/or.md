---
id: "reference-guide/entries/or"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > or"
paginas: [133, 134]
palavras_chave: ["or"]
categoria: "Catalog >"
anterior: "reference-guide/entries/onevar.md"
proximo: "reference-guide/entries/ord.md"
---

<!-- p. 133 -->

# or

BooleanExpr1 or BooleanExpr2 returns Boolean expression BooleanList1 or BooleanList2 returns Boolean list

<!-- p. 134 -->

BooleanMatrix1 or BooleanMatrix2 returns Boolean matrix

Returns true or false or a simplified form of the original entry.

Returns true if either or both expressions simplify to true. Returns false only if both expressions evaluate to false.

Note: See xor.

Note for entering the example: For instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

Integer1 or Integer2 ⇒ integer

Compares two real integers bit-by-bit using an or operation. Internally, both integers are converted to signed, 64-bit binary numbers. When corresponding bits are compared, the result is 1 if either bit is 1; the result is 0 only if both bits are 0. The returned value represents the bit results, and is displayed according to the Base mode.

You can enter the integers in any number base. For a binary or hexadecimal entry, you must use the 0b or 0h prefix, respectively. Without a prefix, integers are treated as decimal (base 10).

If you enter a decimal integer that is too large for a signed, 64-bit binary form, a symmetric modulo operation is used to bring the value into the appropriate range. For more information, see ►Base2, page 17.

Note: See xor.

<!-- p. 133 -->

Catalog > [Catalog]

![p0133_i01.png](../../assets/reference-guide/p0133_i01.png)

*(exemplo não transcrito)*

<!-- p. 134 -->

Catalog > [Catalog]

![p0134_i01.png](../../assets/reference-guide/p0134_i01.png)

*(exemplo não transcrito)*

In Hex base mode:

![p0134_i02.png](../../assets/reference-guide/p0134_i02.png)

*(exemplo não transcrito)*

Important: Zero, not the letter O.

In Bin base mode:

![p0134_i03.png](../../assets/reference-guide/p0134_i03.png)

*(exemplo não transcrito)*

Note: A binary entry can have up to 64 digits (not counting the 0b prefix). A hexadecimal entry can have up to 16 digits.
