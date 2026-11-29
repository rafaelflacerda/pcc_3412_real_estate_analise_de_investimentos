---
id: "lua-api/21-asynchronous-serial-interface"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 21 Asynchronous Serial Interface + 21.1 require 'asi' + 21.2 addStateListener + 21.3 removeStateListener + 21.4 isScanning"
paginas: [130, 131]
palavras_chave: ["Chapter 21 Asynchronous Serial Interface", "21.1 require 'asi'", "21.2 addStateListener", "21.3 removeStateListener", "21.4 isScanning", "on.loseFocus", "on.getFocus", "asi.addStateListener", "platform.apiLevel", "asi.ON", "asi.STARTING", "asi.UNSUPPORTED"]
anterior: "lua-api/20.5-characteristic-class.md"
proximo: "lua-api/21.5-startscanning.md"
---

<!-- p. 130 -->

# Chapter 21 Asynchronous Serial Interface

The Asynchronous Serial Interface (ASI) allows Lua authors to interact with the serial ports available on the system where the script is running. The ASI allows, through a serial interface, to perform input and output operations. The ASI is designed to be simple and easy to use within TI-Nspire.

Scripts are able to scan ports available in the system and connect to them. One script can be connected to multiple ports. One port can be connected only to one script. Multiple scripts can be connected to multiple ports within the same document. If more than one script needs to be connected to the same port, it is possible to disconnect from one script and then connect from the other script; for instance, by leveraging on.loseFocus() and on.getFocus() event handlers.

## 21.1 require 'asi'

Loads and initializes the ASI library.

## 21.2 addStateListener

```
error = asi.addStateListener(asiStateCallback [, object])
```

Registers an ASI state-change listener callback. The registration of multiple listener callbacks at the same time is supported. Registered listener callbacks can be removed by calling removeStateListener.

| Parameter | Type | Description |
|---|---|---|
| asiStateCallback | in function | Callback to receive events about ASI state changes. |
| object | in any (optional) | If an object is provided, it will be passed as the first parameter to the specified callback function. The object can be of any type except nil. |
| error | out string (optional) | If successful nil is returned, an error message otherwise. |

Introduced in platform.apiLevel = '2.7'.

#### Callback Function

```
asiStateCallback ([object,] state)
```

The callback function provided in addStateListener will be called for ASI state changes.

| Parameter | Type | Description |
|---|---|---|
| object | in any (optional) | If an object was provided as a parameter to the function addStateListener, it will be passed as the first parameter to this callback function. |
| state | in asi table constant | The current ASI state (please see table below). |

#### ASI State Constants

| Name | Description |
|---|---|
| asi.ON | ASI has started and is ready. |

<!-- p. 131 -->

| Name | Description |
|---|---|
| asi.STARTING | ASI is starting. |
| asi.UNSUPPORTED | ASI is not supported on this platform. |

Introduced in platform.apiLevel = '2.7'.

## 21.3 removeStateListener

success = asi.removeStateListener(asiStateCallback)

Removes a registered ASI state-change listener callback which was previously registered by calling addStateListener.

| Parameter | Type | Description |
|---|---|---|
| asiStateCallback | in function | The callback previously registered by calling addStateListener. |
| success | out boolean | If successful true is returned; false if the specified listener was never added. |

Introduced in platform.apiLevel = '2.7'.

## 21.4 isScanning

```
asi.isScanning()
```

Returns true if a scan for ASI ports is ongoing or false otherwise.

Introduced in platform.apiLevel = '2.7'.
