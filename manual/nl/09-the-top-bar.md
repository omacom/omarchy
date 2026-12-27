# De bovenbalk

De strook langs de bovenkant van je scherm is de bovenbalk. Hij toont je werkruimtes, de klok en de status van geluid, netwerk, batterij en de rest, en elk pictogram erop opent een paneel waar je die dingen wijzigt. Het is het enige deel van de desktop dat altijd op het scherm staat, dus het is de moeite waard om te weten wat al die kleine tekens doen.

De bovenbalk is onderdeel van de Omarchy-shell, het enige programma dat ook het menu, de meldingen, de pop-ups voor volume en helderheid en het vergrendelscherm tekent. Daarom past hij perfect bij alles eromheen en opent een paneel direct in plaats van een nieuwe app te starten.

## Wat er standaard op staat

De bovenbalk heeft drie secties:

- **Links:** het Omarchy-logo (dat het Omarchy-menu opent) en de werkruimte-indicatoren.
- **Midden:** de status[indicatoren](#indicators), de klok, Elsewhen (een wereldklok), het weer en een Omarchy-updatebadge.
- **Rechts:** het systeemvak (pictogrammen van actieve apps), de toetsenbordindeling, agents, bluetooth, audio, netwerk, beeldscherm en stroom.

![De linkerkant van de bovenbalk: het Omarchy-logo en de werkruimtenummers](images/top-bar-left.webp)
![Het midden van de bovenbalk: statusindicatoren, de klok, de wereldklok en het weer](images/top-bar-center.webp)

![De rechterkant van de bovenbalk: het systeemvak, dan agents, bluetooth, audio, beeldscherm, netwerk en stroom](images/top-bar-right.webp)

Een paar daarvan verschijnen alleen wanneer ze iets te zeggen hebben:

- De toetsenbordindeling verschijnt alleen als je meer dan één indeling of invoermethode hebt geconfigureerd.
- De updatebadge verschijnt alleen wanneer er een Omarchy-update op je wacht.
- Er verschijnt rechts een camerawidget terwijl je webcam in gebruik is, met gamma, contrast en verzadiging voor het beeld ervan.
- Er verschijnt rechts een Shure MV7+-widget terwijl die microfoon is aangesloten.

## Rondklikken

Bijna elke widget doet iets bij klikken met links, rechts en de middelste knop, en verschillende reageren op scrollen. Dit is het deel dat mensen missen: achter de rechter- en middelste knop verbergt zich veel van het goede spul.

| Widget | Links | Rechts | Midden / scrollen |
| --- | --- | --- | --- |
| Menu | Omarchy-menu | Nieuwe terminal | — |
| Workspaces | Focus die werkruimte op deze monitor | — | Scrollen: volgende/vorige werkruimte |
| Clock | Pop-up met kalender | Doorloop de labelformaten | Midden: tijdzonekiezer |
| World clock | Paneel met wereldklok | Vernieuwen | Midden: vernieuwen |
| Weather | Pop-up met voorspelling | Volledig weer als een melding | Midden: vernieuwen |
| Audio | Audiopaneel | Dempen | Midden: paneel · scrollen: volume |
| Microphone | Dempt de microfoon | — | Midden: audiopaneel · scrollen: invoervolume |
| Network | Netwerkpaneel | — | — |
| Bluetooth | Bluetooth-paneel | Schakel de radio in/uit | — |
| Display | Beeldschermpaneel | — | Scrollen: helderheid |
| Power | Stroompaneel | Schakel het batterijpercentage in/uit | — |
| Media | Afspelen/pauzeren | Pop-up met albumhoes | Midden: volgende · scrollen: vorige/volgende |
| Agents | Agents-paneel | Start je agent | Midden: gebruik vernieuwen |
| Tray | Beweeg erover om de lade te onthullen | Klik rechts op de pijl om te beheren | — |
| Omarchy update | Voer de update uit | — | — |

Niet alles in die tabel staat standaard op je bovenbalk. De mediawidget (wat er nu speelt, met een scrollende track en artiest) en de microfoonwidget zijn beide ingebouwd maar standaard uitgeschakeld. Voeg ze toe als je ze wilt, zoals beschreven onder [de balk herschikken](#rearranging-the-bar).

## De panelen

Als je op een pictogram op de bovenbalk klikt, opent er een paneel, een echte pop-up met schuifregelaars, lijsten en toetsenbordnavigatie in plaats van een tooltip. Elk paneel heeft ook een sneltoets, zodat je nooit op een teken van 16 pixels hoeft te mikken:

| Sneltoets | Paneel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Schakel het nde paneel in de rechtersectie in/uit |

Bluetooth, Audio, Display en Power staan ook in het Omarchy-menu onder _Setup > Hardware_, en Wi-Fi onder _Setup > Network_, elk zolang het bijbehorende pictogram op de balk staat.

De panelen zijn geen uitlezingen. Daar doe je juist echt het werk:

- **Audio** heeft een hoofdvolumeschuifregelaar, een kiezer voor uitvoerapparaten en een mixer per app, zodat je die ene browsertab zachter kunt zetten zonder al het andere aan te raken.
- **Network** scant naar Wi-Fi, toont signaalsterkte, maakt verbinding en laat je een DNS-provider kiezen.
- **Bluetooth** geeft je apparaten weer met verbinden/verbreken en batterijniveaus. Een nieuw apparaat koppelen wordt behandeld onder [geluid en Bluetooth](#sound-and-bluetooth).
- **Power** toont de lading, grootte en gezondheid van je batterij, en hoeveel batterij de laatste slaapstand heeft gebruikt. Het zet de afgelopen 24 uur aan batterijniveau en tijd aan de stroom in een grafiek (beweeg over een uur om te zien wat het heeft gebruikt) naast je scherm-aan-tijd. Het beperkt ook het opladen om de batterij te sparen (met een eenmalige bijvulling tot 100% voor wanneer je reist), en wisselt van stroomprofiel (het onthoudt een aparte keuze voor batterij en AC).
- **Display** toont één beeldscherm tegelijk, met de helderheid, tekstgrootte, schaal, resolutie en vernieuwingsfrequentie ervan. Met meer dan één scherm toont een kaart hieronder ze allemaal in hun relatieve groottes: sleep er een naast een andere om ze te rangschikken, klik met de rechtermuisknop op een scherm om het te draaien, of wissel de hele opstelling tussen Extend en Mirror. Zie [monitoren](34-monitors.md) voor meer.
- **Clock** opent een maandrooster met ISO-weeknummers en stappen per maand.
- **World clock** houdt een rij per stad bij, met het weer daar en hoe de dag daar verloopt. Zoeken vindt zowel plaatsen als tijdzones, dus Fort Lauderdale is Fort Lauderdale en niet New York. Als de regel bovenaan de verkeerde stad noemt, klik je erop en zeg je waar je bent. Kies je ergens in een andere tijdzone, dan verhuist de systeemklok daar ook naartoe, wat handig is wanneer je reist. Beweeg over een stad en klik op de persoonsknop om te zeggen wie daar woont: gewone namen, of `@` GitHub-handles om hun gezichten mee te nemen.

Elk paneel accepteert zowel het toetsenbord als de muis: de pijltjes bewegen, `Return` activeert, `Tab` stapt naar het aangrenzende paneel en `Esc` sluit.

`Super + Ctrl + 1-9` telt panelen van links naar rechts in de rechtersectie, waarbij het systeemvak wordt overgeslagen omdat dat geen eigen paneel heeft. Het nummer komt dus overeen met het pictogram waar je naar zou wijzen.

### Tailscale en Dropbox

Er verschijnen nog twee widgets op de bovenbalk zodra je de bijbehorende service installeert vanuit _Install > Service_, en beide doen meer dan alleen status rapporteren. Zie [commerciële apps & services](22-commercial-apps-services.md) voor de services zelf.

Het **Tailscale**-paneel verbindt en verbreekt je tailnet (het privénetwerk dat Tailscale van je machines maakt), wisselt tussen accounts en kiest een exit node, een machine waar je internetverkeer via naar buiten gaat (zowel je eigen machines als Mullvad-regio's verschijnen in die lijst).

Het doorzoekt ook je machines. Met er een geselecteerd stuurt `s` er bestanden naartoe via Taildrop, de bestandsoverdracht van Tailscale, wat de snelste manier is om een bestand naar je telefoon of een andere laptop te verplaatsen. `c` kopieert het IP van de machine, `n` de naam ervan en `d` de volledige DNS-naam ervan. Er staat ook een verzendknop op elke machinerij, als je liever klikt. Hetzelfde vanuit de terminal is `omarchy tailscale send <machine> [file...]`. Zie [netwerken](36-networking.md) voor meer.

Het **Dropbox**-paneel regelt het inloggen, toont hoeveel opslag je hebt gebruikt en geeft recent gesynchroniseerde bestanden weer.

Als je een van beide services verwijdert, verdwijnt de widget ervan weer van de bovenbalk.

## Geluid en Bluetooth

Twee panelen dekken alles over wat je hoort en wat jou hoort: Audio op `Super + Ctrl + A` en Bluetooth op `Super + Ctrl + B`. Beide openen ook vanuit hun pictogrammen in de bovenbalk.

### Bluetooth-koptelefoons, -luidsprekers, -muizen en -toetsenborden verbinden

1. Zet het apparaat in de koppelmodus. Dat is meestal lang drukken op de aan/uit- of Bluetooth-knop tot er een lampje knippert.
2. Open het Bluetooth-paneel met `Super + Ctrl + B`. Het scant zodra het opent. Als Bluetooth uit staat, zet je het eerst aan in het paneel.
3. Zoek het apparaat onder _AVAILABLE_ en klik op _Pair_.

Dat is alles. Het apparaat schuift omhoog naar _CONNECTED_, en vanaf dan maakt het vanzelf opnieuw verbinding wanneer het in de buurt wordt ingeschakeld. Terwijl het weg is, blijft het in het paneel onder _PAIRED_ staan, waar je het handmatig kunt verbinden, de verbinding kunt verbreken of het kunt vergeten om opnieuw te beginnen.

Als er geluid uit de laptop blijft komen nadat de koptelefoon is verbonden, kies je die als uitvoer in het Audio-paneel.

### Kiezen waar geluid vandaan komt en naartoe gaat

Het Audio-paneel heeft drie delen:

- _OUTPUT_ heeft het volume, en elke plek waar geluid naartoe kan: laptopluidsprekers, koptelefoon, een monitor via HDMI, een Bluetooth-luidspreker. Klik op een plek om alles daarheen te sturen, inclusief wat er al speelt. AirPods met ruisonderdrukking tonen hier ook hun batterij en drie luistermodi: _Noiseless_ sluit de wereld buiten, _Adaptive_ past zich eraan aan en _Transparent_ laat hem binnen.
- _INPUT_ doet hetzelfde voor microfoons.
- _SOURCES_ geeft elke app weer die op dit moment geluid maakt met een eigen volume, zodat je één browsertab of een game zachter kunt zetten zonder de rest aan te raken. Het verschijnt alleen terwijl er iets speelt.

Op het toetsenbord doen de volume- en demptoetsen wat je verwacht, en `Alt` met volume omhoog of omlaag beweegt in fijnere stappen. `Shift + Mute` springt naar de volgende uitvoer, wat de snelle manier is om tussen luidsprekers en koptelefoon te wisselen. De microfoondemptoets dempt de microfoon.

### Vanuit de terminal

| Commando | Wat het doet |
| --- | --- |
| `omarchy bluetooth status` | Of Bluetooth aan staat, en wat er verbonden is |
| `omarchy bluetooth on`, `off`, `toggle` | De Bluetooth-radio, onthouden na opnieuw opstarten |
| `omarchy bluetooth scan` | Zoek naar apparaten in de buurt |
| `omarchy bluetooth pair "AirPods Pro"` | Koppel, vertrouw en verbind een apparaat, op naam of adres |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Hetzelfde als de knoppen van het paneel |
| `omarchy audio output switch` | Spring naar de volgende uitvoer |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, of `+1` en `-1` voor fijne stappen |
| `omarchy audio input mute` | Dempt de microfoon of heft het dempen op |

Als geluid of Bluetooth helemaal stopt met werken, zie [probleemoplossing](50-troubleshooting.md).

## Indicatoren

Het kleine cluster in het midden is de indicatorenwidget. Dit zijn statustekens voor modi die je hebt ingeschakeld: niet storen, nachtlicht, een [herinnering](13-reminders.md) in de wachtrij, een actieve schermopname en wakker blijven, plus rode waarschuwingen terwijl wachtwoordloos sudo of [inloggen zonder wachtwoord](49-security.md#passwordless-login) aan staat. Ze lichten op wanneer de modus actief is en blijven anders uit de weg. Beweeg net naast ze, waar de inactieve zouden zitten, en die vervagen gedimd in beeld, zodat je er op een kunt klikken om hem in te schakelen zonder de sneltoets ervan te kennen. Als je op een actieve klikt, schakelt die weer uit. Er is er nog een die alleen status is: een externe sessie licht rood op terwijl iemand via gliff met deze machine verbonden is. De modi zelf worden behandeld in [schakelaars](16-toggles-idle-screensaver.md).

Als je liever hebt dat ze altijd zichtbaar zijn, stel je `alwaysShow` in op `true` bij de `omarchy.indicators`-vermelding in [het configuratiebestand](#the-config-file). En als je alleen om een paar ervan geeft, geef je degenen die je wilt op in `items`: `["Dnd", "Reminder", "NightLight"]`. Je kunt meer dan één indicatorenwidget hebben, zodat verschillende secties verschillende subsets kunnen tonen.

## De balk herschikken

Je hoeft geen configuratiebestand te openen om dingen te verplaatsen. Je doet het met de muis:

- **Verplaats de balk.** Pak een leeg stukje van de balk rond het midden en sleep het naar een andere schermrand, en de balk verhuist daarheen. Links, rechts, boven of onder werkt allemaal, en elke widget past zich aan (verticale balken vallen terug op compacte vormen met alleen pictogrammen). Klikken-en-vasthouden begint dezelfde sleepactie.
- **Verander de achtergrond ervan.** Dubbelklik met de linkermuisknop op diezelfde lege ruimte om de achtergrond van de balk te doorlopen van transparant naar glasachtig naar ondoorzichtig.
- **Verplaats een widget.** Sleep een willekeurige widget om hem opnieuw te ordenen of in een andere sectie te gooien. De andere widgets schuiven uit elkaar om ruimte te maken waar hij zal landen.

Het midden van de balk is een doos: wat erin zit, blijft als één groep gecentreerd, en de widgets aan weerszijden ervan hangen aan de randen ervan. Terwijl je een widget sleept, verschijnt de doos als een omtrek, of als een lijn over de balk wanneer hij leeg is, en je kunt erin of ernaast neerzetten. Wanneer een neerzetactie in de doos zou landen, groeit de doos om de widget op te nemen.

Een widget die je bij de hand wilt hebben maar niet altijd in beeld, kan in de lade van het systeemvak: sleep hem op het systeemvak, en de lade opent om hem op te nemen. Hij zit daar achter de apppictogrammen, verschijnt telkens wanneer de lade dat doet, en houdt zijn lade open terwijl het paneel ervan omhoog is. Sleep hem terug de balk op om hem terug te zetten.

Als je liever uit een menu kiest, heeft _Appearance > Menu Bar_ de positie, en kiest _Background_ hoe de balk wordt getekend: _Opaque_, _Glassy_ (doorzichtig, met wat erachter zit vervaagd) of _Clear_.

Dezelfde dingen hebben commando's, wat je wilt voor een [dotfiles](44-dotfiles.md)-opstelling:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Om een widget helemaal toe te voegen of te verwijderen, gebruik je de plug-incommando's. `omarchy plugin list` drukt elke widget af die de shell kent, met het id ervan, en dan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Een taakbalk of een menubalk

Er zijn nog drie widgets ingebouwd en standaard uitgeschakeld, voor een balk die werkt zoals die op de computer waar je vandaan kwam. Ze verschijnen op een balk langs de boven- of onderkant.

| Widget | Wat het is | Inschakelen |
| --- | --- | --- |
| Window list | De vensters van de werkruimte op pictogram en titel. Klik op een venster om het te focussen, of om degene waarin je zit te minimaliseren; klik met de middelste knop om het te sluiten | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Menu's voor de app waarin je zit en de vensters ervan, en een voor het systeem wanneer het Omarchy-menu niet op de balk staat | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | De Omarchy-versie en het geheugen dat vrij is | `omarchy plugin enable omarchy.screen-title` |

De vensterlijst en de menubalk halen ook geminimaliseerde vensters terug, dus met een van beide aan kun je het dock uitschakelen en toch minimaliseren.

Het Omarchy-menu kan een woord naast het logo dragen, zoals Start:

```bash
omarchy bar set omarchy.menu label Start
```

## De balk verbergen

`Super + Shift + Space` schakelt de balk uit en weer in. Panelen en sneltoetsen blijven werken, je krijgt alleen de pixels terug. Het staat ook in het menu onder _Appearance > Menu Bar > Hide_.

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

Elke widget is één vermelding in een van de vijf lay-outarrays, en de instellingen ervan staan inline op die vermelding. Er is geen apart instellingenbestand en geen `config`-subobject. De `format`, `formatAlt` (waar rechtsklikken naartoe doorloopt) en `verticalFormat` van de klok leven allemaal precies daar op `{ "id": "omarchy.clock" }`.

`center` is de doos in het midden van de balk: alles erin wordt als één groep op het scherm gecentreerd. `centerBegin` en `centerEnd` hangen aan weerszijden van de doos, en zo blijft de klok precies in het midden, ook terwijl het weer en de updatebadge komen en gaan. Zet je meer dan één widget in `center`, dan worden ze samen gecentreerd; laat je hem leeg, dan komen `centerBegin` en `centerEnd` elkaar in het midden van de balk tegen.

Eén regel die de moeite waard is om te internaliseren: **zodra je je eigen `shell.json` hebt, is dat degene die telt**. Tot je iets aanpast, leest de shell het standaardbestand van Omarchy. Op het moment dat je een widget sleept, `omarchy bar` uitvoert of het bestand zelf bewerkt, is het van jou. Omarchy voegt de standaardwaarden ervan niet samen in je bestand, dus nieuwe standaardwidgets in toekomstige Omarchy-releases verschijnen niet automatisch op je balk. `omarchy bar defaults` zet de meegeleverde lay-out terug wanneer je een schone lei wilt.

Hetzelfde bestand bevat ook je inactiviteitstijden op het hoogste niveau, buiten de `bar`-sleutel. Zie [inactiviteit](16-toggles-idle-screensaver.md#idle).
