---
id: "python/math-menu"
manual: "TI-Nspire Python Programming Guidebook"
caminho: "Python Menu Map > Math Menu + Random Menu"
paginas: [21, 22, 23]
palavras_chave: ["Math Menu", "Random Menu", "fabs()", "sqrt()", "exp()", "ceil()", "floor()", "trunc()", "frexp()", "radians()", "degrees()", "sin()"]
anterior: "python/built-ins-menu.md"
proximo: "python/ti-plotlib-menu.md"
---

<!-- p. 21 -->

# Math Menu

Note: When creating a new program that uses this module, it is recommended to use the Math Calculations program type. This will ensure that all the relevant modules are imported.

| Item | Description |
|---|---|
| from math import * | Imports all methods (functions) from the math module. |
| fabs() | Returns absolute value of a real number. |
| sqrt() | Returns square root of a real number. |
| exp() | Returns e**x. |
| pow(x,y) | Returns x raised to the power y. |
| log(x,base) | Returns logbase(x). log(x) with no base returns the natural logarithm x. |
| fmod(x,y) | Returns module value of x and y. Use when x and y are floats. |
| ceil() | Returns the smallest integer greater than or equal to a real number. |
| floor() | Returns the largest integer less than or equal to a real number. |
| trunc() | Truncates a real number to an integer. |
| frexp() | Returns a pair (y,n) where x == y * 2**n. |

### Const

| Item | Description |
|---|---|
| e | Returns value for the constant e. |
| pi | Returns value for the constant pi. |

### Trig

| Item | Description |
|---|---|
| radians() | Converts angle in degrees to radians. |
| degrees() | Converts angle in radians to degrees. |
| sin() | Returns sine of argument in radians. |

<!-- p. 22 -->

| Item | Description |
|---|---|
| cos() | Returns cosine of argument in radians. |
| tan() | Returns tangent of argument in radians. |
| asin() | Returns arc sine of argument in radians. |
| acos() | Returns arc cosine of argument in radians. |
| atan() | Returns arc tangent of argument in radians. |
| atan2(y,x) | Returns arc tangent of y/x in radians. |

<!-- p. 23 -->

## Random Menu

Note: When creating a new program that uses this module, it is recommended to use the Random Simulations program type. This will ensure that all the relevant modules are imported.

| Item | Description |
|---|---|
| from random import * | Imports all methods from the random module. |
| random() | Returns a floating point number from 0 to 1.0. |
| uniform(min,max) | Returns a random number x (float) such that min <= x <= max. |
| randint(min,max) | Returns a random integer between min and max. |
| choice(sequence) | Returns a random element from a non-empty sequence. |
| randrange(start,stop,step) | Returns a random number from start to stop by step. |
| seed() | Initializes random number generator. |
