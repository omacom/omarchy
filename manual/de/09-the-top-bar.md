# Die obere Leiste

Der Streifen am oberen Rand deines Bildschirms ist die obere Leiste. Sie zeigt deine Workspaces, die Uhr und den Status von Sound, Netzwerk, Akku und dem Rest, und jedes Symbol darauf öffnet ein Panel, in dem du diese Dinge änderst. Sie ist der einzige Teil des Desktops, der immer auf dem Bildschirm bleibt, deshalb lohnt es sich zu wissen, was all diese kleinen Glyphen tun.

Die obere Leiste ist Teil der Omarchy-Shell, des einzigen Programms, das auch das Menü, die Benachrichtigungen, die Popups für Lautstärke und Helligkeit und den Sperrbildschirm zeichnet. Deshalb passt sie vom Theme her perfekt zu allem anderen, und deshalb öffnet sich ein Panel sofort, statt eine neue App zu starten.

## Was standardmäßig darauf ist

Die obere Leiste hat drei Bereiche:

- **Links:** das Omarchy-Logo (das das Omarchy-Menü öffnet) und die Workspace-Indikatoren.
- **Mitte:** die Status-[Indikatoren](#indicators), die Uhr, Elsewhen (eine Weltuhr), das Wetter und ein Omarchy-Update-Badge.
- **Rechts:** die Systemablage (Symbole von laufenden Apps), das Tastaturlayout, Agents, Bluetooth, Audio, Netzwerk, Anzeige und Energie. Wenn mehrere Personen [den Computer teilen](49-security.md#sharing-a-computer), gibt es am Ende ein Symbol, um zwischen ihnen zu wechseln.

![Die linke Seite der oberen Leiste: das Omarchy-Logo und die Workspace-Nummern](images/top-bar-left.webp)
![Die Mitte der oberen Leiste: Statusindikatoren, die Uhr, die Weltuhr und das Wetter](images/top-bar-center.webp)

![Die rechte Seite der oberen Leiste: die Systemablage, dann Agents, Bluetooth, Audio, Anzeige, Netzwerk und Energie](images/top-bar-right.webp)

Ein paar davon tauchen nur auf, wenn sie etwas zu sagen haben:

- Das Tastaturlayout erscheint nur, wenn du mehr als ein Layout oder eine Eingabemethode konfiguriert hast.
- Das Update-Badge erscheint nur, wenn ein Omarchy-Update wartet.
- Ein Kamera-Widget erscheint rechts, während deine Webcam in Benutzung ist, mit Gamma, Kontrast und Sättigung für ihr Bild.
- Ein Shure MV7+-Widget erscheint rechts, während dieses Mikrofon eingesteckt ist.

## Herumklicken

Fast jedes Widget tut etwas bei Links-, Rechts- und Mittelklick, und mehrere reagieren auf Scrollen. Das ist der Teil, den die Leute verpassen: Auf der rechten und mittleren Taste versteckt sich viel von dem guten Zeug.

| Widget | Links | Rechts | Mitte / Scrollen |
| --- | --- | --- | --- |
| Menü | Omarchy-Menü | Neues Terminal | — |
| Workspaces | Diesen Workspace auf diesem Monitor fokussieren | — | Scrollen: nächster/vorheriger Workspace |
| Uhr | Kalender-Popup | Das Labelformat durchwechseln | Mitte: Zeitzonenauswahl |
| Weltuhr | Weltuhr-Panel | Aktualisieren | Mitte: aktualisieren |
| Wetter | Wettervorhersage-Popup | Vollständiges Wetter als Benachrichtigung | Mitte: aktualisieren |
| Audio | Audio-Panel | Stummschalten | Mitte: Panel · Scrollen: Lautstärke |
| Mikrofon | Mikrofon stummschalten | — | Mitte: Audio-Panel · Scrollen: Eingabelautstärke |
| Netzwerk | Netzwerk-Panel | — | — |
| Bluetooth | Bluetooth-Panel | Funk umschalten | — |
| Anzeige | Anzeige-Panel | — | Scrollen: Helligkeit |
| Energie | Energie-Panel | Akkustand in Prozent umschalten | — |
| Medien | Abspielen/Pausieren | Cover-Art-Popup | Mitte: weiter · Scrollen: zurück/weiter |
| Agents | Agents-Panel | Deinen Agent starten | Mitte: Nutzung aktualisieren |
| Tray | Darüberfahren, um die Schublade einzublenden | Mit Rechtsklick auf den Chevron verwalten | — |
| Omarchy-Update | Das Update ausführen | — | — |

Nicht alles in dieser Tabelle ist von Haus aus auf deiner oberen Leiste. Das Medien-Widget (was gerade läuft, mit scrollendem Track und Künstler) und das Mikrofon-Widget sind beide eingebaut, aber standardmäßig aus. Füge sie hinzu, wenn du sie willst, wie unter [die Leiste neu anordnen](#rearranging-the-bar) beschrieben.

## Die Panels

Ein Klick auf ein Symbol in der oberen Leiste öffnet ein Panel, also ein richtiges Popup mit Schiebereglern, Listen und Tastaturnavigation statt eines Tooltips. Jedes hat auch eine Tastenkombination, damit du nie auf eine 16-Pixel-Glyphe zielen musst:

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
| `Super + Ctrl + 1-9` | Das n-te Panel im rechten Bereich umschalten |

Bluetooth, Audio, Display und Power stehen auch im Omarchy-Menü unter _Setup > Hardware_, und Wi-Fi unter _Setup > Network_, jeweils solange ihr Symbol auf der Leiste ist.

Die Panels sind keine reinen Anzeigen. In ihnen tust du tatsächlich das Ding:

- **Audio** hat einen Hauptlautstärke-Schieberegler, eine Auswahl für das Ausgabegerät und einen Mixer pro App, damit du diesen einen Browser-Tab herunterdrehen kannst, ohne alles andere anzufassen.
- **Network** scannt nach Wi-Fi, zeigt die Signalstärke, verbindet und lässt dich einen DNS-Anbieter auswählen.
- **Bluetooth** listet deine Geräte mit Verbinden/Trennen und Akkuständen. Ein neues Gerät zu koppeln ist unter [Sound und Bluetooth](#sound-and-bluetooth) beschrieben.
- **Power** zeigt Ladung, Größe und Gesundheit deines Akkus und wie viel Akku der letzte Schlaf verbraucht hat. Es stellt die letzten 24 Stunden Akkustand und Zeit am Strom in einem Diagramm dar (fahre über eine Stunde, um zu sehen, was sie verbraucht hat), zusammen mit deiner Bildschirm-An-Zeit. Es begrenzt außerdem das Laden, um den Akku zu schonen (mit einmaligem Aufladen auf 100 %, wenn du reist), und wechselt Energieprofile (es merkt sich eine separate Auswahl für Akku und AC).
- **Display** zeigt eine Anzeige auf einmal, mit ihrer Helligkeit, Textgröße, Skalierung, Auflösung und Bildwiederholrate. Bei mehr als einem Bildschirm zeigt eine Karte darunter alle in ihren relativen Größen: Ziehe einen neben einen anderen, um sie anzuordnen, klicke mit rechts auf einen, um ihn zu drehen, oder wechsle das ganze Setup zwischen Extend und Mirror. Siehe [monitors](34-monitors.md) für mehr.
- **Clock** öffnet ein Monatsraster mit ISO-Wochennummern und Monatsschritten.
- **World clock** hält eine Zeile pro Stadt, mit ihrem Wetter und wie ihr Tag läuft. Die Suche findet Orte ebenso wie Zeitzonen, also ist Fort Lauderdale Fort Lauderdale und nicht New York. Wenn die Zeile oben die falsche Stadt nennt, klicke sie an und sage, wo du bist. Wähle einen Ort in einer anderen Zeitzone, und die Systemuhr zieht dorthin mit um, was praktisch ist, wenn du reist. Fahre über eine Stadt und klicke die Personen-Schaltfläche, um zu sagen, wer dort lebt: einfache Namen oder `@` GitHub-Handles, um ihre Gesichter mitzubringen.

Jedes Panel nimmt ebenso die Tastatur wie die Maus: Die Pfeile bewegen, `Return` aktiviert, `Tab` springt zum benachbarten Panel, und `Esc` schließt.

`Super + Ctrl + 1-9` zählt die Panels im rechten Bereich von links nach rechts und überspringt den Tray, weil er kein eigenes Panel hat. Die Nummer passt also zu dem Symbol, auf das du zeigen würdest.

### Tailscale und Dropbox

Zwei weitere Widgets erscheinen auf der oberen Leiste erst, wenn du den passenden Dienst aus _Install > Service_ installierst, und beide tun mehr, als nur Status zu melden. Siehe [kommerzielle Apps & Dienste](22-commercial-apps-services.md) für die Dienste selbst.

Das **Tailscale**-Panel verbindet und trennt dein Tailnet (das private Netzwerk, das Tailscale aus deinen Maschinen macht), wechselt zwischen Konten und wählt einen Exit-Node, eine Maschine, durch die dein Internetverkehr austritt (deine eigenen Maschinen und Mullvad-Regionen tauchen beide in dieser Liste auf).

Es durchsucht auch deine Maschinen. Ist eine ausgewählt, sendet `s` Dateien an sie über Taildrop, die Dateiübertragung von Tailscale, was der schnellste Weg ist, eine Datei auf dein Telefon oder einen anderen Laptop zu bewegen. `c` kopiert die IP der Maschine, `n` ihren Namen und `d` ihren vollständigen DNS-Namen. Auf jeder Maschinenzeile gibt es auch eine Senden-Schaltfläche, wenn du lieber klickst. Dasselbe aus dem Terminal ist `omarchy tailscale send <machine> [file...]`. Siehe [networking](36-networking.md) für mehr.

Das **Dropbox**-Panel übernimmt den Login, zeigt, wie viel Speicher du verbraucht hast, und listet zuletzt synchronisierte Dateien.

Entfernst du einen der beiden Dienste, verschwindet sein Widget wieder von der oberen Leiste.

## Sound und Bluetooth

Zwei Panels decken alles ab, was du hörst und was dich hört: Audio auf `Super + Ctrl + A` und Bluetooth auf `Super + Ctrl + B`. Beide öffnen sich auch über ihre Symbole in der oberen Leiste.

### Bluetooth-Kopfhörer, -Lautsprecher, -Mäuse und -Tastaturen verbinden

1. Versetze das Gerät in den Pairing-Modus. Das ist meist ein langes Drücken auf seine Power- oder Bluetooth-Taste, bis ein Licht blinkt.
2. Öffne das Bluetooth-Panel mit `Super + Ctrl + B`. Es scannt, sobald es sich öffnet. Wenn Bluetooth aus ist, schalte es zuerst im Panel ein.
3. Finde das Gerät unter _AVAILABLE_ und drücke _Pair_.

Das war's. Das Gerät wandert nach oben zu _CONNECTED_, und von da an verbindet es sich von selbst wieder, wenn es in der Nähe eingeschaltet wird. Es bleibt im Panel unter _PAIRED_, während es weg ist, wo du es von Hand _Connect_-en, _Disconnect_-en oder _Forget_-en kannst, um von vorn zu beginnen.

Wenn der Sound nach dem Verbinden der Kopfhörer weiter aus dem Laptop kommt, wähle sie im Audio-Panel als Ausgang.

### Auswählen, wo Sound herauskommt und hineingeht

Das Audio-Panel hat drei Teile:

- _OUTPUT_ hat die Lautstärke und jeden Ort, an den Sound gehen kann: Laptop-Lautsprecher, Kopfhörer, ein Monitor über HDMI, ein Bluetooth-Lautsprecher. Klicke einen an, um alles dorthin zu senden, auch das, was schon spielt. AirPods mit Noise Cancelling zeigen hier auch ihren Akku und drei Hörmodi: _Noiseless_ blendet die Welt aus, _Adaptive_ passt sich an sie an, und _Transparent_ lässt sie hinein.
- _INPUT_ tut dasselbe für Mikrofone.
- _SOURCES_ listet jede App, die gerade Sound macht, mit einer eigenen Lautstärke, damit du einen Browser-Tab oder ein Spiel herunterdrehen kannst, ohne den Rest anzufassen. Es taucht nur auf, während etwas spielt.

Auf der Tastatur tun die Tasten für Lautstärke und Stummschalten, was du erwartest, und `Alt` mit Lauter oder Leiser bewegt sich in feineren Schritten. `Shift + Mute` springt zum nächsten Ausgang, was der schnelle Weg ist, um zwischen Lautsprechern und Kopfhörern umzuschalten. Die Mikrofon-Stummschalttaste schaltet das Mikrofon stumm.

### Aus dem Terminal

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Ob Bluetooth an ist und was verbunden ist |
| `omarchy bluetooth on`, `off`, `toggle` | Das Bluetooth-Funkmodul, über Neustarts hinweg gemerkt |
| `omarchy bluetooth scan` | Nach Geräten in der Nähe suchen |
| `omarchy bluetooth pair "AirPods Pro"` | Ein Gerät koppeln, ihm vertrauen und es verbinden, nach Name oder Adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Dasselbe wie die Schaltflächen im Panel |
| `omarchy audio output switch` | Zum nächsten Ausgang springen |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Lautstärke, oder `+1` und `-1` für feine Schritte |
| `omarchy audio input mute` | Das Mikrofon stummschalten oder die Stummschaltung aufheben |

Wenn Sound oder Bluetooth gar nicht mehr funktioniert, siehe [Fehlerbehebung](50-troubleshooting.md).

## Indicators

Der kleine Cluster in der Mitte ist das Indicators-Widget. Das sind Statusglyphen für Modi, die du eingeschaltet hast: Nicht stören, Nachtlicht, eine eingereihte [Erinnerung](13-reminders.md), eine aktive Bildschirmaufnahme und Wachbleiben, plus Warnungen, in den meisten Themes rot, während passwortloses sudo oder [passwortloser Login](49-security.md#passwordless-login) an ist. Sie leuchten auf, wenn der Modus aktiv ist, und bleiben sonst aus dem Weg. Fahre direkt neben sie, wo die inaktiven sitzen würden, und jene blenden gedimmt ein, damit du einen anklicken kannst, um ihn einzuschalten, ohne seine Tastenkombination zu kennen. Ein Klick auf einen aktiven schaltet ihn wieder aus. Einer mehr ist nur Status: Eine Remote-Sitzung leuchtet rot, während jemand über gliff mit dieser Maschine verbunden ist. Die Modi selbst sind in [Toggles](16-toggles-idle-screensaver.md) beschrieben.

Während [Omarchy Dictation](15-text-extraction-dictation.md) zuhört, erscheint ein Mikrofon in der Leiste. Klicke es an, um die Aufnahme zu stoppen und den Text einzufügen.

Wenn du sie lieber immer sichtbar hättest, setze `alwaysShow` auf `true` beim Eintrag `omarchy.indicators` in [der Konfigurationsdatei](#the-config-file). Und wenn dich nur einige von ihnen interessieren, liste die gewünschten in `items`: `["Dnd", "Reminder", "NightLight"]`. Du kannst mehr als ein Indicators-Widget haben, damit verschiedene Bereiche verschiedene Teilmengen zeigen.

## Die Leiste neu anordnen

Du musst keine Konfigurationsdatei öffnen, um Dinge zu verschieben. Du tust es mit der Maus:

- **Die Leiste verschieben.** Greife eine leere Stelle der Leiste um die Mitte herum und ziehe sie zu einem anderen Bildschirmrand, und die Leiste wandert dorthin. Links, rechts, oben oder unten funktionieren alle, und jedes Widget passt sich an (vertikale Leisten fallen auf kompakte Nur-Symbol-Formen zurück). Ein Klicken und Halten startet denselben Zug.
- **Ihren Hintergrund ändern.** Doppelklicke mit links auf dieselbe leere Stelle, um den Hintergrund der Leiste von klar zu glasig zu undurchsichtig durchzuwechseln.
- **Ein Widget verschieben.** Ziehe ein beliebiges Widget, um es neu anzuordnen oder in einen anderen Bereich zu werfen. Die anderen Widgets rücken auseinander, um Platz zu machen, wo es landen wird.

Die Mitte der Leiste ist eine Box: Was darin ist, bleibt als eine Gruppe zentriert, und die Widgets auf beiden Seiten davon hängen an ihren Rändern. Während du ein Widget ziehst, zeigt sich die Box als Umriss, oder als Linie quer über die Leiste, wenn sie leer ist, und du kannst in sie hinein oder neben sie ablegen. Wenn ein Ablegen in der Box landen würde, wächst die Box, um das Widget aufzunehmen.

Ein Widget, das du in der Nähe, aber nicht immer im Blick haben willst, kann in die Schublade des Trays gehen: Ziehe es auf den Tray, und die Schublade öffnet sich, um es aufzunehmen. Es sitzt dort nach den App-Symbolen, taucht immer auf, wenn die Schublade es tut, und hält seine Schublade offen, während sein Panel oben ist. Ziehe es zurück auf die Leiste, um es zurückzulegen.

Wenn du lieber aus einem Menü wählst, hat _Appearance > Menu Bar_ die Position, und _Background_ wählt, wie die Leiste gezeichnet wird: _Opaque_, _Glassy_ (durchsichtig, mit verschwommenem Hintergrund) oder _Clear_.

Dieselben Dinge haben Befehle, was du für ein [dotfiles](44-dotfiles.md)-Setup willst:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Um ein Widget ganz hinzuzufügen oder zu entfernen, nutze die Plugin-Befehle. `omarchy plugin list` gibt jedes Widget aus, das die Shell kennt, mit seiner id, und dann:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Eine Taskleiste oder eine Menüleiste

Drei weitere Widgets sind eingebaut und standardmäßig aus, für eine Leiste, die wie die auf dem Computer funktioniert, von dem du gekommen bist. Sie zeigen sich auf einer Leiste oben oder unten.

| Widget | Was es ist | Einschalten |
| --- | --- | --- |
| Fensterliste | Die Fenster des Workspaces nach Symbol und Titel. Klicke eines an, um es zu fokussieren oder das zu minimieren, in dem du bist; Mittelklick schließt es | `omarchy plugin enable omarchy.window-list` |
| Menüleiste | Menüs für die App, in der du bist, und ihre Fenster, und eines für das System, wenn das Omarchy-Menü nicht auf der Leiste ist | `omarchy plugin enable omarchy.menu-bar` |
| Bildschirmtitel | Die Omarchy-Version und der freie Speicher | `omarchy plugin enable omarchy.screen-title` |

Die Fensterliste und die Menüleiste bringen minimierte Fenster auch zurück. Ohne eine von beiden kommt ein Dock, das aus ist, heraus, während ein Fenster minimiert ist.

Das Omarchy-Menü kann ein Wort neben seinem Logo tragen, etwa Start:

```bash
omarchy bar set omarchy.menu label Start
```

Das Menü öffnet sich in der Mitte des Bildschirms. Damit es stattdessen an seiner Schaltfläche öffnet, wie ein Startmenü es tut:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Die Leiste ausblenden

`Super + Shift + Space` schaltet die Leiste aus und wieder an. Panels und Tastenkombinationen funktionieren weiter, du bekommst nur die Pixel zurück. Es steht auch im Menü unter _Appearance > Menu Bar > Hide_.

## Die Konfigurationsdatei

Alles davon ist in `~/.config/omarchy/shell.json` gespeichert, unter dem Schlüssel `bar`. Hier ist eine gekürzte Version:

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

Jedes Widget ist ein Eintrag in einem der fünf Layout-Arrays, und seine Einstellungen sitzen direkt an diesem Eintrag. Es gibt keine separate Einstellungsdatei und kein `config`-Unterobjekt. `format`, `formatAlt` (wohin ein Rechtsklick wechselt) und `verticalFormat` der Uhr leben alle direkt dort auf `{ "id": "omarchy.clock" }`.

`center` ist die Box in der Mitte der Leiste: Alles darin ist als eine Gruppe auf dem Bildschirm zentriert. `centerBegin` und `centerEnd` hängen an beiden Seiten der Box, wodurch die Uhr exakt in der Mitte bleibt, auch wenn Wetter und Update-Badge kommen und gehen. Lege mehr als ein Widget in `center`, und sie werden zusammen zentriert; lasse es leer, und `centerBegin` und `centerEnd` treffen sich in der Mitte der Leiste.

Eine Regel, die es wert ist, verinnerlicht zu werden: **Sobald du deine eigene `shell.json` hast, ist sie die, die zählt**. Bis du irgendetwas anpasst, liest die Shell Omarchys Standarddatei. In dem Moment, in dem du ein Widget ziehst, `omarchy bar` ausführst oder die Datei selbst bearbeitest, gehört sie dir. Omarchy führt seine Standards nicht mit deiner Datei zusammen, also erscheinen neue Standard-Widgets in zukünftigen Omarchy-Veröffentlichungen nicht automatisch auf deiner Leiste. `omarchy bar defaults` legt das mitgelieferte Layout zurück, wann immer du eine saubere Ausgangslage willst.

Dieselbe Datei hält auch deine Leerlauf-Zeiten auf der obersten Ebene, außerhalb des Schlüssels `bar`. Siehe [Leerlauf](16-toggles-idle-screensaver.md#idle).
