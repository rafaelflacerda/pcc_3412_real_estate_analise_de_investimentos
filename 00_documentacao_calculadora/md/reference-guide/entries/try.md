---
id: "reference-guide/entries/try"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > Try"
paginas: [196, 197]
palavras_chave: ["Try"]
categoria: "Catalog >"
anterior: "reference-guide/entries/trace.md"
proximo: "reference-guide/entries/ttest.md"
---

<!-- p. 196 -->

# Try

Try

block1

Else

block2

EndTry

Executes block1 unless an error occurs. Program execution transfers to block2 if an error occurs in block1. System variable errCode contains the error code to allow the program to perform error recovery. For a list of error codes, see "Error codes and messages," page 263.

block1 and block2 can be either a single statement or a series of statements separated with the ":" character.

<!-- p. 197 -->

Note for entering the example: For

instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

To see the commands Try, ClrErr, and PassErr in operation, enter the eigenvals () program shown at the right. Run the program by executing each of the following expressions.

![p0197_i01.png](../../assets/reference-guide/p0197_i01.png)

*(exemplo não transcrito)*

![p0197_i02.png](../../assets/reference-guide/p0197_i02.png)

*(exemplo não transcrito)*

Note: See also ClrErr, page 25, and PassErr, page 132.

<!-- p. 196 -->

Catalog > [Catalog]

![p0196_i02.png](../../assets/reference-guide/p0196_i02.png)

*(exemplo não transcrito)*

<!-- p. 197 -->

Catalog > [Catalog]

Define eigenvals(a,b)=Prgm © Program eigenvals(A,B) displays eigenvalues of A·B

Try Disp "A= ",a Disp "B= ",b Disp " "

Disp "Eigenvalues of A·B are:",eigVl(a*b)

```
Else
    If errCode=230 Then
        Disp "Error: Product of A·B must be a square matrix"
        ClrErr
    Else
        PassErr
    EndIf
EndTry
```

EndPrgm
