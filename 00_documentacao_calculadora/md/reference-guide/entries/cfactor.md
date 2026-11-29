---
id: "reference-guide/entries/cfactor"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > cFactor()"
paginas: [26]
palavras_chave: ["cFactor()", "factor()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/centraldiff.md"
proximo: "reference-guide/entries/char.md"
---

<!-- p. 26 -->

# cFactor()

cFactor(Expr1[,Var]) ⇒ expression  
cFactor(List1[,Var]) ⇒ list  
cFactor(Matrix1[,Var]) ⇒ matrix

cFactor(Expr1) returns Expr1 factored with respect to all of its variables over a common denominator.

Expr1 is factored as much as possible toward linear rational factors even if this introduces new non-real numbers. This alternative is appropriate if you want factorization with respect to more than one variable.

cFactor(Expr1,Var) returns Expr1 factored with respect to variable Var.

Expr1 is factored as much as possible toward factors that are linear in Var, with perhaps non-real constants, even if it introduces irrational constants or subexpressions that are irrational in other variables.

The factors and their terms are sorted with Var as the main variable. Similar powers of Var are collected in each factor. Include Var if factorization is needed with respect to only that variable and you are willing to accept irrational expressions in any other variables to increase factorization with respect to Var. There might be some incidental factoring with respect to other variables.

For the Auto setting of the Auto or Approximate mode, including Var also permits approximation with floating-point coefficients where irrational coefficients cannot be explicitly expressed concisely in terms of the built-in functions. Even when there is only one variable, including Var might yield more complete factorization.

Note: See also factor().

Catalog > [Catalog]

![p0026_i01.png](../../assets/reference-guide/p0026_i01.png)

*(exemplo não transcrito)*

![p0026_i02.png](../../assets/reference-guide/p0026_i02.png)

*(exemplo não transcrito)*

![p0026_i03.png](../../assets/reference-guide/p0026_i03.png)

*(exemplo não transcrito)*

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.
