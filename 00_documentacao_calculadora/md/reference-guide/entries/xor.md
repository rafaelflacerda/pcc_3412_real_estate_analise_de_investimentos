---
id: "reference-guide/entries/xor"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > xor"
paginas: [206, 207]
palavras_chave: ["xor"]
categoria: "Catalog >"
anterior: "reference-guide/entries/while.md"
proximo: "reference-guide/entries/zeros.md"
---

<!-- p. 206 -->

# xor

BooleanExpr1 xor BooleanExpr2 returns Boolean expressionBooleanList1 xor BooleanList2 returns Boolean listBooleanMatrix1 xor BooleanMatrix2 returns Boolean matrix

Returns true if BooleanExpr1 is true and BooleanExpr2 is false, or vice versa.

Returns false if both arguments are true or if both are false. Returns a simplified Boolean expression if either of the arguments cannot be resolved to true or false.

<!-- p. 207 -->

Note: See or, 1.

Integer1 xor Integer2⇒ integer

Compares two real integers bit-by-bit using an xor operation. Internally, both integers are converted to signed, 64-bit binary numbers. When corresponding bits are compared, the result is 1 if either bit (but not both) is 1; the result is 0 if both bits are 0 or both bits are 1. The returned value represents the bit results, and is displayed according to the Base mode.

You can enter the integers in any number base. For a binary or hexadecimal entry, you must use the 0b or 0h prefix, respectively. Without a prefix, integers are treated as decimal (base 10).

If you enter a decimal integer that is too large for a signed, 64-bit binary form, a symmetric modulo operation is used to bring the value into the appropriate range. For more information, see

►Base2, page 17.

Note: See or, 1.

<!-- p. 206 -->

Catalog > [Catalog]

![p0206_i03.png](../../assets/reference-guide/p0206_i03.png)

*(exemplo não transcrito)*

<!-- p. 207 -->

Catalog > [Catalog]

In Hex base mode:

Important: Zero, not the letter O.

![p0207_i01.png](../../assets/reference-guide/p0207_i01.png)

*(exemplo não transcrito)*

In Bin base mode:

![p0207_i02.png](../../assets/reference-guide/p0207_i02.png)

*(exemplo não transcrito)*

Note: A binary entry can have up to 64 digits (not counting the 0b prefix). A hexadecimal entry can have up to 16 digits.
