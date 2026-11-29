---
id: "reference-guide/entries/define"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > Define"
paginas: [51, 52]
palavras_chave: ["Define"]
categoria: "Catalog >"
anterior: "reference-guide/entries/to-decimal.md"
proximo: "reference-guide/entries/define-libpriv.md"
---

<!-- p. 51 -->

# Define

Define Var = Expression  
Define Function(Param1, Param2, ...) = Expression

Defines the variable Var or the user-defined function Function.

Parameters, such as Param1, provide placeholders for passing arguments to the function. When calling a user-defined function, you must supply arguments (for example, values or variables) that correspond to the parameters. When called, the function evaluates Expression using the supplied arguments.

Var and Function cannot be the name of a system variable or built-in function or command.

Note: This form of Define is equivalent to executing the expression: expression → Function(Param1,Param2).

Define Function(Param1, Param2, ...) =  
Func

Block

EndFunc

Define Program(Param1, Param2, ...) =  
Prgm

Block  
EndPrgm

In this form, the user-defined function or program can execute a block of multiple statements.

<!-- p. 52 -->

Block can be either a single statement or a series of statements on separate lines. Block also can include expressions and instructions (such as If, Then, Else, and For).

Note for entering the example: For instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

Note: See also Define LibPriv, page 48, and Define LibPub, page 48.

<!-- p. 51 -->

Catalog > [Catalog]

![p0051_i01.png](../../assets/reference-guide/p0051_i01.png)

**Exemplo (transcrito):**

```
Define g(x,y)=2·x−3·y ⇢ Done
g(1,2) ⇢ ⁻4
1→a: 2→b: g(a,b) ⇢ ⁻4
Define h(x)=when(x<2,2·x−3,⁻2·x+3) ⇢ Done
h(⁻3) ⇢ ⁻9
h(4) ⇢ ⁻5
```

![p0051_i02.png](../../assets/reference-guide/p0051_i02.png)

**Exemplo (transcrito):**

```
Define g(x,y)=Func
    If x>y Then
    Return x
    Else
    Return y
    EndIf
    EndFunc ⇢ Done
g(3,⁻7) ⇢ 3
```

<!-- p. 52 -->

Catalog > [Catalog]

![p0052_i01.png](../../assets/reference-guide/p0052_i01.png)

**Exemplo (transcrito):**

```
Define g(x,y)=Prgm
    If x>y Then
    Disp x," greater than ",y
    Else
    Disp x," not greater than ",y
    EndIf
    EndPrgm ⇢ Done
g(3,⁻7)
    3 greater than ⁻7
    ⇢ Done
```
