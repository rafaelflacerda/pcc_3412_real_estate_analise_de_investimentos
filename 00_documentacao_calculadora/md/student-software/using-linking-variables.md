---
id: "student-software/using-linking-variables"
manual: "TI-Nspire CX Student Software Guidebook"
caminho: "Using Variables > Using (Linking) Variables"
paginas: [117, 118, 119]
palavras_chave: ["Using (Linking) Variables", "[var]", "[enter]"]
anterior: "student-software/creating-variables.md"
proximo: "student-software/naming-variables.md"
---

<!-- p. 117 -->

# Using (Linking) Variables

Sharing, or linking, the variables you create is a powerful tool for math exploration. The display of linked variables is automatically updated when the variable's value changes.

### Linking to Shared Variables

To use a stored variable:

1. Display the page and select the location or object to which you want to link a variable.

2. Select the Variables tool [var].

![p0117_v02.png](../assets/student-software/p0117_v02.png)

The Variables options are displayed. The software knows which types of variables will work in the location or with the object selected and will only display those variables.

3. Use ▲ and ▼ to scroll the list.

-or-

Type part of the variable name.

<!-- p. 118 -->

As you type, the system displays a list of variables that begin with the letters you typed. Typing part of the name enables you to locate a variable more quickly if the list is long.

4. When you locate and highlight the name of the variable you want to use, click the name.

-or-

Press [enter].

The selected variable value is linked.

### Linking a Lists & Spreadsheet Cell to a Variable

When you link a cell to a variable, Lists & Spreadsheet keeps the cell value updated to reflect the current value of the variable. The variable can be any variable in the current problem and can be defined in Graphs & Geometry, Calculator, or any instance of Lists & Spreadsheet.

Note: Do not link to a system variable. Doing so could prevent the variable from being updated by the system. System variables include ans, StatMatrix, and statistics results (such as RegEqn, dfError, and Resid).

1. Click the cell that you want to link to the variable.

2. Open the VarLink menu:

![p0113_i08.png](../assets/student-software/p0113_i08.png)

- Click , and then click Cell.

- Handheld: Press [var].

The VarLink menu is displayed.

![p0118_i01.png](../assets/student-software/p0118_i01.png)

3. Under Link To, scroll to the name of the variable and click it.

The cell shows the value of the variable.

<!-- p. 119 -->

### Using a Variable in a Calculation

After storing a value in a variable, you can use the variable name in an expression as a substitute for the stored value.

1. Enter the expression:

- Type 4*25*num^2 on the entry line, and press Enter.

- Handheld: Type 4 [×] 25 [×] num [x²] on the entry line, and press [enter].

Calculator substitutes 517, the value currently assigned to num, and evaluates the expression.

![p0119_i01.png](../assets/student-software/p0119_i01.png)

2. Enter the expression:

- Type 4*25*nonum^2, and press Enter.

- Handheld: Type 4 [×] 25 [×] nonum [x²] on the entry line, and press [enter].

![p0119_i02.png](../assets/student-software/p0119_i02.png)

CAS: Because the variable nonum has not been defined, it is treated algebraically in the result.

![p0119_i03.png](../assets/student-software/p0119_i03.png)

Because the variable nonum has not been defined, the expression returns an error message.
