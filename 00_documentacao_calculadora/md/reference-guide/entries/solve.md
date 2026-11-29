---
id: "reference-guide/entries/solve"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > solve()"
paginas: [176, 177, 178, 179]
palavras_chave: ["solve()", "cSolve()", "cZeros()", "nSolve()", "zeros()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/sinreg.md"
proximo: "reference-guide/entries/sorta.md"
---

<!-- p. 176 -->

# solve()

solve(Equation, Var) ⇒ Boolean expression

solve(Equation, Var=Guess) ⇒ Boolean expression

solve(Inequality, Var) ⇒ Boolean expression

Returns candidate real solutions of an equation or an inequality for Var. The goal is to return candidates for all solutions. However, there might be equations or inequalities for which the number of solutions is infinite.

Solution candidates might not be real finite solutions for some combinations of values for undefined variables.

For the Auto setting of the Auto or Approximate mode, the goal is to produce exact solutions when they are concise, and supplemented by iterative searches with approximate arithmetic when exact solutions are impractical.

Due to default cancellation of the greatest common divisor from the numerator and denominator of ratios, solutions might be solutions only in the limit from one or both sides.

For inequalities of types ≥, ≤, <, or >, explicit solutions are unlikely unless the inequality is linear and contains only Var.

For the Exact mode, portions that cannot be solved are returned as an implicit equation or inequality.

Use the constraint ("|") operator to restrict the solution interval and/or other variables that occur in the equation or inequality. When you find a solution in one interval, you can use the inequality operators to exclude that interval from subsequent searches.

<!-- p. 177 -->

false is returned when no real solutions are found. true is returned if solve() can determine that any finite real value of Var satisfies the equation or inequality.

Since solve() always returns a Boolean result, you can use "and," "or," and "not" to combine results from solve() with each other or with other Boolean expressions.

Solutions might contain a unique new undefined constant of the form nj with j being an integer in the interval 1-255. Such variables designate an arbitrary integer.

In Real mode, fractional powers having odd denominators denote only the real branch. Otherwise, multiple branched expressions such as fractional powers, logarithms, and inverse trigonometric functions denote only the principal branch. Consequently, solve() produces only solutions corresponding to that one real or principal branch.

Note: See also cSolve(), cZeros(), nSolve(), and zeros().

solve(Eqn1 and Eqn2[and …], VarOrGuess1, VarOrGuess2[, …]) ⇒ Boolean expression

solve(SystemOfEqns, VarOrGuess1, VarOrGuess2[, …]) ⇒ Boolean expression

solve({Eqn1, Eqn2 [,...]} {VarOrGuess1,VarOrGuess2 [, … ]}) ⇒ Boolean expression

Returns candidate real solutions to the simultaneous algebraic equations, where each VarOrGuess specifies a variable that you want to solve for.

<!-- p. 178 -->

You can separate the equations with the and operator, or you can enter a SystemOfEqns using a template from the Catalog. The number of VarOrGuess arguments must match the number of equations. Optionally, you can specify an initial guess for a variable. Each VarOrGuess must have the form:

variable

- or - variable = real or non-real number

For example, x is valid and so is x=3.

If all of the equations are polynomials and if you do NOT specify any initial guesses, solve() uses the lexical Gröbner/Buchberger elimination method to attempt to determine all real solutions.

For example, suppose you have a circle of radius r at the origin and another circle of radius r centered where the first circle crosses the positive x-axis. Use solve() to find the intersections.

As illustrated by r in the example to the right, simultaneous polynomial equations can have extra variables that have no values, but represent given numeric values that could be substituted later.

You can also (or instead) include solution variables that do not appear in the equations. For example, you can include z as a solution variable to extend the previous example to two parallel intersecting cylinders of radius r.

The cylinder solutions illustrate how families of solutions might contain arbitrary constants of the form ck, where k is an integer suffix from 1 through 255.

<!-- p. 179 -->

For polynomial systems, computation time or memory exhaustion may depend strongly on the order in which you list solution variables. If your initial choice exhausts memory or your patience, try rearranging the variables in the equations and/or varOrGuess list.

If you do not include any guesses and if any equation is non-polynomial in any variable but all equations are linear in the solution variables, solve() uses Gaussian elimination to attempt to determine all real solutions.

If a system is neither polynomial in all of its variables nor linear in its solution variables, solve() determines at most one solution using an approximate iterative method. To do so, the number of solution variables must equal the number of equations, and all other variables in the equations must simplify to numbers.

Each solution variable starts at its guessed value if there is one; otherwise, it starts at 0.0.

Use guesses to seek additional solutions one by one. For convergence, a guess may have to be rather close to a solution.

<!-- p. 176 -->

Catalog > [Catalog]

![p0176_i01.png](../../assets/reference-guide/p0176_i01.png)

**Exemplo (transcrito):**

```
solve(a·x^2+b·x+c=0,x) ⇢ x=(√(b^2−4·a·c)−b)/(2·a) or x=(⁻(√(b^2−4·a·c)+b))/(2·a)
```

![p0176_i02.png](../../assets/reference-guide/p0176_i02.png)

**Exemplo (transcrito):**

```
Ans|a=1 and b=1 and c=1 ⇢ x=(⁻1)/(2)+(√(3))/(2)·i or x=(⁻1)/(2)−(√(3))/(2)·i
```

![p0176_i03.png](../../assets/reference-guide/p0176_i03.png)

**Exemplo (transcrito):**

```
solve((x−a)·e^x=⁻x·(x−a),x) ⇢ x=a or x=⁻0.567143
```

![p0176_i04.png](../../assets/reference-guide/p0176_i04.png)

**Exemplo (transcrito):**

```
(x+1)·(x−1)/(x−1)+x−3 ⇢ 2·x−2
```

![p0176_i05.png](../../assets/reference-guide/p0176_i05.png)

**Exemplo (transcrito):**

```
solve(5·x−2≥2·x,x) ⇢ x≥(2)/(3)
```

![p0176_i06.png](../../assets/reference-guide/p0176_i06.png)

**Exemplo (transcrito):**

```
exact(solve((x−a)·e^x=⁻x·(x−a),x)) ⇢ e^x+x=0 or x=a
```

In Radian angle mode:

![p0176_i07.png](../../assets/reference-guide/p0176_i07.png)

**Exemplo (transcrito):**

```
solve(tan(x)=(1)/(x),x)|x>0 and x<1 ⇢ x=0.860334
```

<!-- p. 177 -->

Catalog > [Catalog]

![p0177_i01.png](../../assets/reference-guide/p0177_i01.png)

**Exemplo (transcrito):**

```
solve(x=x+1,x) ⇢ false
solve(x=x,x) ⇢ true
```

![p0177_i02.png](../../assets/reference-guide/p0177_i02.png)

**Exemplo (transcrito):**

```
2·x−1≤1 and solve(x^2≠9,x) ⇢ x≠⁻3 and x≤1
```

In Radian angle mode:

![p0177_i03.png](../../assets/reference-guide/p0177_i03.png)

**Exemplo (transcrito):**

```
solve(sin(x)=0,x) ⇢ x=n1·π
```

![p0177_i04.png](../../assets/reference-guide/p0177_i04.png)

**Exemplo (transcrito):**

```
solve(x^((1)/(3))=⁻1,x) ⇢ x=⁻1
solve(√(x)=⁻2,x) ⇢ false
solve(⁻√(x)=⁻2,x) ⇢ x=4
```

![p0177_i05.png](../../assets/reference-guide/p0177_i05.png)

**Exemplo (transcrito):**

```
solve(y=x^2−2 and x+2·y=⁻1,{x,y}) ⇢ x=(⁻3)/(2) and y=(1)/(4) or x=1 and y=⁻1
```

<!-- p. 178 -->

Catalog > [Catalog]

![p0178_i01.png](../../assets/reference-guide/p0178_i01.png)

**Exemplo (transcrito):**

```
(gráfico de duas circunferências de mesmo raio, uma centrada na origem e outra centrada num ponto do eixo x, que se cruzam; pontos marcados na origem e no centro da segunda; eixos x e y com marcas 1)
```

![p0178_i02.png](../../assets/reference-guide/p0178_i02.png)

**Exemplo (transcrito):**

```
solve(x^2+y^2=r^2 and (x−r)^2+y^2=r^2,{x,y}) ⇢ x=(r)/(2) and y=(√(3)·r)/(2) or x=(r)/(2) and y=(⁻√(3)·r)/(2)
```

![p0178_i03.png](../../assets/reference-guide/p0178_i03.png)

**Exemplo (transcrito):**

```
solve(x^2+y^2=r^2 and (x−r)^2+y^2=r^2,{x,y,z}) ⇢ x=(r)/(2) and y=(√(3)·r)/(2) and z=c1 or x=(r)/(2) and y…   (o resultado aparece cortado na margem direita da tela)
```

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.

<!-- p. 179 -->

Catalog > [Catalog]

![p0179_i01.png](../../assets/reference-guide/p0179_i01.png)

**Exemplo (transcrito):**

```
solve(x+e^z·y=1 and x−y=sin(z),{x,y}) ⇢ x=(e^z·sin(z)+1)/(e^z+1) and y=(⁻(sin(z)−1))/(e^z+1)
```

![p0179_i02.png](../../assets/reference-guide/p0179_i02.png)

**Exemplo (transcrito):**

```
solve(e^z·y=1 and ⁻y=sin(z),{y,z}) ⇢ y=2.812ᴇ⁻10 and z=21.9911 or y=0.001871…   (o resultado aparece cortado na margem direita da tela)
```

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.

![p0179_i03.png](../../assets/reference-guide/p0179_i03.png)

**Exemplo (transcrito):**

```
solve(e^z·y=1 and ⁻y=sin(z),{y,z=2·π}) ⇢ y=0.001871 and z=6.28131
```
