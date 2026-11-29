---
id: "student-software/using-library-objects"
manual: "TI-Nspire CX Student Software Guidebook"
caminho: "Libraries > Using Library Objects + Creating Shortcuts to Library Objects + Included Libraries + Restoring an Included Library"
paginas: [439, 440, 441]
palavras_chave: ["Using Library Objects", "Creating Shortcuts to Library Objects", "Included Libraries", "Restoring an Included Library", "la.clearmat", "la.cofactor", "la.gausstep", "la.help", "la.inversestep", "la.kernelbasis", "la.rank", "la.simultstep"]
anterior: "student-software/private-and-public-library-objects.md"
proximo: "student-software/using-the-ti-smartviewtm-emulator.md"
---

<!-- p. 439 -->

# Using Library Objects

Before using a library variable, function, or program, make sure that these steps have been followed:

- The object has been defined with the Define command, and the command specifies either the LibPriv or LibPub attribute.

- The object resides in the first problem of a library document. The document must reside in the designated library folder and must meet the naming requirements.

- If you defined the object using the Program Editor, it has been stored using Check Syntax & Store from the Program Editor menu.

- The libraries have been refreshed.

### Refreshing the Libraries

- Refresh libraries to make the library objects available to your documents.

- From the Tools menu, click Refresh Libraries.

Handheld: Press [ctrl] [menu] and click Refresh Libraries.

### Using a Public Library Object

1. Refresh the libraries.

2. Open the TI-Nspire™ application in which you want to use the variable, function or program.

Note: All applications can evaluate functions, but only the Calculator and Notes applications can run programs.

3. Open the Catalog and use the library tab to find and insert the object.

4. If arguments are required, type them inside the parentheses.

### Using a Private Library Object

1. Refresh the libraries.

2. Open the TI-Nspire™ application in which you want to use the variable, function, or program.

Note: All applications can evaluate functions, but only the Calculator and Notes applications can run programs.

In case of a function or program, always follow the name with parentheses. To type

3. Type the name of the object, such as lib1\func1(). the "\" character on the handheld, press [shift] [÷].

4. If arguments are required, type them inside the parentheses.

<!-- p. 440 -->

## Creating Shortcuts to Library Objects

You can make the objects in a library more easily accessible by using libShortcut() to create shortcuts to them. This creates a variable group in the current problem that contains references to all the objects in the specified library document. You can choose to include or exclude the private library objects.

For example, suppose the library document linalg contains functions named clearmat, cofactor, gausstep, help, inversestep, kernelbasis, rank, and simultstep. Executing libShortcut("linalg","la") would create a variable group containing the following members:

la.clearmat la.cofactor la.gausstep la.help la.inversestep la.kernelbasis la.rank la.simultstep

You can refer to those library objects from within the current problem by typing their variable names or by selecting them from the Variables menu.

For more details about using libShortcut(), see the Reference Guide.

## Included Libraries

To help you get started with libraries, the TI-Nspire™ Software installation includes a library document with useful Linear Algebra functions. The library is named linalg or linalgCAS and is installed in the designated library folder.

Note: Updating the handheld's operating system or reinstalling the computer software places all included libraries in the default folder. If you have edited an object in an included library or replaced an included library with your own document of the same name, updating or reinstalling will overwrite your changes. This could also happen after batteries are replaced or the handheld system is reset.

## Restoring an Included Library

If you inadvertently delete or overwrite an included library, you can restore it from the installation DVD.

1. Open the DVD, and navigate to the libs folder.

2. Identify the library file to restore, such as linalg.tns or linalgCAS.tns for the linear algebra library.

3. Copy the file.

- Windows®: Copy the file to your designated library folder. The default location is My Documents\TI-Nspire\MyLib.

- Mac®: Copy the file to your designated library folder. The default location is Documents/TI-Nspire/MyLib.

<!-- p. 441 -->

- Handheld: Connect the handheld to your computer, open the TI-Nspire™ software, and copy the library file to the handheld's MyLib folder.

4. Activate the new library objects.

- From the TI-Nspire™ Software Tools menu, click Refresh Libraries.

Handheld: Press [ctrl] [menu], and click Refresh Libraries.
