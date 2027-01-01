# Veelvoorkomende aanpassingen

Dit zijn de kleine wijzigingen die mensen het vaakst aan Omarchy aanbrengen. Zie [configuratiebestanden](44-dotfiles.md) voor waar de configuratiebestanden staan en hoe ze werken.

Af en toe moet een systeemupdate een configuratie terugzetten naar de oorspronkelijke staat. Als dat gebeurt, gaan je wijzigingen niet verloren, maar worden ze in een `.bak.<timestamp>`-bestand naast het origineel geplaatst.

Als je iets verknoeit, kun je een individuele configuratie herstellen via _Bijwerken > Configuratie_ in het Omarchy-menu (`Super + Space`). Als je het _echt_ helemaal verknoeit, zie [terugzetten naar de standaardinstellingen](44-dotfiles.md#resetting-to-the-defaults).

### Alle pictogrammen in het systeemvak altijd weergeven

Standaard zijn pictogrammen in het systeemvak, zoals Dropbox, 1Password of Steam, verborgen achter de uitklappijl van het systeemvak in de bovenste balk, die ze toont wanneer je eroverheen beweegt. Als je ze altijd zichtbaar wilt hebben, klik je met de rechtermuisknop op de uitklappijl om de beheerder voor systeemvakpictogrammen te openen, en pin je vervolgens de pictogrammen vast die je zichtbaar wilt houden. Je kunt ook de pictogrammen verbergen die je nooit wilt zien.

### Afgeronde vensterhoeken

Het standaardontwerp van Omarchy heeft vierkante hoeken, maar als je dat graag wat zachter maakt, kies je _Uiterlijk > Vensters > Hoeken > Afgerond_ in het Omarchy-menu, of voer je `omarchy hyprland corners rounded` uit. Met _Thema_ ga je terug naar wat het thema gebruikt.

Om je eigen radius te kiezen, blijf je op _Thema_ (`omarchy hyprland corners theme`), omdat Afgerond en Scherp na je configuratie worden geladen en die overschrijven. Haal rounding vervolgens uit commentaar in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Vensterafstanden verwijderen

Op laptopschermen geven sommige mensen er de voorkeur aan geen pixels te verspillen aan vensterafstanden (of zelfs aan een bovenste balk, die je kunt uit- en inschakelen met `Super + Shift + Space`). Schakel alle afstanden en randen uit met _Uiterlijk > Vensters > Afstanden uit_ in het Omarchy-menu, of met `Super + Shift + Backspace`. Ze blijven uit totdat je ze weer inschakelt.

### Dingen beter zichtbaar maken

Omarchy heeft een handvol instellingen voor wanneer het scherm moeilijk leesbaar of te druk is:

- **Zoom het hele scherm in.** `Super + Ctrl + Z` zoomt in op waar de aanwijzer zich bevindt, en de weergave volgt de aanwijzer terwijl je beweegt. Druk er nogmaals op om verder in te zoomen, en op `Super + Ctrl + Alt + Z` om helemaal terug uit te zoomen.
- **Overal grotere tekst.** Het weergavepaneel in de bovenste balk heeft een instelling voor tekstgrootte die tekst schaalt in Omarchy's eigen menu's en panelen, in apps en in terminals, zonder al het andere groter te maken. `omarchy display text size 16` doet dit vanuit een terminal, en `omarchy display text size reset` zet het terug.
- **Alles groter.** `Super + /` verhoogt de beeldschermschaling stapsgewijs en `Super + Alt + /` verlaagt die stapsgewijs. Zie [monitoren](34-monitors.md).
- **Geen beweging.** _Uiterlijk > Animaties uit_ in het Omarchy-menu schakelt animaties, vervaging en schaduwen uit.
- **Niet-doorzichtige vensters.** _Uiterlijk > Vensters > Dekking > Ondoorzichtig_ voorkomt dat er iets doorschemert achter wat je leest.
- **Dicteren in plaats van typen.** Houd `Right Alt` ingedrukt en praat. Zie [dicteren](15-text-extraction-dictation.md).

Omarchy wordt niet geleverd met een schermlezer, een schermtoetsenbord of plaktoetsen.

### Taal en regio

Omarchy spreekt 50 talen, dezelfde set als omarchy.org, en Engels is de standaardtaal. Om over te schakelen open je het Omarchy-menu en ga je naar _Instellingen > Regio > Taal_, of voer je `omarchy language <code>` uit in een terminal (`omarchy language list` toont de codes). Het menu, het bureaublad en Omarchy's eigen meldingen veranderen onmiddellijk van taal, en elke app die je daarna opent volgt ook. Apps die al open waren, schakelen over zodra je ze opnieuw opstart.

![Het Omarchy-menu dat wisselt tussen Engels, Catalaans, Grieks, Pools en Singalees](images/language-menu.webp)

Om de taal te behouden maar datums, tijden, getallen, geldbedragen, eenheden en papierformaten te schrijven op de manier van een andere regio (bijvoorbeeld Engels met Europese datums en een 24-uursklok), kies je een regio onder _Instellingen > Regio > Notaties_, waar elke keuze een voorbeeld toont, of voer je `omarchy region formats <code>` uit (`omarchy region formats list` toont de codes). Met _Zelfde als taal_ ga je terug naar de eigen notaties van de taal. Net als een taalwissel bereikt dit de apps die je daarna opent.

Omarchy is verkrijgbaar in twee edities. De China-editie heeft Omarchy's China-mirrors (de servers waarvan updates worden gedownload) en apps die werken op het vasteland van China in plaats van geblokkeerde apps, met hun sneltoetsen. De wereldwijde editie is al het andere. Het installatieprogramma kiest de China-editie aan de hand van een tijdzone op het vasteland van China.

Om over te schakelen kies je _China_ of _Wereldwijd_ onder _Instellingen > Regio > Editie_, of voer je `omarchy region set cn` of `omarchy region set global` uit. Het voegt meteen de apps en sneltoetsen van de editie toe en werkt het systeem direct bij vanaf de mirrors van die editie; ontwikkelaarstools zoals npm, pip en Go volgen na je volgende herstart.
