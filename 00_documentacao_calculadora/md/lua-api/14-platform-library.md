---
id: "lua-api/14-platform-library"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 14 Platform Library + 14.1 apiLevel + 14.2 hw + 14.3 isColorDisplay + 14.4 isDeviceModeRendering + 14.5 isTabletModeRendering + 14.6 registerErrorHandler"
paginas: [56, 57]
palavras_chave: ["Chapter 14 Platform Library", "14.1 apiLevel", "14.2 hw", "14.3 isColorDisplay", "14.4 isDeviceModeRendering", "14.5 isTabletModeRendering", "14.6 registerErrorHandler", "platform.apiLevel", "X.X", "platform.hw", "platform.isColorDisplay", "platform.isDeviceModeRendering"]
anterior: "lua-api/13-module-library.md"
proximo: "lua-api/14.7-window.md"
---

<!-- p. 56 -->

# Chapter 14 Platform Library

Platform specific information is available through the platform library.

## 14.1 apiLevel

```
platform.apiLevel
```

Uniquely identifies the Script environment. If the script does not request a desired API level it will always default to the API level the script was created with.

Requesting a non-supported API level will result in the highest supported but below the requested API level supported by the TI-Nspire™ software version running the script. But requesting an API level below platform.apiLevel = '1.0' will result in the current API level of TI-Nspire™ software version running the script. Please see section A.1 for more details.

#### Note

- If present, the platform.apiLevel = 'X.X' statement should be in the main part of the script only. It is advisable to place it on the first line of the script.

- Dynamically loaded scripts (load() or loadstring()) will use the same "platform.apiLevel = 'X.X'" as the main script. Requesting to change the API level within dynamically loaded scripts causes an error.

Introduced in platform.apiLevel = '2.0'1

Extended in platform.apiLevel = '2.3'

## 14.2 hw

```
platform.hw()
```

Returns a numeric value that indicates the CPU speed of the host hardware. The higher the number, the faster the hardware.

| level | host hardware |
|---|---|
| 3 | TI-Nspire™ family of handhelds |
| 7 | Microsoft® Windows®, Mac® and TI-Nspire™ App |

Introduced in platform.apiLevel = '2.0'

## 14.3 isColorDisplay

```
platform.isColorDisplay()
```

Returns true if the display of the host platform is color. Returns false if the display is grayscale.

Introduced in platform.apiLevel = '1.0'

1Please see section B.4 on for details about the original behavior.

<!-- p. 57 -->

## 14.4 isDeviceModeRendering

platform.isDeviceModeRendering()

Returns true if the script is running on the handheld or in the emulator of the desktop software. Returns false if the script is running in the normal view of the desktop software.

#### Note

platform.isDeviceModeRendering is not available during script initialization or within on.restore.

Introduced in platform.apiLevel = '1.0'

## 14.5 isTabletModeRendering

```
platform.isTabletModeRendering()
```

Returns true if the script is running on a tablet supporting touch otherwise false.

Introduced in platform.apiLevel = '2.2'

## 14.6 registerErrorHandler

```
platform.registerErrorHandler(function(lineNumber, errorMessage, callStack, locals) ... end)
```

This function sets the error handler callback function for the script. Setting an error handler callback function provides control over what happens when an error is encountered in the script. Returning a true value prevents reporting the Error to the user. The script will continue executing on the next event.

#### Note

The error handler callback function is not called for errors that occur during initialization or within on.restore.

Introduced in platform.apiLevel = '2.0'
