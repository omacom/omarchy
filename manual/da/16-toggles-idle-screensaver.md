# Tilstandsskift, inaktivitet og pauseskærmen

Meget af det, du ændrer til daglig, er egentlig ikke en indstilling. Det er en tilstand, du slår til i en time og fra igen: natlys, mens du arbejder sent, forstyr ikke, mens du præsenterer, hold dig vågen, mens du ser noget. Omarchy kalder dem tilstandsskift, og de fungerer alle på samme måde: en genvejstast, et menupunkt og en kommando, der alle rammer den samme kontakt.

Dette kapitel dækker også, hvad der sker, når du går fra maskinen: pauseskærmen, låsen ved inaktivitet og låseskærmen.

### Menuen med tilstandsskift

`Super + Ctrl + O` åbner _Trigger > Toggle_ direkte, eller du kan gå derhen fra Omarchy-menuen (`Super + Space`). Kontakter til, hvordan skrivebordet ser ud, ligger ved siden af den under _Appearance_.

Fra terminalen er de samme kontakter `omarchy toggle <thing>`. Kør `omarchy toggle` alene for at se hele gruppen.

| Tilstandsskift | Genvejstast | Kommando |
| ------ | ------ | ------- |
| Natlys | — | `omarchy toggle nightlight` |
| Slå lyden fra notifikationer | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Hold dig vågen (ingen lås ved inaktivitet) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Optagelse af nedbrud | — | `omarchy toggle crash-capture` |
| Pauseskærm | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev)-temasynkronisering | — | `omarchy toggle theme sync` |
| Øverste bjælke | `Super + Shift + Space` | `omarchy toggle bar` |
| Skrivebord i fuld skærm (ingen bjælke, ingen mellemrum) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animationer, sløring og skygger | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle`-tasten | `omarchy device touchpad` |
| Berøringsskærm | — | `omarchy device touchscreen` |
| Suspendér | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Kontakterne til touchpad, berøringsskærm og hybrid GPU ligger under _Trigger > Hardware_ (`Super + Ctrl + H`) i stedet for under Toggle, fordi de kun vises, når du faktisk har den hardware. En touchpad eller berøringsskærm, du slår fra, forbliver slået fra efter en genstart.

_Appearance_ rummer den øverste bjælke (under _Menu Bar_) og animationer samt et par ting, der ikke er `omarchy toggle`-kommandoer, men opfører sig på samme måde: batteriprocent i den øverste bjælke, standardlayoutet for arbejdsområder og, under _Windows_, vinduesmellemrum (`Super + Shift + Backspace`) og det kvadratiske format med 1 vindue (`Super + Ctrl + Backspace`).

Når skrivebordet ikke har nogen GPU at tegne med og i stedet må tegne på CPU'en, som på Macs, hvis GPU endnu ikke er understøttet, i de fleste virtuelle maskiner, eller når en grafikdriver ikke kan indlæses, slår Omarchy animationer, sløring og skygger fra for den session og fortæller dig det én gang med en notifikation. _Appearance > Animations On_ slår dem til igen, og Omarchy husker det også til senere sessioner.

Hvis du vil tjekke et tilstandsskift fra et script, skal du bruge `omarchy toggle enabled`, som svarer med sin exit code:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

De fleste tilstandsskift er en flagfil under `~/.local/state/omarchy/toggles/`. Flagene er opkaldt efter fra-tilstanden (`screensaver-off`, `suspend-off`, `bar-off`), så deres tilstedeværelse betyder, at funktionen er deaktiveret.

### Indikatorer i den øverste bjælke

Når en tilstand er slået til, får du et lille tegn midt i den øverste bjælke ved siden af uret. Klik på det for at slå tilstanden fra igen. Se [indikatorer](09-the-top-bar.md#indicators) for, hvad hver enkelt betyder, og hvordan du holder dem altid synlige.

### Natlys

Natlys gør skærmen varmere til 4000K, og hvis du skifter igen, kommer den tilbage til 6500K. Slå det til fra menuen med tilstandsskift (`Super + Ctrl + O`) eller med `omarchy toggle nightlight`. Det drives af et program ved navn hyprsunset, som skiftet starter for dig, hvis det ikke allerede kører.

Som standard forbliver skærmen urørt, indtil du beder om varme. Hvis du hellere vil have den til at skifte efter uret, skal du åbne _Setup > Config > Hyprsunset_ og erstatte profilen med en tidsprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Start derefter hyprsunset ved login ved at føje `o.launch_on_start("hyprsunset")` til `~/.config/hypr/autostart.lua`. Parret 4000K/6500K, som skiftet bruger, er fast, så _Setup > Config > Hyprsunset_ er også der, du går hen, hvis du vil have en anden temperatur.

### Forstyr ikke

`Super + Ctrl + Alt + ,` slår lyden fra notifikationer, og indikatoren med den overstregede klokke sidder i den øverste bjælke, mens den er slået til. Intet går tabt: notifikationer med slået lyd fra holdes tilbage, og `Super + Shift + Alt + ,` sætter de seneste par tilbage på skærmen. Se [at slå lyden fra notifikationer](12-notices.md#silencing-notifications) for, hvad der stadig slipper igennem.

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

Begge tal er sekunder regnet fra det øjeblik, du blev inaktiv, ikke fra hinanden. Så med standardindstillingerne tager låseskærmen over efter fem minutter, uanset om pauseskærmen kørte eller ej. Gem filen, og shell'en opfanger de nye tider med det samme.

Hvis du afviser pauseskærmen før låsefristen, tæller det som aktivitet, og den ventende lås annulleres. Du bliver ikke låst ude for at kaste et blik på din maskine.

Hvis du helt vil stoppe låsning ved inaktivitet, slår `Super + Ctrl + I` (eller `omarchy toggle idle`) hold dig vågen til, og kaffekopindikatoren vises i den øverste bjælke. Det er den, du skal ramme før en lang præsentation eller en build, du vil holde øje med. Tryk på den igen for at vende tilbage til det normale. `omarchy toggle idle status` udskriver den aktuelle tilstand som JSON, hvis du har brug for den fra et script.

Dette handler om låsning og pauseskærmen, ikke om strøm. Suspendér og dvale har deres egen opsætning i [systemdvale](37-system-sleep.md).

### Pauseskærmen

Omarchys pauseskærm er ASCII-kunst, der kører gennem tilfældige teksteffekter, én instans pr. skærm. Enhver tast, ethvert klik, rul eller musebevægelse lukker den.

Du kan starte den efter behov fra _System > Screensaver_ (`Super + Esc` åbner System-menuen), hvilket tvinger den frem, selv hvis du har slået pauseskærmen ved inaktivitet fra. Den har som standard ingen genvejstast for sig selv.

`omarchy toggle screensaver` er det, der slår den ved inaktivitet fra, hvis du hellere vil gå direkte fra arbejde til låst.

Logoet, den tegner, kan du selv ændre under _Appearance > Branding > Screensaver_. Upload en png eller svg, og Omarchy konverterer den til ASCII. Se [branding](42-branding.md).

Den hedder Terminal Effects, og den er standarden, men den er ikke den eneste. Vælg _Medusa_ under _Appearance > Screensaver_ for gennemskinnelige vandmænd, der svømmer mod lyset, i dit temas farver. Når du vælger en, vises den med det samme.

_Install_ under listen tilføjer en fra et git-repository (`omarchy screensaver install <url>`), og _Update_ og _Remove_ vises, når du har nogle af dine egne. Eller få din agent til at lave en fra bunden: bed om flyvende brødristere, et stjernefelt eller hvad du nu husker med glæde, og omarchy-make-screensaver-skill'en tager den derfra. En pauseskærm, som en anden har lavet, er kode, der kører på din maskine, ligesom et [plugin](46-shell-plugins.md), så installer kun fra folk, du stoler på. På en maskine uden GPU at tegne med, som de fleste virtuelle maskiner, viser Omarchy Terminal Effects, uanset hvad du valgte.

### Låseskærmen

`Super + Ctrl + L` låser maskinen. Det kører låseskærmen fra Omarchy-shell'en, gør skærmen blank, nulstiller dit tastaturlayout til det første, så du ikke skriver din adgangskode i det forkerte alfabet, og låser, hvis du har det kørende, 1Password på vej ud.

Låseskærmen tager en adgangskode, og den tager også et fingeraftryk, når du har sat et op. Det og de andre måder at godkende på er dækket i [hardwaregodkendelse](38-hardware-authentication.md).

`omarchy lock screen layout` vælger, hvordan den ser ud: `field` for kun adgangskodefeltet, `clock` for et stort ur over det, `corner` for et lille ur i hjørnet eller `splash` for den samme skærm, der låser dit drev op. `omarchy lock screen blur off` lader baggrunden stå skarp, og `omarchy-shell lock preview` viser resultatet uden at låse. Nogle temaer kommer med deres egen låseskærm, og din er tilbage, når du skifter til det næste tema. Hvis du vælger et andet udseende over det, går `omarchy lock screen layout theme` tilbage til temaets.
