---
id: "reference-guide/entries/to-base2"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > ►Base2"
paginas: [21, 22, 23]
palavras_chave: ["►Base2"]
categoria: "Catalog >"
anterior: "reference-guide/entries/bal.md"
proximo: "reference-guide/entries/to-base10.md"
---

<!-- p. 21 -->

# ►Base2

Integer1 ►Base2 ⇒ integer

Note: You can insert this operator from the computer keyboard by typing @>Base2.

<!-- p. 22 -->

Converts Integer1 to a binary number. Binary or hexadecimal numbers always have a 0b or 0h prefix, respectively. Use a zero, not the letter O, followed by b or h.

0b binaryNumber 0h hexadecimalNumber

A binary number can have up to 64 digits. A hexadecimal number can have up to 16.

Without a prefix, Integer1 is treated as decimal (base 10). The result is displayed in binary, regardless of the Base mode.

Negative numbers are displayed in "two's complement" form. For example,

- -1 is displayed as 0hFFFFFFFFFFFFFFFF in Hex base mode 0b111...111 (64 1's) in Binary base mode

- -263 is displayed as 0h8000000000000000 in Hex base mode 0b100...000 (63 zeros) in Binary base mode

If you enter a decimal integer that is outside the range of a signed, 64-bit binary form, a symmetric modulo operation is used to bring the value into the appropriate range. Consider the following examples of values outside the range.

263 becomes -263 and is displayed as 0h8000000000000000 in Hex base mode 0b100...000 (63 zeros) in Binary base mode

264 becomes 0 and is displayed as 0h0 in Hex base mode 0b0 in Binary base mode

<!-- p. 23 -->

-263 - 1 becomes 263 - 1 and is displayed as 0h7FFFFFFFFFFFFFFF in Hex base mode 0b111...111 (64 1's) in Binary base mode

<!-- p. 21 -->

Catalog > [Catalog]

![p0021_i02.png](../../assets/reference-guide/p0021_i02.png)

*(exemplo não transcrito)*

<!-- p. 22 -->

Catalog > [Catalog]

<!-- p. 23 -->

Catalog > [Catalog]
