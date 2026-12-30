# Shell-plug-ins

Bijna alles wat je op het Omarchy-bureaublad ziet, is een plug-in: de bovenste balk en elk widget daarop, de panelen die eruit vallen, de overlays op volledig scherm zoals de emoji-kiezer en de klembordbeheerder, het Omarchy-menu zelf, het vergrendelscherm en de achtergronddiensten die je batterij in de gaten houden en je scherm ’s nachts opwarmen. Ze draaien allemaal in één langlopend programma met de naam `omarchy-shell`, gebouwd op Quickshell.

Dat is belangrijk voor je, want het betekent dat je delen van het bureaublad kunt uitschakelen, vervangen, plug-ins van anderen kunt toevoegen of je eigen plug-ins kunt schrijven, zonder één regel van de broncode van Omarchy aan te raken.

Er zijn twee soorten:

- **Ingebouwde plug-ins** worden meegeleverd met Omarchy en staan in `$OMARCHY_PATH/shell/plugins/`. Hun id’s beginnen allemaal met `omarchy.`, zoals `omarchy.clock`, `omarchy.network` en `omarchy.notifications`. Dat voorvoegsel is gereserveerd, dus geen enkele plug-in van iemand anders mag het claimen.
- **Plug-ins van derden** zijn alles wat je zelf toevoegt, je eigen experimenten of iets wat je online hebt gevonden. Ze staan in `~/.config/omarchy/plugins/` en krijgen een beperkter zicht op de shell dan de ingebouwde plug-ins.

## Zien wat je hebt

```
omarchy plugin list
```

Dat toont elke plug-in met zijn id, of hij is ingeschakeld, of hij ingebouwd is of van een derde partij komt, zijn soorten en zijn weergavenaam. Voeg `--json` toe als je de uitvoer aan iets anders voert.

## Ze in- en uitschakelen

Gebruik _Setup > Plugins_ in het Omarchy-menu (`Super + Space`). Dat heeft Enable, Disable, Add, Clone en Remove, elk met een kiezer die alleen de plug-ins aanbiedt die voor die actie zinvol zijn. Of vanuit de terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

De balk zelf is een plug-in zonder uitstand. Er is altijd precies één balk, dus je vervangt hem door een andere in te schakelen. Waar widgets op de balk staan, wordt behandeld in [de bovenste balk](09-the-top-bar.md).

De autorisatieprompt van Omarchy op het bureaublad (Polkit) heeft het vergrendelscherm nodig om te bevestigen dat je ontgrendeld bent. Als je `omarchy.lock` uitschakelt zonder een werkende vervanging, wijst het bureaublad verzoeken af zonder een prompt te tonen, zelfs terwijl je het bureaublad gebruikt. Voer `omarchy plugin enable omarchy.lock` uit en probeer de actie opnieuw. Dit verandert niets aan hoe `sudo` in een terminal werkt.

## Een plug-in van iemand anders toevoegen

Begin bij [plugins.omarchy.org](https://plugins.omarchy.org), de marktplaats voor shell-plug-ins voor Omarchy. Een plug-in van een derde partij is gewoon een git-repo met een `manifest.json` in de hoofdmap, dus je voegt er een toe met zijn URL, via _Setup > Plugins > Add_ of de terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Voordat hij iets doet, toont hij je de URL en vraagt hij om bevestiging. Neem dat serieus: een plug-in is niet-afgeschermde code die in je bureaublad draait, met alles wat je gebruikersaccount kan bereiken. Omarchy houdt zijn authenticatiediensten buiten het bereik van een plug-in van een derde partij, maar dat is de enige muur. Voeg alleen repo’s toe die je bereid bent uit te voeren, en lees ze voordat je ze inschakelt.

Het toevoegen van een plug-in kopieert alleen bestanden. Het downloadt de repo, controleert of het een geldige plug-in is, weigert als een andere plug-in al dezelfde id claimt en verplaatst hem naar `~/.config/omarchy/plugins/<id>/`. Het voert nooit iets uit de plug-in uit, voert nooit een installatiehook uit en vraagt nooit om sudo. Zonder `--enable` vraagt het of je hem nu wilt inschakelen, en je kunt nee zeggen en eerst de code gaan lezen.

Om aan te geven waar een balkwidget moet komen, geef je hem een plaatsing: `--section tray`, `--index 2`, of `--before`/`--after` een andere widget. Dat schakelt hem daar direct in, zonder te vragen.

### Bijwerken

```
omarchy plugin update acme.weather
omarchy plugin update
```

Zonder id werkt hij elke plug-in bij die je vanuit git hebt toegevoegd. Hij toont je de diff voordat hij hem toepast en weigert updates die lokale bewerkingen of genegeerde bestanden zouden overschrijven. Hij valideert de update samen met eventuele behouden lokale bewerkingen voordat hij de geïnstalleerde kopie wijzigt. Als de validatie mislukt, blijven de geïnstalleerde versie en de lokale bewerkingen zoals ze waren.

### Verwijderen

```
omarchy plugin remove acme.weather
```

Verwijderen schakelt de plug-in eerst uit en verwijdert hem daarna als hij uit git kwam (de repo staat nog steeds online), of ontkoppelt hem als het een symlink is. Een handgemaakte plug-inmap zonder git-repo wordt verplaatst naar een back-up met tijdstempel in de plug-inmap, in plaats van direct te worden verwijderd.

## Een ingebouwde plug-in klonen om hem aan te passen

Dit is mijn favoriete deel. Als je wilt veranderen hoe een ingebouwde widget zich gedraagt, bewerk dan niet de bestanden onder `$OMARCHY_PATH`. Die horen bij het pakket en de volgende update overschrijft ze. Kloon hem in plaats daarvan:

```
omarchy plugin clone omarchy.clock
```

Dat kopieert de hele plug-in naar `~/.config/omarchy/plugins/dhh.clock` (jouw gebruikersnaam, niet de mijne), hernoemt hem naar "My Clock", schakelt hem in en schakelt de shell over van de ingebouwde naar jouw kopie, waarbij de positie en instellingen van een bestaande balkwidget behouden blijven. Voeg `--edit` toe om de nieuwe map direct in je `$EDITOR` te openen, wat het menu-item _Setup > Plugins > Clone_ voor je doet.

Het voorvoegsel met de gebruikersnaam houdt de id van je kloon van jou, zodat het delen ervan niet botst met die van iemand anders. Alles wat naar `omarchy.clock` verwees, wordt naar je kloon geleid, dus verder hoeft er niets te worden bijgewerkt. En als je er een rommeltje van maakt, zet `omarchy plugin remove dhh.clock` de ingebouwde weer terug.

Een bestand opslaan ergens onder `~/.config/omarchy/plugins/` herlaadt de plug-in automatisch, dus je kunt de editor open laten staan en je wijzigingen zien verschijnen.

## Je eigen plug-in schrijven

Een plug-in is een map met een `manifest.json` en wat QML, de taal waarin Quickshell-interfaces worden geschreven. Het manifest declareert `schemaVersion: 1`, een `id`, `name`, `version`, een of meer `kinds` en een `entryPoints`-object dat verwijst naar het QML-bestand voor elke soort:

| Kind | Wat het is |
|------|------------|
| `bar-widget` | Een component die de actieve balk in een sectie kan plaatsen |
| `panel` | Een permanent of opgeroepen zwevend venster |
| `overlay` | Een overlay op volledig scherm |
| `menu` | Een opgeroepen menuoppervlak |
| `service` | Een headless singleton zonder UI |
| `bar` | Een volledige balk die de ingebouwde vervangt |

Een plug-in kan meerdere soorten tegelijk declareren: de mediaplug-in is zowel een `service` als een `bar-widget`. Balkwidgets krijgen een extra `barWidget`-blok met een weergavenaam, een categorie, een optionele `defaultSection` en `allowMultiple`, wat aangeeft of het zinvol is om er meer dan één op de balk te hebben. De meeste widgets zetten dit op `false`; afstandhouders en indicatoren zetten het op `true`.

Controleer hem voordat je iets publiceert:

```
omarchy plugin validate ./my-plugin
```

Dat voert dezelfde controles uit als de shell bij het laden: de schemaversie, de verplichte velden, een id die niet gereserveerd is, entry points die veilige relatieve paden zijn en daadwerkelijk bestaan, een entry point voor elke soort die je hebt geclaimd, en geen symlinks ergens in de map.

Zie voor plug-inontwikkeling de [shell-referentie](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) en de [catalogus van first-party plug-ins](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Wat plug-ins van derden wel en niet kunnen

- Een plug-in van een derde partij krijgt een interface die is afgeschermd tot zijn eigen service en levenscyclus, zonder directe toegang tot authenticatiediensten. Visuele plug-ins delen nog steeds de QML-scene van de shell, en alle plug-incode draait met alles wat je gebruikersaccount kan bereiken.
- Een kloon van een ingebouwde plug-in behoudt alleen de configuratie- en UI-aanroepen die het origineel nodig had.
- Een vervangende balk kan geïnstalleerde widgets tonen, maar een widget van een derde partij die afhankelijk is van zijn eigen achtergronddienst kan daar verminderde functionaliteit hebben, omdat de balk geen live service van een andere plug-in mag aanvragen. Schakel terug naar de ingebouwde `omarchy.bar` als zo’n widget zijn bijbehorende service nodig heeft.

### Hoe de ingeschakelde status wordt opgeslagen

De ingeschakelde status staat in `~/.config/omarchy/shell.json`. Een plug-in van een derde partij is precies dan ingeschakeld wanneer zijn id ergens in dat bestand voorkomt: als een item in de balkindeling, als een item in `plugins[]`, of als `bar.id`. Bij ingebouwde plug-ins die geen balkwidgets zijn, is het andersom: ze staan standaard aan en worden alleen uitgeschakeld door te worden vermeld in `disabledPlugins[]`.

## De jouwe delen met de wereld

Zodra je iets hebt gemaakt dat je bevalt, zet je het in een openbare git-repo. Dat is het hele distributiemechanisme: iedereen kan dan `omarchy plugin add` uitvoeren met jouw URL en hem binnen enkele seconden draaien.

Om mensen te helpen hem daadwerkelijk te vinden, vermeld je hem op [plugins.omarchy.org](https://plugins.omarchy.org). Het is ook de eerste plek om te kijken wanneer je je afvraagt of iemand de widget die je op het punt staat te schrijven al heeft gebouwd. Blader erdoor voordat je begint!
