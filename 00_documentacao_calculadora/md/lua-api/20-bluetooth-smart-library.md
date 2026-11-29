---
id: "lua-api/20-bluetooth-smart-library"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 20 Bluetooth® Smart Library + 20.1 Bluetooth® LE"
paginas: [119, 120, 121]
palavras_chave: ["Chapter 20 Bluetooth® Smart Library", "20.1 Bluetooth® LE", "ble.addStateListener", "ble.OFF", "platform.apiLevel", "ble.removeStateListener", "ble.pack", "ble.unpack", "string.pack", "string.unpack"]
anterior: "lua-api/19.14-segmentqueryinfo.md"
proximo: "lua-api/20.2-bluetooth-le-central.md"
---

<!-- p. 119 -->

# Chapter 20 Bluetooth® Smart Library

The Bluetooth® Smart Library enables TI-Nspire™ software running on platforms that support Bluetooth® Smart wireless technology to connect to Bluetooth ® LE devices (Low Energy) supporting the peripheral role. As some of the communication is asynchronous, each asynchronous function providing a result requires a callback to receive responses and events. Responses are the asynchronously provided results values for a request and events are additional state information over a period of time, e.g. the duration of an established connection.

## 20.1 Bluetooth® LE

The Bluetooth ® LE Library summarizes all generic functionality related to Bluetooth ® LE technology offered inside the TI-Nspire™ platform.

### 20.1.1 addStateListener

ble.addStateListener(callback [, object])

Registers a Bluetooth® LE state-change listener callback. The registration of multiple listener callbacks at the same time is supported. Registered listener callbacks can be removed by calling removeStateListener

| Parameter | Type | Description |
|---|---|---|
| callback | in function | Callback to receive unsolicited events about Bluetooth® LE state changes |
| object | in any (optional) | If an object is provided it will be passed as the first parameter to the specified callback function. The object can be of any type except nil. |

#### Callback Function

```
callback([object,] state)
```

The callback function provided in addStateListener will be called for unsolicited Bluetooth® LE state changes. This includes switching on/off Bluetooth ® technology or the OS resetting the Bluetooth® stack.

| Parameter | Type | Description |
|---|---|---|
| object | in any (optional) | If an object was provided as a parameter to the function addStateListener, it will be passed as the first parameter to this callback function |
| state | in ble table constant | Please see the following section for details. |

#### Bluetooth® LE State Constants

The constants described in the following table are part of the ble table, e.g. ble.OFF.

| Name | Description |
|---|---|
| ON | Bluetooth® technology is switched on |
| OFF | Bluetooth® technology is switched off. This implies that any ongoing scan has been stopped and connected peripherals lose their connection. |

<!-- p. 120 -->

| Name | Description |
|---|---|
| RESETTING | The Bluetooth ® stack is resetting. This is an intermittent state and an update will follow. In this state the Lua script should release all Bluetooth® LE object references as these objects have become invalid and cannot be used anymore. The use of invalidated objects will cause a Lua error. |
| UNSUPPORTED | Bluetooth® technology is not supported on this platform |

Introduced in platform.apiLevel = '2.5'

### 20.1.2 removeStateListener

success = ble.removeStateListener(callback)

Removes a registered Bluetooth ® LE state-change listener callback which was previously registered by calling addStateListener.

| Parameter | Type | Description |
|---|---|---|
| callback | in function | The callback previously registered by calling addStateListener |
| success | out boolean | True if successful, otherwise false if specified listener was never added |

Introduced in platform.apiLevel = '2.5'

### 20.1.3 pack

Note: Applies to pack and unpack.

- This function moved from ble to string.

- This is available at ble.pack and ble.unpack for apilevels 2.5 and 2.6

- Moved to string.pack string.unpack starting apilevel 2.7

Introduced in platform.apiLevel = '2.5'

### 20.1.4 unpack

Note: Applies to pack and unpack.

- This function moved from ble to string.

- This is available at ble.pack and ble.unpack for apilevels 2.5 and 2.6

- Moved to string.pack string.unpack starting apilevel 2.7

Introduced in platform.apiLevel = '2.5'

### 20.1.5 Format Specifier for pack and unpack

The sections contains explanations and additional information to the Table 20.1 . The format specifier rX, which means a lower case r followed by a number, serves the purpose of skipping bits but does not read or write any data. Therefore the nature of this format is different from any other format and no Lua type is associated to this format. Skipping of bits is only needed if more than one format is used in a row which have all bit alignment.

#### Bit verses Octet Alignment

An octet is a set of 8 bits which is often also described as a byte. Bit alignment means that the format "bbn" will read/write 6 bits inside of 1 octet. These formats read/write a stream of bits. If 8 bits are written, writing just continues, without respect to octet borders. So a nibble (4 bits) can be split across 2 octets, depending on how many bits have been read/written before.

Octet alignment is different. The format "u12u12" describes 24 bits of data and could be in theory written into 3 octets if u12 were bit aligned ("nnnnnn"3 octets). But as u12 is byte aligned the second 12 bit integer will read from/write into a new octet so that 4 octets are used.

<!-- p. 121 -->

Now what does the format "u12n" do? An octet-aligned format enforces octet alignment surrounding itself - it reads/writes on the next octet border and enforces a potentially following format on a octet border as well.

#### Exponent

The Bluetooth ® LE specification allows exponents for integer types (1.2 ∗ 10exponent). The exponent is not encoded inside the data itself but needs to be used on encoding and decoding of the data. This concept is known as fixed-point number format. If an exponent is allowed for a format but no exponent is specified it defaults to 0 (100). if an exponent is specified read/write of the format will apply the exponent automatically ("u8e1u8e-1s16e-7"). Simply add a lower case e followed by a number after the format specifier.

Table 20.1: Format specifier for pack and unpack

| Format Specifier | DataType Description | Lua Type | Alignment | Exponent |
|---|---|---|---|---|
| rX | X number of bits skipped | N/A | bit | N/A |
| b | boolean | boolean | bit | No |
| b2 | 2 bits | number | bit | No |
| n | 4 bits (nibble) | number | bit | No |
| u8 | unsigned integer 8 bits | number | octet | Yes |
| u12 | unsigned integer 12 bits | number | octet | Yes |
| u16 | unsigned integer 16 bits | number | octet | Yes |
| u24 | unsigned integer 24 bits | number | octet | Yes |
| u32 | unsigned integer 32 bits | number | octet | Yes |
| u48 | unsigned integer 48 bits | number | octet | Yes |
| s8 | signed integer 8 bits | number | octet | Yes |
| s12 | signed integer 12 bits | number | octet | Yes |
| s16 | signed integer 16 bits | number | octet | Yes |
| s24 | signed integer 24 bits | number | octet | Yes |
| s32 | signed integer 32 bits | number | octet | Yes |
| s48 | signed integer 48 bits | number | octet | Yes |
| f | IEEE-754 32-bit floating point | number | octet | No |
| fl | IEEE-754 64-bit floating point | number | octet | No |
| S8 | UTF-8 string | string | octet | No |
| S16 | UTF-16 string | string | octet | No |
