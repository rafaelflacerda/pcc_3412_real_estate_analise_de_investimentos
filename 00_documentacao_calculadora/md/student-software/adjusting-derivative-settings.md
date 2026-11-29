---
id: "student-software/adjusting-derivative-settings"
manual: "TI-Nspire CX Student Software Guidebook"
caminho: "Data Collection > Adjusting Derivative Settings + Drawing a Predictive Plot + Using Motion Match"
paginas: [430, 431]
palavras_chave: ["Adjusting Derivative Settings", "Drawing a Predictive Plot", "Using Motion Match", "Analyze > Tangent", "Options > Derivative Settings", "Draw Prediction > Draw", "Analyze > Draw Prediction > Clear", "View > Graph", "Analyze > Motion Match", "Analyze > Motion Match > Remove Match"]
anterior: "student-software/replaying-the-data-collection.md"
proximo: "student-software/printing-collected-data.md"
---

<!-- p. 430 -->

# Adjusting Derivative Settings

Use this option to select the number of points to use in derivative calculations. This value affects the tangent tool, velocity, and acceleration values.

Find pH derivative settings using a calculated column.

The Vernier DataQuest™ application can determine a numeric derivative from a list of data with respect to another list of data. The data can be collected using sensors, input manually, or linked with other applications. The numerical derivative is found using a calculated column.

To determine the numerical 1st derivative of List B with respect to List A, enter the following expression in the Column Options dialog:

### derivative(B,A,1,0) or derivative(B,A,1,1)

To determine the numerical 2nd derivative of List B with respect to List A, enter the following express:

### derivative(B,A,2,0) or derivative (B,A,2,1)

The last parameter is either 0 or 1 depending on the method you are using. When it is 0, a weighted average is used. When it is 1, a time shifted derivative method is used.

Note: The first derivative calculation (weighted average) is what the Tangent tool uses to display the slope at a data point when examining data. (Analyze > Tangent).

Note: The derivative calculation is completely row based. It is recommended that your List A data be sorted in ascending order.

1. Click Options > Derivative Settings.

The Settings dialog box opens.

![p0430_i01.png](../assets/student-software/p0430_i01.png)

2. Select the number of points from the drop-down list.

3. Click OK.

<!-- p. 431 -->

## Drawing a Predictive Plot

Use this option to add points to the graph to predict the outcome of an experiment.

![p0380_i07.png](../assets/student-software/p0380_i07.png)

1. Click the Graph View tab .

2. From the Analyze menu, select Draw Prediction > Draw.

3. Click each area in which you want to place a point.

4. Press Esc to release the drawing tool.

![p0431_i01.png](../assets/student-software/p0431_i01.png)

5. To clear the drawn prediction, click Analyze > Draw Prediction > Clear.

## Using Motion Match

Use this option to create a randomly generated plot when creating position-versus-time or velocity-versus-time graphs.

This feature is only available when using a motion detector such as the CBR 2™ sensor or the Go!Motion® sensor.

### Generating a Motion Match Plot

To generate a plot:

1. Attach the motion detector.

2. Click View > Graph.

3. Click Analyze > Motion Match.

4. Select one of the following options:

- New Position Match. Generates a random position plot.

- New Velocity Match. Generates a random velocity plot.

Note: Continue selecting a new position or a new velocity match to generate a new random plot without removing the existing plot.

### Removing a Motion Match Plot

To remove the generated plot:

- Click Analyze > Motion Match > Remove Match.
