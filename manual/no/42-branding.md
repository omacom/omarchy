# Branding

Både skjermspareren og Om-skjermen viser Omarchy-logoen, tegnet med teksttegn. Du kan erstatte den med firmalogoen din, din egen kunst eller noen få ord. Begge endres under _Appearance > Branding_ i Omarchy-menyen (`Super + Space`).

### Skjermsparer

Endre logoen til skjermspareren under _Appearance > Branding > Screensaver_. Det er en ASCII-logo, så du kan redigere teksten direkte, men du kan også gi den et png- eller svg-bilde, og Omarchy konverterer det til ASCII. Det ser ganske kult ut.

![Skjermspareren som animerer Omarchy-logoen med teksttegn](images/branding-screensaver.webp)

Det er tre oppføringer i den menyen:

- **Edit Text** åpner `~/.config/omarchy/branding/screensaver.txt` i redigeringsprogrammet ditt. Skriv eller lim inn hva du vil: ASCII-kunst, navnet ditt, et stygt ord. Lagre og avslutt, så fyrer skjermspareren i gang umiddelbart slik at du kan se den.
- **Set From Image** åpner en filvelger for en png eller svg, konverterer den til ASCII og viser deg resultatet. Logoer med en tydelig silhuett fungerer mye bedre enn fotografier.
- **Restore Default** setter Omarchy-logoen tilbake.

### Om-skjermen

De samme tre alternativene ligger under _Appearance > Branding > About_ for _About_-skjermen du får fra Omarchy-menyen, og de fungerer identisk. Filen er `~/.config/omarchy/branding/about.txt`, og About-vinduet dukker opp etter hver endring. About-kunsten konverteres til en mindre størrelse enn skjermsparerens, siden den må få plass i et vindu i stedet for å fylle hele skjermen din.

Mens vinduet er åpent, sveiper et bånd av sterkt hvitt lys over kunsten med noen sekunders mellomrom. Din egen kunst får det også, så lenge hvert tegn i den er én kolonne bredt, noe alt _Set From Image_ produserer er. Kunst bygget av emoji eller tegn med dobbel bredde holder seg i ro, og det gjør skjermen også hvis du beholder en egen fastfetch-konfigurasjon. Det er med vilje, ikke en feil.

![Om-skjermen med Omarchy-logoen ved siden av detaljer om maskinvare og programvare](images/branding-about.webp)

### Konvertere bilder selv

Begge _Set From Image_-alternativene kaller bare `omarchy transcode ascii`, som du kan kjøre direkte hvis du vil ha kontroll over konverteringen:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Den tar `--width` og `--height` i terminalkolonner og -rader, en `--mode` med enten `braille` (standard, og mye finere) eller `block`, en `--threshold`-prosent for å avgjøre hvilke piksler som regnes som en del av logoen, og `--invert` for når logoen din er lys på en mørk bakgrunn. Hvis en konvertering blir en klump, er det vanligvis terskelen du bør justere.

### Ord i stedet for en logo

`omarchy ascii` tegner tekst i Delta Corps Priest 1, FIGlet-fonten som selve Omarchy-ordmerket er tegnet i, så en skjermsparer kan si noe i stedet for å vise et bilde:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Den tar teksten som argumenter, eller leser den fra en pipe når den ikke får noen. Fonten har kun bokstaver og mellomrom, ingen sifre eller tegnsetting, så alt annet utelates, og kommandoen forteller deg hvilke tegn den sløyfet.
