---
id: "student-software/statistical-calculations"
manual: "TI-Nspire CX Student Software Guidebook"
caminho: "Lists & Spreadsheet Application > Statistical Calculations"
paginas: [290, 291, 292, 293, 294, 295]
palavras_chave: ["Statistical Calculations", "stat.nnn", "stat.RegEqn", "stat.Resid", "MystatsB.results", "Stat Calculation > LinearRegression"]
anterior: "student-software/statistics-input-descriptions.md"
proximo: "student-software/distributions.md"
---

<!-- p. 290 -->

# Statistical Calculations

### Performing a Statistical Calculation

You can perform statistical calculations to analyze data. The following example fits a y=mx+b linear regression model to the two lists in columns A and B.

<!-- p. 291 -->

1. From the Statistics menu, select Stat Calculation > LinearRegression (mx+b) to choose the regression model.

The Linear Regression (mx+b) dialog box opens.

2. Type a[] as the column for the X List.

3. Type b[] as the column for the Y List.

4. To store the regression equation in a specified variable, replace Save RegEqn To with the name of the variable.

5. Type c[] as the column for the 1st Result.

![p0291_i01.png](../assets/student-software/p0291_i01.png)

6. Click OK.

Lists & Spreadsheet inserts two columns: one containing the names of the results, and one containing the corresponding values.

![p0291_i02.png](../assets/student-software/p0291_i02.png)

Note: The results are linked to the source data. For example, if you change a value in column A, the regression equation is updated automatically.

<!-- p. 292 -->

### Storing Statistical Results

Lists & Spreadsheet stores statistical results using a variable-group name with the format stat.nnn, where nnn is the result name (for example, stat.RegEqn and stat.Resid). The use of standard names for variables makes it easier to identify and use the statistical variables later. If you want to use a custom variable group instead of the standard name, you can edit the formula in the column formula cell.

You could use the following formula to store the results in the variable group MystatsB.

```
=LinRegMx(a[],b[],1 ): CopyVar Stat., MystatsB.
```

Later, you could view the results by entering the following expression in the Calculator application or in another column of the Lists & Spreadsheet application:

### MystatsB.results

### Supported Statistical Calculations

The Stat Calculations menu lets you select from the calculations described below. For more information, see the TI-Nspire™ Reference Guide.

### One-Variable Statistics (OneVar)

Analyzes data with one measured variable. You can specify an optional frequency list. The statistical data returned using this analysis technique are:

- Sample mean, x̄

- Sum of the data, Σx

- Sum of the squared data, Σx 2

- Sample standard deviation, sx

- Population standard deviation, σx

- Sample size, n

- X-min

- First quartile, Q1

- Median

- Third quartile, Q3

- X-max

- Sum of squared deviations, SSx = Σ(x −x̄) 2

<!-- p. 293 -->

### Two-Variable Statistics (TwoVar)

Analyzes paired data. List 1 is the independent variable. List 2 is the dependent variable. You can specify an optional frequency list. The statistical data returned using this analysis technique are:

### For each list:

- Sample mean, x̄ or ȳ

- Sum of the data, Σx or Σy

- Sum of the squared data, Σx 2 or Σy 2

- Sample standard deviation, sx = sn-1x or sy = sn-1y

- Population standard deviation, σx = σnx or σy = σny

- X-min or Y-min

- First quartile, Q1X or Q1Y

- Median

- Third quartile, Q3X or Q3Y

- X-max or Y-max

- Sum of squared deviations, SSx = Σ(x −x̄) 2 or SSy = Σ(y −ȳ) 2

### Additional data:

- Sample size for each data set, n

- Σxy

- Correlation coefficient, R.

### Linear Regression (mx+b) (LinRegMx)

Fits the model equation y=ax+b to the data using a least-squares fit. It displays values for m (slope) and b (y-intercept).

### Linear Regression (a+bx) (LinRegBx)

Fits the model equation y=a+bx to the data using a least-squares fit. It displays values for a (y-intercept), b (slope), r 2 , and r.

<!-- p. 294 -->

### Median-Median Line (MedMed)

Fits the model equation y=mx+b to the data using the median-median line (resistant line) technique, calculating the summary points x1, y1, x2, y2, x3, and y3. Median-Median Line displays values for m (slope) and b (y-intercept).

### Quadratic Regression (QuadReg)

Fits the second-degree polynomial y=ax 2 +bx+c to the data. It displays values for a, b, c, and R 2 . For three data points, the equation is a polynomial fit; for four or more, it is a polynomial regression. At least three data points are required.

### Cubic Regression (CubicReg)

Fits the third-degree polynomial y=ax 3 +bx 2 +cx+d to the data. It displays values for a, b, c, d, and R 2 . For four points, the equation is a polynomial fit; for five or more, it is a polynomial regression. At least four points are required.

### Quartic Regression (QuartReg)

Fits the fourth-degree polynomial y=ax 4 +bx 3 +cx 2 +dx+e to the data. It displays values for a, b, c, d, e, and R 2 . For five points, the equation is a polynomial fit; for six or more, it is a polynomial regression. At least five points are required.

### Power Regression (PowerReg)

Fits the model equation y=axb to the data using a least-squares fit on transformed values ln(x) and ln(y). It displays values for a, b, r 2 , and r.

### Exponential Regression (ExpReg)

Fits the model equation y=ab x to the data using a least-squares fit on transformed values x and ln(y). It displays values for a, b, r 2 , and r.

### Logarithmic Regression (LogReg)

Fits the model equation y=a+b ln(x) to the data using a least-squares fit on transformed values ln(x) and y. It displays values for a, b, r 2 , and r.

### Sinusoidal Regression (SinReg)

Fits the model equation y=a sin(bx+c)+d to the data using an iterative least-squares fit. It displays values for a, b, c, and d. At least four data points are required. At least two data points per cycle are required to avoid aliased frequency estimates.

Note: The output of SinReg is always in radians, regardless of the Radian/Degree mode setting.

<!-- p. 295 -->

### Logistic Regression (d=0) (Logistic)

Fits the model equation y=c/(1+a*e-bx) to the data using an iterative least-squares fit. It displays values for a, b, and c.

### Logistic Regression (d≠0) (LogisticD)

Fits the model equation y=c(1+a*e ( -bx ) )+d to the data using an iterative least-squares fit. It displays values for a, b, c and d.

### Multiple Linear Regression (MultReg)

Calculates multiple linear regression of list Y on lists X1, X2, …, X10.
