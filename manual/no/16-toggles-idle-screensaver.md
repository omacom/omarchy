# Brytere, inaktivitet og skjermspareren

Mye av det du endrer til daglig er egentlig ikke en innstilling. Det er en modus du slår på i en time og så av igjen: nattlys mens du jobber sent, ikke forstyrr mens du presenterer, hold deg våken mens du ser på noe. Omarchy kaller dem brytere, og de fungerer alle på samme måte: en hurtigtast, et menyelement og en kommando treffer alle den samme bryteren.

Dette kapittelet dekker også hva som skjer når du går fra maskinen: skjermspareren, inaktivitetslåsen og låseskjermen.

### Brytermenyen

`Super + Ctrl + O` åpner _Trigger > Toggle_ direkte, eller du kan gå dit fra Omarchy-menyen (`Super + Space`). Brytere for hvordan skrivebordet ser ut ligger ved siden av, under _Appearance_.

Fra terminalen er de samme bryterne `omarchy toggle <thing>`. Kjør `omarchy toggle` alene for å se hele gruppen.

| Bryter | Hurtigtast | Kommando |
| ------ | ------ | ------- |
| Nattlys | — | `omarchy toggle nightlight` |
| Demp varsler | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Hold deg våken (ingen inaktivitetslås) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Krasjfangst | — | `omarchy toggle crash-capture` |
| Skjermsparer | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev)-temasynkronisering | — | `omarchy toggle theme sync` |
| Topplinje | `Super + Shift + Space` | `omarchy toggle bar` |
| Fullskjerm på skrivebord (ingen linje, ingen mellomrom) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasjoner, uskarphet og skygger | — | `omarchy toggle animations` |
| Styreflate | `Touchpad Toggle`-tasten | `omarchy device touchpad` |
| Berøringsskjerm | — | `omarchy device touchscreen` |
| Hvilemodus | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Bryterne for styreflate, berøringsskjerm og hybrid GPU ligger under _Trigger > Hardware_ (`Super + Ctrl + H`) i stedet for under Toggle, siden de bare vises når du faktisk har den maskinvaren. En styreflate eller berøringsskjerm du slår av, forblir av etter en omstart.

_Appearance_ inneholder topplinjen (under _Menu Bar_) og animasjoner, pluss noen få ting som ikke er `omarchy toggle`-kommandoer, men oppfører seg likt: batteriprosent i topplinjen, standardoppsettet for arbeidsområder, og under _Windows_, vindusmellomrom (`Super + Shift + Backspace`) og det kvadratiske sideforholdet for 1 vindu (`Super + Ctrl + Backspace`).

Når skrivebordet ikke har noen GPU å tegne med og må tegne på CPU-en i stedet, som på Mac-er der GPU-en ikke er støttet ennå, i de fleste virtuelle maskiner, eller når en grafikkdriver ikke lastes inn, slår Omarchy av animasjoner, uskarphet og skygger for den økten og forteller deg det én gang med et varsel. _Appearance > Animations On_ slår dem på igjen, og Omarchy husker det også for senere økter.

For å sjekke en bryter fra et skript bruker du `omarchy toggle enabled`, som svarer med avslutningskoden sin:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

De fleste brytere er en flaggfil under `~/.local/state/omarchy/toggles/`. Flaggene er oppkalt etter av-tilstanden (`screensaver-off`, `suspend-off`, `bar-off`), så det at de finnes betyr at funksjonen er deaktivert.

### Indikatorer i topplinjen

Når en modus er på, får du et lite tegn midt i topplinjen ved siden av klokken. Klikk på det for å slå modusen av igjen. Se [indikatorer](09-the-top-bar.md#indicators) for hva hver av dem betyr og hvordan du holder dem alltid synlige.

### Nattlys

Nattlys varmer skjermen til 4000K, og hvis du slår det på igjen, går den tilbake til 6500K. Slå det på fra brytermenyen (`Super + Ctrl + O`) eller med `omarchy toggle nightlight`. Det drives av et program som heter hyprsunset, som bryteren starter for deg hvis det ikke allerede kjører.

Som standard forblir skjermen urørt til du ber om varme. Hvis du heller vil at den skal bytte etter klokken, åpner du _Setup > Config > Hyprsunset_ og erstatter profilen med en tidsprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Start deretter hyprsunset ved innlogging ved å legge til `o.launch_on_start("hyprsunset")` i `~/.config/hypr/autostart.lua`. Paret på 4000K/6500K som bryteren bruker, er fast, så _Setup > Config > Hyprsunset_ er også stedet du går til hvis du vil ha en annen temperatur.

### Ikke forstyrr

`Super + Ctrl + Alt + ,` demper varsler, og indikatoren med den overstrøkne bjellen sitter i topplinjen mens den er på. Ingenting går tapt: dempede varsler holdes tilbake, og `Super + Shift + Alt + ,` legger de siste få tilbake på skjermen. Se [demping av varsler](12-notices.md#silencing-notifications) for hva som fortsatt slipper gjennom.

### Inaktivitet

Når du slutter å bruke maskinen, starter skjermspareren etter to og et halvt minutt, og skjermen låses etter fem. Tidspunktene er en `idle`-blokk på toppnivå i `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Begge tallene er sekunder regnet fra øyeblikket du ble inaktiv, ikke fra hverandre. Så med standardinnstillingene tar låseskjermen over etter fem minutter, enten skjermspareren kjørte eller ikke. Lagre filen, så plukker skallet opp de nye tidspunktene med en gang.

Hvis du avviser skjermspareren før låsefristen, regnes det som aktivitet, og den ventende låsen avbrytes. Du blir ikke låst ute for å kaste et blikk på maskinen din.

For å slutte å låse ved inaktivitet helt slår `Super + Ctrl + I` (eller `omarchy toggle idle`) på hold deg våken, og kaffekoppindikatoren vises i topplinjen. Det er den du skal trykke på før en lang presentasjon eller en byggjobb du vil følge med på. Trykk på den igjen for å gå tilbake til normalt. `omarchy toggle idle status` skriver ut gjeldende tilstand som JSON hvis du trenger den fra et skript.

Dette handler om låsing og skjermspareren, ikke strøm. Hvilemodus og dvalemodus har sitt eget oppsett i [systemhvile](37-system-sleep.md).

### Skjermspareren

Skjermspareren i Omarchy er ASCII-kunst som kjører gjennom tilfeldige teksteffekter, én forekomst per skjerm. Enhver tast, ethvert klikk, rulling eller musebevegelse lukker den.

Du kan starte den på forespørsel fra _System > Screensaver_ (`Super + Esc` åpner System-menyen), som tvinger den opp selv om du har slått av skjermspareren ved inaktivitet. Den har ingen egen hurtigtast som standard.

`omarchy toggle screensaver` er det som slår av den ved inaktivitet, hvis du heller vil gå rett fra arbeid til låst.

Logoen den tegner, kan du endre selv, under _Appearance > Branding > Screensaver_. Last opp en png eller svg, så konverterer Omarchy den til ASCII. Se [profilering](42-branding.md).

Den heter Terminal Effects, og den er standarden, men den er ikke den eneste. Velg _Medusa_ under _Appearance > Screensaver_ for gjennomskinnelige maneter som svømmer mot lyset, i fargene til temaet ditt. Når du velger en, vises den med en gang.

_Install_ under listen legger til en fra et git-repositorium (`omarchy screensaver install <url>`), og _Update_ og _Remove_ vises når du har noen av dine egne. Eller få agenten din til å lage en fra bunnen av: be om flygende brødristere, et stjernefelt eller hva du enn husker med glede, så tar ferdigheten omarchy-make-screensaver det derfra. En skjermsparer noen andre har laget, er kode som kjører på maskinen din, som en [plugin](46-shell-plugins.md), så installer bare fra folk du stoler på. På en maskin uten GPU å tegne med, som de fleste virtuelle maskiner, viser Omarchy Terminal Effects uansett hva du valgte.

### Låseskjermen

`Super + Ctrl + L` låser maskinen. Det kjører låseskjermen fra Omarchy-skallet, blanker skjermen, tilbakestiller tastaturoppsettet ditt til det første, slik at du ikke skriver passordet ditt med feil alfabet, og låser 1Password på veien ut, hvis du har den kjørende.

Låseskjermen tar et passord, og den tar også et fingeravtrykk når du har satt opp ett. Det, og de andre måtene å autentisere på, er dekket i [maskinvareautentisering](38-hardware-authentication.md).

`omarchy lock screen layout` velger hvordan den ser ut: `field` for bare passordfeltet, `clock` for en stor klokke over det, `corner` for en liten klokke i hjørnet, eller `splash` for den samme skjermen som låser opp disken din. `omarchy lock screen blur off` lar bakgrunnsbildet være skarpt, og `omarchy-shell lock preview` viser resultatet uten å låse. Noen temaer kommer med sin egen låseskjerm, og din er tilbake når du bytter til neste tema. Hvis du velger et annet utseende over den, går `omarchy lock screen layout theme` tilbake til temaets.
