---
id: "student-software/using-sensor-data-in-python-programs"
manual: "TI-Nspire CX Student Software Guidebook"
caminho: "Data Collection > Using Sensor Data in Python Programs"
paginas: [402, 403, 404]
palavras_chave: ["Using Sensor Data in Python Programs", "configure()"]
anterior: "student-software/collecting-and-managing-data-sets.md"
proximo: "student-software/using-sensor-data-in-ti-basic-programs.md"
---

<!-- p. 402 -->

# Using Sensor Data in Python Programs

You can collect and graph data in Python programs from Vernier Go Direct® sensors through the TI Bluetooth® Adapter (with Sketch v1.1.1 or later).

Note: This functionality is not available for sensors connected directly over USB.

### Setting up Python to use Go Direct data

1. Download and install the Python module for the Go Direct sensors from the resource page on the Texas Instruments Education website.

The module supports three ways to collect the sensor data:

- Meter mode - Numeric display of the data.

- Graph mode - Graphical display of the data (that can be customized if needed).

- Events with entry - Collect the data based on specific user actions.

Each option can be used independently.

After the module is installed, you will see a new item on the More Modules menu in the Python editor with the available functionality.

![p0402_i02.png](../assets/student-software/p0402_i02.png)

<!-- p. 403 -->

![p0403_i01.png](../assets/student-software/p0403_i01.png)

2. Pair a Go Direct sensor with the TI Bluetooth® Adapter.

Turn the sensor on and use the configure() function to find and pair the sensor with the adapter. Use the ID that is printed on the sensor when prompted to enter the sensor ID.

![p0403_i02.png](../assets/student-software/p0403_i02.png)

When the pairing process completes, the TI Bluetooth® Adapter will store the ID of the connected sensor and that configuration is available for use without re-configuration. This allows the same sensor-adapter pair to be re-used multiple times in different experiments.

3. Collect and display data from the Python program using one of the following data collection methods.

### Meter View

![p0403_i03.png](../assets/student-software/p0403_i03.png)

Graph View

<!-- p. 404 -->

![p0404_i01.png](../assets/student-software/p0404_i01.png)

The graph settings are set to defaults that display the sensor name and the default range. You can change the title, range, and sample rate using the functions in the module.

![p0404_i02.png](../assets/student-software/p0404_i02.png)

The collected data is also stored in lists for additional analysis using the Lists and Spreadsheets application.
