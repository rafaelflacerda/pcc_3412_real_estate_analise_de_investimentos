---
id: "reference-guide/entries/send"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > Send"
paginas: [163]
palavras_chave: ["Send", "iostr.SendAns", "eval()"]
categoria: null
anterior: "reference-guide/entries/sech-1.md"
proximo: "reference-guide/entries/seq.md"
---

<!-- p. 163 -->

# Send

```
Send exprOrString1 [, exprOrString2]
...
```

Programming command: Sends one or more TI-Innovator™ Hub commands to a connected hub.

exprOrString must be a valid TI-Innovator™ Hub Command. Typically, exprOrString contains a "SET ..." command to control a device or a "READ ..." command to request data.

The arguments are sent to the hub in succession.

Note: You can use the Send command within a user-defined program but not within a function.

Note: See also Get (page 79), GetStr (page 86), and eval() (page 63).

Hub Menu

Example: Turn on the blue element of the built-in RGB LED for 0.5 seconds.

![p0163_i02.png](../../assets/reference-guide/p0163_i02.png)

*(exemplo não transcrito)*

Example: Request the current value of the hub's built-in light-level sensor. A Get command retrieves the value and assigns it to variable lightval.

![p0163_i03.png](../../assets/reference-guide/p0163_i03.png)

*(exemplo não transcrito)*

Example: Send a calculated frequency to the hub's built-in speaker. Use special variable iostr.SendAns to show the hub command with the expression evaluated.

![p0163_i04.png](../../assets/reference-guide/p0163_i04.png)

*(exemplo não transcrito)*
