---
id: "reference-guide/entries/rotate"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > rotate()"
paginas: [159, 160]
palavras_chave: ["rotate()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/root.md"
proximo: "reference-guide/entries/round.md"
---

<!-- p. 159 -->

# rotate()

rotate(Integer1[,#ofRotations]) ⇒ integer

Rotates the bits in a binary integer. You can enter Integer1 in any number base; it is converted automatically to a signed, 64bit binary form. If the magnitude of Integer1 is too large for this form, a symmetric modulo operation brings it within the range. For more information, see ►Base2, page 17.

If #ofRotations is positive, the rotation is to the left. If #ofRotations is negative, the rotation is to the right. The default is -1 (rotate right one bit).

For example, in a right rotation:

Each bit rotates right.

0b00000000000001111010110000110101

Rightmost bit rotates to leftmost.

produces:

0b10000000000000111101011000011010

The result is displayed according to the Base mode.

rotate(List1[,#ofRotations]) ⇒ list

Returns a copy of List1 rotated right or left by #of Rotations elements. Does not alter List1.

If #ofRotations is positive, the rotation is to the left. If #of Rotations is negative, the rotation is to the right. The default is -1 (rotate right one element).

rotate(String1[,#ofRotations]) ⇒ string

Returns a copy of String1 rotated right or left by #ofRotations characters. Does not alter String1.

<!-- p. 160 -->

If #ofRotations is positive, the rotation is to the left. If #ofRotations is negative, the rotation is to the right. The default is -1 (rotate right one character).

<!-- p. 159 -->

Catalog > [Catalog]

In Bin base mode:

![p0159_i01.png](../../assets/reference-guide/p0159_i01.png)

*(exemplo não transcrito)*

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.

In Hex base mode:

![p0159_i02.png](../../assets/reference-guide/p0159_i02.png)

*(exemplo não transcrito)*

Important: To enter a binary or hexadecimal number, always use the 0b or 0h prefix (zero, not the letter O).

In Dec base mode:

![p0159_i03.png](../../assets/reference-guide/p0159_i03.png)

*(exemplo não transcrito)*

![p0159_i04.png](../../assets/reference-guide/p0159_i04.png)

*(exemplo não transcrito)*

<!-- p. 160 -->

Catalog > [Catalog]
