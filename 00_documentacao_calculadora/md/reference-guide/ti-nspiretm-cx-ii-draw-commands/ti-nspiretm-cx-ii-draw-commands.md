---
id: "reference-guide/ti-nspiretm-cx-ii-draw-commands/ti-nspiretm-cx-ii-draw-commands"
manual: "TI-Nspire CAS Reference Guide"
caminho: "TI-Nspire™ CX II - Draw Commands + Graphics Programming + Graphics Screen"
paginas: [242]
palavras_chave: ["TI-Nspire™ CX II - Draw Commands", "Graphics Programming", "Graphics Screen"]
anterior: "reference-guide/expression-templates/expression-templates.md"
proximo: "reference-guide/ti-nspiretm-cx-ii-draw-commands/default-view-and-settings.md"
---

<!-- p. 242 -->

# TI-Nspire™ CX II - Draw Commands

This is a supplemental document for the TI-Nspire™ Reference Guide and the TI-Nspire™ CAS Reference Guide. All TI-Nspire™ CX II commands will be incorporated and published in version 5.1 of the TI-Nspire™ Reference Guide and the TI-Nspire™ CAS Reference Guide.

## Graphics Programming

New commands have been added on TI-Nspire™ CX II Handhelds and TI-Nspire™ desktop applications for graphics programming.

The TI-Nspire™ CX II Handhelds will switch into this graphics mode while executing graphics commands and switch back to the context in which the program was executed after completion of the program.

The screen will display "Running…" in the top bar while the program is being executed. It will show "Finished" when the program completes. Any key-press will transition the system out of the graphics mode.

- The transition to graphics mode is triggered automatically when one of the Draw (graphics) commands is encountered during execution of the TI-Basic program.

- This transition will only happen when executing a program from calculator; in a document or calculator in scratchpad.

- The transition out of graphics mode happens upon termination of the program.

- The graphics mode is only available on the TI-Nspire™ CX II Handhelds and the desktop TI-Nspire™ CX II Handhelds view. This means it is not available in the computer document view on the desktop nor on iOS.

- If a graphics command is encountered while executing a TI-Basic program from the incorrect context, an error message is displayed and the TI-Basic program is terminated.

## Graphics Screen

The graphics screen will contain a header at the top of the screen that cannot be written to by graphics commands.

The graphics screen drawing area will be cleared (color = 255,255,255) when the graphics screen is initialized.

| Graphics Screen | Default |
|---|---|
| Height | 212 |
| Width | 318 |
| Color | white: 255,255,255 |
