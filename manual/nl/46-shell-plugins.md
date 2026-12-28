# Shell-plugins

Bijna alles wat je op het Omarchy-bureaublad ziet, is een plugin: de bovenste balk en elke widget daarop, de panelen die eruit naar beneden klappen, de overlays op volledig scherm zoals de emoji-kiezer en de klembordbeheerder, het Omarchy-menu zelf, het vergrendelscherm en de achtergronddiensten die je batterij in de gaten houden en 's nachts je scherm warmer maken. Ze draaien allemaal in één langlopend programma genaamd `omarchy-shell`, gebouwd op Quickshell.

Dat is belangrijk voor jou, want het betekent dat je delen van het bureaublad kunt uitschakelen, ze kunt vervangen, plugins kunt toevoegen die anderen hebben gemaakt, of je eigen plugins kunt schrijven, zonder één regel van de broncode van Omarchy aan te raken.

Er zijn twee soorten:

- **Ingebouwde plugins** worden meegeleverd met Omarchy en staan in `$OMARCHY_PATH/shell/plugins/`. Hun id's beginnen allemaal met `omarchy.`, zoals `omarchy.clock`, `omarchy.network` en `omarchy.notifications`. Dat voorvoegsel is gereserveerd, dus geen enkele plugin van iemand anders kan het claimen.
- **Plugins van derden** zijn alles wat je zelf toevoegt, je eigen experimenten of iets wat je online hebt gevonden. Ze staan in `~/.config/omarchy/plugins/` en krijgen een beperkter beeld van de shell dan de ingebouwde plugins.

## Zien wat je hebt

```
omarchy plugin list
```

Dat drukt elke plugin af met zijn id, of hij is ingeschakeld, of hij ingebouwd is of van derden, zijn soorten en zijn weergavenaam. Voeg `--json` toe als je het aan iets anders voert.

## Ze in- en uitschakelen

Gebruik _Setup > Plugins_ in het Omarchy-menu (`Super + Space`), dat Enable, Disable, Add, Clone en Remove heeft, elk met een kiezer die alleen de plugins aanbiedt die voor die actie zinvol zijn. Of vanaf de terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

De balk zelf is een plugin zonder uit-stand. Er is altijd precies één balk, dus je vervangt hem door een andere in te schakelen. Waar widgets op de balk staan, wordt behandeld in [de bovenste balk](09-the-top-bar.md).

De autorisatieprompts van het Omarchy-bureaublad (Polkit) hebben het vergrendelscherm nodig om te bevestigen dat je ontgrendeld bent. Als je `omarchy.lock` uitschakelt zonder werkende vervanging, wijst het bureaublad verzoeken af zonder een prompt te tonen, zelfs terwijl je het bureaublad gebruikt. Voer `omarchy plugin enable omarchy.lock` uit en probeer de actie opnieuw. Dit verandert niet hoe `sudo` in een terminal werkt.

## Een plugin toevoegen die iemand anders heeft gemaakt

Begin op [plugins.omarchy.org](https://plugins.omarchy.org), de marktplaats voor Omarchy shell-plugins. Een plugin van derden is gewoon een git-repo met een `manifest.json` in de hoofdmap, dus je voegt er een toe met zijn URL, via _Setup > Plugins > Add_ of de terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Voordat hij iets doet, toont hij je de URL en vraagt hij je om te bevestigen. Neem dat serieus: een plugin is niet-afgeschermde code die in je bureaublad draait, met alles wat je gebruikersaccount kan bereiken. Omarchy houdt zijn authenticatiediensten buiten bereik van een plugin van derden, maar dat is de enige muur. Voeg alleen repo's toe die je bereid bent uit te voeren, en lees ze voordat je ze inschakelt.

Een plugin toevoegen kopieert alleen bestanden. Het downloadt de repo, controleert dat het een geldige plugin is, weigert als een andere plugin al dezelfde id claimt, en verplaatst hem naar `~/.config/omarchy/plugins/<id>/`. Het voert nooit iets uit de plugin uit, voert nooit een installatiehook uit en vraagt nooit om sudo. Zonder `--enable` vraagt het of je hem nu aan wilt hebben, en je kunt nee zeggen en eerst de code gaan lezen.

Om te zeggen waar een balkwidget moet komen, geef je hem een plaatsing: `--section tray`, `--index 2` of `--before`/`--after` een andere widget. Dat zet hem daar meteen aan, zonder te vragen.

### Bijwerken

```
omarchy plugin update acme.weather
omarchy plugin update
```

Zonder id werkt hij elke plugin bij die je vanuit git hebt toegevoegd. Hij toont je de diff voordat hij hem toepast, weigert bij te werken als je lokale wijzigingen hebt waar hij niet voorbij kan fast-forwarden, en draait terug als de nieuwe versie de validatie niet doorstaat.

### Verwijderen

```
omarchy plugin remove acme.weather
```

Verwijderen schakelt de plugin eerst uit en verwijdert hem daarna als hij uit git kwam (de repo staat nog online), of ontkoppelt hem als het een symlink is. Een handgemaakte pluginmap zonder git-repo wordt verplaatst naar een back-up met tijdstempel in de pluginmap in plaats van meteen te worden verwijderd.

## Een ingebouwde plugin klonen om hem aan te passen

Dit is mijn favoriete deel. Als je wilt veranderen hoe een ingebouwde widget zich gedraagt, bewerk dan niet de bestanden onder `$OMARCHY_PATH`. Die horen bij het pakket en de volgende update overschrijft ze. Kloon hem in plaats daarvan:

```
omarchy plugin clone omarchy.clock
```

Dat kopieert de hele plugin naar `~/.config/omarchy/plugins/dhh.clock` (jouw gebruikersnaam, niet de mijne), hernoemt hem naar "My Clock", schakelt hem in en schakelt de shell over van de ingebouwde naar jouw kopie, waarbij de positie en instellingen van een bestaande balkwidget behouden blijven. Voeg `--edit` toe om de nieuwe map meteen te openen in je `$EDITOR`, wat het _Setup > Plugins > Clone_ van het menu voor je doet.

Het voorvoegsel met de gebruikersnaam zorgt dat de id van je kloon van jou blijft, dus als je hem deelt, botst hij met niemand anders. Alles wat naar `omarchy.clock` verwees, wordt naar je kloon geleid, dus verder hoeft er niets te worden bijgewerkt. En als je er een rommeltje van maakt, zet `omarchy plugin remove dhh.clock` de ingebouwde weer terug.

Een bestand opslaan ergens onder `~/.config/omarchy/plugins/` herlaadt de plugin automatisch, dus je kunt de editor open laten staan en je wijzigingen zien landen.

## Je eigen plugin schrijven

Een plugin is een map met een `manifest.json` en wat QML, de taal waarin Quickshell-interfaces worden geschreven. Het manifest declareert `schemaVersion: 1`, een `id`, `name`, `version`, een of meer `kinds` en een `entryPoints`-object dat wijst naar het QML-bestand voor elke soort:

| Soort | Wat het is |
|------|------------|
| `bar-widget` | Een component die de actieve balk in een sectie kan plaatsen |
| `panel` | Een blijvend of opgeroepen zwevend venster |
| `overlay` | Een overlay op volledig scherm |
| `menu` | Een opgeroepen menuoppervlak |
| `service` | Een headless singleton zonder UI |
| `bar` | Een volledige balk die de ingebouwde vervangt |

Een plugin kan meerdere soorten tegelijk declareren: de mediaplugin is zowel een `service` als een `bar-widget`. Balkwidgets krijgen een extra `barWidget`-blok met een weergavenaam, een categorie, een optionele `defaultSection` en `allowMultiple`, wat zegt of het zinvol is om er meer dan één op de balk te hebben. De meeste widgets zetten het op `false`; spacers en indicatoren zetten het op `true`.

Controleer hem voordat je iets publiceert:

```
omarchy plugin validate ./my-plugin
```

Dat voert dezelfde controles uit die de shell bij het laden uitvoert: de schemaversie, de verplichte velden, een id die niet gereserveerd is, entry points die veilige relatieve paden zijn en daadwerkelijk bestaan, een entry point voor elke soort die je hebt geclaimd, en nergens symlinks in de map.

Zie voor pluginontwikkeling de [shell-referentie](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) en [catalogus met first-party plugins](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Wat plugins van derden wel en niet kunnen

- Een plugin van derden krijgt een interface die beperkt is tot zijn eigen dienst en levenscyclus, zonder directe toegang tot authenticatiediensten. Visuele plugins delen nog steeds de QML-scene van de shell, en alle plugincode draait met alles wat je gebruikersaccount kan bereiken.
- Een kloon van een ingebouwde plugin behoudt alleen de configuratie- en UI-aanroepen die zijn origineel nodig had.
- Een vervangende balk kan geïnstalleerde widgets tonen, maar een widget van derden die afhankelijk is van zijn eigen achtergronddienst kan daar verminderde functionaliteit hebben, omdat de balk geen live dienst van een andere plugin mag aanvragen. Schakel terug naar de ingebouwde `omarchy.bar` als zo'n widget zijn bijbehorende dienst nodig heeft.

### Hoe de ingeschakelde status wordt opgeslagen

De ingeschakelde status staat in `~/.config/omarchy/shell.json`. Een plugin van derden is precies ingeschakeld wanneer zijn id ergens in dat bestand voorkomt: als een item in de balkindeling, als een item in `plugins[]`, of als `bar.id`. Ingebouwde plugins die geen balkwidgets zijn, werken andersom: ze staan standaard aan en gaan alleen uit doordat ze worden opgenomen in `disabledPlugins[]`.

## De jouwe delen met de wereld

Zodra je iets hebt gemaakt dat je bevalt, zet je het in een openbare git-repo. Dat is het hele distributiemechanisme: iedereen kan dan `omarchy plugin add` uitvoeren tegen jouw URL en hem binnen enkele seconden draaiende hebben.

Om mensen te helpen hem daadwerkelijk te vinden, vermeld je hem op [plugins.omarchy.org](https://plugins.omarchy.org). Het is ook de eerste plek om te kijken als je je afvraagt of iemand de widget die je wilt gaan schrijven al heeft gebouwd. Blader erdoor voordat je begint!
