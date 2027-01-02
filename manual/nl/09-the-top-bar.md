# De bovenbalk

De strook langs de bovenkant van je scherm is de bovenbalk. Hij toont je werkruimtes, de klok en de status van geluid, netwerk, batterij en de rest, en elk pictogram erop opent een paneel waar je die dingen aanpast. Het is het enige stuk van de desktop dat altijd in beeld is, dus het is de moeite waard om te weten wat al die kleine tekens doen.

De bovenbalk maakt deel uit van de Omarchy-shell, het ene programma dat ook het menu, de meldingen, de pop-ups voor volume en helderheid en het vergrendelscherm tekent. Daarom past hij qua thema perfect bij alles eromheen en daarom opent een paneel meteen in plaats van een nieuwe app te starten.

## Wat er standaard op staat

De bovenbalk heeft drie secties:

- **Links:** het Omarchy-logo (dat het Omarchy-menu opent) en de indicatoren voor de werkruimtes.
- **Midden:** de status[indicatoren](#indicators), de klok, Elsewhen (een wereldklok), het weer en een badge voor Omarchy-updates.
- **Rechts:** het systeemvak (pictogrammen van draaiende apps), de toetsenbordindeling, agenten, bluetooth, audio, netwerk, beeldscherm en energie. Wanneer meerdere mensen [de computer delen](49-security.md#sharing-a-computer), staat er aan het einde een pictogram om tussen hen te wisselen.

![Links op de bovenbalk: het Omarchy-logo en de nummers van de werkruimtes](images/top-bar-left.webp)
![Het midden van de bovenbalk: statusindicatoren, de klok, de wereldklok en het weer](images/top-bar-center.webp)

![Rechts op de bovenbalk: het systeemvak, dan agenten, bluetooth, audio, beeldscherm, netwerk en energie](images/top-bar-right.webp)

Een paar daarvan verschijnen alleen wanneer ze iets te melden hebben:

- De toetsenbordindeling verschijnt alleen als je meer dan één indeling of invoermethode hebt geconfigureerd.
- De updatebadge verschijnt alleen wanneer er een Omarchy-update klaarstaat.
- Er verschijnt een camerawidget rechts terwijl je webcam in gebruik is, met gamma, contrast en verzadiging voor het beeld.
- Er verschijnt een Shure MV7+-widget rechts terwijl die microfoon is aangesloten.

## Rondklikken

Bijna elke widget doet iets bij links klikken, rechts klikken en met de middelste knop klikken, en verschillende reageren op scrollen. Dit is het deel dat mensen missen: onder de rechter- en middelste knop zit veel van het goede spul verstopt.

| Widget | Links | Rechts | Midden / scrollen |
| --- | --- | --- | --- |
| Menu | Omarchy-menu | Nieuwe terminal | — |
| Werkruimtes | Geef die werkruimte focus op deze monitor | — | Scrollen: volgende/vorige werkruimte |
| Klok | Kalenderpop-up | Doorloop de labelformaten | Midden: tijdzonekiezer |
| Wereldklok | Wereldklokpaneel | Verversen | Midden: verversen |
| Weer | Pop-up met weersverwachting | Volledige weer als melding | Midden: verversen |
| Audio | Audiopaneel | Dempen | Midden: paneel · scrollen: volume |
| Microfoon | Demp de microfoon | — | Midden: audiopaneel · scrollen: invoervolume |
| Netwerk | Netwerkpaneel | — | — |
| Bluetooth | Bluetooth-paneel | Schakel de radio in/uit | — |
| Beeldscherm | Beeldschermpaneel | — | Scrollen: helderheid |
| Energie | Energiepaneel | Schakel het batterijpercentage in/uit | — |
| Media | Afspelen/pauzeren | Pop-up met hoesafbeelding | Midden: volgende · scrollen: vorige/volgende |
| Agenten | Agentenpaneel | Start je agent | Midden: ververs verbruik |
| Systeemvak | Beweeg eroverheen om de lade te openen | Rechtsklik op de pijl om te beheren | — |
| Omarchy-update | Voer de update uit | — | — |

Niet alles in die tabel staat standaard op je bovenbalk. De mediawidget (wat er nu speelt, met een scrollende track en artiest) en de microfoonwidget zijn allebei ingebouwd maar staan standaard uit. Voeg ze toe als je ze wilt, zoals beschreven onder [de balk opnieuw indelen](#rearranging-the-bar).

## De panelen

Klikken op een pictogram op de bovenbalk opent een paneel, en dat is een echte pop-up met schuifregelaars, lijsten en toetsenbordnavigatie in plaats van een tooltip. Elk paneel heeft ook een sneltoets, zodat je nooit op een tekentje van 16 pixels hoeft te mikken:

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

De panelen zijn geen afleesschermen. Daar doe je juist echt het werk:

- **Audio** heeft een hoofdvolumeregelaar, een kiezer voor het uitvoerapparaat en een mixer per app, zodat je die ene browsertab zachter kunt zetten zonder de rest aan te raken.
- **Network** scant naar Wi-Fi, toont de signaalsterkte, maakt verbinding en laat je een DNS-provider kiezen.
- **Bluetooth** zet je apparaten op een rij met verbinden/verbreken en batterijniveaus. Een nieuw apparaat koppelen wordt behandeld onder [geluid en Bluetooth](#sound-and-bluetooth).
- **Power** toont de lading, de grootte en de gezondheid van je batterij, en hoeveel batterij de laatste slaapstand heeft gebruikt. Het zet de laatste 24 uur aan batterijniveau en tijd op netstroom in een grafiek (beweeg over een uur om te zien wat het heeft gebruikt), naast je scherm-aan-tijd. Het beperkt ook het opladen om de batterij te sparen (met een eenmalige bijvulling tot 100% voor wanneer je reist), en wisselt van energieprofiel (het onthoudt een aparte keuze voor batterij en AC).
- **Display** toont één beeldscherm tegelijk, met de helderheid, tekstgrootte, schaal, resolutie en verversingssnelheid ervan. Met meer dan één scherm toont een kaart eronder ze allemaal in hun relatieve groottes: sleep er een naast een ander om ze te rangschikken, rechtsklik op een om hem te draaien, of zet de hele opstelling om tussen Extend en Mirror. Zie [monitoren](34-monitors.md) voor meer.
- **Clock** opent een maandrooster met ISO-weeknummers en stappen per maand.
- **World clock** houdt een rij per stad bij, met het weer daar en hoe de dag daar verloopt. Zoeken vindt plaatsen net als tijdzones, dus Fort Lauderdale is Fort Lauderdale en niet New York. Als de regel bovenaan de verkeerde stad noemt, klik je erop en zeg je waar je bent. Kies ergens in een andere tijdzone en de systeemklok verhuist daar ook naartoe, wat handig is wanneer je reist. Beweeg over een stad en klik op de persoonsknop om te zeggen wie daar woont: gewone namen, of `@` GitHub-handles om hun gezichten mee te nemen.

Elk paneel werkt met het toetsenbord net als met de muis: de pijltjes bewegen, `Return` activeert, `Tab` stapt naar het naastgelegen paneel en `Esc` sluit.

`Super + Ctrl + 1-9` telt de panelen van links naar rechts in de rechter sectie, en slaat het systeemvak over omdat dat geen eigen paneel heeft. Het nummer komt dus overeen met het pictogram waar je naar zou wijzen.

### Tailscale en Dropbox

Twee widgets verschijnen pas op de bovenbalk zodra je de bijbehorende service installeert vanuit _Install > Service_, en allebei doen ze meer dan alleen status rapporteren. Zie [commerciële apps en services](22-commercial-apps-services.md) voor de services zelf.

Het **Tailscale**-paneel verbindt je tailnet en verbreekt de verbinding ermee (het privénetwerk dat Tailscale van je machines maakt), wisselt tussen accounts en kiest een exit node, een machine waar je internetverkeer door naar buiten gaat (je eigen machines en Mullvad-regio's staan allebei in die lijst).

Het bladert ook door je machines. Met er een geselecteerd stuurt `s` er bestanden naartoe via Taildrop, de bestandsoverdracht van Tailscale, wat de snelste manier is om een bestand naar je telefoon of een andere laptop te verplaatsen. `c` kopieert het IP van de machine, `n` de naam ervan en `d` de volledige DNS-naam ervan. Er staat ook een verzendknop op elke machinerij, als je liever klikt. Hetzelfde vanuit de terminal is `omarchy tailscale send <machine> [file...]`. Zie [netwerken](36-networking.md) voor meer.

Het **Dropbox**-paneel regelt het inloggen, toont hoeveel opslag je hebt gebruikt en zet recent gesynchroniseerde bestanden op een rij.

Een van beide services verwijderen haalt de bijbehorende widget weer van de bovenbalk.

## Geluid en Bluetooth

Twee panelen dekken alles over wat je hoort en wat jou hoort: Audio op `Super + Ctrl + A` en Bluetooth op `Super + Ctrl + B`. Allebei openen ze ook vanuit hun pictogrammen in de bovenbalk.

### Bluetooth-koptelefoons, -speakers, -muizen en -toetsenborden verbinden

1. Zet het apparaat in de koppelmodus. Dat is meestal lang drukken op de aan/uit- of Bluetooth-knop tot er een lampje knippert.
2. Open het Bluetooth-paneel met `Super + Ctrl + B`. Het scant zodra het opent. Als Bluetooth uit staat, zet je het eerst aan in het paneel.
3. Zoek het apparaat onder _AVAILABLE_ en druk op _Pair_.

Dat is het. Het apparaat schuift omhoog naar _CONNECTED_, en vanaf dan verbindt het vanzelf opnieuw wanneer het in de buurt wordt aangezet. Het blijft in het paneel onder _PAIRED_ staan terwijl het weg is, waar je het met de hand kunt _Connect_-en, _Disconnect_-en, of _Forget_-en om opnieuw te beginnen.

Als het geluid uit de laptop blijft komen nadat de koptelefoon is verbonden, kies je hem als uitvoer in het Audio-paneel.

### Kiezen waar geluid vandaan komt en naartoe gaat

Het Audio-paneel heeft drie delen:

- _OUTPUT_ heeft het volume, en elke plek waar geluid naartoe kan: laptopspeakers, koptelefoon, een monitor via HDMI, een Bluetooth-speaker. Klik op een om alles daarheen te sturen, ook wat al speelt. AirPods met ruisonderdrukking tonen hier ook hun batterij en drie luistermodi: _Noiseless_ sluit de wereld buiten, _Adaptive_ past zich eraan aan en _Transparent_ laat hem binnen.
- _INPUT_ doet hetzelfde voor microfoons.
- _SOURCES_ zet elke app die op dit moment geluid maakt op een rij met een eigen volume, zodat je een browsertab of een game zachter kunt zetten zonder de rest aan te raken. Het verschijnt alleen terwijl er iets speelt.

Op het toetsenbord doen de volume- en demptoetsen wat je zou verwachten, en `Alt` met volume omhoog of omlaag beweegt in fijnere stappen. `Shift + Mute` springt naar de volgende uitvoer, wat de snelle manier is om tussen speakers en koptelefoon te wisselen. De microfoondemtoets dempt de microfoon.

### Vanuit de terminal

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Of Bluetooth aan staat, en wat er verbonden is |
| `omarchy bluetooth on`, `off`, `toggle` | De Bluetooth-radio, onthouden over herstarts heen |
| `omarchy bluetooth scan` | Zoek naar apparaten in de buurt |
| `omarchy bluetooth pair "AirPods Pro"` | Koppel, vertrouw en verbind een apparaat, op naam of adres |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Hetzelfde als de knoppen in het paneel |
| `omarchy audio output switch` | Spring naar de volgende uitvoer |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, of `+1` en `-1` voor fijne stappen |
| `omarchy audio input mute` | Demp de microfoon of hef het dempen op |

Als geluid of Bluetooth helemaal stopt met werken, zie [probleemoplossing](50-troubleshooting.md).

## Indicatoren

Het kleine cluster in het midden is de indicatorenwidget. Dit zijn statustekens voor modi die je hebt aangezet: niet storen, nachtlicht, een [herinnering](13-reminders.md) in de wachtrij, een actieve schermopname en wakker blijven, plus waarschuwingen, rood in de meeste thema's, terwijl sudo zonder wachtwoord of [inloggen zonder wachtwoord](49-security.md#passwordless-login) aan staat. Ze lichten op wanneer de modus actief is en blijven anders uit de weg. Beweeg net naast ze, waar de inactieve zouden zitten, en die vervagen gedimd in beeld, zodat je er een kunt aanklikken om hem aan te zetten zonder de sneltoets te kennen. Klikken op een actieve zet hem weer uit. Er is er nog een die alleen status is: een externe sessie licht rood op terwijl iemand via gliff met deze machine is verbonden. De modi zelf worden behandeld in [schakelaars](16-toggles-idle-screensaver.md).

Terwijl [Omarchy Dictation](15-text-extraction-dictation.md) luistert, verschijnt er een microfoon in de balk. Klik erop om de opname te stoppen en de tekst te plakken.

Als je liever hebt dat ze altijd zichtbaar zijn, zet je `alwaysShow` op `true` bij de `omarchy.indicators`-vermelding in [het configuratiebestand](#the-config-file). En als je maar om een paar ervan geeft, zet je de gewenste in `items`: `["Dnd", "Reminder", "NightLight"]`. Je kunt meer dan één indicatorenwidget hebben, zodat verschillende secties verschillende subsets kunnen tonen.

## De balk opnieuw indelen

Je hoeft geen configuratiebestand te openen om dingen te verplaatsen. Je doet het met de muis:

- **Verplaats de balk.** Pak een leeg stuk van de balk rond het midden en sleep het naar een andere schermrand, en de balk verhuist daarheen. Links, rechts, boven of onder werkt allemaal, en elke widget past zich aan (verticale balken vallen terug op compacte vormen met alleen pictogrammen). Klikken-en-vasthouden start dezelfde sleepactie.
- **Verander de achtergrond ervan.** Dubbelklik met links op diezelfde lege ruimte om de achtergrond van de balk te laten doorlopen van transparant naar glazig naar ondoorzichtig.
- **Verplaats een widget.** Sleep een widget om hem opnieuw te ordenen of hem in een andere sectie te gooien. De andere widgets schuiven uit elkaar om ruimte te maken waar hij gaat landen.

Het midden van de balk is een doos: wat erin zit blijft als één groep gecentreerd, en de widgets aan weerszijden ervan hangen aan de randen ervan. Terwijl je een widget sleept, toont de doos zich als een omtrek, of als een lijn over de balk wanneer hij leeg is, en je kunt erin of ernaast neerzetten. Wanneer een neerzetactie in de doos zou landen, groeit de doos om de widget erin op te nemen.

Een widget die je in de buurt wilt hebben maar niet altijd in beeld kunt in de lade van het systeemvak gaan: sleep hem op het systeemvak, en de lade opent om hem op te nemen. Hij zit daar achter de apppictogrammen, verschijnt telkens wanneer de lade dat doet, en houdt zijn lade open terwijl zijn paneel omhoog is. Sleep hem terug naar buiten op de balk om hem terug te zetten.

Als je liever uit een menu kiest, heeft _Appearance > Menu Bar_ de positie, en _Background_ kiest hoe de balk wordt getekend: _Opaque_, _Glassy_ (doorzichtig, met wat erachter zit vervaagd), of _Clear_.

Dezelfde dingen hebben commando's, wat je wilt voor een [dotfiles](44-dotfiles.md)-opstelling:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Om een widget helemaal toe te voegen of te verwijderen, gebruik je de plugincommando's. `omarchy plugin list` drukt elke widget af die de shell kent, met het id ervan, en daarna:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Een taakbalk of een menubalk

Drie widgets zijn er nog meer ingebouwd en staan standaard uit, voor een balk die werkt als die op de computer waar je vandaan kwam. Ze tonen op een balk langs de boven- of onderkant.

| Widget | Wat het is | Zet hem aan |
| --- | --- | --- |
| Vensterlijst | De vensters van de werkruimte op pictogram en titel. Klik op een om hem focus te geven, of om degene waarin je zit te minimaliseren; middenklik sluit hem | `omarchy plugin enable omarchy.window-list` |
| Menubalk | Menu's voor de app waarin je zit en de vensters ervan, en een voor het systeem wanneer het Omarchy-menu niet op de balk staat | `omarchy plugin enable omarchy.menu-bar` |
| Schermtitel | De Omarchy-versie en het geheugen dat vrij is | `omarchy plugin enable omarchy.screen-title` |

De vensterlijst en de menubalk halen ook geminimaliseerde vensters terug. Zonder een van beide komt een dock dat uit staat tevoorschijn terwijl een venster geminimaliseerd is.

Het Omarchy-menu kan een woord naast zijn logo dragen, zoals Start:

```bash
omarchy bar set omarchy.menu label Start
```

Het menu opent in het midden van het scherm. Om het in plaats daarvan tegen zijn knop aan te laten openen, zoals een startmenu doet:

```bash
omarchy bar set omarchy.menu attached true --json
```

## De balk verbergen

`Super + Shift + Space` zet de balk uit en weer aan. Panelen en sneltoetsen blijven werken, je krijgt alleen de pixels terug. Het staat ook in het menu onder _Appearance > Menu Bar > Hide_.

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

Elke widget is één vermelding in een van de vijf layout-arrays, en de instellingen ervan staan inline op die vermelding. Er is geen apart instellingenbestand en geen `config`-subobject. De `format`, `formatAlt` (waar rechts klikken naartoe doorloopt) en `verticalFormat` van de klok staan allemaal precies daar op `{ "id": "omarchy.clock" }`.

`center` is de doos in het midden van de balk: alles erin wordt als één groep op het scherm gecentreerd. `centerBegin` en `centerEnd` hangen aan weerszijden van de doos, en zo blijft de klok precies in het midden, ook terwijl het weer en de updatebadge komen en gaan. Zet meer dan één widget in `center` en ze worden samen gecentreerd; laat hem leeg en `centerBegin` en `centerEnd` komen elkaar tegen in het midden van de balk.

Eén regel die de moeite waard is om je eigen te maken: **zodra je je eigen `shell.json` hebt, is dat degene die telt**. Totdat je iets aanpast, leest de shell het standaardbestand van Omarchy. Op het moment dat je een widget sleept, `omarchy bar` uitvoert of het bestand zelf bewerkt, is hij van jou. Omarchy voegt zijn standaardwaarden niet samen in jouw bestand, dus nieuwe standaardwidgets in toekomstige Omarchy-releases verschijnen niet automatisch op je balk. `omarchy bar defaults` zet de meegeleverde indeling terug wanneer je een schone lei wilt.

Hetzelfde bestand bewaart ook je inactiviteitstijden op het hoogste niveau, buiten de `bar`-sleutel. Zie [inactiviteit](16-toggles-idle-screensaver.md#idle).
