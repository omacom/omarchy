# Veksler, inaktivitet og skjermspareren

Mye av det du endrer til daglig er egentlig ikke en innstilling. Det er en modus du slår på for en time og av igjen: nattlys mens du jobber sent, ikke forstyrr mens du presenterer, hold deg våken mens du ser på noe. Omarchy kaller dem veksler, og alle fungerer på samme måte: en hurtigtast, et menyelement og en kommando, som alle treffer den samme bryteren.

Dette kapittelet dekker også hva som skjer når du går bort: skjermspareren, låsen ved inaktivitet og låseskjermen.

### Vekslemenyen

`Super + Ctrl + O` åpner _Utløser > Veksler_ direkte, eller du kan gå dit fra Omarchy-menyen (`Super + Space`). Brytere for hvordan skrivebordet ser ut ligger ved siden av, under _Utseende_.

Fra terminalen er de samme bryterne `omarchy toggle <thing>`. Kjør `omarchy toggle` alene for å se hele gruppen.

| Veksler | Hurtigtast | Kommando |
| ------ | ------ | ------- |
| Nattlys | — | `omarchy toggle nightlight` |
| Demp varsler | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Hold deg våken (ingen lås ved inaktivitet) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Fangst ved krasj | — | `omarchy toggle crash-capture` |
| Skjermsparer | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) temasynkronisering | — | `omarchy toggle theme sync` |
| Topplinje | `Super + Shift + Space` | `omarchy toggle bar` |
| Fullskjerm for skrivebord (ingen linje, ingen mellomrom) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasjoner, uskarphet og skygger | — | `omarchy toggle animations` |
| Styreflate | `Touchpad Toggle`-tasten | `omarchy device touchpad` |
| Berøringsskjerm | — | `omarchy device touchscreen` |
| Suspendering | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Bryterne for styreflate, berøringsskjerm og hybrid GPU ligger under _Utløser > Maskinvare_ (`Super + Ctrl + H`) i stedet for under Veksler, siden de bare vises når du faktisk har den maskinvaren. En styreflate eller berøringsskjerm du slår av, forblir av etter en omstart.

_Utseende_ inneholder topplinjen (under _Menylinje_) og animasjoner, i tillegg til noen ting som ikke er `omarchy toggle`-kommandoer, men som oppfører seg på samme måte: batteriprosent i topplinjen, standard oppsett for arbeidsområder, og under _Vinduer_, vindusmellomrom (`Super + Shift + Backspace`) og kvadratisk format for 1 vindu (`Super + Ctrl + Backspace`).

Når skrivebordet ikke har noen GPU å tegne med og må tegne på CPU-en i stedet, som på Mac-er der GPU-en ikke støttes ennå, i de fleste virtuelle maskiner, eller når en grafikkdriver ikke lastes inn, slår Omarchy av animasjoner, uskarphet og skygger for den økten og forteller deg det én gang med et varsel. _Utseende > Animasjoner på_ bringer dem tilbake, og Omarchy husker det også for senere økter.

For å sjekke en veksler fra et skript bruker du `omarchy toggle enabled`, som svarer med utgangskoden sin:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

De fleste veksler er en flaggfil under `~/.local/state/omarchy/toggles/`. Flaggene er navngitt etter av-tilstanden (`screensaver-off`, `suspend-off`, `bar-off`), så at de finnes betyr at funksjonen er deaktivert.

### Indikatorer i topplinjen

Når en modus er på, får du et lite symbol midt i topplinjen ved siden av klokken. Klikk på det for å slå modusen av igjen. Se [indikatorer](09-the-top-bar.md#indicators) for hva hver av dem betyr og hvordan du holder dem alltid synlige.

### Nattlys

Nattlys varmer skjermen til 4000K, og når du veksler den igjen, går den tilbake til 6500K. Slå den på fra vekslemenyen (`Super + Ctrl + O`) eller med `omarchy toggle nightlight`. Den drives av et program som heter hyprsunset, som veksleren starter for deg hvis det ikke allerede kjører.

Som standard forblir skjermen urørt til du ber om varme. Hvis du heller vil at den skal bytte etter klokken, åpner du _Oppsett > Konfigurasjon > Hyprsunset_ og erstatter profilen med en tidsprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Start deretter hyprsunset ved innlogging ved å legge til `o.launch_on_start("hyprsunset")` i `~/.config/hypr/autostart.lua`. Paret 4000K/6500K som veksleren bruker er fast, så _Oppsett > Konfigurasjon > Hyprsunset_ er også stedet du går til hvis du vil ha en annen temperatur.

### Ikke forstyrr

`Super + Ctrl + Alt + ,` demper varsler, og indikatoren med den overstrøkne bjellen sitter i topplinjen mens den er på. Ingenting går tapt: dempede varsler holdes tilbake, og `Super + Shift + Alt + ,` viser de siste få på skjermen igjen. Se [demping av varsler](12-notices.md#silencing-notifications) for hva som fortsatt slipper gjennom.

### Inaktivitet

Når du slutter å bruke maskinen, starter skjermspareren etter to og et halvt minutt og skjermen låses etter fem. Tidspunktene er en `idle`-blokk på øverste nivå i `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Begge tallene er sekunder regnet fra øyeblikket du ble inaktiv, ikke fra hverandre. Så med standardinnstillingene tar låseskjermen over etter fem minutter, enten skjermspareren kjørte eller ikke. Lagre filen, og skallet plukker opp de nye tidspunktene med en gang.

Hvis du avviser skjermspareren før låsefristen, regnes det som aktivitet og den ventende låsen avbrytes. Du blir ikke låst ute for å kaste et blikk på maskinen din.

For å stoppe låsing ved inaktivitet helt, slår `Super + Ctrl + I` (eller `omarchy toggle idle`) på hold deg våken, og kaffekoppindikatoren vises i topplinjen. Det er den du skal trykke på før en lang presentasjon eller en byggejobb du vil følge med på. Trykk på den igjen for å gå tilbake til normalt. `omarchy toggle idle status` skriver ut nåværende tilstand som JSON hvis du trenger den fra et skript.

Dette handler om låsing og skjermspareren, ikke strøm. Suspendering og dvalemodus har sitt eget oppsett i [systemhvile](37-system-sleep.md).

### Skjermspareren

Omarchys skjermsparer er ASCII-kunst som kjører gjennom tilfeldige teksteffekter, én forekomst per skjerm. Enhver tast, klikk, rulling eller musebevegelse lukker den.

Du kan starte den på forespørsel fra _System > Skjermsparer_ (`Super + Esc` åpner System-menyen), som tvinger den fram selv om du har slått av skjermspareren ved inaktivitet. Den har ingen egen hurtigtast som standard.

`omarchy toggle screensaver` er det som slår av den ved inaktivitet, hvis du heller vil gå rett fra arbeid til låst.

Logoen den tegner kan du endre, under _Utseende > Merkevare > Skjermsparer_. Last opp en png eller svg, og Omarchy konverterer den til ASCII. Se [merkevare](42-branding.md).

Den heter Terminal Effects, og den er standard, men den er ikke den eneste. Velg _Medusa_ under _Utseende > Skjermsparer_ for gjennomskinnelige maneter som svømmer mot lyset, i temaets farger. Når du velger en, vises den med en gang.

_Installer_ under listen legger til en fra et git-repositorium (`omarchy screensaver install <url>`), og _Oppdater_ og _Fjern_ vises når du har noen av dine egne. Eller la agenten din lage en fra bunnen av: be om flygende brødristere, et stjernefelt, eller hva enn du husker med glede, og ferdigheten omarchy-make-screensaver tar det derfra. En skjermsparer noen andre har laget er kode som kjører på maskinen din, som en [plugin](46-shell-plugins.md), så installer bare fra folk du stoler på. På en maskin uten GPU å tegne med, som de fleste virtuelle maskiner, viser Omarchy Terminal Effects uansett hva du valgte.

### Låseskjermen

`Super + Ctrl + L` låser maskinen. Det kjører låseskjermen fra Omarchy-skallet, blanker skjermen, tilbakestiller tastaturoppsettet ditt til det første, slik at du ikke skriver passordet ditt i feil alfabet, og låser, hvis du har det kjørende, 1Password på vei ut.

Låseskjermen tar et passord, og den tar også et fingeravtrykk når du har satt opp ett. Det, og de andre måtene å autentisere seg på, dekkes i [maskinvareautentisering](38-hardware-authentication.md).

`omarchy lock screen layout` velger hvordan den ser ut: `field` for bare passordfeltet, `clock` for en stor klokke over det, `corner` for en liten klokke i hjørnet, eller `splash` for den samme skjermen som låser opp disken din. `omarchy lock screen blur off` lar bakgrunnen være skarp, og `omarchy-shell lock preview` viser resultatet uten å låse. Noen temaer kommer med sin egen låseskjerm, og din er tilbake når du bytter til neste tema.
