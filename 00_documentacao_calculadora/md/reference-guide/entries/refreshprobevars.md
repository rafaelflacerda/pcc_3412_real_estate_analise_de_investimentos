---
id: "reference-guide/entries/refreshprobevars"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > RefreshProbeVars"
paginas: [153]
palavras_chave: ["RefreshProbeVars", "meter.temperature", "temp()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/ref.md"
proximo: "reference-guide/entries/remain.md"
---

<!-- p. 153 -->

# RefreshProbeVars

RefreshProbeVars

Allows you to access sensor data from all connected sensor probes in your TI-Basic program.

StatusVar Value

Status

statusVar

Normal (continue with the program)

=0

The Vernier DataQuest™ application is in data collection mode.

statusVar

Note: The Vernier DataQuest™ application must be in meter mode for this

=1

![p0153_i01.png](../../assets/reference-guide/p0153_i01.png)

*(exemplo não transcrito)*

command to work.

statusVar

The Vernier DataQuest™ application is not launched.

=2

The Vernier DataQuest™ application is launched, but you have not connected any probes.

statusVar

=3

Catalog > [Catalog]

Example

Define temp()=

Prgm

© Check if system is ready

RefreshProbeVars status

If status=0 Then

Disp "ready"

For n,1,50

RefreshProbeVars status

temperature:=meter.temperature

Disp "Temperature: ",temperature

If temperature>30 Then

Disp "Too hot"

EndIf

© Wait for 1 second between samples

Wait 1

EndFor

Else

Disp "Not ready. Try again later"

EndIf

EndPrgm

Note: This can also be used with TI-Innovator™ Hub.
