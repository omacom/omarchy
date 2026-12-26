# Skift, inaktivitet og pauseskærmen

Meget af det, du ændrer til daglig, er egentlig ikke en indstilling. Det er en tilstand, du slår til i en time og fra igen: natlys, mens du arbejder sent, forstyr ikke, mens du præsenterer, hold dig vågen, mens du ser noget. Omarchy kalder dem skift, og de fungerer alle på samme måde: en genvejstast, et menupunkt og en kommando, der alle rammer den samme kontakt.

Dette kapitel dækker også, hvad der sker, når du går væk: pauseskærmen, låsen ved inaktivitet og låseskærmen.

### Menuen med skift

`Super + Ctrl + O` åbner _Udløser > Skift_ direkte, eller du kan gå dertil fra Omarchy-menuen (`Super + Space`). Kontakter til, hvordan skrivebordet ser ud, sidder ved siden af den under _Udseende_.

Fra terminalen er de samme kontakter `omarchy toggle <thing>`. Kør `omarchy toggle` alene for at se hele gruppen.

| Skift | Genvejstast | Kommando |
| ------ | ------ | ------- |
| Natlys | — | `omarchy toggle nightlight` |
| Gør notifikationer lydløse | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Hold dig vågen (ingen lås ved inaktivitet) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Registrering af nedbrud | — | `omarchy toggle crash-capture` |
| Pauseskærm | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) temasynkronisering | — | `omarchy toggle theme sync` |
| Øverste bjælke | `Super + Shift + Space` | `omarchy toggle bar` |
| Fuldskærmsskrivebord (ingen bjælke, ingen mellemrum) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animationer, sløring og skygger | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle`-tasten | `omarchy device touchpad` |
| Touchskærm | — | `omarchy device touchscreen` |
| Suspendér | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Kontakterne til touchpad, touchskærm og hybrid GPU bor under _Udløser > Hardware_ (`Super + Ctrl + H`) snarere end under Skift, da de kun vises, når du faktisk har den hardware. En touchpad eller touchskærm, du slår fra, forbliver slået fra efter en genstart.

_Udseende_ indeholder den øverste bjælke (under _Menubjælke_) og animationer, plus et par ting, som ikke er `omarchy toggle`-kommandoer, men opfører sig på samme måde: batteriprocent i den øverste bjælke, standardlayoutet for arbejdsområder og under _Vinduer_ vinduesmellemrum (`Super + Shift + Backspace`) og det kvadratiske format til 1 vindue (`Super + Ctrl + Backspace`).

Når skrivebordet ikke har nogen GPU at tegne med og i stedet skal tegne på CPU'en, som på Macs, hvis GPU endnu ikke er understøttet, i de fleste virtuelle maskiner, eller når en grafikdriver ikke kan indlæses, slår Omarchy animationer, sløring og skygger fra for den session og fortæller dig det én gang med en notifikation. _Udseende > Animationer til_ bringer dem tilbage, og Omarchy husker det også til senere sessioner.

Hvis du vil tjekke et skift fra et script, så brug `omarchy toggle enabled`, som svarer med sin exit-kode:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

De fleste skift er en flagfil under `~/.local/state/omarchy/toggles/`. Flagene er opkaldt efter fra-tilstanden (`screensaver-off`, `suspend-off`, `bar-off`), så deres tilstedeværelse betyder, at funktionen er deaktiveret.

### Indikatorer i den øverste bjælke

Når en tilstand er slået til, får du et lille symbol midt i den øverste bjælke ved siden af uret. Klik på det for at slå tilstanden fra igen. Se [indikatorer](09-the-top-bar.md#indicators) for, hvad hver enkelt betyder, og hvordan du holder dem altid synlige.

### Natlys

Natlys varmer skærmen til 4000K, og hvis du slår det til igen, kommer den tilbage til 6500K. Slå det til fra menuen med skift (`Super + Ctrl + O`) eller med `omarchy toggle nightlight`. Det drives af et program kaldet hyprsunset, som kontakten starter for dig, hvis det ikke allerede kører.

Som standard forbliver skærmen uberørt, indtil du beder om varme. Hvis du hellere vil have den til at skifte efter uret, så åbn _Opsætning > Konfiguration > Hyprsunset_ og erstat profilen med en tidsprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Start derefter hyprsunset ved login ved at tilføje `o.launch_on_start("hyprsunset")` til `~/.config/hypr/autostart.lua`. 4000K/6500K-parret, som kontakten bruger, er fast, så _Opsætning > Konfiguration > Hyprsunset_ er også der, du går hen, hvis du vil have en anden temperatur.

### Forstyr ikke

`Super + Ctrl + Alt + ,` gør notifikationer lydløse, og indikatoren med den overstregede klokke sidder i den øverste bjælke, mens det er slået til. Intet går tabt: lydløse notifikationer holdes tilbage, og `Super + Shift + Alt + ,` sætter de sidste par tilbage på skærmen. Se [gør notifikationer lydløse](12-notices.md#silencing-notifications) for, hvad der stadig kommer igennem.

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

Begge tal er sekunder talt fra det øjeblik, du blev inaktiv, ikke fra hinanden. Så med standardindstillingerne tager låseskærmen over ved fem minutter, uanset om pauseskærmen kørte eller ej. Gem filen, og skallen opfanger de nye tider med det samme.

Hvis du afviser pauseskærmen før låsefristen, tæller det som aktivitet, og den ventende lås annulleres. Du bliver ikke låst ude for at kigge på din maskine.

Hvis du vil stoppe låsning ved inaktivitet helt, slår `Super + Ctrl + I` (eller `omarchy toggle idle`) hold dig vågen til, og kaffekopindikatoren vises i den øverste bjælke. Det er den, du skal ramme før en lang præsentation eller en build, du vil holde øje med. Tryk på den igen for at vende tilbage til normal. `omarchy toggle idle status` udskriver den aktuelle tilstand som JSON, hvis du har brug for den fra et script.

Det her handler om låsning og pauseskærmen, ikke strøm. Suspendér og dvale har deres egen opsætning i [systemdvale](37-system-sleep.md).

### Pauseskærmen

Omarchys pauseskærm er ASCII-kunst, der kører gennem tilfældige teksteffekter, én instans pr. skærm. Enhver tast, klik, rulning eller musebevægelse lukker den.

Du kan starte den efter behov fra _System > Pauseskærm_ (`Super + Esc` åbner System-menuen), hvilket tvinger den frem, selvom du har slået pauseskærmen ved inaktivitet fra. Den har som standard ingen genvejstast for sig selv.

`omarchy toggle screensaver` er det, der slår den ved inaktivitet fra, hvis du hellere vil gå direkte fra arbejde til låst.

Logoet, den tegner, kan du selv ændre under _Udseende > Branding > Pauseskærm_. Upload en png eller svg, og Omarchy konverterer den til ASCII. Se [branding](42-branding.md).

Den ene hedder Terminal Effects, og det er standarden, men den er ikke den eneste. Vælg _Medusa_ under _Udseende > Pauseskærm_ for gennemsigtige vandmænd, der svømmer mod lyset, i dit temas farver. Når du vælger en, vises den med det samme.

_Installér_ under listen tilføjer en fra et git-repositorium (`omarchy screensaver install <url>`), og _Opdatér_ og _Fjern_ vises, når du har nogle af dine egne. Eller få din agent til at lave en fra bunden: bed om flyvende brødristere, et stjernefelt eller hvad du nu husker med glæde, og omarchy-make-screensaver-færdigheden tager den derfra. En pauseskærm, som en anden har lavet, er kode, der kører på din maskine, ligesom et [plugin](46-shell-plugins.md), så installér kun fra folk, du stoler på. På en maskine uden GPU at tegne med, som de fleste virtuelle maskiner, viser Omarchy Terminal Effects, uanset hvad du valgte.

### Låseskærmen

`Super + Ctrl + L` låser maskinen. Det kører låseskærmen fra Omarchy-skallen, slukker skærmen, nulstiller dit tastaturlayout til det første, så du ikke skriver din adgangskode med det forkerte alfabet, og låser, hvis du har den kørende, 1Password på vejen ud.

Låseskærmen tager en adgangskode, og den tager også et fingeraftryk, når du først har sat et op. Det, og de andre måder at godkende på, er dækket i [hardwaregodkendelse](38-hardware-authentication.md).
