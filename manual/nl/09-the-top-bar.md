# De bovenbalk

De strook langs de bovenkant van je scherm is de bovenbalk. Hij toont je werkruimtes, de klok en de status van geluid, netwerk, batterij en de rest, en elk pictogram erop opent een paneel waarin je die dingen verandert. Het is het enige deel van de desktop dat altijd in beeld is, dus het is de moeite waard om te weten wat al die kleine tekens doen.

De bovenbalk is onderdeel van de Omarchy shell, het ene programma dat ook het menu, de meldingen, de pop-ups voor volume en helderheid en het vergrendelscherm tekent. Daarom past hij qua thema perfect bij alles wat er verder is en daarom opent een paneel direct in plaats van een nieuwe app te starten.

## Wat er standaard op staat

De bovenbalk heeft drie secties:

- **Links:** het Omarchy-logo (dat het Omarchy-menu opent) en de werkruimte-indicatoren.
- **Midden:** de status[indicatoren](#indicators), de klok, Elsewhen (een wereldklok), het weer en een Omarchy-updatebadge.
- **Rechts:** het systeemvak (pictogrammen van draaiende apps), de toetsenbordindeling, agents, bluetooth, audio, netwerk, beeldscherm en stroom.

![De linkerkant van de bovenbalk: het Omarchy-logo en de werkruimtenummers](images/top-bar-left.webp)
![Het midden van de bovenbalk: statusindicatoren, de klok, de wereldklok en het weer](images/top-bar-center.webp)

![De rechterkant van de bovenbalk: het systeemvak, daarna agents, bluetooth, audio, beeldscherm, netwerk en stroom](images/top-bar-right.webp)

Een paar daarvan verschijnen alleen als ze iets te melden hebben:

- De toetsenbordindeling verschijnt alleen als je meer dan één indeling of invoermethode hebt geconfigureerd.
- De updatebadge verschijnt alleen als er een Omarchy-update klaarstaat.
- Er verschijnt een camera-widget aan de rechterkant terwijl je webcam in gebruik is, met gamma, contrast en verzadiging voor het beeld.
- Er verschijnt een Shure MV7+ widget aan de rechterkant terwijl die microfoon is aangesloten.

## Rondklikken

Vrijwel elke widget doet iets bij links, rechts en in het midden klikken, en verschillende reageren op scrollen. Dit is het deel dat mensen missen: bij de rechter- en middelste knop zit veel van het goede spul verstopt.

| Widget | Links | Rechts | Midden / scrollen |
| --- | --- | --- | --- |
| Menu | Omarchy-menu | Nieuwe terminal | — |
| Werkruimtes | Focus die werkruimte op deze monitor | — | Scrollen: volgende/vorige werkruimte |
| Klok | Kalenderpop-up | Doorloop het labelformaat | Midden: tijdzonekiezer |
| Wereldklok | Wereldklokpaneel | Vernieuwen | Midden: vernieuwen |
| Weer | Pop-up met weersverwachting | Volledig weer als melding | Midden: vernieuwen |
| Audio | Audiopaneel | Dempen | Midden: paneel · scrollen: volume |
| Microfoon | Dempt de microfoon | — | Midden: audiopaneel · scrollen: invoervolume |
| Netwerk | Netwerkpaneel | — | — |
| Bluetooth | Bluetooth-paneel | Radio in-/uitschakelen | — |
| Beeldscherm | Beeldschermpaneel | — | Scrollen: helderheid |
| Stroom | Stroompaneel | Batterijpercentage in-/uitschakelen | — |
| Media | Afspelen/pauzeren | Pop-up met albumhoes | Midden: volgende · scrollen: vorige/volgende |
| Agents | Agents-paneel | Start je agent | Midden: gebruik vernieuwen |
| Systeemvak | Beweeg erover om de lade te onthullen | Rechts op de chevron om te beheren | — |
| Omarchy-update | Voer de update uit | — | — |

Niet alles in die tabel staat standaard op je bovenbalk. De media-widget (wat er nu speelt, met een scrollende track en artiest) en de microfoonwidget zijn allebei ingebouwd maar staan standaard uit. Voeg ze toe als je ze wilt, zoals beschreven onder [de balk herschikken](#rearranging-the-bar).

## De panelen

Als je op een pictogram op de bovenbalk klikt, opent dat een paneel, een echte pop-up met schuifregelaars, lijsten en toetsenbordnavigatie in plaats van een tooltip. Elk paneel heeft ook een sneltoets, zodat je nooit op een teken van 16 pixels hoeft te mikken:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

Bluetooth, Audio, Display en Power staan ook in het Omarchy-menu onder _Setup > Hardware_, en Wi-Fi onder _Setup > Network_, elk zolang het bijbehorende pictogram op de balk staat.

De panelen zijn geen afleesvensters. Daar doe je het werk echt:

- **Audio** heeft een schuifregelaar voor het hoofdvolume, een kiezer voor het uitvoerapparaat en een mixer per app, zodat je dat ene browsertabblad zachter kunt zetten zonder al het andere aan te raken.
- **Network** scant naar Wi-Fi, toont signaalsterkte, maakt verbinding en laat je een DNS-provider kiezen.
- **Bluetooth** zet je apparaten op een rij met verbinden/verbreken en batterijniveaus. Een nieuw apparaat koppelen wordt behandeld onder [geluid en Bluetooth](#sound-and-bluetooth).
- **Power** toont de lading, grootte en gezondheid van je batterij, en hoeveel batterij de laatste slaapstand heeft verbruikt. Het zet de laatste 24 uur batterijniveau en tijd aan de stroom in een grafiek (beweeg over een uur om te zien wat het heeft verbruikt) naast je scherm-aan-tijd. Het beperkt ook het opladen om de batterij te sparen (met een eenmalige bijvulling tot 100% voor als je reist), en wisselt van stroomprofiel (het onthoudt een aparte keuze voor batterij en AC).
- **Display** toont één beeldscherm tegelijk, met de helderheid, tekstgrootte, schaal, resolutie en vernieuwingsfrequentie ervan. Bij meer dan één scherm toont een kaart eronder ze allemaal in hun relatieve groottes: sleep er een naast een andere om ze te rangschikken, klik rechts op een om hem te draaien, of wissel de hele opstelling tussen Extend en Mirror. Zie [monitors](34-monitors.md) voor meer.
- **Clock** opent een maandrooster met ISO-weeknummers en stappen per maand.
- **World clock** houdt een rij per stad bij, met het weer daar en hoe de dag daar verloopt. Zoeken vindt plaatsen net zo goed als tijdzones, dus Fort Lauderdale is Fort Lauderdale en niet New York. Als de regel bovenaan de verkeerde stad noemt, klik er dan op en zeg waar je bent. Kies ergens in een andere tijdzone en de systeemklok verhuist daar ook naartoe, wat handig is als je reist. Beweeg over een stad en klik op de persoonsknop om te zeggen wie daar woont: gewone namen, of `@` GitHub-handles om hun gezichten mee te nemen.

Elk paneel werkt net zo goed met het toetsenbord als met de muis: de pijltjes bewegen, `Return` activeert, `Tab` stapt naar het naastgelegen paneel en `Esc` sluit.

`Super + Ctrl + 1-9` telt de panelen van links naar rechts in de rechtersectie, en slaat het systeemvak over omdat dat geen eigen paneel heeft. Dus het nummer komt overeen met het pictogram waar je naar zou wijzen.

### Tailscale en Dropbox

Er verschijnen nog twee widgets op de bovenbalk zodra je de bijbehorende service installeert vanuit _Install > Service_, en allebei doen ze meer dan alleen status melden. Zie [commerciële apps & services](22-commercial-apps-services.md) voor de services zelf.

Het **Tailscale**-paneel verbindt en verbreekt je tailnet (het privénetwerk dat Tailscale van je machines maakt), wisselt tussen accounts en kiest een exit node, een machine waar je internetverkeer via naar buiten gaat (je eigen machines en Mullvad-regio's verschijnen allebei in die lijst).

Het doorzoekt ook je machines. Met er een geselecteerd stuurt `s` bestanden ernaartoe via Taildrop, de bestandsoverdracht van Tailscale, wat de snelste manier is om een bestand naar je telefoon of een andere laptop te verplaatsen. `c` kopieert het IP van de machine, `n` de naam en `d` de volledige DNS-naam. Er staat ook een verzendknop op elke machinerij, als je liever klikt. Hetzelfde vanuit de terminal is `omarchy tailscale send <machine> [file...]`. Zie [netwerken](36-networking.md) voor meer.

Het **Dropbox**-paneel regelt het inloggen, toont hoeveel opslag je hebt gebruikt en zet recent gesynchroniseerde bestanden op een rij.

Als je een van beide services verwijdert, gaat de widget weer van de bovenbalk af.

## Geluid en Bluetooth

Twee panelen dekken alles over wat je hoort en wat jou hoort: Audio op `Super + Ctrl + A` en Bluetooth op `Super + Ctrl + B`. Allebei openen ze ook vanuit hun pictogrammen in de bovenbalk.

### Bluetooth-koptelefoons, speakers, muizen en toetsenborden verbinden

1. Zet het apparaat in de koppelmodus. Dat is meestal lang drukken op de aan/uit- of Bluetooth-knop totdat een lampje knippert.
2. Open het Bluetooth-paneel met `Super + Ctrl + B`. Het scant zodra het opent. Als Bluetooth uit staat, zet het dan eerst aan in het paneel.
3. Zoek het apparaat onder _AVAILABLE_ en druk op _Pair_.

Dat is alles. Het apparaat schuift omhoog naar _CONNECTED_, en vanaf dan maakt het vanzelf opnieuw verbinding als het in de buurt wordt ingeschakeld. Het blijft in het paneel onder _PAIRED_ staan terwijl het weg is, waar je het met de hand kunt _Connect_, kunt _Disconnect_, of het kunt _Forget_ om opnieuw te beginnen.

Als het geluid uit de laptop blijft komen nadat de koptelefoon verbinding heeft gemaakt, kies hem dan als uitvoer in het Audio-paneel.

### Kiezen waar geluid vandaan komt en naartoe gaat

Het Audio-paneel heeft drie delen:

- _OUTPUT_ heeft het volume, en elke plek waar geluid naartoe kan: laptopspeakers, koptelefoons, een monitor via HDMI, een Bluetooth-speaker. Klik op een om alles daarheen te sturen, ook wat er al speelt. AirPods met ruisonderdrukking tonen hier ook hun batterij en drie luistermodi: _Noiseless_ sluit de wereld buiten, _Adaptive_ past zich eraan aan en _Transparent_ laat hem binnen.
- _INPUT_ doet hetzelfde voor microfoons.
- _SOURCES_ zet elke app die op dit moment geluid maakt op een rij met een eigen volume, zodat je een browsertabblad of een game zachter kunt zetten zonder de rest aan te raken. Het verschijnt alleen terwijl er iets speelt.

Op het toetsenbord doen de volume- en demptoetsen wat je verwacht, en met `Alt` bij volume omhoog of omlaag ga je in fijnere stappen. `Shift + Mute` springt naar de volgende uitvoer, wat de snelle manier is om tussen speakers en koptelefoon te wisselen. De demptoets voor de microfoon dempt de microfoon.

### Vanuit de terminal

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Of Bluetooth aan is, en wat er verbonden is |
| `omarchy bluetooth on`, `off`, `toggle` | De Bluetooth-radio, onthouden na opnieuw opstarten |
| `omarchy bluetooth scan` | Zoek naar apparaten in de buurt |
| `omarchy bluetooth pair "AirPods Pro"` | Koppel, vertrouw en verbind een apparaat, op naam of adres |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Hetzelfde als de knoppen in het paneel |
| `omarchy audio output switch` | Spring naar de volgende uitvoer |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, of `+1` en `-1` voor fijne stappen |
| `omarchy audio input mute` | Dempt of ontdempt de microfoon |

Als geluid of Bluetooth helemaal stopt met werken, zie dan [probleemoplossing](50-troubleshooting.md).

## Indicatoren

Het kleine cluster in het midden is de indicatorenwidget. Dit zijn statustekens voor modi die je hebt aangezet: niet storen, nachtlicht, een in de wachtrij staande [herinnering](13-reminders.md), een actieve schermopname en wakker blijven, plus rode waarschuwingen terwijl wachtwoordloos sudo of [inloggen zonder wachtwoord](49-security.md#passwordless-login) aan staat. Ze lichten op als de modus actief is en blijven anders uit de weg. Beweeg net naast ze, waar de inactieve zouden zitten, en die verschijnen gedimd, zodat je er op een kunt klikken om hem aan te zetten zonder de sneltoets te kennen. Als je op een actieve klikt, gaat hij weer uit. Er is er nog een die alleen status is: een externe sessie licht rood op terwijl er iemand via gliff met deze machine verbonden is. De modi zelf worden behandeld in [schakelaars](16-toggles-idle-screensaver.md).

Als je liever hebt dat ze altijd zichtbaar zijn, zet dan `alwaysShow` op `true` bij de vermelding `omarchy.indicators` in [het configuratiebestand](#the-config-file). En als je alleen om een paar ervan geeft, zet dan degene die je wilt in `items`: `["Dnd", "Reminder", "NightLight"]`. Je kunt meer dan één indicatorenwidget hebben, zodat verschillende secties verschillende deelverzamelingen kunnen tonen.

## De balk herschikken

Je hoeft geen configuratiebestand te openen om dingen te verplaatsen. Je doet het met de muis:

- **Verplaats de balk.** Pak een leeg stuk van de balk rond het midden en sleep het naar een andere schermrand, en de balk verhuist daarheen. Links, rechts, boven of onder werkt allemaal, en elke widget past zich aan (verticale balken vallen terug op compacte vormen met alleen pictogrammen). Klikken en vasthouden start dezelfde sleepactie.
- **Verander de achtergrond.** Dubbelklik met links op diezelfde lege ruimte om de achtergrond van de balk te doorlopen van transparant naar glazig naar ondoorzichtig.
- **Verplaats een widget.** Sleep een widget om hem opnieuw te ordenen of in een andere sectie te gooien. De andere widgets schuiven uiteen om ruimte te maken waar hij terechtkomt.

Het midden van de balk is een doos: wat erin zit, blijft als één groep gecentreerd, en de widgets aan weerszijden ervan hangen aan de randen. Terwijl je een widget sleept, verschijnt de doos als een omtrek, of als een lijn over de balk als hij leeg is, en je kunt erin of ernaast neerzetten. Als een neerzetactie in de doos zou landen, groeit de doos om de widget op te nemen.

Een widget die je in de buurt wilt hebben maar niet altijd in beeld, kan in de lade van het systeemvak: sleep hem op het systeemvak, en de lade opent om hem op te nemen. Hij zit daar achter de app-pictogrammen, verschijnt telkens als de lade dat doet, en houdt zijn lade open terwijl zijn paneel open is. Sleep hem terug de balk op om hem terug te zetten.

Als je liever uit een menu kiest, heeft _Appearance > Menu Bar_ de positie, en _Background_ kiest hoe de balk wordt getekend: _Opaque_, _Glassy_ (doorzichtig, met wat erachter zit vervaagd), of _Clear_.

Dezelfde dingen hebben commando's, wat je wilt voor een [dotfiles](44-dotfiles.md)-opzet:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Om een widget helemaal toe te voegen of te verwijderen, gebruik je de plugin-commando's. `omarchy plugin list` drukt elke widget af die de shell kent, met het id ervan, en daarna:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## De balk verbergen

`Super + Shift + Space` schakelt de balk uit en weer aan. Panelen en sneltoetsen blijven werken, je krijgt alleen de pixels terug. Het staat ook in het menu onder _Appearance > Menu Bar > Hide_.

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

Elke widget is één vermelding in een van de vijf layout-arrays, en de instellingen ervan staan inline bij die vermelding. Er is geen apart instellingenbestand en geen `config`-subobject. De `format`, `formatAlt` (waar rechts klikken naartoe doorloopt) en `verticalFormat` van de klok staan allemaal precies daar bij `{ "id": "omarchy.clock" }`.

`center` is de doos in het midden van de balk: alles erin wordt als één groep gecentreerd op het scherm. `centerBegin` en `centerEnd` hangen aan weerszijden van de doos, en zo blijft de klok precies in het midden, ook als het weer en de updatebadge komen en gaan. Zet meer dan één widget in `center` en ze worden samen gecentreerd; laat hem leeg en `centerBegin` en `centerEnd` komen samen in het midden van de balk.

Eén regel die het waard is om je eigen te maken: **zodra je je eigen `shell.json` hebt, is dat degene die telt**. Totdat je iets aanpast, leest de shell het standaardbestand van Omarchy. Op het moment dat je een widget sleept, `omarchy bar` uitvoert of het bestand zelf bewerkt, is het van jou. Omarchy voegt zijn standaardwaarden niet samen in jouw bestand, dus nieuwe standaardwidgets in toekomstige Omarchy-releases verschijnen niet automatisch op je balk. `omarchy bar defaults` zet de meegeleverde layout terug wanneer je een schone lei wilt.

Hetzelfde bestand bewaart ook je inactiviteitstijden op het hoogste niveau, buiten de sleutel `bar`. Zie [inactiviteit](16-toggles-idle-screensaver.md#idle).
