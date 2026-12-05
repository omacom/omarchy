# Skift, inaktivitet og pauseskærmen

Meget af det, du ændrer fra dag til dag, er egentlig ikke en indstilling. Det er en tilstand, du slår til i en time og fra igen: natlys, mens du arbejder sent, forstyr ikke, mens du præsenterer, hold dig vågen, mens du ser noget. Omarchy kalder dem skift, og de fungerer alle på samme måde — en genvejstast, et menupunkt og en kommando, der alle rammer den samme kontakt.

### Menuen med skift

`Super + Ctrl + O` åbner _Trigger > Toggle_ direkte, eller du kan gå derhen fra Omarchy-menuen (`Super + Space`). Alt på den liste er en kontakt, du kan slå til og fra uden at tænke over, hvor tilstanden bor. Kontakter til, hvordan skrivebordet ser ud, sidder ved siden af under _Appearance_.

Fra terminalen er de samme kontakter `omarchy toggle <thing>`. Kør `omarchy toggle` alene for at se hele gruppen.

| Skift | Genvejstast | Kommando |
| ------ | ------ | ------- |
| Natlys | — | `omarchy toggle nightlight` |
| Gør notifikationer lydløse | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Hold dig vågen (ingen lås ved inaktivitet) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Registrering af nedbrud | — | `omarchy toggle crash-capture` |
| Pauseskærm | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev)-temasynkronisering | — | `omarchy toggle theme sync` |
| Menubjælke | `Super + Shift + Space` | `omarchy toggle bar` |
| Fuldskærmsskrivebord (ingen bjælke, ingen mellemrum) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animationer, sløring og skygger | — | `omarchy toggle animations` |
| Touchpad | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Berøringsskærm | — | `omarchy device touchscreen` |
| Hvile | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Kontakterne til touchpad, berøringsskærm og hybrid GPU bor under _Trigger > Hardware_ (`Super + Ctrl + H`) i stedet for under Toggle, da de kun vises, når du faktisk har den hardware. Kontakterne til touchpad og berøringsskærm overlever en genindlæsning af Hyprland — navnet på den deaktiverede enhed gemmes i en lille tilstandsfil, som Hyprland læser ved opstart for at deaktivere den igen.

_Appearance_ rummer menubjælken og animationer plus et par ting, der ikke er `omarchy toggle`-kommandoer, men opfører sig på samme måde: batteriprocent i bjælken, standardlayoutet for arbejdsområder og under _Windows_ vinduesmellemrum (`Super + Shift + Backspace`) og det kvadratiske format til 1 vindue (`Super + Ctrl + Backspace`).

Når Hyprland ikke har nogen GPU at tegne med og i stedet renderer på CPU'en (llvmpipe), som på Macs, hvis GPU endnu ikke er understøttet, i de fleste virtuelle maskiner, eller når en grafikdriver ikke kan indlæses, slår Omarchy animationer, sløring og skygger fra for den session og fortæller dig det én gang med en notifikation. _Appearance > Animations On_ slår dem til igen, og Omarchy husker det også til senere sessioner.

De fleste af disse er bare en flagfil under `~/.local/state/omarchy/toggles/`. Hvis du vil forgrene dig ud fra en af dem i et script, giver `omarchy-toggle-enabled` dig en exitkode i stedet for at tvinge dig til at lede:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Flagene er opkaldt efter slukket-tilstanden — `screensaver-off`, `suspend-off`, `bar-off` — så deres tilstedeværelse betyder, at funktionen er deaktiveret.

### Indikatorer i bjælken

Når en tilstand er slået til, får du et lille symbol midt i den øverste bjælke ved siden af uret. Det er indikator-widgetten, og den bærer skærmoptagelse, ventende påmindelser, natlys, forstyr ikke og hold dig vågen plus advarsler, mens adgangskodefri sudo eller adgangskodefri login er slået til, eller nogen er forbundet til en fjernsession.

Inaktive indikatorer er skjult. Hold markøren lige ved siden af de aktive, hvor de skjulte ville sidde, og de toner frem nedtonet, så du kan klikke på en for at slå den til uden at kende dens genvejstast. Et klik på en aktiv slår den fra igen. Hvis du hellere vil se dem alle hele tiden, skal du sætte `alwaysShow` til `true` på posten `omarchy.indicators` i `~/.config/omarchy/shell.json` — se [den øverste bjælke](05-the-top-bar.md) for, hvordan widgets i bjælken konfigureres.

### Natlys

Natlys varmer skærmen til 4000K, og slår du det til igen, kommer den tilbage til 6500K. Slå det til og fra fra menuen med skift (`Super + Ctrl + O`) eller med `omarchy toggle nightlight`. Det drives af hyprsunset, som skiftet starter for dig, hvis det ikke allerede kører.

Som standard gør hyprsunset slet ikke noget ved din skærm. `~/.config/hypr/hyprsunset.conf` leveres med en identitetsprofil, netop så skærmen forbliver uberørt, indtil du beder om varme. Hvis du hellere vil have den til at skifte efter uret, kan du erstatte den med en tidsprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Start derefter hyprsunset ved login ved at tilføje `o.launch_on_start("hyprsunset")` til `~/.config/hypr/autostart.lua`. Parret 4000K/6500K, som skiftet bruger, er fast, så konfigurationsfilen er der, du skal hen, hvis du vil have en anden temperatur.

### Forstyr ikke

`Super + Ctrl + Alt + ,` gør notifikationer lydløse. Ingen toast-beskeder dukker op, mens den er slået til, og indikatoren med den overstregede klokke sidder i bjælken for at minde dig om, hvorfor skrivebordet er blevet stille.

Intet går dog tabt. Lydløse notifikationer holdes tilbage: Sæt de seneste par tilbage på skærmen med `Super + Shift + Alt + ,`. Se [meddelelser](10-notices.md) for resten.

Tre slags beskeder slipper stadig igennem: Omarchys egne bekræftelses-toasts for noget, du lige har gjort ("Theme changed", "Screenshot saved"), kritiske advarsler sendt fra kommandolinjen og verifikationskoder. Chatapps, der markerer alt som kritisk for at tvinge sig vej frem foran dig, tæller ikke med.

### Inaktivitet

Omarchy-skallen ejer adfærden ved inaktivitet, og tiderne er en `idle`-blok på øverste niveau i `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Begge tal er sekunder regnet fra det øjeblik, du blev inaktiv — ikke fra hinanden. Så med standardindstillingerne kommer pauseskærmen frem efter to og et halvt minut, og låseskærmen tager over efter fem minutter, uanset om pauseskærmen kørte eller ej. Gem filen, og skallen samler de nye tider op med det samme.

Hvis du afviser pauseskærmen før låsefristen, tæller det som aktivitet, og den ventende lås annulleres. Du bliver ikke låst ude for at kaste et blik på din maskine.

For helt at stoppe låsning ved inaktivitet slår `Super + Ctrl + I` — eller `omarchy toggle idle` — hold dig vågen til, og indikatoren med kaffekoppen vises i bjælken. Det er den, du skal trykke på før en lang præsentation eller et build, du vil holde øje med. Tryk på den igen for at vende tilbage til normalen. `omarchy toggle idle status` udskriver den aktuelle tilstand som JSON, hvis du har brug for den fra et script.

Det her handler om låsning og pauseskærmen, ikke strøm. Hvile og dvale har deres egen opsætning i [systemdvale](36-system-sleep.md).

### Pauseskærmen

Omarchys pauseskærm er ASCII-kunst, der kører gennem tilfældige teksteffekter, én instans pr. skærm. Enhver tast eller musebevægelse afslutter den.

Du kan starte den efter behov fra _System > Screensaver_ (`Super + Esc`), som tvinger den frem, selv om du har slået pauseskærmen ved inaktivitet fra. Der er som standard ikke bundet nogen genvejstast til den.

`omarchy toggle screensaver` er det, der slår den ved inaktivitet fra, hvis du hellere vil gå direkte fra arbejde til låst. Enhver tast, ethvert klik, rul eller musebevægelse lukker den.

Logoet, den tegner, kan du selv ændre under _Appearance > Branding > Screensaver_. Upload en png eller svg, og Omarchy konverterer den til ASCII. Se [branding](41-branding.md).

### Låseskærmen

`Super + Ctrl + L` låser maskinen. Det kører låseskærmen fra Omarchy-skallen, slukker for skærmen, nulstiller dit tastaturlayout til det første, så du ikke skriver din adgangskode i det forkerte alfabet, og — hvis du har det kørende — låser 1Password på vejen ud.

Låseskærmen tager en adgangskode, og den tager også et fingeraftryk, når du har sat et op. Det og de andre måder at godkende sig på er dækket i [hardwaregodkendelse](37-hardware-authentication.md).
