# De bovenbalk

De strook langs de bovenkant van je scherm is de Omarchy-balk. Het is geen erop geschroefde statusbalk, maar onderdeel van de Omarchy-shell, het ene langlopende Quickshell-proces dat ook het menu, de meldingen, de OSD-popups en het vergrendelscherm tekent. Daardoor sluit het thema perfect aan bij al het andere, en opent een paneel direct in plaats van een nieuwe app te starten.

Het is ook het enige onderdeel van de desktop dat altijd in beeld is, dus het is de moeite waard om te weten wat al die kleine pictogrammen doen.

## Wat er standaard op staat

De balk heeft drie secties. Links staan het Omarchy-logo (de menustarter) en de werkruimte-indicatoren. In het midden staan de statusindicatoren, de klok, Elsewhen (een wereldklok), het weer en een Omarchy-updatebadge. Rechts: het systeemvak, de toetsenbordindeling (wanneer er meer dan één indeling of invoermethode is geconfigureerd), agents, bluetooth, audio, netwerk, weergave en voeding.

Een paar daarvan verschijnen alleen als ze iets te melden hebben. De toetsenbordindeling verschijnt alleen als je meer dan één indeling of invoermethode hebt geconfigureerd. De updatebadge verschijnt alleen als er een Omarchy-update klaarstaat. Twee extra widgets staan rechts en verschijnen alleen als ze van toepassing zijn: een camerawidget zolang je webcam in gebruik is, met gamma, contrast en verzadiging voor het beeld, en een Shure MV7+-widget zolang die microfoon is aangesloten.

## Rondklikken

Bijna elke widget doet iets bij links, rechts en midden klikken, en verschillende reageren op scrollen. Dit is het deel dat mensen missen — achter de rechter- en middelste knop zit veel van het goede spul verstopt.

| Widget | Links | Rechts | Midden / scrollen |
| --- | --- | --- | --- |
| Menu | Omarchy-menu | Nieuwe terminal | — |
| Workspaces | Die werkruimte focussen op deze monitor | — | Scrollen: volgende/vorige werkruimte |
| Clock | Kalenderpopup | Door de labelopmaak bladeren | Midden: tijdzonekiezer |
| World clock | Wereldklokpaneel | Vernieuwen | Midden: vernieuwen |
| Weather | Weersverwachtingspopup | Volledig weerbericht als melding | Midden: vernieuwen |
| Audio | Audiopaneel | Dempen | Midden: paneel · scrollen: volume |
| Microphone | De microfoon dempen | — | Midden: audiopaneel · scrollen: invoervolume |
| Network | Netwerkpaneel | — | — |
| Bluetooth | Bluetooth-paneel | De radio in-/uitschakelen | — |
| Display | Weergavepaneel | — | Scrollen: helderheid |
| Power | Voedingspaneel | Het batterijpercentage in-/uitschakelen | — |
| Media | Afspelen/pauzeren | Popup met hoesafbeelding | Midden: volgende · scrollen: vorige/volgende |
| Agents | Agents-paneel | Je agent starten | Midden: gebruik vernieuwen |
| Tray | Zweven om de lade te tonen | Rechtsklikken op de chevron om te beheren | — |
| Omarchy update | De update uitvoeren | — | — |

Niet alles in die tabel staat standaard op je balk. De mediawidget (MPRIS now-playing, met een scrollende track en artiest) en de microfoonwidget zijn allebei ingebouwd maar standaard uitgeschakeld — voeg ze toe als je ze wilt, zoals hieronder beschreven.

## De panelen

Als je op een balkpictogram klikt, opent er een paneel: een echte popup met schuifregelaars, lijsten en toetsenbordnavigatie in plaats van een tooltip. Elk paneel heeft ook een sneltoets, zodat je nooit op een pictogram van 16 pixels hoeft te mikken:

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
| `Super + Ctrl + 1-9` | Het n-de paneel in de rechter sectie in-/uitschakelen |

De panelen zijn geen afleesschermpjes. Daar doe je het echte werk:

- **Audio** heeft een hoofdvolumeschuif, een kiezer voor het uitvoerapparaat en een mixer per app, zodat je die ene browsertab zachter kunt zetten zonder alles andere aan te raken.
- **Network** scant naar Wi-Fi, toont signaalsterkte, maakt verbinding en laat je een DNS-provider kiezen.
- **Bluetooth** toont je apparaten met verbinden/verbreken en batterijniveaus.
- **Power** toont de lading, de grootte en de gezondheid van je batterij, zet de afgelopen 24 uur batterijniveau en tijd aan de stroom in een grafiek (zweef over een uur om te zien wat het verbruikte) naast je scherm-aan-tijd, toont hoeveel batterij de laatste slaapstand heeft verbruikt, beperkt het opladen om de batterij te sparen (met een eenmalige bijvulling tot 100% voor als je op reis gaat) en wisselt van voedingsprofiel (het onthoudt een aparte keuze voor batterij en AC).
- **Display** toont één scherm tegelijk, met de helderheid, tekstgrootte, schaal, resolutie en vernieuwingsfrequentie ervan. Bij meer dan één scherm toont een kaart hieronder ze allemaal in hun relatieve groottes: sleep er een naast een andere om ze te rangschikken, rechtsklik op een scherm om het te draaien, of zet de hele opstelling om tussen Extend en Mirror. Zie [monitoren](33-monitors.md) voor het diepere verhaal.
- **Clock** opent een maandrooster met ISO-weeknummers en maandnavigatie.
- **World clock** houdt een rij per stad bij, met het weer daar en hoe de dag daar verloopt. Zoeken vindt ook plaatsen, niet alleen tijdzones, dus Fort Lauderdale is Fort Lauderdale en niet New York. Als de regel bovenaan de verkeerde stad noemt, klik je erop en geef je aan waar je bent; kies ergens in een andere tijdzone en de systeemklok verhuist ook daarheen, wat handig is als je reist. Zweef over een stad en klik op de persoonsknop om te zeggen wie daar woont — gewone namen, of `@` GitHub-handles om ook hun gezichten mee te nemen.

Elk paneel werkt zowel met het toetsenbord als met de muis: pijlen verplaatsen, Return activeert, Tab gaat naar het naastgelegen paneel en Escape sluit.

`Super + Ctrl + 1-9` telt panelen van links naar rechts in de rechter sectie, waarbij het systeemvak wordt overgeslagen omdat dat geen eigen paneel heeft. Het nummer komt dus overeen met het pictogram waar je naar zou wijzen.

### Tailscale en Dropbox

Twee extra widgets verschijnen pas op de balk als je de bijbehorende service installeert via **Install → Service**, en allebei zijn ze de moeite waard om te kennen omdat ze meer doen dan alleen status melden.

Het **Tailscale**-paneel verbindt en verbreekt het tailnet, wisselt tussen accounts en kiest een exit node (zowel je eigen machines als Mullvad-regio's staan in die lijst). Het bladert ook door je machines — en als er een is geselecteerd, stuurt `s` er bestanden naartoe via Taildrop, de snelste manier om een bestand naar je telefoon of een andere laptop te verplaatsen. `c` kopieert het IP van de machine, `n` de naam en `d` de volledige DNS-naam. Op elke machinerij zit ook een verzendknop, als je liever klikt. Hetzelfde vanuit de terminal is `omarchy tailscale send <machine> [file...]`.

Het **Dropbox**-paneel regelt het inloggen, toont hoeveel opslag je hebt gebruikt en toont recent gesynchroniseerde bestanden.

Als je een van beide services verwijdert, verdwijnt de widget ook weer van de balk.

## Indicatoren

Het kleine cluster in het midden is de indicatorenwidget. Dit zijn statuspictogrammen voor modi die je hebt aangezet: niet storen, nachtlicht, een in de wachtrij staande [herinnering](09-reminders.md), een actieve schermopname en wakker blijven, plus rode waarschuwingen zolang sudo zonder wachtwoord of [inloggen zonder wachtwoord](48-security.md#passwordless-login) aan staat. Ze lichten op als de modus actief is en blijven anders uit de weg — zweef vlak naast ze, waar de inactieve zouden zitten, om die te bekijken. Als je op een indicator klikt, zet je die modus aan of uit. Er is er nog een die alleen status toont: een externe sessie licht rood op zolang iemand via gliff met deze machine is verbonden.

Als je liever hebt dat ze altijd zichtbaar zijn, zet je `alwaysShow` op `true` op de widget. En als je maar om een paar ervan geeft, zet je degene die je wilt in `items`: `["Dnd", "Reminder", "NightLight"]`. Je kunt meer dan één indicatorenwidget hebben, zodat verschillende secties verschillende subsets kunnen tonen.

## De balk opnieuw indelen

De balk configureert zichzelf. Je hoeft geen configuratiebestand te openen om dingen te verplaatsen.

Pak een leeg stukje van de balk rond het midden en sleep het naar een andere schermrand, en de balk verhuist daarheen — links, rechts, boven of onder werkt allemaal, en elke widget past zich aan (verticale balken vallen terug op compacte vormen met alleen pictogrammen). Klikken-en-vasthouden start dezelfde sleepactie. Dubbelklik met links op diezelfde lege ruimte om de achtergrond van de balk te laten doorlopen van transparant naar glasachtig naar ondoorzichtig. En sleep een willekeurige widget om hem opnieuw te ordenen of in een andere sectie te gooien; de andere widgets schuiven uit elkaar om ruimte te maken waar hij terechtkomt.

Het midden van de balk is een vak: wat erin zit, blijft als één groep gecentreerd, en de widgets aan weerszijden hangen aan de randen ervan. Terwijl je een widget sleept, verschijnt het vak als een omtrek, of als een lijn over de balk als het leeg is, en je kunt erin of ernaast neerzetten. Als een neerzetactie in het vak zou landen, groeit het vak om de widget op te nemen.

Een widget die je in de buurt wilt hebben maar niet altijd in beeld, kan in de lade van het systeemvak: sleep hem op het systeemvak en de lade opent om hem op te nemen. Hij staat daar na de app-pictogrammen, verschijnt telkens als de lade dat doet en houdt zijn lade open zolang zijn paneel open staat. Sleep hem terug de balk op om hem terug te zetten.

Als je liever uit een menu kiest, staat in **Appearance → Menu Bar** de positie, en met **Bar Background** kies je hoe de balk wordt getekend: **Opaque Bar**, **Glassy Bar** (doorzichtig, met wat erachter zit vervaagd) of **Clear Bar**.

Voor dezelfde dingen bestaan commando's, en dat is wat je wilt voor een [dotfiles](31-dotfiles.md)-opzet:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Om een widget helemaal toe te voegen of te verwijderen, gebruik je de plugincommando's. `omarchy plugin list` toont elke widget die de shell kent, met het id ervan, en daarna:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## De balk verbergen

`Super + Shift + Space` zet de balk uit en weer aan zonder de shell te stoppen — panelen en sneltoetsen blijven werken, je krijgt alleen de pixels terug. Het staat ook in het menu onder **Appearance → Menu Bar → Hide Bar**.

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

Elke widget is één item in een van de vijf layout-arrays, en de instellingen ervan staan inline op dat item — er is geen apart instellingenbestand en geen `config`-subobject. De `format`, `formatAlt` (waar rechtsklikken naartoe doorloopt) en `verticalFormat` van de klok staan allemaal precies daar op `{ "id": "omarchy.clock" }`.

`center` is het vak in het midden van de balk: alles daarin wordt als één groep in het midden van het scherm gecentreerd. `centerBegin` en `centerEnd` hangen aan weerszijden van het vak, en zo blijft de klok precies in het midden, ook als het weer en de updatebadge komen en gaan. Zet je meer dan één widget in `center`, dan worden ze samen gecentreerd; laat je het leeg, dan komen `centerBegin` en `centerEnd` in het midden van de balk bij elkaar.

Eén regel die de moeite waard is om te internaliseren: **zodra je je eigen `shell.json` hebt, is dat bestand leidend**. Totdat je iets aanpast, leest de shell het standaardbestand van Omarchy. Zodra je een widget sleept, `omarchy bar` uitvoert of het bestand zelf bewerkt, is het van jou — er is geen diepe samenvoeging, dus nieuwe standaardwidgets in toekomstige Omarchy-releases verschijnen niet automatisch op je balk. `omarchy bar defaults` zet de meegeleverde indeling terug wanneer je maar een schone lei wilt.

Hetzelfde bestand bevat ook je idle-tijden op het hoogste niveau, buiten de `bar`-sleutel: `idle.screensaver` en `idle.lock`, beide in seconden sinds je inactief werd. De standaard screensaver treedt dus in werking na 150 seconden, en de vergrendeling na 300.
