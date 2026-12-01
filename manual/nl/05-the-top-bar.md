# De bovenbalk

De strook langs de bovenkant van je scherm is de Omarchy-balk. Het is geen erop geschroefde statusbalk, maar onderdeel van de Omarchy-shell, het enige langlopende Quickshell-proces dat ook het menu, de meldingen, de OSD-popups en het vergrendelscherm tekent. Daardoor sluit hij qua thema perfect aan op al het andere en opent een paneel direct, in plaats van een nieuwe app te starten.

Het is ook het enige onderdeel van de desktop dat altijd op het scherm staat, dus het is de moeite waard om te weten wat al die kleine tekens doen.

## Wat er standaard op staat

De balk heeft drie secties. Links zit het Omarchy-logo (de menustarter) en de werkruimte-indicatoren. In het midden krijg je de statusindicatoren, de klok, Elsewhen (een wereldklok), het weer en een Omarchy-updatebadge. Rechts: het systeemvak, de toetsenbordindeling (wanneer er meer dan één indeling of invoermethode is geconfigureerd), agents, bluetooth, netwerk, audio, beeldscherm en voeding.

Een paar daarvan verschijnen alleen wanneer ze iets te melden hebben. De toetsenbordindeling verschijnt alleen als je meer dan één indeling of invoermethode hebt geconfigureerd. De updatebadge verschijnt alleen wanneer er een Omarchy-update op je wacht.

## Rondklikken

Bijna elke widget doet iets bij klikken met links, rechts en het midden, en verschillende reageren op scrollen. Dit is het deel dat mensen missen — achter de rechter- en middelste knoppen zit een hoop van het goede spul verborgen.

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
| Bluetooth | Bluetoothpaneel | Zet de radio aan/uit | — |
| Beeldscherm | Beeldschermpaneel | — | Scrollen: helderheid |
| Voeding | Voedingspaneel | Zet het batterijpercentage aan/uit | — |
| Media | Afspelen/pauzeren | Popup met hoesafbeelding | Midden: volgende · scrollen: vorige/volgende |
| Agents | Agentspaneel | Start je agent | Midden: gebruik vernieuwen |
| Systeemvak | Beweeg erover om de lade te onthullen | Rechts op de chevron om te beheren | — |
| Omarchy-update | Voer de update uit | — | — |

Niet alles in die tabel staat standaard op je balk. De mediawidget (MPRIS now-playing, met een scrollend nummer en artiest) en de microfoonwidget zijn allebei ingebouwd, maar staan standaard uit — voeg ze toe als je ze wilt, zoals hieronder beschreven.

## De panelen

Als je op een balkpictogram klikt, opent er een paneel, een echte popup met schuifregelaars, lijsten en toetsenbordnavigatie in plaats van een tooltip. Elk paneel heeft ook een sneltoets, zodat je nooit op een teken van 16 pixels hoeft te mikken:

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
| `Super + Ctrl + 1-9` | Zet het n-de paneel in de rechter sectie aan/uit |

De panelen zijn geen afleesschermen. Daar doe je juist echt het werk:

- **Audio** heeft een hoofdvolumeschuifregelaar, een kiezer voor het uitvoerapparaat en een mixer per app, zodat je dat ene browsertabblad zachter kunt zetten zonder al het andere aan te raken.
- **Netwerk** scant naar Wi-Fi, toont de signaalsterkte, maakt verbinding en laat je een DNS-provider kiezen.
- **Bluetooth** somt je apparaten op met verbinden/verbreken en batterijniveaus.
- **Voeding** toont batterijstatistieken, zet de laatste 24 uur aan batterijniveau en tijd aan de stroom in een grafiek (beweeg over een uur om te zien wat het verbruikte) naast je scherm-aan-tijd, beperkt het opladen om de batterij te sparen, schakelt tussen energieprofielen (het onthoudt een aparte keuze voor batterij en AC) en drukt wat systeeminfo af.
- **Beeldscherm** heeft een helderheidsschuifregelaar, tekstgrootte, voorinstellingen voor monitorschaling en — wanneer je meer dan één scherm hebt — bediening per monitor. Zie [monitoren](33-monitors.md) voor het diepere verhaal.
- **Klok** opent een maandrooster met ISO-weeknummers en waarmee je per maand kunt stappen.
- **Wereldklok** houdt een rij per stad bij, met het weer daar en hoe de dag daar verloopt. Zoeken vindt ook plaatsen, niet alleen tijdzones, dus Fort Lauderdale is Fort Lauderdale en niet New York. Als de regel bovenaan de verkeerde stad noemt, klik er dan op en zeg waar je bent; kies ergens in een andere tijdzone en de systeemklok verhuist daar ook naartoe, wat handig is wanneer je reist. Beweeg over een stad en klik op de persoonsknop om te zeggen wie daar woont — gewone namen, of `@` GitHub-handles om ook hun gezichten mee te nemen.

Elk paneel werkt ook met het toetsenbord, niet alleen met de muis: pijlen verplaatsen, Return activeert, Tab stapt naar het naburige paneel en Escape sluit.

`Super + Ctrl + 1-9` telt de panelen van links naar rechts in de rechter sectie en slaat het systeemvak over, omdat dat geen eigen paneel heeft. Het nummer komt dus overeen met het pictogram waar je naar zou wijzen.

### Tailscale en Dropbox

Er verschijnen nog twee widgets op de balk zodra je de bijbehorende service installeert via **Installeren → Service**, en allebei zijn ze de moeite waard om te kennen omdat ze meer doen dan alleen status melden.

Het **Tailscale**-paneel verbindt en verbreekt het tailnet, wisselt tussen accounts en kiest een exit node (zowel je eigen machines als Mullvad-regio's verschijnen in die lijst). Het bladert ook door je machines — en met er een geselecteerd stuurt `s` bestanden ernaartoe via Taildrop, wat de snelste manier is om een bestand naar je telefoon of een andere laptop te verplaatsen. `c` kopieert het IP van de machine, `n` zijn naam en `d` zijn volledige DNS-naam. Er staat ook een verzendknop op elke machinerij, als je liever klikt. Hetzelfde vanuit de terminal is `omarchy tailscale send <machine> [file...]`.

Het **Dropbox**-paneel regelt het inloggen, toont hoeveel opslag je hebt gebruikt en somt recent gesynchroniseerde bestanden op.

Als je een van beide services verwijdert, verdwijnt de bijbehorende widget weer van de balk.

## Indicatoren

Het kleine cluster in het midden is de indicatorenwidget. Dit zijn statustekens voor modi die je hebt aangezet: niet storen, nachtlicht, een in de wachtrij staande [herinnering](09-reminders.md), een actieve schermopname en wakker blijven, plus waarschuwingen zolang wachtwoordloos sudo aanstaat of iemand verbonden is met een externe sessie. Ze lichten op wanneer de modus actief is en blijven anders uit de weg — beweeg net naast ze, waar de inactieve zouden zitten, om naar die te gluren. Als je op een indicator klikt, zet je die modus aan of uit. Er is er nog een die alleen status is: een externe sessie licht rood op zolang iemand via gliff verbonden is met deze machine.

Als je liever hebt dat ze altijd zichtbaar zijn, zet dan `alwaysShow` op `true` op de widget. En als je alleen om een paar ervan geeft, som dan degene die je wilt op in `items`: `["Dnd", "Reminder", "NightLight"]`. Je kunt meer dan één indicatorenwidget hebben, zodat verschillende secties verschillende deelverzamelingen kunnen tonen.

## De balk opnieuw indelen

De balk configureert zichzelf. Je hoeft geen configuratiebestand te openen om dingen te verplaatsen.

Pak een leeg stuk van de balk rond het midden en sleep het naar een andere schermrand, en de balk verhuist daarheen — links, rechts, boven of onder werkt allemaal, en elke widget past zich aan (verticale balken vallen terug op compacte vormen met alleen pictogrammen). Klikken-en-vasthouden start dezelfde sleepbeweging. Dubbelklik met links op dezelfde lege ruimte om de achtergrond van de balk te doorlopen van transparant naar glazig naar ondoorzichtig. En sleep elke widget om hem opnieuw te ordenen of in een andere sectie te gooien; de andere widgets schuiven uit elkaar om plaats te maken waar hij zal landen.

Het midden van de balk is een doos: wat erin zit, blijft als één groep gecentreerd, en de widgets aan weerszijden ervan hangen aan de randen ervan. Terwijl je een widget sleept, verschijnt de doos als een omtrek, of als een lijn over de balk wanneer hij leeg is, en je kunt erin of ernaast neerzetten. Wanneer een neerzetactie in de doos zou landen, groeit de doos om de widget erin op te nemen.

Een widget die je bij de hand wilt hebben maar niet altijd in beeld, kan in de lade van het systeemvak: sleep hem op het systeemvak en de lade opent om hem op te nemen. Hij zit daar achter de app-pictogrammen, verschijnt telkens wanneer de lade dat doet en houdt zijn lade open zolang zijn paneel openstaat. Sleep hem vanuit de lade terug naar de balk om hem terug te zetten.

Als je liever uit een menu kiest, heeft **Uiterlijk → Menubalk** de positie, en met **Balkachtergrond** kies je hoe de balk wordt getekend: **Ondoorzichtige balk**, **Glazen balk** (doorzichtig, met wat erachter zit vervaagd) of **Transparante balk**.

Dezelfde dingen hebben commando's, en dat is wat je wilt voor een [dotfiles](31-dotfiles.md)-opstelling:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Om een widget helemaal toe te voegen of te verwijderen, gebruik je de plugincommando's. `omarchy plugin list` drukt elke widget af die de shell kent, met zijn id, en daarna:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## De balk verbergen

`Super + Shift + Space` zet de balk uit en weer aan zonder de shell te doden — panelen en sneltoetsen blijven werken, je krijgt alleen de pixels terug. Het zit ook in het menu onder **Uiterlijk → Menubalk → Balk verbergen**.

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

Elke widget is één item in één van de vijf layoutarrays, en zijn instellingen staan inline op dat item — er is geen apart instellingenbestand en geen `config`-subobject. De `format`, `formatAlt` (waar klikken met rechts naartoe doorloopt) en `verticalFormat` van de klok staan allemaal precies daar op `{ "id": "omarchy.clock" }`.

`center` is de doos in het midden van de balk: alles erin wordt als één groep in het midden van het scherm gecentreerd. `centerBegin` en `centerEnd` hangen aan weerszijden van de doos, en zo blijft de klok precies in het midden, ook terwijl het weer en de updatebadge komen en gaan. Zet meer dan één widget in `center` en ze worden samen gecentreerd; laat hem leeg en `centerBegin` en `centerEnd` komen samen in het midden van de balk.

Eén regel die de moeite waard is om je eigen te maken: **zodra je je eigen `shell.json` hebt, is hij gezaghebbend**. Totdat je iets aanpast, leest de shell het standaardbestand van Omarchy. Zodra je een widget sleept, `omarchy bar` uitvoert of het bestand zelf bewerkt, is hij van jou — er is geen diepe samenvoeging, dus nieuwe standaardwidgets in toekomstige Omarchy-releases verschijnen niet automatisch op je balk. `omarchy bar defaults` zet de meegeleverde indeling terug wanneer je met een schone lei wilt beginnen.

Hetzelfde bestand bevat ook je idle-tijden op het hoogste niveau, buiten de sleutel `bar`: `idle.screensaver` en `idle.lock`, allebei in seconden sinds je inactief werd. De standaard screensaver treedt dus in werking na 150 seconden en de vergrendeling na 300.
