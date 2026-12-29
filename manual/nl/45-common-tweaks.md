# Veelvoorkomende aanpassingen

Dit zijn de kleine wijzigingen die mensen het vaakst aanbrengen in het uiterlijk van Omarchy. Zie [configuratiebestanden](44-dotfiles.md) voor waar de configuratiebestanden staan en hoe ze werken.

Af en toe moet een systeemupdate een configuratie terugzetten naar de oorspronkelijke staat. Als dat gebeurt, gaan je wijzigingen niet verloren, maar worden ze in een `.bak.<timestamp>`-bestand naast het origineel geplaatst.

Als je iets verknoeit, kun je een afzonderlijke configuratie herstellen via _Bijwerken > Configuratie_ in het Omarchy-menu (`Super + Space`). Als je alles _echt_ verknoeit, zie [terugzetten naar de standaardinstellingen](44-dotfiles.md#resetting-to-the-defaults).

### Toon altijd alle pictogrammen in het systeemvak

Standaard zitten pictogrammen in het systeemvak, zoals Dropbox, 1Password of Steam, verborgen achter de uitklappijl voor het systeemvak in de bovenbalk, die ze toont als je er met de muis overheen beweegt. Als je ze altijd zichtbaar wilt hebben, klik je met de rechtermuisknop op de uitklappijl om de beheerder voor systeemvakpictogrammen te openen, en pin je vervolgens de pictogrammen vast die je zichtbaar wilt houden. Je kunt ook de pictogrammen verbergen die je nooit wilt zien.

### Afgeronde vensterhoeken

Het standaardontwerp van Omarchy heeft vierkante hoeken, maar als je dat wat wilt verzachten, kies je _Weergave > Vensters > Hoeken > Afgerond_ in het Omarchy-menu, of voer je `omarchy hyprland corners rounded` uit. Met _Thema_ ga je terug naar wat het thema gebruikt.

Als je een eigen straal wilt kiezen, blijf je op _Thema_ (`omarchy hyprland corners theme`), omdat Afgerond en Scherp pas na je configuratie worden geladen en die overschrijven. Haal vervolgens het commentaarteken weg voor de afronding in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Venstertussenruimtes verwijderen

Op laptopschermen vinden sommige mensen het zonde om pixels te verspillen aan tussenruimtes tussen vensters (of zelfs aan een bovenbalk, die je kunt uitschakelen met `Super + Shift + Space`). Schakel alle tussenruimtes en randen uit met _Weergave > Vensters > Tussenruimtes uit_ in het Omarchy-menu, of met `Super + Shift + Backspace`. Ze blijven uit totdat je ze weer inschakelt.

### Dingen beter zichtbaar maken

Omarchy heeft een handvol instellingen voor als het scherm moeilijk leesbaar is of te druk oogt:

- **Zoom het hele scherm.** `Super + Ctrl + Z` zoomt in op de plek waar de aanwijzer staat, en de weergave volgt de aanwijzer terwijl je beweegt. Druk er nogmaals op voor meer, en met `Super + Ctrl + Alt + Z` zoom je helemaal terug uit.
- **Grotere tekst overal.** Het weergavepaneel in de bovenbalk heeft een instelling voor tekstgrootte die tekst schaalt in de eigen menu's en panelen van Omarchy, in apps en in terminals, zonder al het andere groter te maken. `omarchy display text size 16` doet dat vanaf een terminal, en `omarchy display text size reset` zet alles terug.
- **Alles groter.** Met `Super + /` verhoog je de schermschaling stapsgewijs en met `Super + Alt + /` verlaag je die. Zie [beeldschermen](34-monitors.md).
- **Geen beweging.** _Weergave > Animaties uit_ in het Omarchy-menu schakelt animaties, vervaging en schaduwen uit.
- **Vensters zonder transparantie.** _Weergave > Vensters > Dekking > Ondoorzichtig_ voorkomt dat er iets doorschemert achter wat je aan het lezen bent.
- **Dicteren in plaats van typen.** Houd `Right Alt` ingedrukt en praat. Zie [dicteren](15-text-extraction-dictation.md).

Omarchy wordt niet geleverd met een schermlezer, een schermtoetsenbord of plaktoetsen.
