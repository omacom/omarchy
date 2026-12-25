# Die obere Leiste

Der Streifen am oberen Rand deines Bildschirms ist die obere Leiste. Sie zeigt deine Arbeitsbereiche, die Uhr und den Zustand von Ton, Netzwerk, Akku und dem Rest, und jedes Symbol darauf öffnet ein Panel, in dem du diese Dinge änderst. Sie ist das einzige Stück des Desktops, das immer auf dem Bildschirm ist, also lohnt es sich zu wissen, was all diese kleinen Glyphen tun.

Die obere Leiste ist Teil der Omarchy-Shell, des einen Programms, das auch das Menü, die Benachrichtigungen, die Popups für Lautstärke und Helligkeit und den Sperrbildschirm zeichnet. Deshalb passt sie thematisch perfekt zu allem anderen und deshalb öffnet sich ein Panel sofort, statt eine neue App zu starten.

## Was standardmäßig darauf ist

Die obere Leiste hat drei Abschnitte:

- **Links:** das Omarchy-Logo (das das Omarchy-Menü öffnet) und die Arbeitsbereich-Anzeigen.
- **Mitte:** die Status-[Indikatoren](#indicators), die Uhr, Elsewhen (eine Weltuhr), das Wetter und ein Omarchy-Update-Abzeichen.
- **Rechts:** die Systemablage (Symbole von laufenden Apps), das Tastaturlayout, Agents, Bluetooth, Audio, Netzwerk, Anzeige und Energie.

![Die linke Seite der oberen Leiste: das Omarchy-Logo und die Arbeitsbereich-Nummern](images/top-bar-left.webp)
![Die Mitte der oberen Leiste: Statusindikatoren, die Uhr, die Weltuhr und das Wetter](images/top-bar-center.webp)

![Die rechte Seite der oberen Leiste: die Ablage, dann Agents, Bluetooth, Audio, Anzeige, Netzwerk und Energie](images/top-bar-right.webp)

Ein paar davon tauchen nur auf, wenn sie etwas zu sagen haben:

- Das Tastaturlayout erscheint nur, wenn du mehr als ein Layout oder eine Eingabemethode konfiguriert hast.
- Das Update-Abzeichen erscheint nur, wenn ein Omarchy-Update wartet.
- Ein Kamera-Widget erscheint rechts, während deine Webcam in Gebrauch ist, mit Gamma, Kontrast und Sättigung für ihr Bild.
- Ein Shure MV7+ Widget erscheint rechts, während dieses Mikrofon eingesteckt ist.

## Herumklicken

Fast jedes Widget tut etwas bei Links-, Rechts- und Mittelklick, und mehrere reagieren auf Scrollen. Das ist der Teil, den die Leute übersehen: Auf der rechten und der mittleren Taste versteckt sich viel von dem guten Zeug.

| Widget | Links | Rechts | Mitte / Scrollen |
| --- | --- | --- | --- |
| Menu | Omarchy-Menü | Neues Terminal | — |
| Workspaces | Diesen Arbeitsbereich auf diesem Monitor fokussieren | — | Scrollen: nächster/voriger Arbeitsbereich |
| Clock | Kalender-Popup | Das Format der Beschriftung durchwechseln | Mitte: Zeitzonen-Auswahl |
| World clock | Weltuhr-Panel | Aktualisieren | Mitte: aktualisieren |
| Weather | Vorhersage-Popup | Vollständiges Wetter als Benachrichtigung | Mitte: aktualisieren |
| Audio | Audio-Panel | Stummschalten | Mitte: Panel · Scrollen: Lautstärke |
| Microphone | Das Mikrofon stummschalten | — | Mitte: Audio-Panel · Scrollen: Eingabelautstärke |
| Network | Netzwerk-Panel | — | — |
| Bluetooth | Bluetooth-Panel | Das Funkmodul ein-/ausschalten | — |
| Display | Anzeige-Panel | — | Scrollen: Helligkeit |
| Power | Energie-Panel | Die Akku-Prozentanzeige ein-/ausschalten | — |
| Media | Abspielen/Pausieren | Cover-Art-Popup | Mitte: weiter · Scrollen: zurück/weiter |
| Agents | Agents-Panel | Deinen Agent starten | Mitte: Nutzung aktualisieren |
| Tray | Schweben, um die Schublade zu zeigen | Rechtsklick auf den Chevron, um sie zu verwalten | — |
| Omarchy update | Das Update ausführen | — | — |

Nicht alles in dieser Tabelle ist von Haus aus auf deiner oberen Leiste. Das Media-Widget (was gerade läuft, mit scrollendem Track und Künstler) und das Mikrofon-Widget sind beide eingebaut, aber standardmäßig aus. Füge sie hinzu, wenn du sie willst, wie unter [die Leiste umordnen](#rearranging-the-bar) beschrieben.

## Die Panels

Ein Klick auf ein Symbol in der oberen Leiste öffnet ein Panel, also ein richtiges Popup mit Schiebereglern, Listen und Tastaturnavigation statt eines Tooltips. Jedes hat auch eine Tastenkombination, sodass du nie auf eine 16-Pixel-Glyphe zielen musst:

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
| `Super + Ctrl + 1-9` | Das n-te Panel im rechten Abschnitt ein-/ausschalten |

Bluetooth, Audio, Display und Power stehen auch im Omarchy-Menü unter _Setup > Hardware_, und Wi-Fi unter _Setup > Network_, jeweils solange ihr Symbol auf der Leiste ist.

Die Panels sind keine reinen Anzeigen. Sie sind der Ort, an dem du die Sache tatsächlich tust:

- **Audio** hat einen Master-Lautstärkeregler, eine Auswahl für das Ausgabegerät und einen Mixer pro App, sodass du diesen einen Browser-Tab leiser drehen kannst, ohne alles andere anzufassen.
- **Network** sucht nach Wi-Fi, zeigt die Signalstärke, verbindet und lässt dich einen DNS-Anbieter wählen.
- **Bluetooth** listet deine Geräte mit Verbinden/Trennen und Akkuständen. Ein neues Gerät zu koppeln ist unter [Ton und Bluetooth](#sound-and-bluetooth) beschrieben.
- **Power** zeigt Ladung, Größe und Gesundheit deines Akkus und wie viel Akku der letzte Ruhezustand verbraucht hat. Es stellt die letzten 24 Stunden von Akkustand und Zeit am Netz dar (fahre mit der Maus über eine Stunde, um zu sehen, was sie verbraucht hat), neben deiner Bildschirm-An-Zeit. Es begrenzt auch das Laden, um den Akku zu schonen (mit einer einmaligen Vollladung auf 100% für den Fall, dass du reist), und wechselt Energieprofile (es merkt sich eine separate Auswahl für Akku und AC).
- **Display** zeigt eine Anzeige auf einmal, mit ihrer Helligkeit, Textgröße, Skalierung, Auflösung und Bildwiederholrate. Mit mehr als einem Bildschirm zeigt eine Karte darunter sie alle in ihren relativen Größen: Ziehe eine neben eine andere, um sie anzuordnen, klicke mit der rechten Taste auf eine, um sie zu drehen, oder wechsle das gesamte Setup zwischen Extend und Mirror. Siehe [Monitore](34-monitors.md) für mehr.
- **Clock** öffnet ein Monatsraster mit ISO-Wochennummern und Monatswechseln.
- **World clock** führt eine Zeile pro Stadt, mit ihrem Wetter und wie ihr Tag läuft. Die Suche findet Orte ebenso wie Zeitzonen, sodass Fort Lauderdale Fort Lauderdale ist und nicht New York. Wenn die Zeile oben die falsche Stadt nennt, klicke sie an und sage, wo du bist. Wähle einen Ort in einer anderen Zeitzone aus und die Systemuhr zieht dorthin mit um, was praktisch ist, wenn du reist. Fahre mit der Maus über eine Stadt und klicke auf die Personen-Schaltfläche, um zu sagen, wer dort lebt: einfache Namen oder `@` GitHub-Handles, um ihre Gesichter mitzubringen.

Jedes Panel nimmt auch die Tastatur ebenso wie die Maus: Die Pfeile bewegen, `Return` aktiviert, `Tab` geht zum benachbarten Panel weiter und `Esc` schließt.

`Super + Ctrl + 1-9` zählt die Panels im rechten Abschnitt von links nach rechts und überspringt dabei die Ablage, da sie kein eigenes Panel hat. Also entspricht die Nummer dem Symbol, auf das du zeigen würdest.

### Tailscale und Dropbox

Zwei weitere Widgets erscheinen auf der oberen Leiste nur, sobald du den passenden Dienst aus _Install > Service_ installierst, und beide tun mehr, als nur den Status zu melden. Siehe [kommerzielle Apps & Dienste](22-commercial-apps-services.md) für die Dienste selbst.

Das **Tailscale**-Panel verbindet und trennt dein Tailnet (das private Netzwerk, das Tailscale aus deinen Maschinen macht), wechselt zwischen Konten und wählt einen Exit-Node aus, eine Maschine, durch die dein Internetverkehr austritt (deine eigenen Maschinen und Mullvad-Regionen tauchen beide in dieser Liste auf).

Es durchstöbert auch deine Maschinen. Mit einer ausgewählten Maschine sendet `s` Dateien per Taildrop an sie, Tailscales Dateiübertragung, was der schnellste Weg ist, eine Datei auf dein Telefon oder einen anderen Laptop zu bewegen. `c` kopiert die IP der Maschine, `n` ihren Namen und `d` ihren vollständigen DNS-Namen. Auf jeder Maschinenzeile gibt es auch eine Senden-Schaltfläche, falls du lieber klickst. Dasselbe aus dem Terminal ist `omarchy tailscale send <machine> [file...]`. Siehe [Netzwerk](36-networking.md) für mehr.

Das **Dropbox**-Panel kümmert sich um die Anmeldung, zeigt, wie viel Speicher du verbraucht hast, und listet kürzlich synchronisierte Dateien auf.

Wird einer der beiden Dienste entfernt, verschwindet sein Widget wieder von der oberen Leiste.

## Ton und Bluetooth

Zwei Panels decken alles ab, was du hörst und was dich hört: Audio auf `Super + Ctrl + A` und Bluetooth auf `Super + Ctrl + B`. Beide öffnen sich auch über ihre Symbole in der oberen Leiste.

### Bluetooth-Kopfhörer, Lautsprecher, Mäuse und Tastaturen verbinden

1. Versetze das Gerät in den Kopplungsmodus. Das ist üblicherweise ein langes Drücken seiner Power- oder Bluetooth-Taste, bis ein Licht blinkt.
2. Öffne das Bluetooth-Panel mit `Super + Ctrl + B`. Es sucht, sobald es sich öffnet. Wenn Bluetooth aus ist, schalte es zuerst im Panel ein.
3. Finde das Gerät unter _AVAILABLE_ und drücke auf _Pair_.

Das war's. Das Gerät rückt nach oben zu _CONNECTED_, und von da an verbindet es sich von selbst wieder, wenn es in der Nähe eingeschaltet wird. Es bleibt im Panel unter _PAIRED_, während es weg ist, wo du es von Hand _Connect_ kannst, es _Disconnect_ kannst oder es _Forget_ kannst, um von vorn anzufangen.

Wenn der Ton weiter aus dem Laptop kommt, nachdem sich die Kopfhörer verbunden haben, wähle sie im Audio-Panel als Ausgabe aus.

### Auswählen, wo Ton herauskommt und hineingeht

Das Audio-Panel hat drei Teile:

- _OUTPUT_ hat die Lautstärke und jeden Ort, an den Ton gehen kann: Laptop-Lautsprecher, Kopfhörer, ein Monitor über HDMI, ein Bluetooth-Lautsprecher. Klicke einen an, um alles dorthin zu senden, auch das, was schon spielt.
- _INPUT_ tut dasselbe für Mikrofone.
- _SOURCES_ listet jede App auf, die gerade Ton macht, mit einer eigenen Lautstärke, sodass du einen Browser-Tab oder ein Spiel leiser drehen kannst, ohne den Rest anzufassen. Es erscheint nur, während etwas spielt.

Auf der Tastatur tun die Lautstärke- und Stummschalttasten, was du erwartest, und `Alt` mit Lautstärke hoch oder runter bewegt sich in feineren Schritten. `Shift + Mute` springt zur nächsten Ausgabe, was der schnelle Weg ist, zwischen Lautsprechern und Kopfhörern zu wechseln. Die Mikrofon-Stummschalttaste schaltet das Mikrofon stumm.

### Vom Terminal aus

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Ob Bluetooth an ist und was verbunden ist |
| `omarchy bluetooth on`, `off`, `toggle` | Das Bluetooth-Funkmodul, über Neustarts hinweg gemerkt |
| `omarchy bluetooth scan` | Nach Geräten in der Nähe suchen |
| `omarchy bluetooth pair "AirPods Pro"` | Ein Gerät per Name oder Adresse koppeln, ihm vertrauen und es verbinden |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Dasselbe wie die Schaltflächen des Panels |
| `omarchy audio output switch` | Zur nächsten Ausgabe springen |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Lautstärke, oder `+1` und `-1` für feine Schritte |
| `omarchy audio input mute` | Das Mikrofon stummschalten oder die Stummschaltung aufheben |

Wenn Ton oder Bluetooth ganz aufhört zu funktionieren, siehe [Fehlerbehebung](50-troubleshooting.md).

## Indikatoren

Der kleine Cluster in der Mitte ist das Indikatoren-Widget. Das sind Status-Glyphen für Modi, die du eingeschaltet hast: Nicht stören, Nachtlicht, eine anstehende [Erinnerung](13-reminders.md), eine aktive Bildschirmaufnahme und wach bleiben, plus rote Warnungen, während passwortloses sudo oder [passwortlose Anmeldung](49-security.md#passwordless-login) an ist. Sie leuchten auf, wenn der Modus aktiv ist, und halten sich sonst zurück. Fahre mit der Maus direkt daneben, wo die inaktiven sitzen würden, und jene blenden gedimmt ein, sodass du einen anklicken kannst, um ihn einzuschalten, ohne seine Tastenkombination zu kennen. Ein Klick auf einen aktiven schaltet ihn wieder aus. Einer mehr ist nur Status: Eine Remote-Sitzung leuchtet rot, während jemand über gliff mit dieser Maschine verbunden ist. Die Modi selbst sind in [Umschalter](16-toggles-idle-screensaver.md) beschrieben.

Wenn du sie lieber immer sichtbar hättest, setze `alwaysShow` auf `true` beim Eintrag `omarchy.indicators` in [der Konfigurationsdatei](#the-config-file). Und wenn dich nur einige davon interessieren, liste die gewünschten in `items` auf: `["Dnd", "Reminder", "NightLight"]`. Du kannst mehr als ein Indikatoren-Widget haben, sodass verschiedene Abschnitte verschiedene Teilmengen zeigen können.

## Die Leiste umordnen

Du musst keine Konfigurationsdatei öffnen, um Dinge zu verschieben. Du tust es mit der Maus:

- **Die Leiste verschieben.** Greife eine leere Stelle der Leiste um die Mitte herum und ziehe sie zu einer anderen Bildschirmkante, und die Leiste zieht dorthin um. Links, rechts, oben oder unten funktionieren alle, und jedes Widget passt sich an (vertikale Leisten fallen auf kompakte Nur-Symbol-Formen zurück). Klicken und Halten startet denselben Zug.
- **Ihren Hintergrund ändern.** Doppelklicke mit der linken Taste auf dieselbe leere Stelle, um den Hintergrund der Leiste von klar zu glasig zu undurchsichtig durchzuwechseln.
- **Ein Widget verschieben.** Ziehe ein beliebiges Widget, um es umzuordnen oder es in einen anderen Abschnitt zu werfen. Die anderen Widgets rücken auseinander, um dort Platz zu machen, wo es landen wird.

Die Mitte der Leiste ist eine Box: Was darin ist, bleibt als eine Gruppe zentriert, und die Widgets zu beiden Seiten von ihr hängen an ihren Kanten. Während du ein Widget ziehst, zeigt sich die Box als Umriss oder, wenn sie leer ist, als Linie quer über die Leiste, und du kannst in sie hinein oder daneben ablegen. Wenn ein Ablegen in der Box landen würde, wächst die Box, um das Widget aufzunehmen.

Ein Widget, das du in der Nähe haben, aber nicht immer sehen willst, kann in die Schublade der Ablage gehen: Ziehe es auf die Ablage, und die Schublade öffnet sich, um es aufzunehmen. Es sitzt dort nach den App-Symbolen, taucht auf, wann immer die Schublade es tut, und hält seine Schublade offen, während sein Panel oben ist. Ziehe es zurück auf die Leiste, um es zurückzulegen.

Wenn du lieber aus einem Menü auswählst, hat _Appearance > Menu Bar_ die Position, und _Background_ wählt aus, wie die Leiste gezeichnet wird: _Opaque_, _Glassy_ (durchsichtig, mit dem, was dahinter ist, verschwommen) oder _Clear_.

Dieselben Dinge haben Befehle, was du für ein [Dotfiles](44-dotfiles.md)-Setup willst:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Um ein Widget ganz hinzuzufügen oder zu entfernen, verwende die Plugin-Befehle. `omarchy plugin list` gibt jedes Widget aus, das die Shell kennt, mit seiner ID, und dann:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Die Leiste ausblenden

`Super + Shift + Space` schaltet die Leiste aus und wieder ein. Panels und Tastenkombinationen funktionieren weiter, du bekommst nur die Pixel zurück. Es steht auch im Menü unter _Appearance > Menu Bar > Hide_.

## Die Konfigurationsdatei

Alles davon wird in `~/.config/omarchy/shell.json` gespeichert, unter dem Schlüssel `bar`. Hier ist eine gekürzte Version:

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

Jedes Widget ist ein Eintrag in einem der fünf Layout-Arrays, und seine Einstellungen sitzen inline auf diesem Eintrag. Es gibt keine separate Einstellungsdatei und kein `config`-Unterobjekt. Das `format`, `formatAlt` (wohin ein Rechtsklick durchwechselt) und `verticalFormat` der Uhr leben alle direkt dort auf `{ "id": "omarchy.clock" }`.

`center` ist die Box in der Mitte der Leiste: Alles darin ist als eine Gruppe auf dem Bildschirm zentriert. `centerBegin` und `centerEnd` hängen zu beiden Seiten der Box, und so bleibt die Uhr exakt in der Mitte, selbst wenn Wetter und Update-Abzeichen kommen und gehen. Lege mehr als ein Widget in `center` und sie werden zusammen zentriert; lass es leer und `centerBegin` und `centerEnd` treffen sich in der Mitte der Leiste.

Eine Regel, die es wert ist, verinnerlicht zu werden: **Sobald du deine eigene `shell.json` hast, ist sie die, die zählt**. Bis du irgendetwas anpasst, liest die Shell Omarchys Standarddatei. In dem Moment, in dem du ein Widget ziehst, `omarchy bar` ausführst oder die Datei selbst bearbeitest, gehört sie dir. Omarchy mischt seine Standards nicht in deine Datei, sodass neue Standard-Widgets in künftigen Omarchy-Versionen nicht automatisch auf deiner Leiste erscheinen werden. `omarchy bar defaults` legt das mitgelieferte Layout zurück, wann immer du eine saubere Ausgangslage willst.

Dieselbe Datei hält auch deine Leerlauf-Zeiten auf der obersten Ebene, außerhalb des `bar`-Schlüssels. Siehe [Leerlauf](16-toggles-idle-screensaver.md#idle).
