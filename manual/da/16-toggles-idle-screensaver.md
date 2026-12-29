# Skift, inaktivitet og pauseskærmen

Meget af det, du ændrer fra dag til dag, er egentlig ikke en indstilling. Det er en tilstand, du slår til i en time og fra igen: natlys, mens du arbejder sent, forstyr ikke, mens du præsenterer, hold dig vågen, mens du ser noget. Omarchy kalder dem skift, og de virker alle på samme måde: en genvejstast, et menupunkt og en kommando, der alle rammer den samme kontakt.

Dette kapitel dækker også, hvad der sker, når du går væk: pauseskærmen, låsen ved inaktivitet og låseskærmen.

### Menuen med skift

`Super + Ctrl + O` åbner _Udløser > Skift_ direkte, eller du kan gå derhen fra Omarchy-menuen (`Super + Space`). Kontakter til, hvordan skrivebordet ser ud, sidder ved siden af under _Udseende_.

Fra terminalen er de samme kontakter `omarchy toggle <thing>`. Kør `omarchy toggle` alene for at se hele gruppen.

| Skift | Genvejstast | Kommando |
| ------ | ------ | ------- |
| Natlys | — | `omarchy toggle nightlight` |
| Slå notifikationer fra | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Hold dig vågen (ingen lås ved inaktivitet) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Nedbrudsregistrering | — | `omarchy toggle crash-capture` |
| Pauseskærm | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) temasynkronisering | — | `omarchy toggle theme sync` |
| Øverste bjælke | `Super + Shift + Space` | `omarchy toggle bar` |
| Skrivebord i fuld skærm (ingen bjælke, ingen mellemrum) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animationer, sløring og skygger | — | `omarchy toggle animations` |
| Pegefelt | `Touchpad Toggle`-tasten | `omarchy device touchpad` |
| Berøringsskærm | — | `omarchy device touchscreen` |
| Hvile | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Kontakterne til pegefelt, berøringsskærm og hybrid GPU ligger under _Udløser > Hardware_ (`Super + Ctrl + H`) i stedet for under Skift, da de kun vises, når du rent faktisk har den hardware. Et pegefelt eller en berøringsskærm, du slår fra, forbliver slået fra efter en genstart.

_Udseende_ rummer den øverste bjælke (under _Menulinje_) og animationer samt et par ting, der ikke er `omarchy toggle`-kommandoer, men opfører sig på samme måde: batteriprocent i den øverste bjælke, standardlayoutet for arbejdsområder og, under _Vinduer_, mellemrum mellem vinduer (`Super + Shift + Backspace`) og det kvadratiske format til 1 vindue (`Super + Ctrl + Backspace`).

Når skrivebordet ikke har nogen GPU at tegne med og i stedet må tegne på CPU'en, som på Macs, hvis GPU endnu ikke er understøttet, i de fleste virtuelle maskiner, eller når en grafikdriver ikke kan indlæses, slår Omarchy animationer, sløring og skygger fra for den pågældende session og fortæller dig det én gang med en notifikation. _Udseende > Animationer til_ slår dem til igen, og Omarchy husker det også til senere sessioner.

Hvis du vil tjekke et skift fra et script, skal du bruge `omarchy toggle enabled`, som svarer med sin exit-kode:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

De fleste skift er en flagfil under `~/.local/state/omarchy/toggles/`. Flagene er opkaldt efter fra-tilstanden (`screensaver-off`, `suspend-off`, `bar-off`), så deres tilstedeværelse betyder, at funktionen er deaktiveret.

### Indikatorer i den øverste bjælke

Når en tilstand er slået til, får du et lille symbol midt i den øverste bjælke ved siden af uret. Klik på det for at slå tilstanden fra igen. Se [indikatorer](09-the-top-bar.md#indicators) for, hvad hver enkelt betyder, og hvordan du holder dem altid synlige.

### Natlys

Natlys varmer skærmen op til 4000K, og hvis du slår det til og fra igen, vender den tilbage til 6500K. Slå det til og fra fra menuen med skift (`Super + Ctrl + O`) eller med `omarchy toggle nightlight`. Det drives af et program ved navn hyprsunset, som kontakten starter for dig, hvis det ikke allerede kører.

Som standard forbliver skærmen urørt, indtil du beder om varme. Hvis du hellere vil have den til at skifte efter uret, skal du åbne _Opsætning > Konfiguration > Hyprsunset_ og erstatte profilen med en tidsprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Start derefter hyprsunset ved login ved at tilføje `o.launch_on_start("hyprsunset")` til `~/.config/hypr/autostart.lua`. Parret 4000K/6500K, som kontakten bruger, er fast, så _Opsætning > Konfiguration > Hyprsunset_ er også der, du går hen, hvis du vil have en anden temperatur.

### Forstyr ikke

`Super + Ctrl + Alt + ,` slår notifikationer fra, og indikatoren med den overstregede klokke sidder i den øverste bjælke, mens den er slået til. Intet går tabt: Notifikationer, der er slået fra, holdes tilbage, og `Super + Shift + Alt + ,` viser de seneste par stykker på skærmen igen. Se [at slå notifikationer fra](12-notices.md#silencing-notifications) for, hvad der stadig slipper igennem.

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

Begge tal er sekunder talt fra det øjeblik, du blev inaktiv, ikke fra hinanden. Så med standardindstillingerne tager låseskærmen over efter fem minutter, uanset om pauseskærmen kørte eller ej. Gem filen, og skallen opfanger straks de nye tider.

Hvis du afviser pauseskærmen inden låsefristen, tæller det som aktivitet, og den ventende lås annulleres. Du bliver ikke låst ude for at kaste et blik på din maskine.

Hvis du helt vil stoppe låsning ved inaktivitet, slår `Super + Ctrl + I` (eller `omarchy toggle idle`) hold dig vågen til, og indikatoren med kaffekoppen vises i den øverste bjælke. Det er den, du skal trykke på før en lang præsentation eller en build, du vil holde øje med. Tryk på den igen for at vende tilbage til normalen. `omarchy toggle idle status` udskriver den aktuelle tilstand som JSON, hvis du har brug for den fra et script.

Det her handler om låsning og pauseskærmen, ikke om strøm. Hvile og dvale har deres egen opsætning i [systemets søvn](37-system-sleep.md).

### Pauseskærmen

Omarchys pauseskærm er ASCII-kunst, der kører gennem tilfældige teksteffekter, én instans pr. skærm. Enhver tast, ethvert klik, rul eller musebevægelse lukker den.

Du kan starte den efter behov fra _System > Pauseskærm_ (`Super + Esc` åbner menuen System), hvilket tvinger den frem, selv hvis du har slået pauseskærmen ved inaktivitet fra. Den har som standard ingen genvejstast for sig selv.

`omarchy toggle screensaver` er det, der slår den ved inaktivitet fra, hvis du hellere vil gå direkte fra arbejde til låst.

Logoet, den tegner, kan du selv ændre under _Udseende > Branding > Pauseskærm_. Upload en png eller svg, og Omarchy konverterer den til ASCII. Se [branding](42-branding.md).

Den hedder Terminal Effects, og den er standarden, men den er ikke den eneste. Vælg _Medusa_ under _Udseende > Pauseskærm_ for gennemsigtige vandmænd, der svømmer mod lyset, i dit temas farver. Når du vælger en, vises den med det samme.

_Installer_ under listen tilføjer en fra et git-repositorium (`omarchy screensaver install <url>`), og _Opdater_ og _Fjern_ vises, når du har nogle af dine egne. Eller få din agent til at lave en fra bunden: Bed om flyvende brødristere, et stjernefelt eller hvad du nu husker med glæde, og så tager omarchy-make-screensaver-færdigheden den derfra. En pauseskærm, som en anden har lavet, er kode, der kører på din maskine, ligesom et [plugin](46-shell-plugins.md), så installér kun fra folk, du stoler på. På en maskine uden GPU at tegne med, som de fleste virtuelle maskiner, viser Omarchy Terminal Effects, uanset hvad du valgte.

### Låseskærmen

`Super + Ctrl + L` låser maskinen. Det kører låseskærmen fra Omarchy-skallen, blanker skærmen, nulstiller dit tastaturlayout til det første, så du ikke skriver din adgangskode i det forkerte alfabet, og låser, hvis du har den kørende, 1Password på vejen ud.

Låseskærmen tager en adgangskode, og den tager også et fingeraftryk, når du først har sat et op. Det og de andre måder at godkende sig på er dækket i [hardwaregodkendelse](38-hardware-authentication.md).

`omarchy lock screen layout` vælger, hvordan den ser ud: `field` for adgangskodefeltet alene, `clock` for et stort ur over det, `corner` for et lille ur i hjørnet eller `splash` for den samme skærm, der låser dit drev op. `omarchy lock screen blur off` lader baggrunden forblive skarp, og `omarchy-shell lock preview` viser resultatet uden at låse. Nogle temaer kommer med deres egen låseskærm, og din er tilbage, når du skifter til det næste tema.
