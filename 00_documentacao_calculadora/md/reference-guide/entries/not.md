---
id: "reference-guide/entries/not"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > not"
paginas: [129, 130]
palavras_chave: ["not"]
categoria: "Catalog >"
anterior: "reference-guide/entries/normpdf.md"
proximo: "reference-guide/entries/npr.md"
---

<!-- p. 129 -->

# not

not BooleanExpr ⇒ Boolean expression

Returns true, false, or a simplified form of the argument.

not Integer1 ⇒ integer

<!-- p. 130 -->

Returns the one's complement of a real integer. Internally, Integer1 is converted to a signed, 64-bit binary number. The value of each bit is flipped (0 becomes 1, and vice versa) for the one's complement. Results are displayed according to the Base mode.

You can enter the integer in any number base. For a binary or hexadecimal entry, you must use the 0b or 0h prefix, respectively. Without a prefix, the integer is treated as decimal (base 10).

If you enter a decimal integer that is too large for a signed, 64-bit binary form, a symmetric modulo operation is used to bring the value into the appropriate range. For more information, see ►Base2, page 17.

<!-- p. 129 -->

Catalog > [Catalog]

![p0129_i02.png](../../assets/reference-guide/p0129_i02.png)

*(exemplo não transcrito)*

In Hex base mode:

Important: Zero, not the letter O.

![p0129_i03.png](../../assets/reference-guide/p0129_i03.png)

*(exemplo não transcrito)*

<!-- p. 130 -->

Catalog > [Catalog]

In Bin base mode:

![p0130_i01.png](../../assets/reference-guide/p0130_i01.png)

*(exemplo não transcrito)*

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.

Note: A binary entry can have up to 64 digits (not counting the 0b prefix). A hexadecimal entry can have up to 16 digits.
