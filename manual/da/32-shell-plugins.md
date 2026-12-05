# Shell-plugins

Omarchy-skrivebordet kører som en enkelt langvarig Quickshell-proces kaldet `omarchy-shell`, og næsten alt, hvad du ser på skærmen, er et plugin i den. Baren er et plugin. Det samme er panelerne, der falder ned fra den, fuldskærmsoverlagene som emoji-vælgeren og udklipsholderstyringen, selve Omarchy-menuen, låseskærmen, polkit-dialogen og de headless-tjenester, der holder øje med dit batteri og varmer din skærm op om natten.

Det er ikke bare en implementeringsdetalje. Det betyder, at du kan slå dele af skrivebordet fra, bytte dem ud eller skrive dine egne uden at røre en linje af Omarchys kildekode.

De førsteparts-plugins, der leveres med Omarchy, ligger i `$OMARCHY_PATH/shell/plugins/`. Alt, hvad du selv tilføjer — dine egne eksperimenter eller noget, du har fundet på GitHub — ligger i `~/.config/omarchy/plugins/`. Begge opdages på samme måde ved opstart, men indbyggede modtager betroede shell-grænseflader, mens tredjeparts-plugins modtager en begrænset grænseflade afgrænset til deres egen tjeneste og livscyklus. Kloner af indbyggede beholder kun den kildespecifikke konfiguration og de UI-kald, der er nødvendige for den oprindelige adfærd.

## Se, hvad du har

```
omarchy plugin list
```

Det udskriver hvert opdaget plugin med dets id, om det er aktiveret, om det er førsteparts eller tredjeparts, dets typer og dets viste navn. Tilføj `--json`, hvis du sender det videre til noget andet.

Plugin-id'er er navneopdelte. De indbyggede starter alle med `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — og det navnerum er reserveret, så et tredjeparts-plugin aldrig kan gøre krav på det.

## Slå dem til og fra

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Eller brug menuen: _Setup > Plugins_ har Enable, Disable, Add, Clone og Remove, hver med en vælger, der kun tilbyder de plugins, der giver mening til den handling.

Aktiveret tilstand gemmes i `~/.config/omarchy/shell.json`, og reglen er lidt forskellig for de to typer plugins. Et tredjeparts-plugin er aktiveret præcis, når dets id optræder et sted i den fil — som en post i bar-layoutet, som en post i `plugins[]` eller som `bar.id`. Førsteparts-plugins, der ikke er bar-widgets, er det omvendte: de er slået til som standard og slås kun fra ved at blive opført i `disabledPlugins[]`.

Et fuldt bar-plugin har overhovedet ingen slukket tilstand. Der er altid præcis én bar, så du erstatter den ved at aktivere en anden. Placering af bar-widgets er dækket i [den øverste bar](05-the-top-bar.md).

## Tilføj et plugin fra git

Et tredjeparts-plugin er bare et git-repositorie med en `manifest.json` i roden.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Før den gør noget, fortæller den dig direkte, at plugins kører som vilkårlig, usandkasset kode inde i din langvarige shell-proces, viser dig URL'en og beder dig bekræfte. Tag det alvorligt. Tredjeparts-plugin-grænsefladen eksponerer ikke direkte godkendelsestjenester, og en erstatningsbar modtager kun begrænsede funktioner til konfigureret ikke-godkendelses-UI. Visuelle plugins deler stadig shellens QML-scene og kan gennemgå almindelige overordnede objekter, mens al plugin-kode kører med alt, hvad din brugerkonto kan nå. Godkendelsestilstand beskyttes separat ved at holde disse tjenester uden for den tilgængelige værtsobjektgraf. Tilføj kun repositorier, du er villig til at køre, og læs dem, før du aktiverer dem.

En erstatningsbar kan rendere installerede widgets, men serviceunderstøttede tredjeparts-widgets kan have reduceret funktionalitet der, fordi baren ikke må anmode om et andet plugins levende tjenesteobjekt. Skift tilbage til den indbyggede `omarchy.bar`, hvis sådan en widget har brug for sin følgetjeneste.

Derefter kloner den repositoriet til en staging-mappe, validerer manifestet, afviser installationen, hvis et andet plugin allerede gør krav på det id, og flytter det ind i `~/.config/omarchy/plugins/<id>/`. Uden `--enable` spørger den, om du vil have det slået til nu, og du kan sige nej og gå og læse koden først. For at sige, hvor en bar-widget skal hen, giver du den en placering — `--section tray`, `--index 2` eller `--before`/`--after` en anden widget — hvilket slår den til lige der, uden spørgsmål. Den kører aldrig noget fra pluginet, udfører aldrig en installationskrog og beder aldrig om sudo — den kloner filer, tjekker manifestet og vender en bit over IPC.

Opdatering er et fast-forward pull af samme checkout:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Uden id opdaterer den hvert git-administreret plugin, du har. Den viser dig diff'en, før den anvender den, afviser at opdatere, hvis du har lokale ændringer, den ikke kan fast-forwarde forbi, og ruller tilbage, hvis den nye revision ikke består valideringen.

```
omarchy plugin remove acme.weather
```

Fjernelse deaktiverer pluginet først og sletter det derefter, hvis det er et git-checkout (repositoriet er stadig upstream), eller fjerner linket til det, hvis det er et symlink. En håndlavet plugin-mappe uden git-repositorie flyttes til en tidsstemplet backup inde i plugins-mappen i stedet for at blive slettet helt.

## Klon en indbygget for at ændre den

Det her er min yndlingsdel. Hvis du vil ændre, hvordan en indbygget widget opfører sig, så lad være med at redigere filerne under `$OMARCHY_PATH` — de tilhører pakken, og den næste opdatering vil overskrive dem. Klon den i stedet:

```
omarchy plugin clone omarchy.clock
```

Det kopierer hele pluginet ind i `~/.config/omarchy/plugins/dhh.clock` (dit brugernavn, ikke mit), omdøber det til "My Clock", aktiverer det og skifter shellen over fra den indbyggede til din kopi — og bevarer en eksisterende bar-widgets position og indstillinger. Tilføj `--edit` for at åbne den nye mappe i din `$EDITOR` med det samme, hvilket er, hvad menuens _Setup > Plugins > Clone Plugin_ gør for dig.

Præfikset med brugernavn holder din klons id som dit, så deling af den ikke kolliderer med nogen andres. Kald til det oprindelige indbyggede id dirigeres til din klon, så intet, der refererede til `omarchy.clock`, behøver opdatering. Og hvis du roder det til, sætter `omarchy plugin remove dhh.clock` den indbyggede tilbage igen.

At gemme en fil hvor som helst under `~/.config/omarchy/plugins/` genindlæser plugin-koden automatisk, så du kan lade editoren stå åben og se dine ændringer lande.

## Skriv dine egne

Et plugin er en mappe med en `manifest.json` og noget QML. Manifestet erklærer `schemaVersion: 1`, et `id`, `name`, `version`, en eller flere `kinds` og et `entryPoints`-objekt, der peger på QML-filen for hver type:

| Type | Hvad det er |
|------|------------|
| `bar-widget` | En komponent, den aktive bar kan sætte ind i en sektion |
| `panel` | Et vedvarende eller fremkaldt flydende vindue |
| `overlay` | Et fuldskærmsoverlag |
| `menu` | En fremkaldt menuflade |
| `service` | En headless-singleton uden UI |
| `bar` | En fuld bar, der erstatter den indbyggede |

Et plugin kan erklære flere typer på én gang — media-pluginet er både en `service` og en `bar-widget`. Bar-widgets får en ekstra `barWidget`-blok med et vist navn, en kategori, en valgfri `defaultSection` og `allowMultiple`, som siger, om det giver mening at have mere end én på baren. De fleste widgets sætter den til `false`; afstandselementer og indikatorer sætter den til `true`.

Før du udgiver noget, så tjek det:

```
omarchy plugin validate ./my-plugin
```

Det kører de samme tjek, som shellen gør ved indlæsning: skemaversionen, de påkrævede felter, et id, der ikke er reserveret, indgangspunkter, der er sikre relative stier og faktisk findes, et indgangspunkt for hver type, du har gjort krav på, og ingen symlinks nogen steder inde i mappen.

For pluginudvikling, se [shell-referencen](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) og [førsteparts-plugin-kataloget](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Del dine med verden

Når du har lavet noget, du kan lide, så læg det i et offentligt git-repositorie. Det er hele distributionsmekanismen — enhver kan så køre `omarchy plugin add` mod din URL og have det kørende på få sekunder.

For at hjælpe folk med faktisk at finde det, så opfør det på [plugins.omarchy.org](https://plugins.omarchy.org). Det er markedspladsen for Omarchy shell-plugins, og det er det første sted at kigge, når du spekulerer på, om nogen allerede har bygget den widget, du er ved at skrive. Se den igennem, før du går i gang!
