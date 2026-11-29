---
id: "reference-guide/entries/text"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > Text"
paginas: [192, 193]
palavras_chave: ["Text", "text_demo()", "[enter]"]
categoria: "Catalog >"
anterior: "reference-guide/entries/texpand.md"
proximo: "reference-guide/entries/then.md"
---

<!-- p. 192 -->

# Text

TextpromptString[, DispFlag]

Programming command: Pauses the program and displays the character string promptString in a dialog box.

When the user selects OK, program execution continues.

The optional flag argument can be any expression.

<!-- p. 193 -->

- If DispFlag is omitted or evaluates to 1, the text message is added to the Calculator history.

- If DispFlag evaluates to 0, the text message is not added to the history.

If the program needs a typed response from the user, refer to Request, page 150, or RequestStr, page 151.

Note: You can use this command within a user-defined program but not within a function.

<!-- p. 192 -->

Catalog > [Catalog]

Define a program that pauses to display each of five random numbers in a dialog box.

Within the Prgm...EndPrgm template, complete each line by pressing [return] instead of [enter]. On the computer keyboard, hold down Alt and press Enter.

<!-- p. 193 -->

Catalog > [Catalog]

```
Define text_demo()=Prgm
  For i,1,5
    strinfo:="Random number " & string(rand(i))
    Text strinfo
  EndFor
EndPrgm
```

Run the program:

text_demo()

Sample of one dialog box:

![p0193_i01.png](../../assets/reference-guide/p0193_i01.png)

**Exemplo (transcrito):**

```
(caixa de diálogo) Random number (0.943597)   botão OK
```
