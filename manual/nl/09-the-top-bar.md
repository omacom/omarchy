# De bovenbalk

De strook langs de bovenkant van je scherm is de bovenbalk. Hij toont je werkruimtes, de klok en de status van geluid, netwerk, batterij en de rest, en elk pictogram erop opent een paneel waar je die dingen wijzigt. Het is het enige stuk van het bureaublad dat altijd op het scherm staat, dus het is de moeite waard om te weten wat al die kleine tekens doen.

De bovenbalk maakt deel uit van de Omarchy shell, het ene programma dat ook het menu, de meldingen, de popups voor volume en helderheid en het vergrendelscherm tekent. Daarom past hij qua thema perfect bij alles andere en daarom opent een paneel meteen in plaats van een nieuwe app te starten.

## Wat er standaard op staat

De bovenbalk heeft drie secties:

- **Links:** het Omarchy-logo (dat het Omarchy-menu opent) en de werkruimte-indicatoren.
- **Midden:** de status[indicatoren](#indicators), de klok, Elsewhen (een wereldklok), het weer en een Omarchy-updatebadge.
- **Rechts:** het systeemvak (pictogrammen van draaiende apps), de toetsenbordindeling, agents, bluetooth, audio, netwerk, display en stroom.

![De linkerkant van de bovenbalk: het Omarchy-logo en de werkruimtenummers](images/top-bar-left.webp)
![Het midden van de bovenbalk: statusindicatoren, de klok, de wereldklok en het weer](images/top-bar-center.webp)

![De rechterkant van de bovenbalk: het systeemvak, dan agents, bluetooth, audio, display, netwerk en stroom](images/top-bar-right.webp)

Een paar daarvan verschijnen alleen wanneer ze iets te melden hebben:

- De toetsenbordindeling verschijnt alleen als je meer dan één indeling of invoermethode hebt geconfigureerd.
- De updatebadge verschijnt alleen wanneer er een Omarchy-update klaarstaat.
- Een camera-widget verschijnt rechts terwijl je webcam in gebruik is, met gamma, contrast en verzadiging voor het beeld.
- Een Shure MV7+ widget verschijnt rechts terwijl die microfoon is aangesloten.

## Rondklikken

Bijna elke widget doet iets bij links, rechts en midden klikken, en verschillende reageren op scrollen. Dit is het deel dat mensen missen: onder de rechter- en middenknoppen zit veel van het goede spul verstopt.

| Widget | Links | Rechts | Midden / scrollen |
| --- | --- | --- | --- |
| Menu | Omarchy-menu | Nieuwe terminal | — |
| Werkruimtes | Focus die werkruimte op deze monitor | — | Scrollen: volgende/vorige werkruimte |
| Klok | Kalenderpopup | Doorloop de labelindeling | Midden: tijdzonekiezer |
| Wereldklok | Wereldklokpaneel | Vernieuwen | Midden: vernieuwen |
| Weer | Weersverwachtingspopup | Volledig weer als melding | Midden: vernieuwen |
| Audio | Audiopaneel | Dempen | Midden: paneel · scrollen: volume |
| Microfoon | Demp de microfoon | — | Midden: audiopaneel · scrollen: invoervolume |
| Netwerk | Netwerkpaneel | — | — |
| Bluetooth | Bluetooth-paneel | Schakel de radio in/uit | — |
| Display | Display-paneel | — | Scrollen: helderheid |
| Stroom | Stroompaneel | Schakel het batterijpercentage in/uit | — |
| Media | Afspelen/pauzeren | Cover-art-popup | Midden: volgende · scrollen: vorige/volgende |
| Agents | Agents-paneel | Start je agent | Midden: gebruik vernieuwen |
| Systeemvak | Houd de muis erboven om de lade te tonen | Rechts op de chevron om te beheren | — |
| Omarchy-update | Voer de update uit | — | — |

Niet alles in die tabel staat standaard op je bovenbalk. De media-widget (wat er nu speelt, met een scrollende track en artiest) en de microfoonwidget zijn allebei ingebouwd maar staan standaard uit. Voeg ze toe als je ze wilt, zoals beschreven onder [de balk opnieuw indelen](#rearranging-the-bar).

## De panelen

Als je op een pictogram op de bovenbalk klikt, opent dat een paneel, een echte popup met schuifregelaars, lijsten en toetsenbordnavigatie in plaats van een tooltip. Elk paneel heeft ook een sneltoets, zodat je nooit op een teken van 16 pixels hoeft te mikken:

| Sneltoets | Paneel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Netwerk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Stroom |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Wereldklok |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Schakel het n-de paneel in de rechter sectie in/uit |

De panelen zijn geen uitlezingen. Daar doe je het werk echt:

- **Audio** heeft een hoofdvolumeschuifregelaar, een kiezer voor het uitvoerapparaat en een mixer per app, zodat je dat ene browsertabblad zachter kunt zetten zonder al het andere aan te raken.
- **Network** scant naar Wi-Fi, toont signaalsterkte, maakt verbinding en laat je een DNS-provider kiezen.
- **Bluetooth** geeft je apparaten weer met verbinden/verbreken en batterijniveaus. Een nieuw apparaat koppelen wordt behandeld onder [geluid en Bluetooth](#sound-and-bluetooth).
- **Power** toont de lading, grootte en gezondheid van je batterij, en hoeveel batterij de laatste slaapstand heeft verbruikt. Het zet de laatste 24 uur batterijniveau en tijd aan de stroom in een grafiek (houd de muis boven een uur om te zien wat het verbruikte) naast je scherm-aan-tijd. Het beperkt ook het opladen om de batterij te sparen (met een eenmalige bijvulling tot 100% voor wanneer je reist), en wisselt van stroomprofiel (het onthoudt een aparte keuze voor batterij en AC).
- **Display** toont één display tegelijk, met de helderheid, tekstgrootte, schaal, resolutie en vernieuwingsfrequentie ervan. Met meer dan één scherm toont een kaart hieronder ze allemaal in hun relatieve groottes: sleep er een naast een andere om ze te rangschikken, klik met rechts op een om hem te roteren, of schakel de hele opstelling tussen Extend en Mirror. Zie [monitoren](34-monitors.md) voor meer.
- **Clock** opent een maandrooster met ISO-weeknummers en stappen per maand.
- **World clock** houdt een rij per stad bij, met het weer daar en hoe de dag daar verloopt. Zoeken vindt plaatsen net zo goed als tijdzones, dus Fort Lauderdale is Fort Lauderdale en niet New York. Als de regel bovenaan de verkeerde stad noemt, klik er dan op en zeg waar je bent. Kies ergens in een andere tijdzone en de systeemklok verhuist daar ook naartoe, wat handig is wanneer je reist. Houd de muis boven een stad en klik op de persoonsknop om te zeggen wie daar woont: gewone namen, of `@` GitHub-handles om hun gezichten mee te nemen.

Elk paneel accepteert net zo goed het toetsenbord als de muis: de pijlen bewegen, `Return` activeert, `Tab` stapt naar het naburige paneel en `Esc` sluit.

`Super + Ctrl + 1-9` telt panelen van links naar rechts in de rechter sectie, waarbij het systeemvak wordt overgeslagen omdat dat geen eigen paneel heeft. Dus het nummer komt overeen met het pictogram waar je naar zou wijzen.

### Tailscale en Dropbox

Twee extra widgets verschijnen pas op de bovenbalk zodra je de bijpassende service installeert vanuit _Install > Service_, en allebei doen ze meer dan status rapporteren. Zie [commerciële apps en services](22-commercial-apps-services.md) voor de services zelf.

Het **Tailscale**-paneel verbindt en verbreekt je tailnet (het private netwerk dat Tailscale van je machines maakt), wisselt tussen accounts en kiest een exit node, een machine waar je internetverkeer via naar buiten gaat (je eigen machines en Mullvad-regio's verschijnen allebei in die lijst).

Het bladert ook door je machines. Met er een geselecteerd stuurt `s` bestanden ernaartoe via Taildrop, de bestandsoverdracht van Tailscale, wat de snelste manier is om een bestand naar je telefoon of een andere laptop te verplaatsen. `c` kopieert het IP van de machine, `n` de naam ervan en `d` de volledige DNS-naam ervan. Er staat ook een verzendknop op elke machinerij, als je liever klikt. Hetzelfde vanuit de terminal is `omarchy tailscale send <machine> [file...]`. Zie [netwerken](36-networking.md) voor meer.

Het **Dropbox**-paneel regelt het inloggen, toont hoeveel opslag je hebt gebruikt en geeft recent gesynchroniseerde bestanden weer.

Als je een van beide services verwijdert, gaat de widget ervan weer van de bovenbalk af.

## Geluid en Bluetooth

Twee panelen dekken alles over wat je hoort en wat jou hoort: Audio op `Super + Ctrl + A` en Bluetooth op `Super + Ctrl + B`. Allebei openen ze ook vanuit hun pictogrammen in de bovenbalk.

### Bluetooth-koptelefoons, -speakers, -muizen en -toetsenborden verbinden

1. Zet het apparaat in de koppelmodus. Dat is meestal een lange druk op de aan/uit-knop of Bluetooth-knop totdat een lampje knippert.
2. Open het Bluetooth-paneel met `Super + Ctrl + B`. Het scant zodra het opent. Als Bluetooth uitstaat, zet het dan eerst aan in het paneel.
3. Zoek het apparaat onder _AVAILABLE_ en klik op _Pair_.

Dat is het. Het apparaat schuift omhoog naar _CONNECTED_, en vanaf dan maakt het vanzelf opnieuw verbinding wanneer het in de buurt wordt ingeschakeld. Terwijl het weg is, blijft het in het paneel onder _PAIRED_ staan, waar je het met de hand kunt _Connect_, het kunt _Disconnect_, of het kunt _Forget_ om opnieuw te beginnen.

Als het geluid uit de laptop blijft komen nadat de koptelefoon verbinding heeft gemaakt, kies hem dan als uitvoer in het Audio-paneel.

### Kiezen waar geluid vandaan komt en naartoe gaat

Het Audio-paneel heeft drie delen:

- _OUTPUT_ heeft het volume, en elke plek waar geluid naartoe kan: laptopspeakers, koptelefoon, een monitor via HDMI, een Bluetooth-speaker. Klik op een om alles daarheen te sturen, inclusief wat er al speelt.
- _INPUT_ doet hetzelfde voor microfoons.
- _SOURCES_ geeft elke app weer die op dit moment geluid maakt met een eigen volume, zodat je één browsertabblad of een game zachter kunt zetten zonder de rest aan te raken. Het verschijnt alleen terwijl er iets speelt.

Op het toetsenbord doen de volume- en demptoetsen wat je zou verwachten, en `Alt` met volume omhoog of omlaag beweegt in fijnere stappen. `Shift + Mute` springt naar de volgende uitvoer, wat de snelle manier is om tussen speakers en koptelefoon te wisselen. De microfoondemptoets dempt de microfoon.

### Vanuit de terminal

| Commando | Wat het doet |
| --- | --- |
| `omarchy bluetooth status` | Of Bluetooth aanstaat, en wat er verbonden is |
| `omarchy bluetooth on`, `off`, `toggle` | De Bluetooth-radio, onthouden over herstarts heen |
| `omarchy bluetooth scan` | Zoeken naar apparaten in de buurt |
| `omarchy bluetooth pair "AirPods Pro"` | Een apparaat koppelen, vertrouwen en verbinden, op naam of adres |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Hetzelfde als de knoppen van het paneel |
| `omarchy audio output switch` | Spring naar de volgende uitvoer |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, of `+1` en `-1` voor fijne stappen |
| `omarchy audio input mute` | Demp de microfoon of haal de demping eraf |

Als geluid of Bluetooth helemaal stopt met werken, zie [probleemoplossing](50-troubleshooting.md).

## Indicatoren

Het kleine cluster in het midden is de indicatorenwidget. Dit zijn status­tekens voor modi die je hebt aangezet: niet storen, nachtlicht, een in de wachtrij staande [herinnering](13-reminders.md), een actieve schermopname en wakker blijven, plus rode waarschuwingen terwijl passwordless sudo of [inloggen zonder wachtwoord](49-security.md#passwordless-login) aanstaat. Ze lichten op wanneer de modus actief is en blijven anders uit de weg. Houd de muis net naast ze, waar de inactieve zouden zitten, en die vervagen gedimd in beeld, zodat je er op een kunt klikken om hem aan te zetten zonder de sneltoets ervan te kennen. Als je op een actieve klikt, gaat hij weer uit. Nog een is alleen status: een externe sessie licht rood op terwijl iemand via gliff met deze machine is verbonden. De modi zelf worden behandeld in [schakelaars](16-toggles-idle-screensaver.md).

Als je liever hebt dat ze altijd zichtbaar zijn, zet `alwaysShow` dan op `true` op het `omarchy.indicators`-item in [het configuratiebestand](#the-config-file). En als je alleen om sommige ervan geeft, zet dan degene die je wilt in `items`: `["Dnd", "Reminder", "NightLight"]`. Je kunt meer dan één indicatorenwidget hebben, zodat verschillende secties verschillende subsets kunnen tonen.

## De balk opnieuw indelen

Je hoeft geen configuratiebestand te openen om dingen te verplaatsen. Je doet het met de muis:

- **Verplaats de balk.** Pak een leeg stukje van de balk rond het midden en sleep het naar een andere schermrand, en de balk verhuist daarheen. Links, rechts, boven of onder werken allemaal, en elke widget past zich aan (verticale balken vallen terug op compacte vormen met alleen pictogrammen). Klikken-en-vasthouden start dezelfde sleepbeweging.
- **Verander de achtergrond ervan.** Dubbelklik met links op diezelfde lege ruimte om de achtergrond van de balk te doorlopen van transparant naar glazig naar ondoorzichtig.
- **Verplaats een widget.** Sleep een widget om hem opnieuw te ordenen of hem in een andere sectie te gooien. De andere widgets schuiven uiteen om ruimte te maken waar hij zal landen.

Het midden van de balk is een doos: wat erin zit, blijft als één groep gecentreerd, en de widgets aan weerszijden ervan hangen aan de randen ervan. Terwijl je een widget sleept, verschijnt de doos als een omtrek, of een lijn over de balk wanneer hij leeg is, en je kunt erin laten vallen of ernaast. Wanneer een drop in de doos zou landen, groeit de doos om de widget erin op te nemen.

Een widget die je in de buurt wilt hebben maar niet altijd in beeld, kan in de lade van het systeemvak: sleep hem op het systeemvak, en de lade opent om hem op te nemen. Hij zit daar achter de app-pictogrammen, verschijnt telkens wanneer de lade dat doet, en houdt zijn lade open terwijl zijn paneel omhoog staat. Sleep hem terug naar buiten op de balk om hem terug te zetten.

Als je liever uit een menu kiest, heeft _Appearance > Menu Bar_ de positie, en _Bar Background_ kiest hoe de balk wordt getekend: _Opaque Bar_, _Glassy Bar_ (doorzichtig, met wat erachter zit vervaagd), of _Clear Bar_.

Dezelfde dingen hebben commando's, wat is wat je wilt voor een [dotfiles](44-dotfiles.md)-opstelling:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Om een widget helemaal toe te voegen of te verwijderen, gebruik je de plugin-commando's. `omarchy plugin list` drukt elke widget af die de shell kent met het id ervan, en daarna:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## De balk verbergen

`Super + Shift + Space` schakelt de balk uit en weer in. Panelen en sneltoetsen blijven werken, je krijgt alleen de pixels terug. Het staat ook in het menu onder _Appearance > Menu Bar > Hide Bar_.

## Het configuratiebestand

Dit alles wordt opgeslagen in `~/.config/omarchy/shell.json`, onder de `bar`-sleutel. Hier is een ingekorte versie:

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

Elke widget is één item in een van de vijf layout-arrays, en de instellingen ervan staan inline op dat item. Er is geen apart instellingenbestand en geen `config`-subobject. De `format`, `formatAlt` (waar rechts klikken naartoe doorloopt) en `verticalFormat` van de klok staan allemaal precies daar op `{ "id": "omarchy.clock" }`.

`center` is de doos in het midden van de balk: alles erin wordt als één groep op het scherm gecentreerd. `centerBegin` en `centerEnd` hangen aan weerszijden van de doos, wat is hoe de klok precies in het midden blijft zelfs wanneer het weer en de updatebadge komen en gaan. Zet meer dan één widget in `center` en ze worden samen gecentreerd; laat hem leeg en `centerBegin` en `centerEnd` komen in het midden van de balk bij elkaar.

Eén regel die de moeite waard is om je eigen te maken: **zodra je je eigen `shell.json` hebt, is dat degene die telt**. Totdat je iets aanpast, leest de shell het standaardbestand van Omarchy. Op het moment dat je een widget sleept, `omarchy bar` uitvoert of het bestand zelf bewerkt, is het van jou. Omarchy voegt zijn standaarden niet samen in jouw bestand, dus nieuwe standaardwidgets in toekomstige Omarchy-releases verschijnen niet automatisch op je balk. `omarchy bar defaults` zet de meegeleverde indeling terug telkens wanneer je een schone lei wilt.

Hetzelfde bestand bevat ook je inactiviteitstimings op het hoogste niveau, buiten de `bar`-sleutel. Zie [inactiviteit](16-toggles-idle-screensaver.md#idle).
