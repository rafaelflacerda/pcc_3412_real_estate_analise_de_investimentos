---
id: "student-software/graphing-differential-equations"
manual: "TI-Nspire CX Student Software Guidebook"
caminho: "Graphs Application > Graphing Differential Equations + Viewing Tables from the Graphs Application"
paginas: [148, 149, 150, 151, 152]
palavras_chave: ["Graphing Differential Equations", "Viewing Tables from the Graphs Application"]
anterior: "student-software/plotting-sequences.md"
proximo: "student-software/editing-relations.md"
---

<!-- p. 148 -->

# Graphing Differential Equations

You can study linear and non-linear differential equations and systems of ordinary differential equations (ODEs), including logistic models and Lotka-Volterra equations (predator-prey models). You can also plot slope and direction fields with interactive implementations of Euler and Runge-Kutta methods.

![p0148_i03.png](../assets/student-software/p0148_i03.png)

<!-- p. 149 -->

![p0121_i02.png](../assets/student-software/p0121_i02.png)

- ODE entry line:

- y1 ODE identifier

- Expression k·y1 defines the relation

- Fields (1,1) for specifying initial condition

- Buttons for adding initial conditions and setting plot parameters

![p0121_i03.png](../assets/student-software/p0121_i03.png)

- Slider to vary coefficient k of the ODE

![p0126_i03.png](../assets/student-software/p0126_i03.png)

- Slope field

![p0149_i01.png](../assets/student-software/p0149_i01.png)

- A solution curve passing through the initial condition

### To Graph a Differential Equation:

1. From the Graph Entry/Edit menu, select Diff Eq.

The ODE is automatically assigned an identifier, such as "y1."

![p0149_i02.png](../assets/student-software/p0149_i02.png)

2. Move to the relation field and enter the expression that defines the relation. For example, you might enter -y1+0.1*y1*y2.

![p0149_i03.png](../assets/student-software/p0149_i03.png)

3. Enter the initial condition for the independent value x0 and for y10.

Note: The x0 value(s) are common to all the ODEs in a problem but can be entered or modified only in the first ODE.

4. (Optional) To study multiple initial conditions for the current ODE, click Add Initial Conditions and enter the conditions.

![p0149_i04.png](../assets/student-software/p0149_i04.png)

<!-- p. 150 -->

![p0150_i01.png](../assets/student-software/p0150_i01.png)

![p0150_i02.png](../assets/student-software/p0150_i02.png)

5. Tap Edit Parameters to set the plot parameters. Select a numerical Solution Method, and then set any additional parameters. You can change these parameters anytime.

![p0150_i03.png](../assets/student-software/p0150_i03.png)

6. Click OK.

7. To enter additional ODEs, press the down arrow to display the next ODE edit field.

<!-- p. 151 -->

As you move among defined ODEs, the graph is updated to reflect any changes. One solution to the ODE is graphed for each IC specified for each shown ODE (selected by check box).

### Summary of Differential Equation Settings

| Solution Method | Selects Euler or Runge-Kutta as the numerical solution method. |
|---|---|
| Iterations Between Plot Step | Computational accuracy for Euler solution method only. Must be an integer value >0. To restore the default, select the down-arrow and select Default. |
| Error Tolerance | Computational accuracy for Runge-Kutta solution method only. Must be a floating-point value ≥1×10-14. To restore the default, select the down- arrow and select Default. |
| Field | None - No field is plotted. Available for any number of ODEs, but required if three or more 1st-order ODEs are active. Graphs a combination of the solution and/or values of one or more ODEs (according to user-configured Axes settings). Slope - Plots a field representing the family of solutions to a single 1st- order ODE. Exactly one ODE must be active. Sets Axes to Default (x and y). Sets Horizontal axis to x (the independent variable). Sets Vertical axis to y (the solution to the ODE). Direction - Graphs a field in the phase plane representing the relationship between a solution and/or values of a system of two 1st- order ODEs (as specified by the CustomAxes setting). Exactly two ODEs must be active. |
| Axes | Default (x and y) - Plots x on the x axis and y (the solutions to the active differential equations) on the y axis. Custom - Lets you select the values to be plotted on the x and y axes respectively. Valid entries include: · x (the independent variable) · y1, y2, and any identifiers defined in the ODE editor · y1', y2', and any derivatives defined in the ODE editor |
| Plot Start | Sets the independent variable value at which the solution plot starts. |
| Plot End | Sets the independent variable value at which the solution plot stops. |
| Plot Step | Sets the increment of the independent variable at which values are plotted. |
| Field Resolution | Sets the number of columns of field rendering elements (line segments) used to draw a slope or direction field. You can change this parameter only if Field = Direction or Slope. |
| Direction Field at x= | Sets the independent variable value at which a direction field is drawn when plotting non-autonomous equations (those that refer to x). Ignored when plotting autonomous equations. You can change this parameter only if Field = Direction. |

<!-- p. 152 -->

## Viewing Tables from the Graphs Application

You can show a table of values for any relation defined in the current problem.

Note: For details about using tables and instructions for accessing tables from the Lists & Spreadsheet application, seeWorking with Tables.

### Showing a Table

- From the Table menu, select Split-screen Table.

The table is displayed with columns of values for the currently defined relations.

![p0152_i01.png](../assets/student-software/p0152_i01.png)

To change which relation is displayed in a column, click the arrow in the top cell of the column, and then select the relation name.

### Hiding the Table

- From the Table menu, select Remove Table.
