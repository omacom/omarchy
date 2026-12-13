# Veelvoorkomende aanpassingen

Dit zijn de kleine wijzigingen die mensen het vaakst aanbrengen aan het uiterlijk van Omarchy. Zie [configuratiebestanden](44-dotfiles.md) voor waar de configuratiebestanden staan en hoe ze werken.

Af en toe moet een systeemupdate een configuratie terugzetten naar de oorspronkelijke staat. Als dat gebeurt, gaan je wijzigingen niet verloren, maar worden ze in een `.bak.<timestamp>`-bestand naast het origineel geplaatst.

Als je iets verknoeit, kun je een afzonderlijke configuratie herstellen via _Update > Config_ in het Omarchy-menu (`Super + Space`). Als je *echt* alles verknoeit, zie dan [terugzetten naar de standaardinstellingen](44-dotfiles.md#resetting-to-the-defaults).

### Alle pictogrammen in het systeemvak altijd tonen

Standaard zijn pictogrammen in het systeemvak, zoals Dropbox, 1Password of Steam, verborgen achter de uitklappijl in het systeemvak in de bovenbalk, die ze toont wanneer je er met de muis overheen beweegt. Als je ze altijd zichtbaar wilt hebben, klik je met de rechtermuisknop op de uitklappijl om de beheerder voor systeemvakpictogrammen te openen en maak je vervolgens de pictogrammen vast die je zichtbaar wilt houden. Je kunt ook de pictogrammen verbergen die je nooit wilt zien.

### Afgeronde vensterhoeken

Het standaardontwerp van Omarchy heeft vierkante hoeken, maar als je dat wat wilt verzachten, kies je _Appearance > Windows > Window Corners > Rounded Corners_ in het Omarchy-menu, of voer je `omarchy hyprland corners rounded` uit. Met _Theme Corners_ ga je terug naar wat het thema gebruikt.

Om je eigen radius te kiezen, blijf je op _Theme Corners_ (`omarchy hyprland corners theme`), omdat Rounded en Sharp na je configuratie worden geladen en die overschrijven. Haal vervolgens het commentaarteken weg voor rounding in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Vensterafstanden verwijderen

Op laptopschermen vinden sommige mensen het zonde om pixels te verspillen aan ruimte tussen vensters (of zelfs aan een bovenbalk, die je kunt uitschakelen met `Super + Shift + Space`). Schakel alle afstanden en randen uit met _Appearance > Windows > Window Gaps Off_ in het Omarchy-menu, of met `Super + Shift + Backspace`. Ze blijven uit totdat je ze weer inschakelt.

### Dingen beter zichtbaar maken

Omarchy heeft een handvol instellingen voor wanneer het scherm moeilijk leesbaar is of te druk oogt:

- **Zoom in op het hele scherm.** `Super + Ctrl + Z` zoomt in op de plek waar de aanwijzer staat, en de weergave volgt de aanwijzer terwijl je beweegt. Druk er nogmaals op om verder in te zoomen, en op `Super + Ctrl + Alt + Z` om weer helemaal uit te zoomen.
- **Grotere tekst overal.** Het weergavepaneel in de bovenbalk heeft een instelling voor tekstgrootte die tekst schaalt in Omarchy's eigen menu's en panelen, in apps en in terminals, zonder al het andere groter te maken. `omarchy display text size 16` doet dit vanaf een terminal, en met `omarchy display text size reset` ga je terug.
- **Alles groter.** Met `Super + /` verhoog je de schaal van het scherm stapsgewijs en met `Super + Alt + /` verlaag je die. Zie [beeldschermen](34-monitors.md).
- **Geen beweging.** _Appearance > Animations Off_ in het Omarchy-menu schakelt animaties, vervaging en schaduwen uit.
- **Ondoorzichtige vensters.** _Appearance > Windows > Window Opacity > Opaque Windows_ voorkomt dat er iets doorschemert achter wat je aan het lezen bent.
- **Dicteren in plaats van typen.** Houd `Right Alt` ingedrukt en praat. Zie [dicteren](15-text-extraction-dictation.md).

Omarchy wordt niet geleverd met een schermlezer, een schermtoetsenbord of plaktoetsen.
