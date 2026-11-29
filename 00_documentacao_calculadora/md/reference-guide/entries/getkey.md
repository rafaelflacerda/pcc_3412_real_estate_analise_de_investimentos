---
id: "reference-guide/entries/getkey"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > getKey()"
paginas: [84, 85, 86, 87, 88]
palavras_chave: ["getKey()", "getkey()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/getdenom.md"
proximo: "reference-guide/entries/getlanginfo.md"
---

<!-- p. 84 -->

# getKey()

getKey([0|1]) ⇒ returnString

![p0084_i02.png](../../assets/reference-guide/p0084_i02.png)

*(exemplo não transcrito)*

Description:getKey() - allows a TI-Basic program to get keyboard input - handheld, desktop and emulator on desktop.

Example:

<!-- p. 85 -->

![p0085_i01.png](../../assets/reference-guide/p0085_i01.png)

*(exemplo não transcrito)*

Example:

- keypressed := getKey() will return a key or an empty string if no key has been pressed. This call will return immediately.

- keypressed := getKey(1) will wait till a key is pressed. This call will pause execution of the program till a key is pressed.

Handling of key presses:

| Handheld Device/Emulator Key | Desktop | Return Value |
|---|---|---|
| Esc | Esc | "esc" |
| Touchpad - Top click | n/a | "up" |
| On | n/a | "home" |
| Scratchapps | n/a | "scratchpad" |
| Touchpad - Left click | n/a | "left" |
| Touchpad - Center click | n/a | "center" |
| Touchpad - Right click | n/a | "right" |
| Doc | n/a | "doc" |
| Tab | Tab | "tab" |
| Touchpad - Bottom click | Down Arrow | "down" |
| Menu | n/a | "menu" |
| Ctrl | Ctrl | no return |
| Shift | Shift | no return |

<!-- p. 86 -->

| Handheld Device/Emulator Key | Desktop | Return Value |
|---|---|---|
| Var | n/a | "var" |
| Del | n/a | "del" |
| = | = | "=" |
| trig | n/a | "trig" |
| 0 through 9 | 0-9 | "0" ... "9" |
| Templates | n/a | "template" |
| Catalog | n/a | "cat" |
| ^ | ^ | "^" |
| X^2 | n/a | "square" |
| / (division key) | / | "/" |
| * (multiply key) | * | "*" |
| e^x | n/a | "exp" |
| 10^x | n/a | "10power" |
| + | + | "+" |
| - | - | "-" |
| ( | ( | "(" |
| ) | ) | ")" |
| . | . | "." |
| (-) | n/a | "-" (negate sign) |
| Enter | Enter | "enter" |

<!-- p. 87 -->

| Handheld Device/Emulator Key | Desktop | Return Value |
|---|---|---|
| ee | n/a | "E" (scientific notation E) |
| a - z | a-z | alpha = letter pressed (lower case) ("a" - "z") |
| shift a-z | shift a-z | alpha = letter pressed "A" - "Z" |
|  |  | Note: ctrl-shift works to lock caps |
| ?! | n/a | "?!" |
| pi | n/a | "pi" |
| Flag | n/a | no return |
| , | , | "," |
| Return | n/a | "return" |
| Space | Space | " " (space) |
| Inaccessible | Special Character Keys like @,!,^, etc. | The character is returned |
| n/a | Function Keys | No returned character |
| n/a | Special desktop control keys | No returned character |
| Inaccessible | Other desktop keys that are not available on the calculator while getkey() is waiting for a keystroke. ({, },;, :, ...) | Same character you get in Notes (not in a math box) |

Note: It is important to note that the presence of getKey() in a program changes how certain events are handled by the system. Some of these are described below.

Terminate program and Handle event - Exactly as if the user were to break out of program by pressing the ON key

<!-- p. 88 -->

"Support" below means - System works as expected - program continues to run.

| Event | Device | Desktop - TI-Nspire™ Student Software |
|---|---|---|
| Quick Poll | Terminate program, handle event | Same as the handheld (TI- Nspire™ Student Software, TI-Nspire™ Navigator™ NC Teacher Software-only) |
| Remote file mgmt (Incl. sending 'Exit Press 2 Test' file from another handheld or desktop- handheld) | Terminate program, handle event | Same as the handheld. (TI-Nspire™ Student Software, TI-Nspire™ Navigator™ NC Teacher Software-only) |
| End Class | Terminate program, handle event | Support (TI-Nspire™ Student Software, TI-Nspire™ Navigator™ NC Teacher Software-only) |

| Event | Device | Desktop - TI-Nspire™ All Versions |
|---|---|---|
| TI-Innovator™ Hub connect/disconnect | Support - Can successfully issue commands to the TI- Innovator™ Hub. After you exit the program the TI- Innovator™ Hub is still working with the handheld. | Same as the handheld |

<!-- p. 84 -->

Catalog > [Catalog]

<!-- p. 85 -->

Catalog > [Catalog]
