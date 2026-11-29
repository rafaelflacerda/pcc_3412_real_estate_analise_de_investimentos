---
id: "reference-guide/entries/shift"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > shift()"
paginas: [169, 170]
palavras_chave: ["shift()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/setmode.md"
proximo: "reference-guide/entries/sign.md"
---

<!-- p. 169 -->

# shift()

shift(Integer1[,#ofShifts]) ⇒ integer

Shifts the bits in a binary integer. You can enter Integer1 in any number base; it is converted automatically to a signed, 64-bit binary form. If the magnitude of Integer1 is too large for this form, a symmetric modulo operation brings it within the range. For more information, see ►Base2, page 17.

If #ofShifts is positive, the shift is to the left. If #ofShifts is negative, the shift is to the right. The default is -1 (shift right one bit).

In a right shift, the rightmost bit is dropped and 0 or 1 is inserted to match the leftmost bit. In a left shift, the leftmost bit is dropped and 0 is inserted as the rightmost bit.

For example, in a right shift:

Each bit shifts right.

0b0000000000000111101011000011010

Inserts 0 if leftmost bit is 0, or 1 if leftmost bit is 1.

produces:

0b00000000000000111101011000011010

The result is displayed according to the Base mode. Leading zeros are not shown.

shift(List1[,#ofShifts]) ⇒ list

Returns a copy of List1 shifted right or left by #ofShifts elements. Does not alter List1.

If #ofShifts is positive, the shift is to the left. If #ofShifts is negative, the shift is to the right. The default is -1 (shift right one element).

<!-- p. 170 -->

Elements introduced at the beginning or end of list by the shift are set to the symbol "undef".

shift(String1[,#ofShifts]) ⇒ string

Returns a copy of String1 shifted right or left by #ofShifts characters. Does not alter String1.

If #ofShifts is positive, the shift is to the left. If #ofShifts is negative, the shift is to the right. The default is -1 (shift right one character).

Characters introduced at the beginning or end of string by the shift are set to a space.

<!-- p. 169 -->

Catalog > [Catalog]

In Bin base mode:

![p0169_i01.png](../../assets/reference-guide/p0169_i01.png)

*(exemplo não transcrito)*

In Hex base mode:

![p0169_i02.png](../../assets/reference-guide/p0169_i02.png)

*(exemplo não transcrito)*

Important: To enter a binary or hexadecimal number, always use the 0b or 0h prefix (zero, not the letter O).

In Dec base mode:

![p0169_i03.png](../../assets/reference-guide/p0169_i03.png)

*(exemplo não transcrito)*

<!-- p. 170 -->

Catalog > [Catalog]

![p0170_i01.png](../../assets/reference-guide/p0170_i01.png)

*(exemplo não transcrito)*
