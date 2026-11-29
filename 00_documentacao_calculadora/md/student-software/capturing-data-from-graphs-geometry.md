---
id: "student-software/capturing-data-from-graphs-geometry"
manual: "TI-Nspire CX Student Software Guidebook"
caminho: "Lists & Spreadsheet Application > Capturing Data from Graphs & Geometry + Using Table Data for Statistical Analysis"
paginas: [283, 284, 285, 286, 287, 288, 289]
palavras_chave: ["Capturing Data from Graphs & Geometry", "Using Table Data for Statistical Analysis", "Data > Data Capture", "[ctrl]"]
anterior: "student-software/exchanging-data-with-other-computer-software.md"
proximo: "student-software/statistics-input-descriptions.md"
---

# Capturing Data from Graphs & Geometry

<!-- p. 283 -->

### Copying Cells from an Excel® Spreadsheet

You can copy up to 26 columns and 2500 rows from an Excel® spreadsheet to a Lists & Spreadsheet application.

1. Drag to select the values that you want to copy from the Excel® spreadsheet. To copy an entire column, click the column identifier at the top of the column.

Note: If you select non-contiguous columns in the Excel® spreadsheet, they will be pasted as contiguous columns in Lists & Spreadsheet.

2. Use the standard key shortcut for copying a selection.

3. In Lists & Spreadsheet, click the cells where you want the data to be pasted.

Windows®: Press Ctrl+C.

Mac®: Press ⌘+C.

If you are copying a range of cells, they will be pasted so that the upper-left corner of the range is positioned at the selected cell. Any data in those cells in will be overwritten.

4. Paste the data.

Windows®: Press Ctrl+V.

Mac®: Press ⌘+V.

Handheld: Press [ctrl] [V].

Note: Categorical data must be enclosed in quotes (" ") after the data is pasted.

### Capturing Data fromGraphs & Geometry

You can use Lists & Spreadsheet application to capture information about objects in the Graphs & Geometry application. For example, you could track changes in the area of a triangle as you change the length of a side in the Graphs & Geometry application.

Captured values replace values in the column. If you prefer, you can remove all data from a column before starting a new capture by clicking Clear Data on the Data menu.

### Capturing Data Manually

1. Make sure the data value that you want to capture is linked to a variable name.

2. Click the column formula cell (the second cell from the top) of the column in which you want to capture the values.

Note: Captured values replace values in the column.

<!-- p. 284 -->

3. Click Data > Data Capture >Manual.

A capture expression is inserted into the column formula cell with var as a placeholder for the name of the variable you are capturing.

![p0284_i01.png](../assets/student-software/p0284_i01.png)

4. Replace the letters "var" with the name of the variable to capture from Graphs & Geometry. For example, type area.

The formula cell now contains an expression similar to =capture(area,0).

![p0284_i02.png](../assets/student-software/p0284_i02.png)

Note: The argument "0" tells Lists & Spreadsheet that you want to trigger each capture manually.

5. Press Enter.

6. From the Graphs & Geometry application, change the object with a measured value stored as the variable (area, in this example) referenced in the data capture expression.

7. Each time you are ready to capture the current value of area, press the capture keys.

Windows®: Press Ctrl+. (the period key).

Mac®: Hold down ⌘ and press . (the period key).

Handheld: Press [ctrl] [.].

The current area value is added to the end of the list as a list element.

<!-- p. 285 -->

### Capturing Data Automatically

When you capture data automatically, you can specify that you want the captures to be triggered by:

- Changes in the captured variable only.

- Changes in the captured variable or additional variables.

This lets you set up multiple columns of synchronized captures, such as the x and y coordinates of a moving object.

1. Clear all columns that you will be using for the captured data.

2. Make sure any data values that you want to capture are linked to variable names.

3. Click the column formula cell (the second cell from the top) of the column in which you want to capture the values.

4. Click Data >Data Capture >Automatic.

A capture expression is inserted into the column formula cell with var as a placeholder for the name of the variable you are capturing.

![p0285_i01.png](../assets/student-software/p0285_i01.png)

5. Replace the letters "var" with the name of the variable to capture. For example, type objpathX. Alternatively, you can select the variable name from the Variables menu.

The formula cell now contains an expression similar to =capture(objpathX,1).

![p0285_i02.png](../assets/student-software/p0285_i02.png)

Note: The argument "1" tells Lists & Spreadsheet that you want the captures to be triggered by the variable change.

<!-- p. 286 -->

6. If you want the capture to also be triggered by changes in an additional variable or variables, type a comma after the 1, and then type the variable name or the name of a list that itemizes the variables.

The formula cell will contain an expression similar to =capture (objpathX,1,objpathY).

7. Press Enter to complete the formula.

8. If you are capturing multiple columns of synchronized data, set up the additional columns. For example, you might set up a second capture variable using =capture(objpathY,1,objpathX).

9. When you are ready to capture the values, begin moving the object or start the animation that affects it in Graphs & Geometry.

Each captured value is added to the end of the list.

### Synchronizing Captured Data for a Point

To ensure that both coordinate values for a point are captured even if only one coordinate changes, you can add {'a,'b} in the third argument of the capture expression.

1. In a Graphs & Geometry application, create a point with variables (a,b).

![p0286_i01.png](../assets/student-software/p0286_i01.png)

2. Add a Lists & Spreadsheets application to the problem.

3. Enter the capture expressions for both variables.

Column A: =capture('a,1,{'a,'b})

Column B: =capture('b,1,{'a,'b})

<!-- p. 287 -->

![p0287_i01.png](../assets/student-software/p0287_i01.png)

4. Move the slider for variable a.

![p0287_i02.png](../assets/student-software/p0287_i02.png)

The data captured for b synchronizes accordingly.

![p0287_i03.png](../assets/student-software/p0287_i03.png)

5. Move the slider for variable b.

<!-- p. 288 -->

![p0288_i01.png](../assets/student-software/p0288_i01.png)

The data captured for a synchronizes accordingly.

![p0288_i02.png](../assets/student-software/p0288_i02.png)

## Using Table Data for Statistical Analysis

Tools on the Statistics menu provide access to wizards that help you perform statistical analyses on the data in table columns. You specify the location of the data, and Lists & Spreadsheet stores the results in two columns: one for the result names, and one for the corresponding values.

### Plotting Statistical Data

Some statistics wizards include a Draw check box. By default, the box is not selected. Selecting this box creates a Data & Statistics work area on the page, displays the calculated results in Lists & Spreadsheet, and draws the results of the statistical analysis in the Data & Statistics work area.

Note: For functions that support the Draw option, the option is available only if you type the function in a column formula cell.

<!-- p. 289 -->

![p0289_i01.png](../assets/student-software/p0289_i01.png)

Draw check box (as shown in the z Test wizard).
