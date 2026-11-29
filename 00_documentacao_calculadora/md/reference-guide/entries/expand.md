---
id: "reference-guide/entries/expand"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > expand()"
paginas: [70, 71]
palavras_chave: ["expand()", "factor()", "propFrac()", "comDenom()", "sign()", "tExpand()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/expto-list.md"
proximo: "reference-guide/entries/expr.md"
---

<!-- p. 70 -->

# expand()

expand(Expr1 [, Var]) ⇒ expression  
expand(List1 [,Var]) ⇒ list  
expand(Matrix1 [,Var]) ⇒ matrix

expand(Expr1) returns Expr1 expanded with respect to all its variables. The expansion is polynomial expansion for polynomials and partial fraction expansion for rational expressions.

The goal of expand() is to transform Expr1 into a sum and/or difference of simple terms. In contrast, the goal of factor() is to transform Expr1 into a product and/or quotient of simple factors.

expand(Expr1,Var) returns Expr1 expanded with respect to Var. Similar powers of Var are collected. The terms and their factors are sorted with Var as the main variable. There might be some incidental factoring or expansion of the collected coefficients. Compared to omitting Var, this often saves time, memory, and screen space, while making the expression more comprehensible.

<!-- p. 71 -->

Even when there is only one variable, using Var might make the denominator factorization used for partial fraction expansion more complete.

Hint: For rational expressions, propFrac() is a faster but less extreme alternative to expand().

Note: See also comDenom() for an expanded numerator over an expanded denominator.

expand(Expr1,[Var]) also distributes logarithms and fractional powers regardless of Var. For increased distribution of logarithms and fractional powers, inequality constraints might be necessary to guarantee that some factors are nonnegative.

expand(Expr1, [Var]) also distributes absolute values, sign(), and exponentials, regardless of Var.

Note: See also tExpand() for trigonometric angle-sum and multiple-angle expansion.

<!-- p. 70 -->

Catalog > [Catalog]

![p0070_i01.png](../../assets/reference-guide/p0070_i01.png)

*(exemplo não transcrito)*

![p0070_i02.png](../../assets/reference-guide/p0070_i02.png)

*(exemplo não transcrito)*

<!-- p. 71 -->

Catalog > [Catalog]

![p0071_i01.png](../../assets/reference-guide/p0071_i01.png)

*(exemplo não transcrito)*

![p0071_i02.png](../../assets/reference-guide/p0071_i02.png)

*(exemplo não transcrito)*
