---
id: "reference-guide/entries/store-2"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Symbols > →(store)"
paginas: [239]
palavras_chave: ["→(store)", "[ctrl]", "[var]"]
categoria: null
anterior: "reference-guide/entries/constraint-operator.md"
proximo: "reference-guide/entries/assign.md"
---

<!-- p. 239 -->

# →(store)

→ (store)

Expr → Var

List → Var

Matrix → Var

Expr → Function(Param1,...)

List → Function(Param1,...)

Matrix → Function(Param1,...)

If the variable Var does not exist, creates it and initializes it to Expr, List, or Matrix.

If the variable Var already exists and is not locked or protected, replaces its contents with Expr, List, or Matrix.

Hint: If you plan to do symbolic computations using undefined variables, avoid storing anything into commonly used, one-letter variables such as a, b, c, x, y, z, and so on.

Note: You can insert this operator from the keyboard by typing =: as a shortcut. For example, type pi/4 =: myvar.

[ctrl][var] key

![p0239_i03.png](../../assets/reference-guide/p0239_i03.png)

*(exemplo não transcrito)*
