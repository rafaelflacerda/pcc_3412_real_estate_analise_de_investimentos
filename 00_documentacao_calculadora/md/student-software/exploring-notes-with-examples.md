---
id: "student-software/exploring-notes-with-examples"
manual: "TI-Nspire CX Student Software Guidebook"
caminho: "Notes Application > Exploring Notes with Examples"
paginas: [374, 375, 376, 377, 378]
palavras_chave: ["Exploring Notes with Examples", "Actions > Deactivate", "Analyze > Plot Value"]
anterior: "student-software/using-calculations-in-notes.md"
proximo: "student-software/data-collection.md"
---

<!-- p. 374 -->

# Exploring Notes with Examples

This section shows you how the Notes application works with other applications to automatically update results.

### Example #1: Using Notes to Explore Roots of a Quadratic Function

1. Open a new document and select the Notes application.

2. Define a function in a math box, evaluate, and hide the output using the Math Box attributes.

![p0374_i02.png](../assets/student-software/p0374_i02.png)

3. Type some more text; for example: Real Roots of f1(x) are:

4. In a new math box, type: polyRoots(f1(x),x).

5. Press Enter and hide the input of this math box by using the Math Box attributes dialog box.

6. Use the Page Layout toolbar icon to select the split layout.

<!-- p. 375 -->

![p0375_i01.png](../assets/student-software/p0375_i01.png)

7. Add the Graph application and plot f1(x).

See how the roots of f1 change when the function is modified in Graph.

![p0375_i02.png](../assets/student-software/p0375_i02.png)

Example #2: Using Notes to Explore Data Sampling

This example shows how to create a sampling distribution of sample means drawn from a given population. We will be able to watch the sampling distribution take shape for a given sample size and describe its characteristics. You can change the population and the sample size.

1. Set up the population and the sample size.

a) Type Create sample data:

b) Insert a math expression box and define the population. For example, type population:=seq(n,n,1,50).

c) Press Enter and hide the output using the Math Expression Box Attributes dialog box.

<!-- p. 376 -->

d) Insert a math expression box and define the sample size. For example, type size:=5.

e) Press Enter and hide the output using the Math Expression Box Attributes dialog box.

2. Set up the initialization.

a) Type Start taking samples:

b) Insert a math expression box and set the initial values for the number of samples (num) and the list of sample means (sampmeans). Type:

c) Press Enter and hide the output using the Math Expression Box Attributes dialog box.

d) Deactivate the math expression box using Actions > Deactivate. The deactivation will prevent the content of that math box from being overwritten when the values for num and sampmeans change. The deactivated math box will be shown with the light color background.

3. Set up Data & Statistics for the sampling.

a) Change the page layout and insert Data & Statistics.

b) Click on the horizontal axis and add sampmeans list.

c) Change the window setting: XMins=1 and XMax = 50.

d) You can also set up the plot of the mean of sample means using Analyze > Plot Value.

![p0376_i01.png](../assets/student-software/p0376_i01.png)

4. Enter the instructions to add data.

a) Type Create new samples:

```
num:=0:sampmeans:={}
```

<!-- p. 377 -->

b) Insert a math expression to define the sample (sample) and update the number of samples and the list of sample means. Type:

c) Press Enter, hide the output, and turn off the expression wrapping using the Math Expression Box Attributes dialog box.

d) Deactivate the math expression box using Actions > Deactivate to prevent the contents of the math box from changing when num and sampmeans values are reinitialized.

e) Create math expression boxes that display the current number of experiments (num), sample (sample), and the list of sample means (sampmeans).

![p0377_i01.png](../assets/student-software/p0377_i01.png)

5. Now you are ready to explore. Add more samples by simply pressing Enter when you are in the math expression box in the "Create new samples" section.

```
num:=num+1:sample:=randsamp(population,size):
sampmeans:=augment(sampmeans,{mean(sample)})
```

Note: You can also automate the sampling process by using a For ... EndFor loop.

![p0377_i02.png](../assets/student-software/p0377_i02.png)

You can also change the sample size and restart the sampling.

<!-- p. 378 -->

*(página sem texto convertido)*

![p0378_i01.png](../assets/student-software/p0378_i01.png)
