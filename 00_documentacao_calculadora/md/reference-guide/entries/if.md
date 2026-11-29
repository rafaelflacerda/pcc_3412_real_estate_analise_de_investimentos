---
id: "reference-guide/entries/if"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > If"
paginas: [93, 94]
palavras_chave: ["If"]
categoria: "Catalog >"
anterior: "reference-guide/entries/identity.md"
proximo: "reference-guide/entries/iffn.md"
---

<!-- p. 93 -->

# If

If BooleanExpr  
Statement

If BooleanExpr Then  
Block

EndIf

If BooleanExpr evaluates to true, executes the single statement Statement or the block of statements Block before continuing execution.

If BooleanExpr evaluates to false, continues execution without executing the statement or block of statements.

Block can be either a single statement or a sequence of statements separated with the ":" character.

Note for entering the example: For

instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

If BooleanExpr Then Block1

Else

Block2

EndIf

If BooleanExpr evaluates to true, executes Block1 and then skips Block2.

If BooleanExpr evaluates to false, skips Block1 but executes Block2.

<!-- p. 94 -->

Block1 and Block2 can be a single statement.

If BooleanExpr1 Then Block1

ElseIf BooleanExpr2 Then Block2

⋮ElseIf BooleanExprN Then BlockN

EndIf

Allows for branching. If BooleanExpr1 evaluates to true, executes Block1. If BooleanExpr1 evaluates to false, evaluates BooleanExpr2, and so on.

<!-- p. 93 -->

Catalog > [Catalog]

![p0093_i02.png](../../assets/reference-guide/p0093_i02.png)

**Exemplo (transcrito):**

```
Define g(x)=Func
    If x<0 Then
    Return x^2
    EndIf
    EndFunc ⇢ Done
g(⁻2) ⇢ 4
```

![p0093_i03.png](../../assets/reference-guide/p0093_i03.png)

**Exemplo (transcrito):**

```
Define g(x)=Func
    If x<0 Then
    Return ⁻x
    Else
    Return x
    EndIf
    EndFunc ⇢ Done
g(12) ⇢ 12
g(⁻12) ⇢ 12
```

<!-- p. 94 -->

Catalog > [Catalog]

![p0094_i01.png](../../assets/reference-guide/p0094_i01.png)

**Exemplo (transcrito):**

```
Define g(x)=Func
    If x<⁻5 Then
    Return 5
    ElseIf x>⁻5 and x<0 Then
    Return ⁻x
    ElseIf x≥0 and x≠10 Then
    Return x
    ElseIf x=10 Then
    Return 3
    EndIf
    EndFunc ⇢ Done
g(⁻4) ⇢ 4
g(10) ⇢ 3
```
