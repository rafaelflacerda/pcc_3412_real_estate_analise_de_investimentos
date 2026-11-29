---
id: "reference-guide/entries/linsolve"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > linSolve()"
paginas: [107]
palavras_chave: ["linSolve()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/linregttest.md"
proximo: "reference-guide/entries/delta-list.md"
---

<!-- p. 107 -->

# linSolve()

linSolve( SystemOfLinearEqns, Var1, Var2, ...) ⇒ list

linSolve(LinearEqn1 and LinearEqn2 and ..., Var1, Var2, ...) ⇒ list

linSolve({LinearEqn1, LinearEqn2, ...}, Var1, Var2, ...) ⇒ list

linSolve(SystemOfLinearEqns, {Var1, Var2, ...}) ⇒ list

linSolve(LinearEqn1 and LinearEqn2 and ..., {Var1, Var2, ...}) ⇒ list

linSolve({LinearEqn1, LinearEgn2, ...}, {Var1, Var2, ...}) ⇒ list

Returns a list of solutions for the variables Var1, Var2, ...

The first argument must evaluate to a system of linear equations or a single linear equation. Otherwise, an argument error occurs.

For example, evaluating linSolve(x=1 and x=2,x) produces an "Argument Error" result.

Catalog > [Catalog]

![p0107_i01.png](../../assets/reference-guide/p0107_i01.png)

**Exemplo (transcrito):**

```
linSolve({2·x+4·y=3,5·x−3·y=7},{x,y}) ⇢ {(37)/(26),(1)/(26)}
linSolve({2·x=3,5·x−3·y=7},{x,y}) ⇢ {(3)/(2),(1)/(6)}
linSolve({apple+4·pear=23,5·apple−pear=17},{apple,pear}) ⇢ {(13)/(3),(14)/(3)}
linSolve({apple·4+(pear)/(3)=14,⁻apple+pear=6},{apple,pear}) ⇢ {(36)/(13),(114)/(13)}   (em todas as linhas, o primeiro argumento é um sistema no modelo de chave, com uma equação por linha)
```
