---
id: "python/python-workspaces"
manual: "TI-Nspire Python Programming Guidebook"
caminho: "Python Workspaces + Python Editor"
paginas: [6, 7, 8, 9]
palavras_chave: ["Python Workspaces", "Python Editor", "Add Python > New", "Insert > Add Python > Open", "Run > Check Syntax", "Run > Run", "[var]", "[menu]", "[doc]", "[tab]", "[shift]"]
anterior: "python/installing-a-python-program-as-a-module.md"
proximo: "python/python-shell.md"
---

<!-- p. 6 -->

# Python Workspaces

There are two workspaces for your Python programming: The Python Editor and the Python Shell.

## Python Editor

Python Shell

· Create, edit and save Python

programs

· Syntax highlighting and auto-

indentation

· Inline prompts to guide with

function arguments

· Tooltips to show range of valid

values

· [var] key lists global user variables

and functions defined in the current program

· Keypad shortcuts

· Run Python programs

· Convenient for testing small code

fragments

· Interaction with Shell history to select

previous inputs and outputs for re-use

· [var] key lists global user variables

defined in the last program ran in the given problem

Note: Multiple Python programs and Shells can be added to a problem.

### Python Editor

The Python Editor is where you can create, edit and save Python programs.

### Adding a Python Editor page

To add a new Python Editor page in the current problem, press [menu] and select Add Python > New.

![p0006_i01.png](../assets/python/p0006_i01.png)

You can create a blank program, or you can select a template.

### Blank program

### Template

![p0006_i02.png](../assets/python/p0006_i02.png)

![p0006_i03.png](../assets/python/p0006_i03.png)

<!-- p. 7 -->

After creating the program, the Python Editor is displayed. If you selected a template, the necessary import statements are automatically added (see below).

Note: You can have multiple programs in a single TNS file just like other apps. If the Python program is intended to be used as a module, the TNS file can be saved in the PyLib folder. That module can then be used in other programs and documents.

### Math Calculations

Random Simulations

![p0007_i01.png](../assets/python/p0007_i01.png)

**Exemplo (transcrito):**

```
# Math Calculations
#================================
from math import *
#================================
```

![p0007_i02.png](../assets/python/p0007_i02.png)

**Exemplo (transcrito):**

```
# Random Simulations
#================================
from math import *
from random import *
#================================
```

### Geometry Graphics

Image Processing

![p0007_i03.png](../assets/python/p0007_i03.png)

**Exemplo (transcrito):**

```
# Geometry Graphics
#================================
from ti_draw import *
#================================
```

![p0007_i04.png](../assets/python/p0007_i04.png)

**Exemplo (transcrito):**

```
# Image Processing
#================================
from ti_image import *
from ti_draw import get_screen_dim
#================================
```

### Plotting (x,y) & Text

![p0007_i05.png](../assets/python/p0007_i05.png)

**Exemplo (transcrito):**

```
# Plotting (x,y) & Text
#================================
import ti_plotlib as plt
#================================
```

![p0007_i06.png](../assets/python/p0007_i06.png)

**Exemplo (transcrito):**

```
# Data Sharing
#================================
from ti_system import *
#================================
```

TI-Innovator Hub Project

Data Sharing

TI-Rover Coding

![p0007_i07.png](../assets/python/p0007_i07.png)

**Exemplo (transcrito):**

```
# Hub Project
#================================
from ti_hub import *
from math import *
from time import sleep
from ti_plotlib import text_at,cls
from ti_system import get_key
#================================
```

![p0007_i08.png](../assets/python/p0007_i08.png)

**Exemplo (transcrito):**

```
# Rover Coding
#================================
import ti_rover as rv
from math import *
#================================
```

<!-- p. 8 -->

### Opening a Python Program

To open an existing Python program, press[doc]and select Insert > Add Python > Open. This will display a list of programs that have been saved in the TNS file.

If the Editor page used to create the program has been deleted, the program is still available in the TNS file.

### Working in the Python Editor

Pressing [menu] displays the Document Tools menu. With these menu options you can add, move, and copy blocks of code for your program.

### Document Tools menu

![p0008_i01.png](../assets/python/p0008_i01.png)

![p0008_i02.png](../assets/python/p0008_i02.png)

Items selected from the module menus will automatically add a code template to the Editor with inline prompts for each part of the function. You can navigate from one argument to the next by pressing [tab] (forward) or [shift]+[tab] (backward). Tooltips or pop-up lists will appear when available to help you select the proper values.

Inline prompts

Tooltips

![p0008_i03.png](../assets/python/p0008_i03.png)

**Exemplo (transcrito):**

```
from ti_draw import *

def function(argument):
  block
```

![p0008_i04.png](../assets/python/p0008_i04.png)

**Exemplo (transcrito):**

```
from ti_draw import *

set_color(red,green,blue)
[dica na tela: 0-255]
```

### Pop-up lists

![p0008_i05.png](../assets/python/p0008_i05.png)

**Exemplo (transcrito):**

```
from ti_draw import *

set_pen("thickness","style")
[lista na tela: thin / medium / thick]
```

The numbers to the right of the program name reflect the current line number of the cursor and the total number of lines in the program.

<!-- p. 9 -->

![p0009_i01.png](../assets/python/p0009_i01.png)

**Exemplo (transcrito):**

```
from math import *

x=2
y=4.5
z=pi

def f1(n):
  return n**2
  
def f2(n):
  return n**3
[cortado na imagem: a tela indica 7/12; a linha 12 não aparece]
```

Global functions and variables defined in the lines above the current cursor position can be inserted by pressing [var] and selecting from the list.

![p0009_i02.png](../assets/python/p0009_i02.png)

**Exemplo (transcrito):**

```
from math import *

x=2
y=4.5
z=pi

def f1(n):
  return n**2
  
def f2(n):
  return n**3
[lista na tela, aberta com var: f1, f2, x, y, z]
```

As you add code to your program, the Editor displays keywords, operators, comments, strings and indents in different colors to aid in identifying the different elements.

![p0009_i03.png](../assets/python/p0009_i03.png)

**Exemplo (transcrito):**

```
def f(a,b,c):
  return(a**2+b**2-c**2)

def trirec(a,b,c):
  print("a:",a,"b:",b,"c:",c)
  if f(a,b,c)==0 or f(a,c,b)==0 or f(b,c,a)==0:
    print("Right triangle")
  else:
    print("Non-right triangle")
```

### Saving and running programs

When your are finished with your program, press [menu] and select Run > Check Syntax & Save. This will check the syntax of the Python program and save it to the TNS file.

Note: If you have unsaved changes in your program, an asterisk will display next to the program name.

![p0009_i04.png](../assets/python/p0009_i04.png)

To run the program, press [menu] and select Run > Run. This will run the current program in the next Python Shell page or a new one if the next page is not a Shell.

Note: Running the program automatically checks the syntax and saves the program.
