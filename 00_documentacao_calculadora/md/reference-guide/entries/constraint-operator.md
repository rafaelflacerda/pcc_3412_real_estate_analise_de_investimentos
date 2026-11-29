---
id: "reference-guide/entries/constraint-operator"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Symbols > | (constraint operator)"
paginas: [238, 239]
palavras_chave: ["| (constraint operator)", "cSolve()", "cZeros()", "fMax()", "fMin()", "solve()", "zeros()", "[ctrl]", "[catalog]"]
categoria: null
anterior: "reference-guide/entries/1-reciprocal.md"
proximo: "reference-guide/entries/store-2.md"
---

<!-- p. 238 -->

# | (constraint operator)

Expr | BooleanExpr1[and BooleanExpr2]...

Expr | BooleanExpr1[ orBooleanExpr2]...

The constraint ("|") symbol serves as a binary operator. The operand to the left of | is an expression. The operand to the right of | specifies one or more relations that are intended to affect the simplification of the expression. Multiple relations after | must be joined by logical "and" or "or" operators.

The constraint operator provides three basic types of functionality:

- Substitutions

- Interval constraints

- Exclusions

Substitutions are in the form of an equality, such as x=3 or y=sin(x). To be most effective, the left side should be a simple variable. Expr | Variable = value will substitute value for every occurrence of Variable in Expr.

Interval constraints take the form of one or more inequalities joined by logical "and" or "or" operators. Interval constraints also permit simplification that otherwise might be invalid or not computable.

<!-- p. 239 -->

Exclusions use the "not equals" (/= or ≠) relational operator to exclude a specific value from consideration. They are used primarily to exclude an exact solution when using cSolve(), cZeros(), fMax(), fMin(), solve(), zeros(), and so on.

<!-- p. 238 -->

[ctrl][catalog] keys

![p0238_i02.png](../../assets/reference-guide/p0238_i02.png)

*(exemplo não transcrito)*

![p0238_i03.png](../../assets/reference-guide/p0238_i03.png)

*(exemplo não transcrito)*

![p0238_i04.png](../../assets/reference-guide/p0238_i04.png)

*(exemplo não transcrito)*

<!-- p. 239 -->

[ctrl][catalog] keys

![p0239_i01.png](../../assets/reference-guide/p0239_i01.png)

*(exemplo não transcrito)*

![p0239_i02.png](../../assets/reference-guide/p0239_i02.png)

*(exemplo não transcrito)*
