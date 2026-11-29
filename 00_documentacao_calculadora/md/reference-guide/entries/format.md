---
id: "reference-guide/entries/format"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > format()"
paginas: [78, 79]
palavras_chave: ["format()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/for.md"
proximo: "reference-guide/entries/fpart.md"
---

<!-- p. 78 -->

# format()

format(Expr[, formatString]) ⇒ string

Returns Expr as a character string based on the format template.

Expr must simplify to a number.

formatString is a string and must be in the form: "F[n]", "S[n]", "E[n]", "G[n][c]", where [ ] indicate optional portions.

F[n]: Fixed format. n is the number of digits to display after the decimal point.

S[n]: Scientific format. n is the number of digits to display after the decimal point.

E[n]: Engineering format. n is the number of digits after the first significant digit. The exponent is adjusted to a multiple of three, and the decimal point is moved to the right by zero, one, or two digits.

<!-- p. 79 -->

G[n][c]: Same as fixed format but also separates digits to the left of the radix into groups of three. c specifies the group separator character and defaults to a comma. If c is a period, the radix will be shown as a comma.

[Rc]: Any of the above specifiers may be suffixed with the Rc radix flag, where c is a single character that specifies what to substitute for the radix point.

<!-- p. 78 -->

Catalog > [Catalog]

![p0078_i02.png](../../assets/reference-guide/p0078_i02.png)

**Exemplo (transcrito):**

```
format(1.234567,"f3") ⇢ "1.235"
format(1.234567,"s2") ⇢ "1.23ᴇ0"
format(1.234567,"e3") ⇢ "1.235ᴇ0"
format(1.234567,"g3") ⇢ "1.235"
format(1234.567,"g3") ⇢ "1,234.567"
format(1.234567,"g3,r:") ⇢ "1:235"
```

<!-- p. 79 -->

Catalog > [Catalog]
