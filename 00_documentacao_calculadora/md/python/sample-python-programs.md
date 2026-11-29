---
id: "python/sample-python-programs"
manual: "TI-Nspire Python Programming Guidebook"
caminho: "Appendix > Sample Python Programs"
paginas: [53, 54, 55, 56, 57, 58, 59]
palavras_chave: ["Sample Python Programs", "Python.tns", "Sample.py", "plt.window", "plt.axes", "plt.grid", "plt.title", "plt.pen", "plt.color", "plt.line", "plt.scatter", "im1.show_image"]
anterior: "python/appendix.md"
proximo: "python/general-information.md"
---

<!-- p. 53 -->

# Sample Python Programs

Use the following sample programs to become familiar with Python methods. They are also available in the Getting Started Python.tns file located in the Examples folder.

Note: If you copy and paste any sample code that contains tab indent indicators (··) to the TI-Nspire™ software, you will need to replace those instances with actual tab indents.

### Hello

```
# This program asks for your name and uses
# it in an output message.
# Run the program here by typing "Ctrl R"
name=input("What's your name? ")
print("Hello, ", name)
print("\n Press ctrl+R to run again")
```

![p0053_i01.png](../assets/python/p0053_i01.png)

**Exemplo (transcrito):**

```
>>>#Running Sample.py
>>>from Sample import *
What's your name? Thomas
Hello,  Thomas
>>>
 Press ctrl+R to run again
>>>
```

<!-- p. 54 -->

### Loop Example

```
# This program uses a "for" loop to calculate
# the squares and cubes of the first 5 numbers
# 0,1,2,3,4
# Note: Python starts counting at 0
for index in range(5):
··square = index**2
··cube = index**3
··print("Index: ", index, "Square: ", square,
```

```
····"Cube: ", cube)
```

![p0054_i01.png](../assets/python/p0054_i01.png)

**Exemplo (transcrito):**

```
>>>#Running Sample.py
>>>from Sample import *
Index:  0 Square:  0 Cube:  0
Index:  1 Square:  1 Cube:  1
Index:  2 Square:  4 Cube:  8
Index:  3 Square:  9 Cube:  27
Index:  4 Square:  16 Cube:  64
>>>
```

<!-- p. 55 -->

### Heads or Tails

```
# Use random numbers to simulate a coin flip
# We will count the number of heads and tails
# Run the program here by typing "Ctrl R"
# Import all the functions of the "random" module
from random import *
# n is the number of times the die is rolled
def coin_flip(n):
····heads = tails = 0
··for i in range(n):
# Generate a random integer - 0 or 1
# "0" means head, "1" means tails
····side=randint(0,1)
····if (side == 0):
······heads = heads + 1
····else:
······tails = tails + 1
# Print the total number of heads and tails
··print(n, "coin flips: Heads: ", heads, "Tails: ", tails)
print("\nPress the Var key and select 'coin_flip()'")
print("In the ( ), enter a number of flips!")
```

![p0055_i01.png](../assets/python/p0055_i01.png)

**Exemplo (transcrito):**

```
>>>#Running Sample.py
>>>from Sample import *
>>>
Press the Var key and select 'coin_flip()'
In the ( ), enter a number of flips!
>>>coin_flip(10)
10 coin flips: Heads:  4 Tails:  6
>>>
```

<!-- p. 56 -->

### Plotting

```
# Plotting example
import ti_plotlib as plt
# Set up the graph window
plt.window(-10,10,-10,10)
plt.axes("on")
plt.grid(1,1,"dashed")
# Add leading spaces to position the title
plt.title(" TITLE")
# Set the pen style and the graph color
plt.pen("medium","solid")
plt.color(28,242,221)
plt.line(-5,5,5,-5,"arrow")
plt.pen("thin","dashed")
plt.color(224,54,243)
plt.line(-5,-5,5,5,"")
# Scatter plot from 2 lists
plt.color(0,0,0)
xlist=[1,2,3,4,5]
ylist=[5,4,3,2,1]
plt.scatter(xlist,ylist, "x")
```

![p0056_i01.png](../assets/python/p0056_i01.png)

<!-- p. 57 -->

### Drawing

```
from ti_draw import *
# (0,0) is in top left corner of screen
# Let's draw some circles and squares
# Circle with center at (50,50) and radius 40
draw_circle(50,50,40)
# Set color to red (255,0,0) and fill a rectangle of
# of width 180, height 80 with top left corner at
# (100,100)
set_color(255,0,0)
fill_rect(100,100,180,80)
# Set color to green and pen style to "thin"
# and "dotted".
# Then, draw a circle with center at (200,100)
# and radius 40
set_color(0,255,0)
set_pen("thin","dotted")
draw_circle(200,100,40)
set_color(0,0,0)
draw_text(20,200,"Press Enter to exit")
```

![p0057_i01.png](../assets/python/p0057_i01.png)

<!-- p. 58 -->

### Image

```
# Image Processing
#================================
from ti_image import *
from ti_draw import *
#================================
# Load and show the 'manhole_cover' image
# It's in a Notes app
# Draw a circle on top
im1=load_image("manhole_cover")
im1.show_image(0,0)
set_color(0,255,0)
set_pen("thick","dashed")
draw_circle(140,110,100)
```

![p0058_i01.png](../assets/python/p0058_i01.png)

<!-- p. 59 -->

### Hub

This program uses Python to control the TI-Innovator™ Hub, a programmable microcontroller. Running the program without attaching a TI-Innovator™ Hub will display an error message.

For more information about TI-Innovator™ Hub, visit education.ti.com.

```
#========== Import Section ==========
from ti_hub import *
from math import *
from random import *
from time import sleep
from ti_plotlib import text_at,cls
from ti_system import get_key
#======== End of Import Section =======
print("Connect the TI-Innovator Hub and hit 'enter'")
input()
print("Blinking the RGB LED for 4 seconds")
# Set the RGB LED on the Hub to purple
color.rgb(255,0,255)
# Blink the LED 2 times a second for 4 seconds
color.blink(2,4)
sleep(5)
print("The brightness sensor reading is: ", brightness.measurement())
# Generate 10 random colors for the RGB LED
# Play a tone on the Hub based on the random
# color
print("Generate 10 random colors on the Hub & play a tone")
for i in range(10):
··r=randint(0,255)
··b=randint(0,255)
··g=randint(0,255)
··color.rgb(r,g,b)
··sound.tone((r+g+b)/3,1)
··sleep(1)
color.off()
```
