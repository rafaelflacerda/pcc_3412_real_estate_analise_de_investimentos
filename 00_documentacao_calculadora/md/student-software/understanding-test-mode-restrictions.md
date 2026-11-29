---
id: "student-software/understanding-test-mode-restrictions"
manual: "TI-Nspire CX Student Software Guidebook"
caminho: "Using Test Mode > Understanding Test Mode Restrictions"
paginas: [460, 461, 462, 463]
palavras_chave: ["Understanding Test Mode Restrictions", "Actions > Coordinates", "Geometry > Measurement", "Test > IsPrime"]
anterior: "student-software/working-with-a-document-in-test-mode.md"
proximo: "student-software/appendix-a-conversion-categories-and-units.md"
---

<!-- p. 460 -->

# Understanding Test Mode Restrictions

By default, all restrictions are selected when you enter Test Mode, with the exception of Numerical Solver.

<!-- p. 461 -->

- Selecting a restriction disables or limits its associated features during the Test Mode session.

- Clearing a restriction allows its associated features to be used during the session.

### Restricting Geometry Functions

When you choose to limit geometry functions, all items on the Measurement, Construction, and Transformation menus are disabled.

### Restricting Graphs Functions

On the Graphs menu, the following items are disabled:

- Actions > Coordinates and Equations

- Geometry > Measurement, Construction, and Transformation

### Disabling Function and Conic Grab and Move

- You cannot move any function or conic in Graphs, Geometry, or Scratchpad. For example, if you have graphed y=x 3 , you can select the function but you cannot move or manipulate it by dragging.

- You cannot access the attribute that toggles the displayed form of a conic equation between Standard and Expanded.

- Disabling function and conic grab and move does not apply to lines and functions in Data & Statistics.

- Disabling function grab and move does not restrict sliders in the Graphs and Geometry applications.

- You can still grab the coordinate plane and move it around.

### Disabling Vector Functions

When vector functions are disabled, students cannot calculate the following functions:

- Unit vector [unitV(]

- Cross product [crossP(]

- Dot product [dotP(]

- Eigenvector [eigVc(]

- Eigenvalue [eigVl(]

<!-- p. 462 -->

### Disabling the "isPrime" Function

The isPrime( function determines if a number is a prime number (a whole number greater than two that is evenly divisible only by itself and one). Disabling this function prevents students from selecting the isPrime( command in the Catalog and from selecting Test > IsPrime inMath Operators. If a student manually enters the isPrime( function, submitting the expression results in an error message.

### Disabling Differential Equation Functionality

The Differential Equation graph type is disabled in the Graphs and Geometry applications. Users cannot manually type and graph a differential equation.

Related math functions rk23(, euler(, and deSolve( are also disabled.

### Disabling Inequality Graphing

When inequality graphing is disabled, students cannot graph inequalities with <, >, ≤, and ≥ or grab and drag inequalities to a graph in the Graphs, Geometry, and Scratchpad applications.

### Disabling 3D Graphing

When this feature is disabled, students cannot use the 3D Graphing view.

### Disabling Implicit Graphing, Conic Templates, Conic Analysis, and Geometric Conics

When these features are disabled, students cannot graph equations in terms of x = ay + c or ax + by = c. Conic templates are not available, and students cannot analyze conics or graph the geometric conic of an ellipse, parabola, hyperbola, or conic by five points.

### Disabling Trigonometric Functions

Disabling trigonometric functions prevents students from using the following functions in calculations and graphing.

| csc | sec | cot |
|---|---|---|
| csc -1 , arccsc | sec -1 , arcsec | cot -1 , arccot |
| csch | sech | coth |
| csch -1 , arccsch | sech -1 , arcsech | coth -1 , arccoth |

<!-- p. 463 -->

- Attempting to evaluate any of these functions results in an error message.

- Students cannot select the csc, sec, cot, csc-1, sec-1, and cot-1 functions by pressing [trig] on the software.

- Students cannot select the disabled functions from the Catalog.

### Disabling the logbx Template

Students cannot use the logbx (convert to logbase) and log(a, b) commands and templates, including logbx templates.

- When a students presses [log] on the software, only calculations in log10 format are accepted.

- If a student manually enters log(a,b) or >logbase( into an expression, attempting to evaluate the expression results in an error message.

- Students are allowed to enter log(a), log(a,10), and log(a,10.).

### Disabling Summation Functions and Templates

Students are prevented from using summation functions and templates. The ∑( and sumSeq( functions are disabled.

### Disabling Polynomial Root Finder

The polyRoots(, cPolyRoots(, solve(, simult(, zeros(, and cZeros( functions are disabled. Attempting to evaluate any of these functions results in an error message.

Note: When the polynomial tools are disabled, students cannot use Find Roots of Polynomial, Real Roots of Polynomial, or Complex Roots of Polynomial.

### Disabling Simultaneous Equation Solver

The linSolve( and simult( functions are disabled inmenus and in the Catalog. Attempting to evaluate either of these functions results in an error message.

### Disabling Numerical Solver

The nSolve( is disabled in menus and in the Catalog. Attempting to evaluate either of these functions results in an error message.

### Disabling Sliders

When this feature is disabled, students cannot insert or create sliders in the Graphs, Geometry, Data & Statistics, and Notes applications.
