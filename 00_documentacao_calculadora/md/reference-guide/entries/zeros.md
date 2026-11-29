---
id: "reference-guide/entries/zeros"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > zeros()"
paginas: [207, 208, 209]
palavras_chave: ["zeros()", "solve()", "cSolve()", "cZeros()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/xor.md"
proximo: "reference-guide/entries/zinterval.md"
---

<!-- p. 207 -->

# zeros()

zeros(Expr, Var) ⇒ list

zeros(Expr, Var=Guess) ⇒ list

Returns a list of candidate real values of Var that make Expr=0. zeros() does this by computing exp►list(solve (Expr=0,Var),Var).

For some purposes, the result form for zeros() is more convenient than that of solve(). However, the result form of zeros () cannot express implicit solutions, solutions that require inequalities, or solutions that do not involve Var.

<!-- p. 208 -->

Note: See also cSolve(), cZeros(), and solve().

zeros({Expr1, Expr2}, {VarOrGuess1, VarOrGuess2 [, … ]}) ⇒ matrix

Returns candidate real zeros of the simultaneous algebraic expressions, where each VarOrGuess specifies an unknown whose value you seek.

Optionally, you can specify an initial guess for a variable. Each VarOrGuess must have the form:

variable

- or - variable = real or non-real number

For example, x is valid and so is x=3.

If all of the expressions are polynomials and if you do NOT specify any initial guesses, zeros() uses the lexical Gröbner/Buchberger elimination method to attempt to determine all real zeros.

For example, suppose you have a circle of radius r at the origin and another circle of radius r centered where the first circle crosses the positive x-axis. Use zeros() to find the intersections.

As illustrated by r in the example to the right, simultaneous polynomial expressions can have extra variables that have no values, but represent given numeric values that could be substituted later.

Each row of the resulting matrix represents an alternate zero, with the components ordered the same as the varOrGuess list. To extract a row, index the matrix by [row].

<!-- p. 209 -->

You can also (or instead) include unknowns that do not appear in the expressions. For example, you can include z as an unknown to extend the previous example to two parallel intersecting cylinders of radius r. The cylinder zeros illustrate how families of zeros might contain arbitrary constants in the form ck, where k is an integer suffix from 1 through 255.

For polynomial systems, computation time or memory exhaustion may depend strongly on the order in which you list unknowns. If your initial choice exhausts memory or your patience, try rearranging the variables in the expressions and/or varOrGuess list.

If you do not include any guesses and if any expression is non-polynomial in any variable but all expressions are linear in the unknowns, zeros() uses Gaussian elimination to attempt to determine all real zeros.

If a system is neither polynomial in all of its variables nor linear in its unknowns, zeros() determines at most one zero using an approximate iterative method. To do so, the number of unknowns must equal the number of expressions, and all other variables in the expressions must simplify to numbers.

Each unknown starts at its guessed value if there is one; otherwise, it starts at 0.0.

Use guesses to seek additional zeros one by one. For convergence, a guess may have to be rather close to a zero.

<!-- p. 207 -->

Catalog > [Catalog]

![p0207_i03.png](../../assets/reference-guide/p0207_i03.png)

**Exemplo (transcrito):**

```
zeros(a·x^2+b·x+c,x) ⇢ {(√(b^2−4·a·c)−b)/(2·a),(⁻(√(b^2−4·a·c)+b))/(2·a)}
a·x^2+b·x+c|x=Ans[2] ⇢ 0
```

![p0207_i04.png](../../assets/reference-guide/p0207_i04.png)

**Exemplo (transcrito):**

```
exact(zeros(a·(e^x+x)·(sign(x)−1),x)) ⇢ {[]}   (a chave contém a caixa de modelo vazia)
exact(solve(a·(e^x+x)·(sign(x)−1)=0,x)) ⇢ e^x+x=0 or x>0 or a=0
```

<!-- p. 208 -->

Catalog > [Catalog]

![p0178_i01.png](../../assets/reference-guide/p0178_i01.png)

**Exemplo (transcrito):**

```
(gráfico de duas circunferências de mesmo raio, uma centrada na origem e outra centrada num ponto do eixo x, que se cruzam; pontos marcados na origem e no centro da segunda; eixos x e y com marcas 1)
```

![p0208_i01.png](../../assets/reference-guide/p0208_i01.png)

**Exemplo (transcrito):**

```
zeros({x^2+y^2−r^2,(x−r)^2+y^2−r^2},{x,y}) ⇢ [(r)/(2),(⁻√(3)·r)/(2);(r)/(2),(√(3)·r)/(2)]
```

Extract row 2:

![p0208_i02.png](../../assets/reference-guide/p0208_i02.png)

**Exemplo (transcrito):**

```
Ans[2] ⇢ [(r)/(2),(√(3)·r)/(2)]
```

<!-- p. 209 -->

Catalog > [Catalog]

![p0209_i01.png](../../assets/reference-guide/p0209_i01.png)

**Exemplo (transcrito):**

```
zeros({x^2+y^2−r^2,(x−r)^2+y^2−r^2},{x,y,z}) ⇢ [(r)/(2),(⁻√(3)·r)/(2),c1;(r)/(2),(√(3)·r)/(2),c1]
```

![p0209_i02.png](../../assets/reference-guide/p0209_i02.png)

**Exemplo (transcrito):**

```
zeros({x+e^z·y−1,x−y−sin(z)},{x,y}) ⇢ [(e^z·sin(z)+1)/(e^z+1),(⁻(sin(z)−1))/(e^z+1)]
```

![p0209_i03.png](../../assets/reference-guide/p0209_i03.png)

**Exemplo (transcrito):**

```
zeros({e^z·y−1,⁻y−sin(z)},{y,z}) ⇢ [0.041458,3.18306;0.001871,6.28131;4.76ᴇ⁻11,1796.99;2.ᴇ⁻13,254.469]
```

![p0209_i04.png](../../assets/reference-guide/p0209_i04.png)

**Exemplo (transcrito):**

```
zeros({e^z·y−1,⁻y−sin(z)},{y,z=2·π}) ⇢ [0.001871,6.28131]
```
