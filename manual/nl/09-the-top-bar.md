# De bovenbalk

De strook langs de bovenkant van je scherm is de bovenbalk. Hij toont je werkruimten, de klok en de status van geluid, netwerk, batterij en de rest, en elk pictogram erop opent een paneel waar je die dingen verandert. Het is het enige stuk van het bureaublad dat altijd op het scherm staat, dus het is de moeite waard om te weten wat al die kleine tekens doen.

De bovenbalk is onderdeel van de Omarchy shell, het ene programma dat ook het menu, de meldingen, de pop-ups voor volume en helderheid en het vergrendelscherm tekent. Daarom past hij qua thema perfect bij alles eromheen en opent een paneel direct in plaats van een nieuwe app te starten.

## Wat erop staat bij standaardgebruik

De bovenbalk heeft drie secties:

- **Links:** het Omarchy-logo (dat het Omarchy-menu opent) en de werkruimte-indicatoren.
- **Midden:** de status[indicatoren](#indicators), de klok, Elsewhen (een wereldklok), het weer en een Omarchy-updatebadge.
- **Rechts:** het systeemvak (pictogrammen van draaiende apps), de toetsenbordindeling, agents, bluetooth, audio, netwerk, beeldscherm en voeding.

![De linkerkant van de bovenbalk: het Omarchy-logo en de nummers van de werkruimten](images/top-bar-left.webp)
![Het midden van de bovenbalk: statusindicatoren, de klok, de wereldklok en het weer](images/top-bar-center.webp)

![De rechterkant van de bovenbalk: het systeemvak, daarna agents, bluetooth, audio, beeldscherm, netwerk en voeding](images/top-bar-right.webp)

Een paar daarvan verschijnen alleen als ze iets te melden hebben:

- De toetsenbordindeling verschijnt alleen als je meer dan één indeling of invoermethode hebt geconfigureerd.
- De updatebadge verschijnt alleen als er een Omarchy-update klaarstaat.
- Een camerawidget verschijnt rechts terwijl je webcam in gebruik is, met gamma, contrast en verzadiging voor het beeld ervan.
- Een Shure MV7+-widget verschijnt rechts terwijl die microfoon is aangesloten.

## Rondklikken

Bijna elke widget doet iets bij links, rechts en midden klikken, en verschillende reageren op scrollen. Dit is het deel dat mensen missen: achter de rechter- en middelknoppen zit veel van het goede spul verstopt.

| Widget | Links | Rechts | Midden / scrollen |
| --- | --- | --- | --- |
| Menu | Omarchy-menu | Nieuwe terminal | — |
| Werkruimten | Focus die werkruimte op deze monitor | — | Scrollen: volgende/vorige werkruimte |
| Klok | Kalenderpop-up | Doorloop de labelindeling | Midden: tijdzonekiezer |
| Wereldklok | Wereldklokpaneel | Vernieuwen | Midden: vernieuwen |
| Weer | Weersverwachtingspop-up | Volledig weer als melding | Midden: vernieuwen |
| Audio | Audiopaneel | Dempen | Midden: paneel · scrollen: volume |
| Microfoon | Demp de microfoon | — | Midden: audiopaneel · scrollen: invoervolume |
| Netwerk | Netwerkpaneel | — | — |
| Bluetooth | Bluetooth-paneel | Schakel de radio in/uit | — |
| Beeldscherm | Beeldschermpaneel | — | Scrollen: helderheid |
| Voeding | Voedingspaneel | Schakel het batterijpercentage in/uit | — |
| Media | Afspelen/pauzeren | Pop-up met hoesafbeelding | Midden: volgende · scrollen: vorige/volgende |
| Agents | Agents-paneel | Start je agent | Midden: vernieuw het gebruik |
| Systeemvak | Beweeg erover om de lade te tonen | Rechts op de chevron om te beheren | — |
| Omarchy-update | Voer de update uit | — | — |

Niet alles in die tabel staat standaard op je bovenbalk. De mediawidget (wat er nu speelt, met een scrollende track en artiest) en de microfoonwidget zijn allebei ingebouwd maar staan standaard uit. Voeg ze toe als je ze wilt, zoals beschreven onder [de balk opnieuw indelen](#rearranging-the-bar).

## De panelen

Als je op een pictogram op de bovenbalk klikt, opent er een paneel, een echte pop-up met schuifregelaars, lijsten en toetsenbordnavigatie in plaats van een tooltip. Elk paneel heeft ook een sneltoets, zodat je nooit op een teken van 16 pixels hoeft te mikken:

| Sneltoets | Paneel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Netwerk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Beeldscherm |
| `Super + Ctrl + P` | Voeding |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Wereldklok |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Schakel het n-de paneel in de rechter sectie in/uit |

Bluetooth, Audio, Beeldscherm en Voeding staan ook in het Omarchy-menu onder _Setup > Hardware_, en Wi-Fi onder _Setup > Network_, elk zolang het pictogram ervan op de balk staat.

De panelen zijn geen uitlezingen. Daar doe je het werk echt:

- **Audio** heeft een hoofdvolumeschuif, een kiezer voor het uitvoerapparaat en een mixer per app, zodat je dat ene browsertabblad zachter kunt zetten zonder al het andere aan te raken.
- **Netwerk** scant naar Wi-Fi, toont de signaalsterkte, maakt verbinding en laat je een DNS-provider kiezen.
- **Bluetooth** toont je apparaten met verbinden/verbreken en batterijniveaus. Een nieuw apparaat koppelen wordt behandeld onder [geluid en Bluetooth](#sound-and-bluetooth).
- **Voeding** toont de lading, de grootte en de gezondheid van je batterij, en hoeveel batterij de laatste slaapstand heeft gebruikt. Het zet de afgelopen 24 uur aan batterijniveau en tijd aan de stroom in een grafiek (beweeg over een uur om te zien wat het heeft gebruikt) naast je scherm-aan-tijd. Het beperkt ook het opladen om de batterij te sparen (met een eenmalige bijvulling tot 100% voor als je reist), en schakelt tussen voedingsprofielen (het onthoudt een aparte keuze voor batterij en AC).
- **Beeldscherm** toont één beeldscherm tegelijk, met de helderheid, tekstgrootte, schaal, resolutie en vernieuwingsfrequentie ervan. Met meer dan één scherm toont een kaart eronder ze allemaal in hun onderlinge groottes: sleep het ene naast het andere om ze te rangschikken, klik rechts op een scherm om het te draaien, of schakel de hele opstelling tussen Extend en Mirror. Zie [monitoren](34-monitors.md) voor meer.
- **Klok** opent een maandrooster met ISO-weeknummers en stappen per maand.
- **Wereldklok** houdt een rij per stad bij, met het weer daar en hoe de dag daar verloopt. Zoeken vindt ook plaatsen en niet alleen tijdzones, dus Fort Lauderdale is Fort Lauderdale en niet New York. Als de regel bovenaan de verkeerde stad noemt, klik je erop en zeg je waar je bent. Kies ergens in een andere tijdzone en de systeemklok verhuist ook daarheen, wat handig is als je reist. Beweeg over een stad en klik op de persoonsknop om te zeggen wie daar woont: gewone namen, of `@` GitHub-handles om hun gezichten mee te nemen.

Elk paneel werkt net zo goed met het toetsenbord als met de muis: de pijlen bewegen, `Return` activeert, `Tab` stapt naar het naastgelegen paneel en `Esc` sluit.

`Super + Ctrl + 1-9` telt panelen van links naar rechts in de rechter sectie, en slaat het systeemvak over omdat dat geen eigen paneel heeft. Dus het nummer komt overeen met het pictogram waar je naar zou wijzen.

### Tailscale en Dropbox

Twee extra widgets verschijnen pas op de bovenbalk zodra je de bijbehorende dienst installeert via _Install > Service_, en allebei doen ze meer dan alleen de status melden. Zie [commerciële apps en diensten](22-commercial-apps-services.md) voor de diensten zelf.

Het **Tailscale**-paneel verbindt en verbreekt je tailnet (het privénetwerk dat Tailscale van je machines maakt), schakelt tussen accounts en kiest een exit node, een machine waar je internetverkeer via naar buiten gaat (je eigen machines en Mullvad-regio's verschijnen allebei in die lijst).

Het bladert ook door je machines. Met één geselecteerd stuurt `s` bestanden ernaartoe via Taildrop, de bestandsoverdracht van Tailscale, wat de snelste manier is om een bestand naar je telefoon of een andere laptop te verplaatsen. `c` kopieert het IP van de machine, `n` de naam ervan en `d` de volledige DNS-naam ervan. Er staat ook een verzendknop op elke machinerij, als je liever klikt. Hetzelfde vanaf de terminal is `omarchy tailscale send <machine> [file...]`. Zie [netwerken](36-networking.md) voor meer.

Het **Dropbox**-paneel regelt het inloggen, toont hoeveel opslag je hebt gebruikt en toont recent gesynchroniseerde bestanden.

Als je een van beide diensten verwijdert, verdwijnt de widget ervan ook weer van de bovenbalk.

## Geluid en Bluetooth

Twee panelen dekken alles over wat je hoort en wat jou hoort: Audio op `Super + Ctrl + A` en Bluetooth op `Super + Ctrl + B`. Beide openen ook via hun pictogrammen op de bovenbalk.

### Bluetooth-koptelefoons, -luidsprekers, -muizen en -toetsenborden verbinden

1. Zet het apparaat in de koppelmodus. Dat is meestal lang drukken op de aan/uit- of Bluetooth-knop tot er een lampje knippert.
2. Open het Bluetooth-paneel met `Super + Ctrl + B`. Het scant zodra het opent. Als Bluetooth uitstaat, zet je het eerst aan in het paneel.
3. Zoek het apparaat onder _AVAILABLE_ en klik op _Pair_.

Dat is alles. Het apparaat schuift omhoog naar _CONNECTED_, en vanaf dan maakt het vanzelf opnieuw verbinding als het in de buurt wordt ingeschakeld. Het blijft in het paneel onder _PAIRED_ staan terwijl het weg is, waar je het met de hand kunt _Connect_, _Disconnect_ of _Forget_ om opnieuw te beginnen.

Als het geluid uit de laptop blijft komen nadat de koptelefoon verbinding heeft gemaakt, kies je die als uitvoer in het Audio-paneel.

### Kiezen waar geluid vandaan komt en naartoe gaat

Het Audio-paneel heeft drie delen:

- _OUTPUT_ heeft het volume, en elke plek waar geluid naartoe kan: laptopluidsprekers, een koptelefoon, een monitor via HDMI, een Bluetooth-luidspreker. Klik op één om alles daarheen te sturen, ook wat er al speelt. AirPods met ruisonderdrukking tonen hier ook hun batterij en drie luistermodi: _Noiseless_ sluit de wereld buiten, _Adaptive_ past zich eraan aan en _Transparent_ laat hem binnen.
- _INPUT_ doet hetzelfde voor microfoons.
- _SOURCES_ toont elke app die op dit moment geluid maakt met een eigen volume, zodat je één browsertabblad of een game zachter kunt zetten zonder de rest aan te raken. Het verschijnt alleen terwijl er iets speelt.

Op het toetsenbord doen de volume- en demptoetsen wat je verwacht, en `Alt` met volume omhoog of omlaag beweegt in fijnere stappen. `Shift + Mute` springt naar de volgende uitvoer, wat de snelle manier is om tussen luidsprekers en koptelefoon te wisselen. De microfoondemptoets dempt de microfoon.

### Vanaf de terminal

| Commando | Wat het doet |
| --- | --- |
| `omarchy bluetooth status` | Of Bluetooth aanstaat, en wat er verbonden is |
| `omarchy bluetooth on`, `off`, `toggle` | De Bluetooth-radio, onthouden na opnieuw opstarten |
| `omarchy bluetooth scan` | Zoek naar apparaten in de buurt |
| `omarchy bluetooth pair "AirPods Pro"` | Een apparaat koppelen, vertrouwen en verbinden, op naam of adres |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Hetzelfde als de knoppen in het paneel |
| `omarchy audio output switch` | Spring naar de volgende uitvoer |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, of `+1` en `-1` voor fijne stappen |
| `omarchy audio input mute` | Demp de microfoon of haal de demping eraf |

Als geluid of Bluetooth helemaal stopt met werken, zie [probleemoplossing](50-troubleshooting.md).

## Indicatoren

Het kleine groepje in het midden is de indicatorenwidget. Dit zijn statustekens voor modi die je hebt aangezet: niet storen, nachtlicht, een [herinnering](13-reminders.md) in de wachtrij, een actieve schermopname en wakker blijven, plus waarschuwingen, in de meeste thema's rood, terwijl passwordless sudo of [inloggen zonder wachtwoord](49-security.md#passwordless-login) aanstaat. Ze lichten op als de modus actief is en blijven anders uit de weg. Beweeg net naast ze, waar de inactieve zouden zitten, en die vervagen gedimd in beeld, zodat je er op één kunt klikken om hem aan te zetten zonder de sneltoets te kennen. Als je op een actieve klikt, zet je hem weer uit. Er is er nog één die alleen status is: een externe sessie licht rood op terwijl iemand via gliff met deze machine is verbonden. De modi zelf worden behandeld in [schakelaars](16-toggles-idle-screensaver.md).

Terwijl [Omarchy Dictation](15-text-extraction-dictation.md) luistert, verschijnt er een microfoon in de balk. Klik erop om de opname te stoppen en de tekst te plakken.

Als je liever hebt dat ze altijd zichtbaar zijn, zet je `alwaysShow` op `true` in de `omarchy.indicators`-vermelding in [het configuratiebestand](#the-config-file). En als je maar om een paar ervan geeft, zet je de gewenste in `items`: `["Dnd", "Reminder", "NightLight"]`. Je kunt meer dan één indicatorenwidget hebben, zodat verschillende secties verschillende deelverzamelingen kunnen tonen.

## De balk opnieuw indelen

Je hoeft geen configuratiebestand te openen om dingen te verplaatsen. Je doet het met de muis:

- **Verplaats de balk.** Pak een leeg stuk van de balk rond het midden en sleep het naar een andere schermrand, en de balk verhuist daarheen. Links, rechts, boven of onder werken allemaal, en elke widget past zich aan (verticale balken vallen terug op compacte vormen met alleen pictogrammen). Klikken-en-vasthouden start hetzelfde slepen.
- **Verander de achtergrond ervan.** Dubbelklik met links op diezelfde lege ruimte om de achtergrond van de balk te doorlopen van clear naar glassy naar opaque.
- **Verplaats een widget.** Sleep een widget om hem opnieuw te ordenen of hem in een andere sectie te gooien. De andere widgets schuiven uit elkaar om plaats te maken waar hij zal landen.

Het midden van de balk is een box: wat erin zit blijft als één groep gecentreerd, en de widgets aan weerszijden ervan hangen aan de randen ervan. Terwijl je een widget sleept, verschijnt de box als een omtrek, of als een lijn over de balk als hij leeg is, en je kunt erin of ernaast neerzetten. Als een neerzetactie in de box zou landen, groeit de box om de widget erin op te nemen.

Een widget die je in de buurt wilt hebben maar niet altijd in beeld, kan in de lade van het systeemvak: sleep hem op het systeemvak, en de lade opent om hem op te nemen. Hij zit daar achter de app-pictogrammen, verschijnt wanneer de lade dat doet, en houdt zijn lade open terwijl het paneel ervan omhoog staat. Sleep hem terug naar buiten op de balk om hem terug te zetten.

Als je liever uit een menu kiest, heeft _Appearance > Menu Bar_ de positie, en kiest _Background_ hoe de balk wordt getekend: _Opaque_, _Glassy_ (doorzichtig, met wat erachter zit vervaagd), of _Clear_.

Dezelfde dingen hebben commando's, wat je wilt voor een [dotfiles](44-dotfiles.md)-opstelling:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Om een widget helemaal toe te voegen of te verwijderen, gebruik je de plugin-commando's. `omarchy plugin list` print elke widget die de shell kent met zijn id, en daarna:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Een taakbalk of een menubalk

Er zijn nog drie widgets ingebouwd en standaard uit, voor een balk die werkt als die op de computer waar je vandaan komt. Ze verschijnen op een balk langs de boven- of onderkant.

| Widget | Wat het is | Zet het aan |
| --- | --- | --- |
| Vensterlijst | De vensters van de werkruimte op pictogram en titel. Klik op een om het te focussen, of om degene waarin je zit te minimaliseren; middenklik sluit het | `omarchy plugin enable omarchy.window-list` |
| Menubalk | Menu's voor de app waarin je zit en de vensters daarvan, en een voor het systeem als het Omarchy-menu niet op de balk staat | `omarchy plugin enable omarchy.menu-bar` |
| Schermtitel | De Omarchy-versie en het geheugen dat vrij is | `omarchy plugin enable omarchy.screen-title` |

De vensterlijst en de menubalk brengen ook geminimaliseerde vensters terug. Zonder een van beide komt een dock dat uitstaat tevoorschijn terwijl een venster is geminimaliseerd.

Het Omarchy-menu kan een woord naast zijn logo dragen, zoals Start:

```bash
omarchy bar set omarchy.menu label Start
```

Het menu opent in het midden van het scherm. Om het in plaats daarvan tegen zijn knop te laten openen, zoals een startmenu doet:

```bash
omarchy bar set omarchy.menu attached true --json
```

## De balk verbergen

`Super + Shift + Space` schakelt de balk uit en weer aan. Panelen en sneltoetsen blijven werken, je krijgt alleen de pixels terug. Het staat ook in het menu onder _Appearance > Menu Bar > Hide_.

## Het configuratiebestand

Alles wordt opgeslagen in `~/.config/omarchy/shell.json`, onder de `bar`-sleutel. Hier is een ingekorte versie:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Elke widget is één vermelding in één van de vijf layout-arrays, en de instellingen ervan staan inline bij die vermelding. Er is geen apart instellingenbestand en geen `config`-subobject. De `format`, `formatAlt` (waar een rechterklik naartoe doorloopt) en `verticalFormat` van de klok staan allemaal precies daar bij `{ "id": "omarchy.clock" }`.

`center` is de box in het midden van de balk: alles erin wordt als één groep op het scherm gecentreerd. `centerBegin` en `centerEnd` hangen aan weerszijden van de box, en zo blijft de klok precies in het midden, ook als het weer en de updatebadge komen en gaan. Zet meer dan één widget in `center` en ze worden samen gecentreerd; laat hem leeg en `centerBegin` en `centerEnd` komen elkaar tegen in het midden van de balk.

Eén regel die de moeite waard is om je eigen te maken: **zodra je je eigen `shell.json` hebt, is dat degene die telt**. Totdat je iets aanpast, leest de shell het standaardbestand van Omarchy. Zodra je een widget sleept, `omarchy bar` uitvoert of het bestand zelf bewerkt, is hij van jou. Omarchy voegt zijn standaarden niet samen in jouw bestand, dus nieuwe standaardwidgets in toekomstige Omarchy-releases verschijnen niet automatisch op je balk. `omarchy bar defaults` zet de meegeleverde indeling terug wanneer je een schone lei wilt.

Dezelfde file houdt ook je inactiviteitstijden bij op het hoogste niveau, buiten de `bar`-sleutel. Zie [inactiviteit](16-toggles-idle-screensaver.md#idle).
