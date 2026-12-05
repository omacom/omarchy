# Shellplug-ins

De Omarchy-desktop draait als één langlevend Quickshell-proces genaamd `omarchy-shell`, en bijna alles wat je op het scherm ziet is een plug-in daarin. De balk is een plug-in. Dat geldt ook voor de panelen die eruit naar beneden klappen, de fullscreen-overlays zoals de emoji-kiezer en de klembordbeheerder, het Omarchy-menu zelf, het vergrendelscherm, het polkit-dialoogvenster en de headless services die je batterij in de gaten houden en je scherm 's nachts opwarmen.

Dat is niet zomaar een implementatiedetail. Het betekent dat je onderdelen van de desktop kunt uitzetten, ze kunt vervangen of je eigen kunt schrijven zonder ook maar één regel van de broncode van Omarchy aan te raken.

De first-party plug-ins worden meegeleverd met Omarchy en staan in `$OMARCHY_PATH/shell/plugins/`. Alles wat je zelf toevoegt — je eigen experimenten, of iets wat je op GitHub hebt gevonden — staat in `~/.config/omarchy/plugins/`. Beide worden bij het opstarten op dezelfde manier ontdekt, maar ingebouwde plug-ins krijgen vertrouwde shell-interfaces, terwijl plug-ins van derden een beperkte interface krijgen die is afgebakend tot hun eigen service en levenscyclus. Klonen van ingebouwde plug-ins behouden alleen de bronspecifieke configuratie en UI-aanroepen die nodig zijn voor het oorspronkelijke gedrag.

## Zien wat je hebt

```
omarchy plugin list
```

Dat drukt elke ontdekte plug-in af met zijn id, of hij is ingeschakeld, of hij first-party of van derden is, zijn soorten en zijn weergavenaam. Voeg `--json` toe als je het aan iets anders voedt.

Plug-in-id's hebben een namespace. De ingebouwde beginnen allemaal met `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — en die namespace is gereserveerd, dus een plug-in van derden kan die nooit claimen.

## Ze in- en uitschakelen

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Of gebruik het menu: _Setup > Plugins_ heeft Enable, Disable, Add, Clone en Remove, elk met een kiezer die alleen de plug-ins aanbiedt die voor die actie zinvol zijn.

De ingeschakelde status wordt opgeslagen in `~/.config/omarchy/shell.json`, en de regel verschilt iets voor de twee soorten plug-ins. Een plug-in van derden is precies dan ingeschakeld wanneer zijn id ergens in dat bestand voorkomt — als een item in de balkindeling, als een item in `plugins[]`, of als `bar.id`. First-party plug-ins die geen balkwidgets zijn, werken andersom: ze staan standaard aan en gaan alleen uit door te worden vermeld in `disabledPlugins[]`.

Een volledige balkplug-in heeft helemaal geen uit-status. Er is altijd precies één balk, dus je vervangt hem door een andere in te schakelen. De plaatsing van balkwidgets wordt behandeld in [de bovenste balk](05-the-top-bar.md).

## Een plug-in toevoegen vanaf git

Een plug-in van derden is gewoon een git-repo met een `manifest.json` in de hoofdmap.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Voordat hij iets doet, vertelt hij je ronduit dat plug-ins draaien als willekeurige, niet-gesandboxte code binnen je langlevende shell-proces, toont hij je de URL en vraagt hij je om bevestiging. Neem dat serieus. De interface voor plug-ins van derden stelt authenticatieservices niet rechtstreeks bloot, en een vervangende balk krijgt alleen beperkte mogelijkheden voor geconfigureerde niet-authenticatie-UI. Visuele plug-ins delen nog steeds de QML-scene van de shell en kunnen langs gewone bovenliggende objecten lopen, terwijl alle plug-incode draait met alles wat je gebruikersaccount kan bereiken. De authenticatiestatus wordt apart beschermd door die services buiten de bereikbare host-objectgrafiek te houden. Voeg alleen repo's toe die je bereid bent te draaien, en lees ze voordat je ze inschakelt.

Een vervangende balk kan geïnstalleerde widgets weergeven, maar service-ondersteunde widgets van derden hebben daar mogelijk beperkte functionaliteit omdat de balk geen live service-object van een andere plug-in mag opvragen. Schakel terug naar de ingebouwde `omarchy.bar` als zo'n widget zijn bijbehorende service nodig heeft.

Vervolgens kloont hij de repo naar een staging-map, valideert hij het manifest, weigert hij de installatie als een andere plug-in dat id al claimt, en verplaatst hij hem naar `~/.config/omarchy/plugins/<id>/`. Zonder `--enable` vraagt hij of je hem nu aan wilt hebben, en je kunt nee zeggen en eerst de code gaan lezen. Om aan te geven waar een balkwidget moet komen, geef je hem een plaatsing — `--section tray`, `--index 2`, of `--before`/`--after` een andere widget — waarmee hij daar meteen wordt ingeschakeld, zonder vragen. Hij voert nooit iets uit van de plug-in, voert nooit een installatiehook uit en vraagt nooit om sudo — hij kloont bestanden, controleert het manifest en zet een bitje om via IPC.

Bijwerken is een fast-forward pull van diezelfde checkout:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Zonder id werkt hij elke git-beheerde plug-in bij die je hebt. Hij toont je de diff voordat hij die toepast, weigert bij te werken als je lokale wijzigingen hebt waar hij niet fast-forward langs kan, en draait terug als de nieuwe revisie de validatie niet doorstaat.

```
omarchy plugin remove acme.weather
```

Verwijderen schakelt de plug-in eerst uit en verwijdert hem vervolgens als het een git-checkout is (de repo staat nog steeds upstream) of ontkoppelt hem als het een symlink is. Een handgemaakte plug-inmap zonder git-repo wordt verplaatst naar een back-up met tijdstempel in de plug-inmap in plaats van meteen te worden verwijderd.

## Een ingebouwde plug-in klonen om hem aan te passen

Dit is mijn favoriete onderdeel. Als je wilt veranderen hoe een ingebouwde widget zich gedraagt, bewerk dan niet de bestanden onder `$OMARCHY_PATH` — die horen bij het pakket en de volgende update overschrijft ze. Kloon hem in plaats daarvan:

```
omarchy plugin clone omarchy.clock
```

Dat kopieert de hele plug-in naar `~/.config/omarchy/plugins/dhh.clock` (jouw gebruikersnaam, niet de mijne), hernoemt hem naar "My Clock", schakelt hem in en schakelt de shell over van de ingebouwde naar jouw kopie — met behoud van de positie en instellingen van een bestaande balkwidget. Voeg `--edit` toe om de nieuwe map meteen in je `$EDITOR` te openen, wat het menu-item _Setup > Plugins > Clone Plugin_ voor je doet.

Het gebruikersnaamvoorvoegsel zorgt ervoor dat het id van je kloon van jou blijft, dus delen ervan botst niet met dat van iemand anders. Aanroepen naar het oorspronkelijke ingebouwde id worden omgeleid naar je kloon, dus niets dat naar `omarchy.clock` verwees hoeft te worden bijgewerkt. En als je er een puinhoop van maakt, zet `omarchy plugin remove dhh.clock` de ingebouwde terug.

Een bestand opslaan ergens onder `~/.config/omarchy/plugins/` herlaadt de plug-incode automatisch, dus je kunt de editor open laten staan en je wijzigingen zien landen.

## Je eigen schrijven

Een plug-in is een map met een `manifest.json` en wat QML. Het manifest declareert `schemaVersion: 1`, een `id`, `name`, `version`, een of meer `kinds`, en een `entryPoints`-object dat verwijst naar het QML-bestand voor elke soort:

| Kind | What it is |
|------|------------|
| `bar-widget` | Een component die de actieve balk in een sectie kan plaatsen |
| `panel` | Een permanent of opgeroepen zwevend venster |
| `overlay` | Een fullscreen-overlay |
| `menu` | Een opgeroepen menu-oppervlak |
| `service` | Een headless singleton zonder UI |
| `bar` | Een volledige balk die de ingebouwde vervangt |

Een plug-in kan meerdere soorten tegelijk declareren — de mediaplug-in is zowel een `service` als een `bar-widget`. Balkwidgets krijgen een extra `barWidget`-blok met een weergavenaam, een categorie, een optionele `defaultSection`, en `allowMultiple`, wat aangeeft of het zinvol is om er meer dan één op de balk te hebben. De meeste widgets zetten het op `false`; afstandhouders en indicatoren zetten het op `true`.

Voordat je iets publiceert, controleer je het:

```
omarchy plugin validate ./my-plugin
```

Dat voert dezelfde controles uit als de shell bij het laden: de schemaversie, de verplichte velden, een id dat niet is gereserveerd, ingangspunten die veilige relatieve paden zijn en daadwerkelijk bestaan, een ingangspunt voor elke soort die je hebt geclaimd, en geen symlinks ergens in de map.

Voor plug-inontwikkeling, zie de [shell-referentie](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) en [catalogus van first-party plug-ins](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## De jouwe delen met de wereld

Zodra je iets hebt gemaakt dat je bevalt, zet je het in een openbare git-repo. Dat is het hele distributiemechanisme — iedereen kan dan `omarchy plugin add` uitvoeren tegen jouw URL en het binnen enkele seconden draaiend hebben.

Om mensen te helpen het daadwerkelijk te vinden, vermeld je het op [plugins.omarchy.org](https://plugins.omarchy.org). Dat is de marktplaats voor Omarchy-shellplug-ins, en het is de eerste plek om te kijken wanneer je je afvraagt of iemand de widget die je op het punt staat te schrijven al heeft gebouwd. Blader erdoor voordat je begint!
