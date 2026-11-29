---
id: "reference-guide/entries/dispat"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > DispAt"
paginas: [57, 58, 59]
palavras_chave: ["DispAt", "z()", "z1()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/disp.md"
proximo: "reference-guide/entries/to-dms.md"
---

<!-- p. 57 -->

# DispAt

DispAt int,expr1 [,expr2 ...] ...

![p0057_i06.png](../../assets/reference-guide/p0057_i06.png)

*(exemplo não transcrito)*

<!-- p. 58 -->

DispAt allows you to specify the line where the specified expression or string will be displayed on the screen.

Example

![p0058_i01.png](../../assets/reference-guide/p0058_i01.png)

*(exemplo não transcrito)*

The line number can be specified as an expression.

Please note that the line number is not for the entire screen but for the area immediately following the command/program.

This command allows dashboard-like output from programs where the value of an expression or from a sensor reading is updated on the same line.

![p0058_i02.png](../../assets/reference-guide/p0058_i02.png)

*(exemplo não transcrito)*

DispAt and Disp can be used within the same program.

Note: The maximum number is set to 8 since that matches a screen-full of lines on the handheld screen - as long as the lines don't have 2D math expressions. The exact number of lines depends on the content of the displayed information.

Illustrative examples:

| Define z()= Prgm For n,1,3 DispAt ",n Disp "Hello" z() | Output |
|---|---|
|  | Iteration 1: |
| 1,"N: | Line 1: N:1 |
|  | Line 2: Hello |
| EndFor | Iteration 2: |
| EndPrgm | Line 1: N:2 |
|  | Line 2: Hello |
|  | Line 3: Hello |
|  | Iteration 3: |
|  | Line 1: N:3 |

<!-- p. 59 -->

|  |  | Line 2: Hello Line 3: Hello |
|---|---|---|
|  |  | Line 4: Hello |
| Define z1()= | z1() |  |
| Prgm |  | Line 1: N:3 |
| For n,1,3 |  | Line 2: Hello |
| DispAt 1,"N: |  | Line 3: Hello |
| ",n |  | Line 4: Hello |
| EndFor |  | Line 5: Hello |
| For n,1,4 |  |  |
| Disp "Hello" |  |  |
| EndFor |  |  |
| EndPrgm |  |  |

Error conditions:

| Error Message | Description |
|---|---|
| DispAt line number must be between 1 and 8 | Expression evaluates the line number outside the range 1-8 (inclusive) |
| Too few arguments | The function or command is missing one or more arguments. |
| No arguments | Same as current 'syntax error' dialog |
| Too many arguments | Limit argument. Same error as Disp. |
| Invalid data type | First argument must be a number. |
| Void: DispAt void | "Hello World" Datatype error is thrown for the void (if the callback is defined) |
| Conversion operator: DispAt 2_ft @> _m, "Hello World" | CAS: Datatype Error is thrown (if the callback is defined) Numeric: Conversion will be evaluated and if the result is a valid argument, DispAt print the string at the result line. |

<!-- p. 57 -->

Catalog > [Catalog]

<!-- p. 58 -->

Catalog > [Catalog]

<!-- p. 59 -->

Catalog > [Catalog]
