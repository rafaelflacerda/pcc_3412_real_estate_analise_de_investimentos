---
id: "student-software/generating-columns-of-data"
manual: "TI-Nspire CX Student Software Guidebook"
caminho: "Lists & Spreadsheet Application > Generating Columns of Data"
paginas: [273, 274, 275, 276]
palavras_chave: ["Generating Columns of Data", "Catalog or click Data > Random > Integer", "RandInt()", "[ctrl]"]
anterior: "student-software/working-with-rows-and-columns-of-data.md"
proximo: "student-software/graphing-spreadsheet-data.md"
---

<!-- p. 273 -->

# Generating Columns of Data

You can create a column of values based on the contents of another column. You can also create a column based on any of several types of sequential data.

Entering a formula in a column's formula cell tells the Lists & Spreadsheet application that you want to apply the formula to all cells in the column, not just to a single cell.

![p0273_i03.png](../assets/student-software/p0273_i03.png)

<!-- p. 274 -->

- ❶ Column formula based on a variable

![p0274_v02.png](../assets/student-software/p0274_v02.png)

- ❷ Column formula based on another column (column A)

![p0274_v03.png](../assets/student-software/p0274_v03.png)

- ❸ Column formula that generates a sequence

![p0274_v04.png](../assets/student-software/p0274_v04.png)

### Notes:

- If you generate data in a column that already contains one or more cell values, Lists & Spreadsheet asks for confirmation before replacing the existing values. Proceeding removes all of the existing values in the column.

- If you edit a cell manually in a column of generated data, Lists & Spreadsheet asks for confirmation before replacing the generated data. Proceeding removes the generated data for the entire column.

### Creating Column Values Based on Another Column

1. Click the column formula cell (the second cell from the top) of the column where you want to use a formula.

- Lists & Spreadsheet inserts the leading equal sign (=) for the formula. If the column is a named list, Lists & Spreadsheet inserts listname:= followed by the cursor.

2. Type the expression for the formula after the = and press Enter Use brackets ([]) after any column letter you include in the formula. For example, type =a[]^2 to create a column of values in which each cell is the square of the corresponding cell of column A.

Lists & Spreadsheet shows the formula in the formula cell and fills the column with the results.

![p0274_i01.png](../assets/student-software/p0274_i01.png)

<!-- p. 275 -->

### Generating a Column of Random Numbers

This example generates a column of 20 random integers in the range 1 through 6.

1. Click the column formula cell (the second cell from the top) of the column.

Lists & Spreadsheet inserts the leading equal sign (=) for the formula. If the column is a named list, Lists & Spreadsheet inserts listname:= followed by the cursor.

2. After the equal sign, type RandInt(1,6,20).

Note: You can also use the Catalog or click Data > Random > Integer to insert the RandInt() function.

3. Press Enter to generate the numbers.

![p0275_i01.png](../assets/student-software/p0275_i01.png)

4. Generate (Recalculate) a new set of random numbers:

Windows®: Press Ctrl+R.

Mac®: Press ⌘+R.

Handheld: Press [ctrl] [R].

### Generating a Numerical Sequence

1. Click any cell in the column in which you want to generate the sequence.

2. From the Data menu, select Generate Sequence.

The Sequence dialog box opens.

<!-- p. 276 -->

![p0276_i01.png](../assets/student-software/p0276_i01.png)

3. Type the Formula that will be applied to the column values.

4. Type any Initial Terms required by the sequence. Separate them with commas.

5. Type a starting value for the independent variable (n0).

6. Type a maximum number of values to be generated (nMax).

7. Type the step value (nStep).

8. (Optional) Type a maximum value for the sequence in the Ceiling Value field.

9. Click OK.

Lists & Spreadsheet shows the formula in the formula cell and fills the column with the results.

![p0276_i02.png](../assets/student-software/p0276_i02.png)
