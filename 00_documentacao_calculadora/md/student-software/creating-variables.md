---
id: "student-software/creating-variables"
manual: "TI-Nspire CX Student Software Guidebook"
caminho: "Using Variables > Creating Variables"
paginas: [112, 113, 114, 115, 116, 117]
palavras_chave: ["Creating Variables", "[var]", "[ctrl]", "[enter]"]
anterior: "student-software/using-variables.md"
proximo: "student-software/using-linking-variables.md"
---

<!-- p. 112 -->

# Creating Variables

Any portion or attribute of an object or function created within an application can be stored as a variable. Examples of attributes that can become variables are the area of a rectangle, the radius of a circle, the value contained in a spreadsheet cell or the contents of a row or column, or a function expression. When you create a variable, it is stored in memory.

### Types of Variables

You can store the following data types as variables:

<!-- p. 113 -->

Data type

Examples

![p0113_i01.png](../assets/student-software/p0113_i01.png)

![p0113_i01.png](../assets/student-software/p0113_i01.png)

![p0113_i02.png](../assets/student-software/p0113_i02.png)

Expression

2.54 1.25ᴇ6 2π xmin/10 2+3i (x−2)

2

![p0113_i03.png](../assets/student-software/p0113_i03.png)

List

{2, 4, 6, 8} {1, 1, 2} {"red", "blue", "green"}

![p0113_i05.png](../assets/student-software/p0113_i05.png)

![p0113_i04.png](../assets/student-software/p0113_i04.png)

Matrix

This can be entered as:

[1,2,3;3,6,9]

![p0113_i06.png](../assets/student-software/p0113_i06.png)

Character string

"Hello" "xmin/10"

"The answer is:"

![p0113_i07.png](../assets/student-software/p0113_i07.png)

Function, program myfunc( arg )

ellipse( x, y, r1, r2 )

![p0113_i01.png](../assets/student-software/p0113_i01.png)

![p0113_i01.png](../assets/student-software/p0113_i01.png)

Measurement

area, perimeter, length, slope, angle

When you click or press [var] on a handheld to open the list of stored variables, a symbol indicates the type.

![p0113_i08.png](../assets/student-software/p0113_i08.png)

### Creating a Variable from a Calculator Value

This example shows how to create a variable using a handheld. Complete the following steps to create a variable named num and store the result of the expression 5+8 3 in that variable.

1. On the Calculator entry line, type the expression 5+8^3.

![p0113_i09.png](../assets/student-software/p0113_i09.png)

2. Press ▶ to expand the cursor to the baseline.

![p0113_i10.png](../assets/student-software/p0113_i10.png)

3. Press [ctrl] [var] and then type the variable name num.

<!-- p. 114 -->

![p0114_i01.png](../assets/student-software/p0114_i01.png)

This means: Calculate 5+8 3 and store the result as a variable named num.

4. Press [enter].

Calculator creates the variable num and stores the result there.

![p0114_i02.png](../assets/student-software/p0114_i02.png)

### Creating a Variable in the Computer Software

When creating a variable in the computer software, use the following conventions. As alternatives to using → (store), you can use ":=" or the Define command. All of the following statements are equivalent.

```
5+8 ^3 → num
num := 5+8 ^3
Define num=5+8 ^3
```

### Checking a Variable's Value

You can check the value of an existing variable by entering its name on the Calculator entry line. When you type the name of a stored variable, it appears in bold type.

- On the Calculator entry line, type the variable name num and press [enter].

The value most recently stored in num is displayed as the result.

![p0114_i03.png](../assets/student-software/p0114_i03.png)

### Automatically Creating Variables in Graphs & Geometry

In the Graphs and Geometry applications, functions defined on the entry line are automatically stored as variables.

![p0114_i04.png](../assets/student-software/p0114_i04.png)

In this example, f1(x)=x 3 is a variable definition, which allows it to be displayed in other applications including a table in the Lists & Spreadsheet application.

<!-- p. 115 -->

### Creating a Variable from a Graphs & Geometry Value

1. Click the value to store as a variable.

![p0115_i01.png](../assets/student-software/p0115_i01.png)

![p0113_i08.png](../assets/student-software/p0113_i08.png)

2. Click .

Handheld: Press [var].

The Variables options are displayed with Store Var highlighted.

![p0115_i02.png](../assets/student-software/p0115_i02.png)

3. Press [enter]. VAR := appears before the selected value. This is the default name.

![p0115_v04.png](../assets/student-software/p0115_v04.png)

![p0115_i03.png](../assets/student-software/p0115_i03.png)

4. Replace the default name VAR with the variable name you want to give the value.

5. When the variable name is typed, press [enter].

![p0115_v05.png](../assets/student-software/p0115_v05.png)

<!-- p. 116 -->

The value is saved to that variable name, and the stored value or its name appears in bold text to indicate it is a stored value.

![p0116_i01.png](../assets/student-software/p0116_i01.png)

Note: You can also share a Graphs & Geometry axis end value with other applications. If necessary, click Actions, Show/Hide Axes End Values to display the end values on the horizontal and vertical axes. Click the number for an end value to highlight it in the entry field. Name the variable and store it for use with other applications by using any method described in Step 2.

### Automatically Creating Variables in Lists & Spreadsheet

Naming a list at the top of a Lists & Spreadsheet column automatically stores that value as a list variable. This variable can be used in other applications including Data & Statistics.

### Creating a Variable from a Lists & Spreadsheet Cell Value

You can share a cell value with other applications. When defining or referring to a shared cell in Lists & Spreadsheet, precede the name with an apostrophe (').

1. Click the cell that you want to share.

![p0113_i08.png](../assets/student-software/p0113_i08.png)

2. Click to open the Variables menu.

Handheld: Press [var].

![p0116_i02.png](../assets/student-software/p0116_i02.png)

<!-- p. 117 -->

### 3. Click Store Var.

A formula is inserted into the cell with var as a placeholder for a variable name.

![p0117_i01.png](../assets/student-software/p0117_i01.png)

4. Replace the letters "var" with a name for the variable, and press [enter].

The value is now available as a variable to other applications within the same problem.

Note: If a variable with the name you specified already exists in the current problem space, Lists & Spreadsheet displays an error message.
