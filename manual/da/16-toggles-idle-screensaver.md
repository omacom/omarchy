# Skift, inaktivitet og pauseskærmen

Meget af det, du ændrer til daglig, er egentlig ikke en indstilling. Det er en tilstand, du slår til i en time og fra igen: natlys, mens du arbejder sent, forstyr ikke, mens du præsenterer, hold vågen, mens du ser noget. Omarchy kalder dem skift, og de fungerer alle på samme måde: en genvejstast, et menupunkt og en kommando, der alle rammer den samme kontakt.

Dette kapitel dækker også, hvad der sker, når du går væk: pauseskærmen, låsen ved inaktivitet og låseskærmen.

### Menuen med skift

`Super + Ctrl + O` åbner _Udløser > Skift_ direkte, eller du kan gå derhen fra Omarchy-menuen (`Super + Space`). Skift til, hvordan skrivebordet ser ud, ligger ved siden af den under _Udseende_.

Fra terminalen er de samme skift `omarchy toggle <thing>`. Kør `omarchy toggle` alene for at se hele gruppen.

| Skift | Genvejstast | Kommando |
| ------ | ------ | ------- |
| Natlys | — | `omarchy toggle nightlight` |
| Slå notifikationer fra | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Hold vågen (ingen lås ved inaktivitet) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Optagelse ved nedbrud | — | `omarchy toggle crash-capture` |
| Pauseskærm | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev)-temasynkronisering | — | `omarchy toggle theme sync` |
| Topbjælke | `Super + Shift + Space` | `omarchy toggle bar` |
| Skrivebord i fuld skærm (ingen bjælke, ingen mellemrum) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animationer, sløring og skygger | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle`-tasten | `omarchy device touchpad` |
| Berøringsskærm | — | `omarchy device touchscreen` |
| Suspender | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Touchpad-, berøringsskærms- og hybrid GPU-skiftene ligger under _Udløser > Hardware_ (`Super + Ctrl + H`) i stedet for under Skift, da de kun vises, når du faktisk har den hardware. En touchpad eller berøringsskærm, du slår fra, forbliver slået fra efter en genstart.

_Udseende_ indeholder topbjælken (under _Menubjælke_) og animationer samt et par ting, der ikke er `omarchy toggle`-kommandoer, men opfører sig på samme måde: batteriprocenten i topbjælken, standardlayoutet for arbejdsområder og under _Vinduer_ vinduesmellemrum (`Super + Shift + Backspace`) og det kvadratiske format med 1 vindue (`Super + Ctrl + Backspace`).

Når skrivebordet ikke har nogen GPU at tegne med og i stedet må tegne på CPU'en, som på Mac'er, hvis GPU endnu ikke understøttes, i de fleste virtuelle maskiner, eller når en grafikdriver ikke kan indlæses, slår Omarchy animationer, sløring og skygger fra for den session og fortæller dig det én gang med en notifikation. _Udseende > Animationer til_ bringer dem tilbage, og Omarchy husker det også til senere sessioner.

For at kontrollere et skift fra et script skal du bruge `omarchy toggle enabled`, som svarer med sin exit code:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

De fleste skift er en flagfil under `~/.local/state/omarchy/toggles/`. Flagene er opkaldt efter fra-tilstanden (`screensaver-off`, `suspend-off`, `bar-off`), så deres tilstedeværelse betyder, at funktionen er deaktiveret.

### Indikatorer i topbjælken

Når en tilstand er slået til, får du et lille symbol midt i topbjælken ved siden af uret. Klik på det for at slå tilstanden fra igen. Se [indikatorer](09-the-top-bar.md#indicators) for, hvad hver enkelt betyder, og hvordan du altid holder dem synlige.

### Natlys

Natlys varmer skærmen op til 4000K, og hvis du slår det til igen, kommer den tilbage til 6500K. Slå det til fra menuen med skift (`Super + Ctrl + O`) eller med `omarchy toggle nightlight`. Det drives af et program kaldet hyprsunset, som skiftet starter for dig, hvis det ikke allerede kører.

Som standard forbliver skærmen urørt, indtil du beder om varme. Hvis du hellere vil have den til at skifte efter uret, skal du åbne _Opsætning > Konfig > Hyprsunset_ og erstatte profilen med en tidsprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Start derefter hyprsunset ved login ved at tilføje `o.launch_on_start("hyprsunset")` til `~/.config/hypr/autostart.lua`. Det 4000K/6500K-par, som skiftet bruger, ligger fast, så _Opsætning > Konfig > Hyprsunset_ er også der, du går hen, hvis du vil have en anden temperatur.

### Forstyr ikke

`Super + Ctrl + Alt + ,` slår notifikationer fra, og indikatoren med den overstreget klokke sidder i topbjælken, mens den er slået til. Intet går tabt: notifikationer, der er slået fra, holdes tilbage, og `Super + Shift + Alt + ,` sætter de sidste par tilbage på skærmen. Se [at slå notifikationer fra](12-notices.md#silencing-notifications) for, hvad der stadig slipper igennem.

### Inaktivitet

Når du holder op med at bruge maskinen, starter pauseskærmen efter to et halvt minut, og skærmen låser efter fem. Tiderne er en `idle`-blok på øverste niveau i `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Begge tal er sekunder talt fra det øjeblik, du blev inaktiv, ikke fra hinanden. Så med standardindstillingerne tager låseskærmen over efter fem minutter, uanset om pauseskærmen kørte eller ej. Gem filen, og shell'en opfanger de nye tider med det samme.

Hvis du afviser pauseskærmen før låsefristen, tæller det som aktivitet, og den ventende lås annulleres. Du bliver ikke låst ude for at kaste et blik på din maskine.

For helt at stoppe låsning ved inaktivitet slår `Super + Ctrl + I` (eller `omarchy toggle idle`) hold vågen til, og kaffekopindikatoren vises i topbjælken. Det er den, du skal ramme før en lang præsentation eller en build, du vil holde øje med. Ram den igen for at vende tilbage til det normale. `omarchy toggle idle status` udskriver den aktuelle tilstand som JSON, hvis du har brug for den fra et script.

Dette handler om låsning og pauseskærmen, ikke strøm. Suspendering og dvale har deres egen opsætning i [systemets dvale](37-system-sleep.md).

### Pauseskærmen

Omarchys pauseskærm er ASCII-kunst, der kører gennem tilfældige teksteffekter, én instans pr. skærm. Enhver tast, ethvert klik, enhver rulning eller musebevægelse lukker den.

Du kan starte den efter behov fra _System > Pauseskærm_ (`Super + Esc` åbner System-menuen), hvilket tvinger den frem, selv om du har slået pauseskærmen ved inaktivitet fra. Den har som standard ingen genvejstast for sig selv.

`omarchy toggle screensaver` er det, der slår den ved inaktivitet fra, hvis du hellere vil gå direkte fra arbejde til låst.

Det logo, den tegner, kan du selv ændre under _Udseende > Branding > Pauseskærm_. Upload en png eller svg, og Omarchy konverterer den til ASCII. Se [branding](42-branding.md).

### Låseskærmen

`Super + Ctrl + L` låser maskinen. Det kører låseskærmen fra Omarchy-shell'en, gør skærmen blank, nulstiller dit tastaturlayout til det første, så du ikke skriver din adgangskode med det forkerte alfabet, og låser, hvis du har det kørende, 1Password på vejen ud.

Låseskærmen tager en adgangskode, og den tager også et fingeraftryk, når du først har sat et op. Det og de andre måder at godkende på er dækket i [hardwaregodkendelse](38-hardware-authentication.md).
