# De bovenbalk

De strip langs de bovenkant van je scherm is de bovenbalk. Hij toont je werkruimten, de klok en de status van geluid, netwerk, batterij en de rest, en elk pictogram erop opent een paneel waarin je die dingen wijzigt. Het is het enige deel van de desktop dat altijd op het scherm staat, dus het is de moeite waard om te weten wat al die kleine tekens doen.

De bovenbalk is onderdeel van de Omarchy-shell, het ene programma dat ook het menu, de meldingen, de pop-ups voor volume en helderheid en het vergrendelscherm tekent. Daarom past hij qua thema perfect bij alles wat er verder is en daarom opent een paneel direct in plaats van een nieuwe app te starten.

## Wat er standaard op staat

De bovenbalk heeft drie secties:

- **Links:** het Omarchy-logo (dat het Omarchy-menu opent) en de werkruimte-indicatoren.
- **Midden:** de status[indicatoren](#indicators), de klok, Elsewhen (een wereldklok), het weer en een badge voor Omarchy-updates.
- **Rechts:** het systeemvak (pictogrammen van actieve apps), de toetsenbordindeling, agents, bluetooth, audio, netwerk, beeldscherm en voeding.

![De linkerkant van de bovenbalk: het Omarchy-logo en de werkruimtenummers](images/top-bar-left.webp)
![Het midden van de bovenbalk: statusindicatoren, de klok, de wereldklok en het weer](images/top-bar-center.webp)

![De rechterkant van de bovenbalk: het systeemvak, daarna agents, bluetooth, audio, beeldscherm, netwerk en voeding](images/top-bar-right.webp)

Een paar daarvan verschijnen alleen als ze iets te melden hebben:

- De toetsenbordindeling verschijnt alleen als je meer dan één indeling of invoermethode hebt geconfigureerd.
- De updatebadge verschijnt alleen als er een Omarchy-update klaarstaat.
- Er verschijnt een camerawidget aan de rechterkant terwijl je webcam in gebruik is, met gamma, contrast en verzadiging voor het beeld ervan.
- Er verschijnt een Shure MV7+-widget aan de rechterkant terwijl die microfoon is aangesloten.

## Rondklikken

Bijna elke widget doet iets bij links, rechts en in het midden klikken, en verschillende reageren op scrollen. Dit is het deel dat mensen missen: achter de rechter- en middelste knoppen verbergt zich veel van het goede spul.

| Widget | Links | Rechts | Midden / scrollen |
| --- | --- | --- | --- |
| Menu | Omarchy-menu | Nieuwe terminal | — |
| Werkruimten | Focus die werkruimte op deze monitor | — | Scrollen: volgende/vorige werkruimte |
| Klok | Kalenderpop-up | Doorloop de labelindelingen | Midden: tijdzonekiezer |
| Wereldklok | Wereldklokpaneel | Vernieuwen | Midden: vernieuwen |
| Weer | Voorspellingspop-up | Volledig weer als een melding | Midden: vernieuwen |
| Audio | Audiopaneel | Dempen | Midden: paneel · scrollen: volume |
| Microfoon | Dempt de microfoon | — | Midden: audiopaneel · scrollen: invoervolume |
| Netwerk | Netwerkpaneel | — | — |
| Bluetooth | Bluetooth-paneel | Schakel de radio in/uit | — |
| Beeldscherm | Beeldschermpaneel | — | Scrollen: helderheid |
| Voeding | Voedingspaneel | Schakel het batterijpercentage in/uit | — |
| Media | Afspelen/pauzeren | Pop-up met albumhoes | Midden: volgende · scrollen: vorige/volgende |
| Agents | Agents-paneel | Start je agent | Midden: gebruik vernieuwen |
| Systeemvak | Beweeg erover om de lade te tonen | Rechtsklik op de pijl om te beheren | — |
| Omarchy-update | Voer de update uit | — | — |

Niet alles in die tabel staat standaard op je bovenbalk. De mediawidget (wat er nu speelt, met een scrollende track en artiest) en de microfoonwidget zijn allebei ingebouwd, maar staan standaard uit. Voeg ze toe als je ze wilt, zoals beschreven onder [de balk opnieuw indelen](#rearranging-the-bar).

## De panelen

Als je op een pictogram op de bovenbalk klikt, opent dat een paneel, een echte pop-up met schuifregelaars, lijsten en toetsenbordnavigatie in plaats van een tooltip. Elk paneel heeft ook een sneltoets, dus je hoeft nooit op een teken van 16 pixels te richten:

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
| `Super + Ctrl + 1-9` | Schakel het n-de paneel in de rechtersectie in/uit |

De panelen zijn geen uitlezingen. Daar doe je juist echt het werk:

- **Audio** heeft een hoofdvolumeschuif, een kiezer voor uitvoerapparaten en een mixer per app, zodat je dat ene browsertabblad zachter kunt zetten zonder al het andere aan te raken.
- **Netwerk** scant naar Wi-Fi, toont de signaalsterkte, maakt verbinding en laat je een DNS-provider kiezen.
- **Bluetooth** geeft je apparaten weer met verbinden/verbreken en batterijniveaus. Een nieuw apparaat koppelen wordt behandeld onder [geluid en Bluetooth](#sound-and-bluetooth).
- **Voeding** toont de lading, de grootte en de gezondheid van je batterij, en hoeveel batterij de laatste slaapstand heeft gebruikt. Het brengt de afgelopen 24 uur aan batterijniveau en tijd op netstroom in kaart (beweeg over een uur om te zien wat het heeft gebruikt), naast je scherm-aan-tijd. Het beperkt ook het opladen om de batterij te sparen (met een eenmalige bijvulling tot 100% voor als je reist) en wisselt tussen energieprofielen (het onthoudt een afzonderlijke keuze voor batterij en AC).
- **Beeldscherm** toont één beeldscherm tegelijk, met de helderheid, tekstgrootte, schaal, resolutie en vernieuwingsfrequentie ervan. Met meer dan één scherm toont een kaart eronder ze allemaal in hun relatieve grootten: sleep er een naast een andere om ze te rangschikken, klik met rechts op een scherm om het te draaien, of wissel de hele opstelling tussen Uitbreiden en Spiegelen. Zie [monitoren](34-monitors.md) voor meer informatie.
- **Klok** opent een maandrooster met ISO-weeknummers en stappen per maand.
- **Wereldklok** houdt een rij per stad bij, met het weer daar en hoe de dag er verloopt. Zoeken vindt ook plaatsen en niet alleen tijdzones, dus Fort Lauderdale is Fort Lauderdale en niet New York. Als de regel bovenaan de verkeerde stad noemt, klik je erop en vertel je waar je bent. Kies ergens in een andere tijdzone en de systeemklok verhuist ook daarheen, wat handig is als je reist. Beweeg over een stad en klik op de persoonsknop om te vertellen wie daar woont: gewone namen, of `@` GitHub-namen om hun gezichten mee te nemen.

Elk paneel werkt ook met het toetsenbord en niet alleen met de muis: de pijlen bewegen, `Return` activeert, `Tab` gaat naar het aangrenzende paneel en `Esc` sluit.

`Super + Ctrl + 1-9` telt de panelen van links naar rechts in de rechtersectie en slaat het systeemvak over, omdat dat geen eigen paneel heeft. Het nummer komt dus overeen met het pictogram waar je naar zou wijzen.

### Tailscale en Dropbox

Er verschijnen nog twee widgets op de bovenbalk zodra je de bijbehorende service installeert via _Installeren > Service_, en allebei doen ze meer dan alleen de status melden. Zie [commerciële apps en services](22-commercial-apps-services.md) voor de services zelf.

Het **Tailscale**-paneel verbindt en verbreekt je tailnet (het privénetwerk dat Tailscale van je machines maakt), wisselt tussen accounts en kiest een exit node, een machine waar je internetverkeer door naar buiten gaat (je eigen machines en Mullvad-regio's staan allebei in die lijst).

Het bladert ook door je machines. Als er een is geselecteerd, verzendt `s` bestanden ernaartoe via Taildrop, de bestandsoverdracht van Tailscale, wat de snelste manier is om een bestand naar je telefoon of een andere laptop te verplaatsen. `c` kopieert het IP van de machine, `n` de naam ervan en `d` de volledige DNS-naam ervan. Er staat ook een verzendknop op elke machinerij, als je liever klikt. Hetzelfde vanuit de terminal is `omarchy tailscale send <machine> [file...]`. Zie [netwerken](36-networking.md) voor meer informatie.

Het **Dropbox**-paneel regelt het inloggen, toont hoeveel opslag je hebt gebruikt en geeft recent gesynchroniseerde bestanden weer.

Als je een van beide services verwijdert, verdwijnt de bijbehorende widget weer van de bovenbalk.

## Geluid en Bluetooth

Twee panelen dekken alles over wat je hoort en wat jou hoort: Audio met `Super + Ctrl + A` en Bluetooth met `Super + Ctrl + B`. Beide openen ook via hun pictogrammen in de bovenbalk.

### Bluetooth-koptelefoons, -luidsprekers, -muizen en -toetsenborden verbinden

1. Zet het apparaat in de koppelmodus. Dat is meestal lang drukken op de aan/uit-knop of Bluetooth-knop totdat een lampje knippert.
2. Open het Bluetooth-paneel met `Super + Ctrl + B`. Het scant zodra het opent. Als Bluetooth uitstaat, zet je het eerst aan in het paneel.
3. Zoek het apparaat onder _BESCHIKBAAR_ en klik op _Koppelen_.

Dat is alles. Het apparaat verhuist naar boven naar _VERBONDEN_ en vanaf dan maakt het vanzelf opnieuw verbinding als het in de buurt wordt ingeschakeld. Het blijft in het paneel onder _GEKOPPELD_ staan terwijl het weg is, waar je het met de hand kunt _Verbinden_, het kunt _Verbreken_ of het kunt _Vergeten_ om opnieuw te beginnen.

Als het geluid uit de laptop blijft komen nadat de koptelefoon is verbonden, kies je de koptelefoon als uitvoer in het Audio-paneel.

### Kiezen waar geluid vandaan komt en naartoe gaat

Het Audio-paneel heeft drie delen:

- _UITVOER_ heeft het volume en elke plek waar geluid naartoe kan: laptopluidsprekers, een koptelefoon, een monitor via HDMI, een Bluetooth-luidspreker. Klik op een plek om alles daarheen te sturen, ook wat er al speelt.
- _INVOER_ doet hetzelfde voor microfoons.
- _BRONNEN_ geeft elke app weer die op dit moment geluid maakt, met een eigen volume, zodat je één browsertabblad of een game zachter kunt zetten zonder de rest aan te raken. Het verschijnt alleen terwijl er iets speelt.

Op het toetsenbord doen de volume- en demptoetsen wat je verwacht, en `Alt` met volume omhoog of omlaag beweegt in fijnere stappen. `Shift + Mute` springt naar de volgende uitvoer, wat de snelle manier is om tussen luidsprekers en een koptelefoon te wisselen. De demptoets voor de microfoon dempt de microfoon.

### Vanuit de terminal

| Commando | Wat het doet |
| --- | --- |
| `omarchy bluetooth status` | Of Bluetooth aanstaat en wat er verbonden is |
| `omarchy bluetooth on`, `off`, `toggle` | De Bluetooth-radio, onthouden na opnieuw opstarten |
| `omarchy bluetooth scan` | Zoeken naar apparaten in de buurt |
| `omarchy bluetooth pair "AirPods Pro"` | Een apparaat koppelen, vertrouwen en verbinden, op naam of adres |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Hetzelfde als de knoppen in het paneel |
| `omarchy audio output switch` | Naar de volgende uitvoer springen |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, of `+1` en `-1` voor fijne stappen |
| `omarchy audio input mute` | De microfoon dempen of het dempen opheffen |

Als geluid of Bluetooth helemaal stopt met werken, zie je [probleemoplossing](50-troubleshooting.md).

## Indicatoren

Het kleine cluster in het midden is de indicatorenwidget. Dit zijn statustekens voor modi die je hebt aangezet: niet storen, nachtlicht, een [herinnering](13-reminders.md) in de wachtrij, een actieve schermopname en wakker blijven, plus rode waarschuwingen terwijl sudo zonder wachtwoord of [inloggen zonder wachtwoord](49-security.md#passwordless-login) aanstaat. Ze lichten op als de modus actief is en blijven anders uit de weg. Beweeg net naast ze, waar de inactieve zouden zitten, en die verschijnen gedimd, zodat je op een kunt klikken om hem aan te zetten zonder de sneltoets ervan te kennen. Als je op een actieve klikt, zet je hem weer uit. Er is er nog een die alleen status is: een externe sessie licht rood op terwijl iemand via gliff met deze machine is verbonden. De modi zelf worden behandeld in [schakelaars](16-toggles-idle-screensaver.md).

Als je liever hebt dat ze altijd zichtbaar zijn, zet je `alwaysShow` op `true` bij het item `omarchy.indicators` in [het configuratiebestand](#the-config-file). En als je alleen om sommige ervan geeft, zet je de gewenste in `items`: `["Dnd", "Reminder", "NightLight"]`. Je kunt meer dan één indicatorenwidget hebben, zodat verschillende secties verschillende subsets kunnen tonen.

## De balk opnieuw indelen

Je hoeft geen configuratiebestand te openen om dingen te verplaatsen. Je doet het met de muis:

- **Verplaats de balk.** Pak een leeg stuk van de balk rond het midden vast en sleep het naar een andere schermrand, en de balk verhuist daarheen. Links, rechts, boven of onder werkt allemaal, en elke widget past zich aan (verticale balken vallen terug op compacte vormen met alleen pictogrammen). Klikken en vasthouden start dezelfde sleepactie.
- **Wijzig de achtergrond.** Dubbelklik met links op diezelfde lege ruimte om de achtergrond van de balk te doorlopen van transparant naar glasachtig naar ondoorzichtig.
- **Verplaats een widget.** Sleep een widget om hem opnieuw te ordenen of in een andere sectie te gooien. De andere widgets schuiven uit elkaar om ruimte te maken waar hij terechtkomt.

Het midden van de balk is een vak: wat erin zit, blijft als één groep gecentreerd, en de widgets aan weerszijden ervan hangen aan de randen ervan. Terwijl je een widget sleept, verschijnt het vak als een omtrek, of als een lijn over de balk als het leeg is, en je kunt erin of ernaast neerzetten. Als een neerzetactie in het vak zou terechtkomen, groeit het vak om de widget op te nemen.

Een widget die je in de buurt wilt hebben maar niet altijd in beeld, kan in de lade van het systeemvak: sleep hem op het systeemvak en de lade opent om hem op te nemen. Hij zit daar na de app-pictogrammen, verschijnt telkens als de lade dat doet en houdt de lade open terwijl het paneel ervan open is. Sleep hem terug naar buiten op de balk om hem terug te zetten.

Als je liever uit een menu kiest, heeft _Weergave > Menubalk_ de positie en kiest _Achtergrond_ hoe de balk wordt getekend: _Ondoorzichtig_, _Glasachtig_ (doorzichtig, met wat erachter zit vervaagd) of _Transparant_.

Dezelfde dingen hebben commando's, wat je wilt voor een [dotfiles](44-dotfiles.md)-opstelling:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Om een widget helemaal toe te voegen of te verwijderen, gebruik je de plug-incommando's. `omarchy plugin list` drukt elke widget af die de shell kent, met de id ervan, en daarna:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## De balk verbergen

`Super + Shift + Space` schakelt de balk uit en weer aan. Panelen en sneltoetsen blijven werken, je krijgt alleen de pixels terug. Het staat ook in het menu onder _Weergave > Menubalk > Verbergen_.

## Het configuratiebestand

Dit alles wordt opgeslagen in `~/.config/omarchy/shell.json`, onder de sleutel `bar`. Hier is een ingekorte versie:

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

Elke widget is één item in een van de vijf layout-arrays en de instellingen ervan staan inline bij dat item. Er is geen apart instellingenbestand en geen subobject `config`. De `format`, `formatAlt` (waar rechtsklikken naartoe doorloopt) en `verticalFormat` van de klok staan allemaal precies daar bij `{ "id": "omarchy.clock" }`.

`center` is het vak in het midden van de balk: alles erin wordt als één groep op het scherm gecentreerd. `centerBegin` en `centerEnd` hangen aan weerszijden van het vak, en zo blijft de klok precies in het midden, ook als het weer en de updatebadge komen en gaan. Zet meer dan één widget in `center` en ze worden samen gecentreerd; laat het leeg en `centerBegin` en `centerEnd` komen samen in het midden van de balk.

Een regel die het waard is om je eigen te maken: **zodra je je eigen `shell.json` hebt, is dat het bestand dat telt**. Totdat je iets aanpast, leest de shell het standaardbestand van Omarchy. Zodra je een widget sleept, `omarchy bar` uitvoert of het bestand zelf bewerkt, is het van jou. Omarchy voegt de standaardwaarden ervan niet samen met jouw bestand, dus nieuwe standaardwidgets in toekomstige Omarchy-releases verschijnen niet automatisch op je balk. `omarchy bar defaults` zet de meegeleverde indeling terug wanneer je een schone lei wilt.

Hetzelfde bestand bevat ook je inactiviteitstijden op het hoogste niveau, buiten de sleutel `bar`. Zie [inactiviteit](16-toggles-idle-screensaver.md#idle).
