# Brytere, inaktivitet og skjermspareren

Mye av det du endrer til daglig er egentlig ikke en innstilling. Det er en modus du slår på i en time og av igjen: nattlys mens du jobber sent, ikke forstyrr mens du presenterer, hold våken mens du ser på noe. Omarchy kaller dem brytere, og de fungerer alle på samme måte — en hurtigtast, et menyelement og en kommando, som alle treffer den samme bryteren.

### Brytermenyen

`Super + Ctrl + O` åpner _Trigger > Toggle_ direkte, eller du kan gå dit fra Omarchy-menyen (`Super + Space`). Alt på den listen er en bryter du kan vippe uten å tenke på hvor tilstanden bor. Brytere for hvordan skrivebordet ser ut sitter ved siden av den, under _Appearance_.

Fra terminalen er de samme bryterne `omarchy toggle <thing>`. Kjør `omarchy toggle` alene for å se hele gruppen.

| Bryter | Hurtigtast | Kommando |
| ------ | ------ | ------- |
| Nattlys | — | `omarchy toggle nightlight` |
| Demp varsler | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Hold våken (ingen lås ved inaktivitet) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Krasjregistrering | — | `omarchy toggle crash-capture` |
| Skjermsparer | — | `omarchy toggle screensaver` |
| Temasynkronisering for [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Menylinje | `Super + Shift + Space` | `omarchy toggle bar` |
| Fullskjermsskrivebord (ingen linje, ingen mellomrom) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasjoner, uskarphet og skygger | — | `omarchy toggle animations` |
| Styreplate | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Berøringsskjerm | — | `omarchy device touchscreen` |
| Hvilemodus | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Bryterne for styreplate, berøringsskjerm og hybrid GPU bor under _Trigger > Hardware_ (`Super + Ctrl + H`) i stedet for under Toggle, siden de bare vises når du faktisk har den maskinvaren. Bryterne for styreplate og berøringsskjerm overlever en Hyprland-omlasting — navnet på den deaktiverte enheten lagres i en liten tilstandsfil som Hyprland leser ved oppstart for å deaktivere den igjen.

_Appearance_ inneholder menylinjen og animasjoner, i tillegg til noen ting som ikke er `omarchy toggle`-kommandoer, men oppfører seg på samme måte: batteriprosent i linjen, standard arbeidsområdeoppsett, og under _Windows_, vindusmellomrom (`Super + Shift + Backspace`) og det kvadratiske sideforholdet for 1 vindu (`Super + Ctrl + Backspace`).

Når Hyprland ikke har noen GPU å tegne med og i stedet rendrer på CPU-en (llvmpipe), som på Mac-er der GPU-en ikke støttes ennå, i de fleste virtuelle maskiner, eller når en grafikkdriver ikke laster, slår Omarchy av animasjoner, uskarphet og skygger for den økten og forteller deg det én gang med et varsel. _Appearance > Animations On_ bringer dem tilbake, og Omarchy husker det også for senere økter.

De fleste av disse er bare en flaggfil under `~/.local/state/omarchy/toggles/`. Hvis du vil forgrene på en i et skript, gir `omarchy-toggle-enabled` deg en avslutningskode i stedet for å få deg til å lete:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Flaggene er navngitt etter av-tilstanden — `screensaver-off`, `suspend-off`, `bar-off` — så tilstedeværelsen deres betyr at funksjonen er deaktivert.

### Indikatorer i linjen

Når en modus er på, får du et lite tegn midt i topplinjen ved siden av klokken. Det er indikator-widgeten, og den bærer skjermopptak, ventende påminnelser, nattlys, ikke forstyrr og hold våken, i tillegg til advarsler mens passordløs sudo eller passordløs pålogging er på, eller noen er koblet til en ekstern økt.

Inaktive indikatorer er skjult. Hold musepekeren rett ved siden av de aktive, der de skjulte ville sittet, og de toner inn nedtonet, så du kan klikke på en for å slå den på uten å kjenne hurtigtasten dens. Å klikke på en aktiv slår den av igjen. Hvis du heller vil se alle hele tiden, sett `alwaysShow` til `true` på `omarchy.indicators`-oppføringen i `~/.config/omarchy/shell.json` — se [topplinjen](05-the-top-bar.md) for hvordan widgeter i linjen konfigureres.

### Nattlys

Nattlys varmer skjermen til 4000K, og å vippe det igjen setter den tilbake til 6500K. Slå det fra brytermenyen (`Super + Ctrl + O`) eller med `omarchy toggle nightlight`. Det drives av hyprsunset, som bryteren starter for deg hvis den ikke allerede kjører.

Som standard gjør hyprsunset overhodet ingenting med skjermen din. `~/.config/hypr/hyprsunset.conf` leveres med en identitetsprofil nettopp slik at skjermen forblir urørt til du ber om varme. Hvis du heller vil at den skal bytte etter klokken, erstatt den med en tidsprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Start deretter hyprsunset ved pålogging ved å legge til `o.launch_on_start("hyprsunset")` i `~/.config/hypr/autostart.lua`. 4000K/6500K-paret som brukes av bryteren er fast, så konfigurasjonsfilen er dit du går hvis du vil ha en annen temperatur.

### Ikke forstyrr

`Super + Ctrl + Alt + ,` demper varsler. Ingen varselmeldinger spretter opp mens den er på, og den utkryssede bjelleindikatoren sitter i linjen for å minne deg på hvorfor skrivebordet har blitt stille.

Ingenting går tapt, likevel. Dempede varsler holdes tilbake: sett de siste få tilbake på skjermen med `Super + Shift + Alt + ,`. Se [varsler](10-notices.md) for resten.

Tre typer meldinger slipper fortsatt gjennom: Omarchys egne bekreftelsesmeldinger for noe du nettopp gjorde ("Theme changed", "Screenshot saved"), kritiske varsler sendt fra kommandolinjen, og verifiseringskoder. Chat-apper som markerer alt som kritisk for å tvinge seg foran deg, kvalifiserer ikke.

### Inaktivitet

Omarchy-skallet eier inaktivitetsoppførselen, og tidene er en `idle`-blokk på toppnivå i `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Begge tallene er sekunder regnet fra øyeblikket du ble inaktiv — ikke fra hverandre. Så med standardene kommer skjermspareren opp etter to og et halvt minutt og låseskjermen overtar ved fem minutter, enten skjermspareren kjørte eller ikke. Lagre filen, og skallet plukker opp de nye tidene med en gang.

Hvis du avviser skjermspareren før låsefristen, teller det som aktivitet og den ventende låsen avbrytes. Du blir ikke låst ute for å kaste et blikk på maskinen din.

For å slutte å låse ved inaktivitet helt, vipper `Super + Ctrl + I` — eller `omarchy toggle idle` — hold våken på, og kaffekoppindikatoren vises i linjen. Det er den du skal trykke på før en lang presentasjon eller en byggeprosess du vil følge med på. Trykk den igjen for å gå tilbake til normalt. `omarchy toggle idle status` skriver gjeldende tilstand som JSON hvis du trenger den fra et skript.

Dette handler om låsing og skjermspareren, ikke strøm. Hvilemodus og dvalemodus har sitt eget oppsett i [systemhvile](36-system-sleep.md).

### Skjermspareren

Omarchys skjermsparer er ASCII-kunst som kjører gjennom tilfeldige teksteffekter, én instans per skjerm. Enhver tast eller musebevegelse avslutter den.

Du kan starte den ved behov fra _System > Screensaver_ (`Super + Esc`), som tvinger den opp selv om du har slått av skjermspareren ved inaktivitet. Det er ingen hurtigtast bundet til den som standard.

`omarchy toggle screensaver` er det som slår av den ved inaktivitet, hvis du heller vil gå rett fra arbeid til låst. Enhver tast, klikk, rulling eller musebevegelse lukker den.

Logoen den tegner er din å endre, under _Appearance > Branding > Screensaver_. Last opp en png eller svg, og Omarchy konverterer den til ASCII. Se [profilering](41-branding.md).

### Låseskjermen

`Super + Ctrl + L` låser maskinen. Det kjører låseskjermen fra Omarchy-skallet, blanker skjermen, tilbakestiller tastaturoppsettet ditt til det første, så du ikke skriver passordet ditt med feil alfabet, og — hvis du har det kjørende — låser 1Password på vei ut.

Låseskjermen tar et passord, og den tar også et fingeravtrykk når du har satt opp ett. Det, og de andre måtene å autentisere på, dekkes i [maskinvareautentisering](37-hardware-authentication.md).
