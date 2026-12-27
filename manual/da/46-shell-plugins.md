# Shell-plugins

Næsten alt, hvad du ser på Omarchy-skrivebordet, er et plugin: topbjælken og hver widget på den, panelerne, der falder ned fra den, fuldskærmsoverlays som emoji-vælgeren og udklipsholderstyringen, selve Omarchy-menuen, låseskærmen og baggrundstjenesterne, der holder øje med dit batteri og varmer din skærm op om natten. De kører alle inde i ét langvarigt program ved navn `omarchy-shell`, som er bygget på Quickshell.

Det er vigtigt for dig, fordi det betyder, at du kan slå dele af skrivebordet fra, udskifte dem, tilføje nogle, som andre har lavet, eller skrive dine egne, uden at røre en eneste linje af Omarchys kildekode.

Der findes to slags:

- **Indbyggede plugins** følger med Omarchy og ligger i `$OMARCHY_PATH/shell/plugins/`. Deres id'er starter alle med `omarchy.`, som `omarchy.clock`, `omarchy.network` og `omarchy.notifications`. Det præfiks er reserveret, så ingen andres plugin kan gøre krav på det.
- **Tredjepartsplugins** er alt, hvad du selv tilføjer, dine egne eksperimenter eller noget, du har fundet online. De ligger i `~/.config/omarchy/plugins/` og får en mere begrænset visning af shellen end de indbyggede.

## Se, hvad du har

```
omarchy plugin list
```

Det udskriver hvert plugin med dets id, om det er aktiveret, om det er indbygget eller fra en tredjepart, dets typer og dets viste navn. Tilføj `--json`, hvis du sender det videre til noget andet.

## Slå dem til og fra

Brug _Opsætning > Plugins_ i Omarchy-menuen (`Super + Space`), som har Aktivér, Deaktivér, Tilføj, Klon og Fjern, hver med en vælger, der kun tilbyder de plugins, der giver mening for den handling. Eller fra terminalen:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Selve bjælken er et plugin uden en slået fra-tilstand. Der er altid præcis én bjælke, så du erstatter den ved at aktivere en anden. Hvor widgets sidder på bjælken, er dækket i [topbjælken](09-the-top-bar.md).

Omarchys skrivebordsautorisationsprompter (Polkit) har brug for låseskærmen til at bekræfte, at du er låst op. Hvis du deaktiverer `omarchy.lock` uden en fungerende erstatning, afviser skrivebordet anmodninger uden at vise en prompt, selv mens du bruger skrivebordet. Kør `omarchy plugin enable omarchy.lock`, og prøv handlingen igen. Det ændrer ikke, hvordan `sudo` fungerer i en terminal.

## Tilføj et plugin, som en anden har lavet

Start på [plugins.omarchy.org](https://plugins.omarchy.org), markedspladsen for Omarchy-shell-plugins. Et tredjepartsplugin er blot et git-repo med en `manifest.json` i roden, så du tilføjer et med dets URL, fra _Opsætning > Plugins > Tilføj_ eller terminalen:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Før det gør noget, viser det dig URL'en og beder dig bekræfte. Tag det alvorligt: et plugin er kode uden sandbox, der kører inde i dit skrivebord, med alt, hvad din brugerkonto kan nå. Omarchy holder sine godkendelsestjenester uden for et tredjepartsplugins rækkevidde, men det er den eneste mur. Tilføj kun repos, som du er villig til at køre, og læs dem, før du aktiverer dem.

Det at tilføje et plugin kopierer kun filer. Det downloader repoet, kontrollerer, at det er et gyldigt plugin, nægter, hvis et andet plugin allerede gør krav på det samme id, og flytter det til `~/.config/omarchy/plugins/<id>/`. Det kører aldrig noget fra pluginet, udfører aldrig en installationshook og beder aldrig om sudo. Uden `--enable` spørger det, om du vil have det slået til nu, og du kan sige nej og gå hen og læse koden først.

For at sige, hvor en bjælkewidget skal hen, skal du give den en placering: `--section tray`, `--index 2` eller `--before`/`--after` en anden widget. Det slår den til lige dér, uden at spørge.

### Opdatering

```
omarchy plugin update acme.weather
omarchy plugin update
```

Uden et id opdaterer det hvert plugin, du har tilføjet fra git. Det viser dig diffen, før det anvender den, nægter at opdatere, hvis du har lokale ændringer, som det ikke kan fast-forwarde forbi, og ruller tilbage, hvis den nye version ikke består valideringen.

### Fjernelse

```
omarchy plugin remove acme.weather
```

Fjernelse deaktiverer først pluginet og sletter det derefter, hvis det kom fra git (repoet er stadig online), eller fjerner linket til det, hvis det er et symlink. En håndlavet pluginmappe uden et git-repo flyttes til en tidsstemplet backup inde i plugins-mappen i stedet for at blive slettet helt.

## Klon et indbygget plugin for at ændre det

Dette er min yndlingsdel. Hvis du vil ændre, hvordan en indbygget widget opfører sig, skal du ikke redigere filerne under `$OMARCHY_PATH`. De tilhører pakken, og den næste opdatering vil overskrive dem. Klon det i stedet:

```
omarchy plugin clone omarchy.clock
```

Det kopierer hele pluginet til `~/.config/omarchy/plugins/dhh.clock` (dit brugernavn, ikke mit), omdøber det til "My Clock", aktiverer det og skifter shellen over fra det indbyggede til din kopi, idet det beholder en eksisterende bjælkewidgets position og indstillinger. Tilføj `--edit` for at åbne den nye mappe i dit `$EDITOR` med det samme, hvilket er det, menuens _Opsætning > Plugins > Klon_ gør for dig.

Brugernavnspræfikset gør din klons id til dit eget, så det ikke kolliderer med nogen andres, når du deler det. Alt, der henviste til `omarchy.clock`, dirigeres til din klon, så intet andet behøver at blive opdateret. Og hvis du laver rod i det, sætter `omarchy plugin remove dhh.clock` det indbyggede tilbage.

Hvis du gemmer en fil et vilkårligt sted under `~/.config/omarchy/plugins/`, genindlæses pluginet automatisk, så du kan lade editoren stå åben og se dine ændringer lande.

## Skriv dit eget

Et plugin er en mappe med en `manifest.json` og noget QML, det sprog, som Quickshell-grænseflader er skrevet i. Manifestet erklærer `schemaVersion: 1`, et `id`, `name`, `version`, en eller flere `kinds` og et `entryPoints`-objekt, der peger på QML-filen for hver type:

| Type | Hvad det er |
|------|------------|
| `bar-widget` | En komponent, som den aktive bjælke kan indsætte i en sektion |
| `panel` | Et vedvarende eller fremkaldt flydende vindue |
| `overlay` | Et fuldskærmsoverlay |
| `menu` | En fremkaldt menuflade |
| `service` | En headless singleton uden UI |
| `bar` | En fuld bjælke, der erstatter den indbyggede |

Et plugin kan erklære flere typer på én gang: mediapluginet er både en `service` og en `bar-widget`. Bjælkewidgets får en ekstra `barWidget`-blok med et vist navn, en kategori, en valgfri `defaultSection` og `allowMultiple`, som siger, om det giver mening at have mere end én på bjælken. De fleste widgets sætter den til `false`; afstandselementer og indikatorer sætter den til `true`.

Før du udgiver noget, skal du kontrollere det:

```
omarchy plugin validate ./my-plugin
```

Det kører de samme kontroller, som shellen udfører ved indlæsningstidspunktet: skemaversionen, de påkrævede felter, et id, der ikke er reserveret, indgangspunkter, der er sikre relative stier og faktisk findes, et indgangspunkt for hver type, du har gjort krav på, og ingen symlinks nogen steder inde i mappen.

Til pluginudvikling kan du se [shell-referencen](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) og [kataloget over førstepartsplugins](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Hvad tredjepartsplugins kan og ikke kan

- Et tredjepartsplugin får en grænseflade, der er afgrænset til dets egen tjeneste og livscyklus, uden direkte adgang til godkendelsestjenester. Visuelle plugins deler stadig shellens QML-scene, og al pluginkode kører med alt, hvad din brugerkonto kan nå.
- En klon af et indbygget plugin beholder kun den konfiguration og de UI-kald, som originalen havde brug for.
- En erstatningsbjælke kan vise installerede widgets, men en tredjepartswidget, der afhænger af sin egen baggrundstjeneste, kan have reduceret funktionalitet dér, fordi bjælken ikke har lov til at anmode om et andet plugins aktive tjeneste. Skift tilbage til det indbyggede `omarchy.bar`, hvis en sådan widget har brug for sin ledsagende tjeneste.

### Sådan gemmes aktiveret tilstand

Aktiveret tilstand ligger i `~/.config/omarchy/shell.json`. Et tredjepartsplugin er aktiveret præcis, når dets id optræder et sted i den fil: som en post i bjælkelayoutet, som en post i `plugins[]` eller som `bar.id`. Indbyggede plugins, der ikke er bjælkewidgets, er omvendt: de er slået til som standard og slås kun fra ved at blive opført i `disabledPlugins[]`.

## Del dit med verden

Når du har lavet noget, du kan lide, skal du lægge det i et offentligt git-repo. Det er hele distributionsmekanismen: enhver kan derefter køre `omarchy plugin add` mod din URL og have det kørende på få sekunder.

For at hjælpe folk med faktisk at finde det, kan du opføre det på [plugins.omarchy.org](https://plugins.omarchy.org). Det er også det første sted at kigge, når du spekulerer på, om nogen allerede har bygget den widget, du er ved at skrive. Gennemse det, før du går i gang!
