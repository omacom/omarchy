# Shell-plugins

Stort set alt, hvad du ser på Omarchy-skrivebordet, er et plugin: den øverste bar og hver widget på den, panelerne, der folder sig ned fra den, overlays i fuld skærm som emoji-vælgeren og clipboard-manageren, selve Omarchy-menuen, låseskærmen og baggrundstjenesterne, der holder øje med dit batteri og gør din skærm varmere om natten. De kører alle inde i ét langvarigt program ved navn `omarchy-shell`, bygget på Quickshell.

Det betyder noget for dig, fordi det betyder, at du kan slå dele af skrivebordet fra, udskifte dem, tilføje nogle, andre har lavet, eller skrive dine egne, uden at røre en eneste linje af Omarchys kildekode.

Der findes to slags:

- **Indbyggede plugins** følger med Omarchy og ligger i `$OMARCHY_PATH/shell/plugins/`. Deres id'er starter alle med `omarchy.`, som `omarchy.clock`, `omarchy.network` og `omarchy.notifications`. Det præfiks er reserveret, så ingen andres plugin kan gøre krav på det.
- **Tredjepartsplugins** er alt, hvad du selv tilføjer, dine egne eksperimenter eller noget, du har fundet online. De ligger i `~/.config/omarchy/plugins/` og får et mere begrænset billede af shell'en end de indbyggede.

## Se, hvad du har

```
omarchy plugin list
```

Det udskriver hvert plugin med dets id, om det er aktiveret, om det er indbygget eller fra en tredjepart, dets typer og dets visningsnavn. Tilføj `--json`, hvis du sender det videre til noget andet.

## Slå dem til og fra

Brug _Opsætning > Plugins_ i Omarchy-menuen (`Super + Space`), som har Aktivér, Deaktivér, Tilføj, Klon og Fjern, hver med en vælger, der kun tilbyder de plugins, der giver mening for den handling. Eller fra terminalen:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Selve baren er et plugin uden en fra-tilstand. Der er altid præcis én bar, så du erstatter den ved at aktivere en anden. Hvor widgets sidder på baren, er dækket i [den øverste bar](09-the-top-bar.md).

## Tilføj et plugin, en anden har lavet

Start på [plugins.omarchy.org](https://plugins.omarchy.org), markedspladsen for Omarchy shell-plugins. Et tredjepartsplugin er bare et git-repo med en `manifest.json` i roden, så du tilføjer et med dets URL, fra _Opsætning > Plugins > Tilføj_ eller terminalen:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Før det gør noget, viser det dig URL'en og beder dig bekræfte. Tag det alvorligt: et plugin er kode uden sandbox, der kører inde i dit skrivebord, med adgang til alt, hvad din brugerkonto kan nå. Omarchy holder sine autentificeringstjenester uden for et tredjepartsplugins rækkevidde, men det er den eneste mur. Tilføj kun repos, du er villig til at køre, og læs dem, før du aktiverer dem.

At tilføje et plugin kopierer kun filer. Det downloader repoet, kontrollerer, at det er et gyldigt plugin, nægter, hvis et andet plugin allerede gør krav på det samme id, og flytter det ind i `~/.config/omarchy/plugins/<id>/`. Det kører aldrig noget fra pluginet, udfører aldrig en installationshook og beder aldrig om sudo. Uden `--enable` spørger det, om du vil have det slået til nu, og du kan sige nej og gå hen og læse koden først.

Hvis du vil sige, hvor en bar-widget skal sidde, så giv den en placering: `--section tray`, `--index 2` eller `--before`/`--after` en anden widget. Det slår den til lige der, uden at spørge.

### Opdatering

```
omarchy plugin update acme.weather
omarchy plugin update
```

Uden et id opdaterer det hvert plugin, du har tilføjet fra git. Det viser dig diff'en, før det anvender den, nægter at opdatere, hvis du har lokale ændringer, det ikke kan fast-forwarde forbi, og ruller tilbage, hvis den nye version ikke består valideringen.

### Fjernelse

```
omarchy plugin remove acme.weather
```

Fjernelse deaktiverer først pluginet og sletter det derefter, hvis det kom fra git (repoet findes stadig online), eller fjerner linket, hvis det er et symlink. En håndlavet pluginmappe uden et git-repo bliver flyttet til en tidsstemplet backup inde i pluginmappen i stedet for at blive slettet helt.

## Klon et indbygget plugin for at ændre det

Det her er min yndlingsdel. Hvis du vil ændre, hvordan en indbygget widget opfører sig, så lad være med at redigere filerne under `$OMARCHY_PATH`. De tilhører pakken, og den næste opdatering vil overskrive dem. Klon det i stedet:

```
omarchy plugin clone omarchy.clock
```

Det kopierer hele pluginet ind i `~/.config/omarchy/plugins/dhh.clock` (dit brugernavn, ikke mit), omdøber det til "Mit ur", aktiverer det og skifter shell'en over fra det indbyggede til din kopi, mens det bevarer en eksisterende bar-widgets position og indstillinger. Tilføj `--edit` for at åbne den nye mappe i dit `$EDITOR` med det samme, hvilket er det, menuens _Opsætning > Plugins > Klon_ gør for dig.

Brugernavnspræfikset holder dit klons id som dit, så det ikke kolliderer med nogen andres, når du deler det. Alt, der henviste til `omarchy.clock`, bliver dirigeret til din klon, så intet andet behøver at blive opdateret. Og hvis du laver rod i det, sætter `omarchy plugin remove dhh.clock` det indbyggede tilbage.

Når du gemmer en fil et sted under `~/.config/omarchy/plugins/`, genindlæses pluginet automatisk, så du kan lade editoren stå åben og se dine ændringer lande.

## Skriv dit eget

Et plugin er en mappe med en `manifest.json` og noget QML, det sprog, Quickshell-grænseflader er skrevet i. Manifestet erklærer `schemaVersion: 1`, et `id`, `name`, `version`, en eller flere `kinds` og et `entryPoints`-objekt, der peger på QML-filen for hver type:

| Type | Hvad det er |
|------|------------|
| `bar-widget` | En komponent, den aktive bar kan sætte ind i en sektion |
| `panel` | Et vedvarende eller fremkaldt flydende vindue |
| `overlay` | Et overlay i fuld skærm |
| `menu` | En menuflade, der kan fremkaldes |
| `service` | En headless singleton uden brugerflade |
| `bar` | En komplet bar, der erstatter den indbyggede |

Et plugin kan erklære flere typer på én gang: mediepluginet er både en `service` og en `bar-widget`. Bar-widgets får en ekstra `barWidget`-blok med et visningsnavn, en kategori, en valgfri `defaultSection` og `allowMultiple`, som siger, om det giver mening at have mere end én på baren. De fleste widgets sætter den til `false`; afstandselementer og indikatorer sætter den til `true`.

Før du udgiver noget, så tjek det:

```
omarchy plugin validate ./my-plugin
```

Det kører de samme kontroller, som shell'en udfører ved indlæsning: skemaversionen, de påkrævede felter, et id, der ikke er reserveret, indgangspunkter, der er sikre relative stier og faktisk findes, et indgangspunkt for hver type, du har gjort krav på, og ingen symlinks nogen steder inde i mappen.

Til pluginudvikling, se [shell-referencen](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) og [kataloget over førstepartsplugins](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Hvad tredjepartsplugins kan og ikke kan

- Et tredjepartsplugin får en grænseflade afgrænset til dets egen tjeneste og livscyklus, uden direkte adgang til autentificeringstjenester. Visuelle plugins deler stadig shell'ens QML-scene, og al pluginkode kører med adgang til alt, hvad din brugerkonto kan nå.
- En klon af et indbygget plugin beholder kun de konfigurations- og UI-kald, som dets original havde brug for.
- En erstatningsbar kan vise installerede widgets, men en tredjepartswidget, der afhænger af sin egen baggrundstjeneste, kan have reduceret funktionalitet der, fordi baren ikke må anmode om et andet plugins aktive tjeneste. Skift tilbage til den indbyggede `omarchy.bar`, hvis en sådan widget har brug for sin ledsagende tjeneste.

### Hvordan aktiveret tilstand gemmes

Aktiveret tilstand ligger i `~/.config/omarchy/shell.json`. Et tredjepartsplugin er aktiveret præcis, når dets id optræder et sted i den fil: som en post i barlayoutet, som en post i `plugins[]` eller som `bar.id`. Indbyggede plugins, der ikke er bar-widgets, fungerer omvendt: de er slået til som standard og slås kun fra ved at blive opført i `disabledPlugins[]`.

## Del dit med verden

Når du har lavet noget, du kan lide, så læg det i et offentligt git-repo. Det er hele distributionsmekanismen: enhver kan derefter køre `omarchy plugin add` mod din URL og have det kørende på få sekunder.

For at hjælpe folk med faktisk at finde det, så opfør det på [plugins.omarchy.org](https://plugins.omarchy.org). Det er også det første sted at kigge, når du spekulerer på, om nogen allerede har bygget den widget, du er ved at skrive. Kig der, før du går i gang!
