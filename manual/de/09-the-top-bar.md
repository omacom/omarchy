# Die obere Leiste

Der Streifen am oberen Rand deines Bildschirms ist die obere Leiste. Sie zeigt deine Arbeitsbereiche, die Uhr und den Zustand von Sound, Netzwerk, Akku und dem Rest, und jedes Symbol darauf öffnet ein Panel, in dem du diese Dinge änderst. Sie ist der einzige Teil des Desktops, der immer auf dem Bildschirm ist, also lohnt es sich zu wissen, was all diese kleinen Glyphen tun.

Die obere Leiste ist Teil der Omarchy-Shell, dem einzigen Programm, das auch das Menü, die Benachrichtigungen, die Popups für Lautstärke und Helligkeit und den Sperrbildschirm zeichnet. Deshalb passt ihr Theme perfekt zu allem anderen und deshalb öffnet sich ein Panel sofort, statt eine neue App zu starten.

## Was standardmäßig darauf ist

Die obere Leiste hat drei Abschnitte:

- **Links:** das Omarchy-Logo (das das Omarchy-Menü öffnet) und die Arbeitsbereichsanzeigen.
- **Mitte:** die Status-[Indikatoren](#indicators), die Uhr, Elsewhen (eine Weltuhr), das Wetter und ein Omarchy-Update-Abzeichen.
- **Rechts:** der System-Tray (Symbole von laufenden Apps), das Tastaturlayout, Agenten, Bluetooth, Audio, Netzwerk, Display und Stromversorgung.

![Die linke Seite der oberen Leiste: das Omarchy-Logo und die Arbeitsbereichsnummern](images/top-bar-left.webp)
![Die Mitte der oberen Leiste: Statusindikatoren, die Uhr, die Weltuhr und das Wetter](images/top-bar-center.webp)

![Die rechte Seite der oberen Leiste: der Tray, dann Agenten, Bluetooth, Audio, Display, Netzwerk und Stromversorgung](images/top-bar-right.webp)

Einige davon tauchen nur auf, wenn sie etwas zu sagen haben:

- Das Tastaturlayout erscheint nur, wenn du mehr als ein Layout oder eine Eingabemethode konfiguriert hast.
- Das Update-Abzeichen erscheint nur, wenn ein Omarchy-Update wartet.
- Ein Kamera-Widget erscheint rechts, während deine Webcam in Gebrauch ist, mit Gamma, Kontrast und Sättigung für ihr Bild.
- Ein Shure MV7+ Widget erscheint rechts, während dieses Mikrofon eingesteckt ist.

## Herumklicken

Fast jedes Widget tut etwas bei Links-, Rechts- und Mittelklick, und mehrere reagieren auf Scrollen. Das ist der Teil, den die Leute verpassen: Auf der rechten und mittleren Taste versteckt sich viel von dem guten Zeug.

| Widget | Links | Rechts | Mitte / Scrollen |
| --- | --- | --- | --- |
| Menü | Omarchy-Menü | Neues Terminal | — |
| Arbeitsbereiche | Diesen Arbeitsbereich auf diesem Monitor fokussieren | — | Scrollen: nächster/vorheriger Arbeitsbereich |
| Uhr | Kalender-Popup | Das Label-Format durchwechseln | Mitte: Zeitzonen-Auswahl |
| Weltuhr | Weltuhr-Panel | Aktualisieren | Mitte: aktualisieren |
| Wetter | Vorhersage-Popup | Vollständiges Wetter als Benachrichtigung | Mitte: aktualisieren |
| Audio | Audio-Panel | Stummschalten | Mitte: Panel · Scrollen: Lautstärke |
| Mikrofon | Das Mikrofon stummschalten | — | Mitte: Audio-Panel · Scrollen: Eingabelautstärke |
| Netzwerk | Netzwerk-Panel | — | — |
| Bluetooth | Bluetooth-Panel | Den Funk umschalten | — |
| Display | Display-Panel | — | Scrollen: Helligkeit |
| Stromversorgung | Stromversorgungs-Panel | Die Akku-Prozentanzeige umschalten | — |
| Medien | Wiedergabe/Pause | Cover-Art-Popup | Mitte: nächster · Scrollen: vorheriger/nächster |
| Agenten | Agenten-Panel | Deinen Agenten starten | Mitte: Nutzung aktualisieren |
| Tray | Darüberfahren, um die Schublade zu zeigen | Rechtsklick auf den Chevron, um ihn zu verwalten | — |
| Omarchy-Update | Das Update ausführen | — | — |

Nicht alles in dieser Tabelle ist standardmäßig auf deiner oberen Leiste. Das Medien-Widget (was gerade spielt, mit scrollendem Track und Künstler) und das Mikrofon-Widget sind beide eingebaut, aber standardmäßig aus. Füge sie hinzu, wenn du sie willst, wie unter [die Leiste neu anordnen](#rearranging-the-bar) beschrieben.

## Die Panels

Ein Klick auf ein Symbol auf der oberen Leiste öffnet ein Panel, das ein richtiges Popup mit Schiebereglern, Listen und Tastaturnavigation ist statt eines Tooltips. Jedes hat auch ein Tastenkürzel, sodass du nie auf eine 16-Pixel-Glyphe zielen musst:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Netzwerk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Stromversorgung |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Weltuhr |
| `Super + Ctrl + X` | Agenten |
| `Super + Ctrl + 1-9` | Das n-te Panel im rechten Abschnitt umschalten |

Bluetooth, Audio, Display und Stromversorgung sind auch im Omarchy-Menü unter _Setup > Hardware_, und Wi-Fi unter _Setup > Network_, jeweils solange ihr Symbol auf der Leiste ist.

Die Panels sind keine reinen Anzeigen. Dort erledigst du die Sache tatsächlich:

- **Audio** hat einen Master-Lautstärkeregler, eine Auswahl für Ausgabegeräte und einen Mixer pro App, sodass du diesen einen Browser-Tab herunterdrehen kannst, ohne alles andere anzufassen.
- **Netzwerk** sucht nach Wi-Fi, zeigt die Signalstärke, verbindet und lässt dich einen DNS-Anbieter auswählen.
- **Bluetooth** listet deine Geräte mit Verbinden/Trennen und Akkuständen. Ein neues zu koppeln wird unter [Sound und Bluetooth](#sound-and-bluetooth) behandelt.
- **Stromversorgung** zeigt Ladung, Größe und Gesundheit deines Akkus und wie viel Akku der letzte Schlaf verbraucht hat. Sie zeichnet die letzten 24 Stunden Akkustand und Zeit am Strom auf (fahre über eine Stunde, um zu sehen, was sie verbraucht hat) neben deiner Bildschirm-an-Zeit. Sie begrenzt auch das Laden, um den Akku zu schonen (mit einem einmaligen Auffüllen auf 100 % für den Fall, dass du reist), und wechselt Stromprofile (sie merkt sich eine separate Auswahl für Akku und AC).
- **Display** zeigt ein Display auf einmal, mit seiner Helligkeit, Textgröße, Skalierung, Auflösung und Bildwiederholrate. Mit mehr als einem Bildschirm zeigt eine Karte darunter alle in ihren relativen Größen: Ziehe eins neben ein anderes, um sie anzuordnen, rechtsklicke eins, um es zu drehen, oder wechsle das ganze Setup zwischen Extend und Mirror. Siehe [Monitore](34-monitors.md) für mehr.
- **Uhr** öffnet ein Monatsraster mit ISO-Wochennummern und Monatswechsel.
- **Weltuhr** hält eine Zeile pro Stadt, mit ihrem Wetter und wie ihr Tag läuft. Die Suche findet Städte ebenso wie Zeitzonen, sodass Fort Lauderdale Fort Lauderdale ist und nicht New York. Wenn die Zeile oben die falsche Stadt nennt, klicke sie an und sage, wo du bist. Wähle irgendwo in einer anderen Zeitzone und die Systemuhr zieht auch dorthin um, was praktisch ist, wenn du reist. Fahre über eine Stadt und klicke die Personen-Schaltfläche, um zu sagen, wer dort lebt: einfache Namen oder `@` GitHub-Handles, um ihre Gesichter mitzubringen.

Jedes Panel nimmt auch die Tastatur ebenso wie die Maus: Die Pfeile bewegen, `Return` aktiviert, `Tab` wechselt zum benachbarten Panel und `Esc` schließt.

`Super + Ctrl + 1-9` zählt Panels von links nach rechts im rechten Abschnitt und überspringt den Tray, da er kein eigenes Panel hat. Also entspricht die Zahl dem Symbol, auf das du zeigen würdest.

### Tailscale und Dropbox

Zwei weitere Widgets erscheinen erst auf der oberen Leiste, sobald du den passenden Dienst aus _Install > Service_ installierst, und beide tun mehr, als nur den Status zu melden. Siehe [kommerzielle Apps & Dienste](22-commercial-apps-services.md) für die Dienste selbst.

Das **Tailscale**-Panel verbindet und trennt dein Tailnet (das private Netzwerk, das Tailscale aus deinen Maschinen macht), wechselt zwischen Konten und wählt einen Exit-Node, eine Maschine, durch die dein Internetverkehr austritt (deine eigenen Maschinen und Mullvad-Regionen tauchen beide in dieser Liste auf).

Es durchsucht auch deine Maschinen. Mit einer ausgewählten sendet `s` Dateien an sie über Taildrop, Tailscales Dateiübertragung, was der schnellste Weg ist, eine Datei auf dein Handy oder einen anderen Laptop zu bewegen. `c` kopiert die IP der Maschine, `n` ihren Namen und `d` ihren vollständigen DNS-Namen. Es gibt auch eine Senden-Schaltfläche in jeder Maschinenzeile, wenn du lieber klickst. Dasselbe aus dem Terminal ist `omarchy tailscale send <machine> [file...]`. Siehe [Netzwerk](36-networking.md) für mehr.

Das **Dropbox**-Panel kümmert sich um die Anmeldung, zeigt, wie viel Speicher du verbraucht hast, und listet kürzlich synchronisierte Dateien.

Das Entfernen eines der beiden Dienste nimmt sein Widget wieder von der oberen Leiste.

## Sound und Bluetooth

Zwei Panels decken alles ab, was du hörst und was dich hört: Audio auf `Super + Ctrl + A` und Bluetooth auf `Super + Ctrl + B`. Beide öffnen sich auch über ihre Symbole auf der oberen Leiste.

### Bluetooth-Kopfhörer, -Lautsprecher, -Mäuse und -Tastaturen verbinden

1. Versetze das Gerät in den Kopplungsmodus. Das ist normalerweise ein langes Drücken seiner Power- oder Bluetooth-Taste, bis ein Licht blinkt.
2. Öffne das Bluetooth-Panel mit `Super + Ctrl + B`. Es scannt, sobald es sich öffnet. Wenn Bluetooth aus ist, schalte es zuerst im Panel ein.
3. Finde das Gerät unter _AVAILABLE_ und drücke _Pair_.

Das war's. Das Gerät wandert nach oben zu _CONNECTED_, und von da an verbindet es sich von selbst wieder, wenn es in der Nähe eingeschaltet wird. Es bleibt im Panel unter _PAIRED_, während es weg ist, wo du es von Hand per _Connect_ verbinden, per _Disconnect_ trennen oder per _Forget_ vergessen kannst, um von vorn anzufangen.

Wenn der Sound nach dem Verbinden der Kopfhörer weiter aus dem Laptop kommt, wähle sie als Ausgabe im Audio-Panel.

### Auswählen, wo Sound herauskommt und hineingeht

Das Audio-Panel hat drei Teile:

- _OUTPUT_ hat die Lautstärke und jeden Ort, an den Sound gehen kann: Laptop-Lautsprecher, Kopfhörer, ein Monitor über HDMI, ein Bluetooth-Lautsprecher. Klicke einen an, um alles dorthin zu senden, einschließlich dessen, was bereits spielt. AirPods mit Noise Cancelling zeigen hier auch ihren Akku und drei Hörmodi: _Noiseless_ blockiert die Welt, _Adaptive_ passt sich an sie an und _Transparent_ lässt sie hinein.
- _INPUT_ tut dasselbe für Mikrofone.
- _SOURCES_ listet jede App, die gerade Sound macht, mit einer eigenen Lautstärke, sodass du einen Browser-Tab oder ein Spiel herunterdrehen kannst, ohne den Rest anzufassen. Es taucht nur auf, während etwas spielt.

Auf der Tastatur tun die Lautstärke- und Stummschalttasten, was du erwartest, und `Alt` mit Lautstärke hoch oder runter bewegt sich in feineren Schritten. `Shift + Mute` springt zur nächsten Ausgabe, was der schnelle Weg ist, zwischen Lautsprechern und Kopfhörern zu wechseln. Die Mikrofon-Stummschalttaste schaltet das Mikrofon stumm.

### Aus dem Terminal

| Befehl | Was er tut |
| --- | --- |
| `omarchy bluetooth status` | Ob Bluetooth an ist und was verbunden ist |
| `omarchy bluetooth on`, `off`, `toggle` | Der Bluetooth-Funk, über Neustarts hinweg gemerkt |
| `omarchy bluetooth scan` | Nach Geräten in der Nähe suchen |
| `omarchy bluetooth pair "AirPods Pro"` | Ein Gerät koppeln, ihm vertrauen und es verbinden, per Name oder Adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Dasselbe wie die Schaltflächen des Panels |
| `omarchy audio output switch` | Zur nächsten Ausgabe springen |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Lautstärke, oder `+1` und `-1` für feine Schritte |
| `omarchy audio input mute` | Das Mikrofon stummschalten oder die Stummschaltung aufheben |

Wenn Sound oder Bluetooth ganz aufhören zu funktionieren, siehe [Fehlerbehebung](50-troubleshooting.md).

## Indikatoren

Der kleine Haufen in der Mitte ist das Indikatoren-Widget. Das sind Statusglyphen für Modi, die du eingeschaltet hast: Nicht stören, Nachtlicht, eine eingereihte [Erinnerung](13-reminders.md), eine aktive Bildschirmaufnahme und Wachbleiben, plus Warnungen, in den meisten Themes rot, während passwordless sudo oder [passwortlose Anmeldung](49-security.md#passwordless-login) an ist. Sie leuchten auf, wenn der Modus aktiv ist, und bleiben sonst aus dem Weg. Fahre direkt neben sie, wo die inaktiven sitzen würden, und jene blenden gedimmt ein, sodass du einen anklicken kannst, um ihn einzuschalten, ohne sein Tastenkürzel zu kennen. Ein Klick auf einen aktiven schaltet ihn wieder aus. Einer mehr ist nur Status: Eine Remote-Sitzung leuchtet rot, während jemand über gliff mit dieser Maschine verbunden ist. Die Modi selbst werden in [Umschalter](16-toggles-idle-screensaver.md) behandelt.

Während [Omarchy Dictation](15-text-extraction-dictation.md) zuhört, erscheint ein Mikrofon in der Leiste. Klicke es an, um die Aufnahme zu stoppen und den Text einzufügen.

Wenn du sie lieber immer sichtbar hättest, setze `alwaysShow` auf `true` beim Eintrag `omarchy.indicators` in [der Konfigurationsdatei](#the-config-file). Und wenn dich nur einige davon interessieren, liste die, die du willst, in `items` auf: `["Dnd", "Reminder", "NightLight"]`. Du kannst mehr als ein Indikatoren-Widget haben, sodass verschiedene Abschnitte verschiedene Teilmengen zeigen können.

## Die Leiste neu anordnen

Du musst keine Konfigurationsdatei öffnen, um Dinge zu verschieben. Du tust es mit der Maus:

- **Die Leiste verschieben.** Greife eine leere Stelle der Leiste um die Mitte herum und ziehe sie zu einem anderen Bildschirmrand, und die Leiste wandert dorthin. Links, rechts, oben oder unten funktionieren alle, und jedes Widget passt sich an (vertikale Leisten fallen auf kompakte Nur-Symbol-Formen zurück). Ein Klicken und Halten startet denselben Zug.
- **Ihren Hintergrund ändern.** Doppelklicke mit links auf dieselbe leere Stelle, um den Leistenhintergrund von klar zu glasig zu undurchsichtig zu durchlaufen.
- **Ein Widget verschieben.** Ziehe ein beliebiges Widget, um es neu anzuordnen oder es in einen anderen Abschnitt zu werfen. Die anderen Widgets rutschen auseinander, um Platz zu machen, wo es landen wird.

Die Mitte der Leiste ist eine Box: Was auch immer darin ist, bleibt als eine Gruppe zentriert, und die Widgets auf beiden Seiten davon hängen an ihren Rändern. Während du ein Widget ziehst, zeigt sich die Box als Umriss, oder als Linie über die Leiste, wenn sie leer ist, und du kannst darin oder daneben ablegen. Wenn ein Ablegen in der Box landen würde, wächst die Box, um das Widget aufzunehmen.

Ein Widget, das du in der Nähe haben, aber nicht immer sehen willst, kann in die Schublade des Trays: Ziehe es auf den Tray, und die Schublade öffnet sich, um es aufzunehmen. Es sitzt dort nach den App-Symbolen, taucht auf, wann immer die Schublade es tut, und hält seine Schublade offen, während sein Panel oben ist. Ziehe es zurück auf die Leiste, um es zurückzulegen.

Wenn du lieber aus einem Menü wählst, hat _Appearance > Menu Bar_ die Position, und _Background_ wählt, wie die Leiste gezeichnet wird: _Opaque_, _Glassy_ (durchsichtig, mit dem, was dahinter ist, verschwommen) oder _Clear_.

Dieselben Dinge haben Befehle, was du für ein [Dotfiles](44-dotfiles.md)-Setup willst:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Um ein Widget ganz hinzuzufügen oder zu entfernen, nutze die Plugin-Befehle. `omarchy plugin list` gibt jedes Widget aus, das die Shell kennt, mit seiner ID, und dann:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Eine Taskleiste oder eine Menüleiste

Drei weitere Widgets sind eingebaut und standardmäßig aus, für eine Leiste, die wie die auf dem Computer funktioniert, von dem du kommst. Sie zeigen sich auf einer Leiste oben oder unten.

| Widget | Was es ist | Einschalten |
| --- | --- | --- |
| Fensterliste | Die Fenster des Arbeitsbereichs nach Symbol und Titel. Klicke eins an, um es zu fokussieren, oder um das zu minimieren, in dem du bist; Mittelklick schließt es | `omarchy plugin enable omarchy.window-list` |
| Menüleiste | Menüs für die App, in der du bist, und ihre Fenster, und eins für das System, wenn das Omarchy-Menü nicht auf der Leiste ist | `omarchy plugin enable omarchy.menu-bar` |
| Bildschirmtitel | Die Omarchy-Version und der freie Speicher | `omarchy plugin enable omarchy.screen-title` |

Die Fensterliste und die Menüleiste bringen auch minimierte Fenster zurück. Ohne eine der beiden kommt ein Dock, das aus ist, heraus, während ein Fenster minimiert ist.

Das Omarchy-Menü kann ein Wort neben seinem Logo tragen, wie Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Die Leiste ausblenden

`Super + Shift + Space` schaltet die Leiste aus und wieder ein. Panels und Tastenkürzel funktionieren weiter, du bekommst nur die Pixel zurück. Es ist auch im Menü unter _Appearance > Menu Bar > Hide_.

## Die Konfigurationsdatei

All das wird in `~/.config/omarchy/shell.json` gespeichert, unter dem `bar`-Schlüssel. Hier ist eine gekürzte Version:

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

Jedes Widget ist ein Eintrag in einem der fünf Layout-Arrays, und seine Einstellungen sitzen inline auf diesem Eintrag. Es gibt keine separate Einstellungsdatei und kein `config`-Unterobjekt. Die `format`, `formatAlt` (wohin ein Rechtsklick durchwechselt) und `verticalFormat` der Uhr leben alle genau dort auf `{ "id": "omarchy.clock" }`.

`center` ist die Box in der Mitte der Leiste: Alles darin wird als eine Gruppe auf dem Bildschirm zentriert. `centerBegin` und `centerEnd` hängen an beiden Seiten der Box, so bleibt die Uhr exakt in der Mitte, auch wenn Wetter und Update-Abzeichen kommen und gehen. Lege mehr als ein Widget in `center` und sie werden zusammen zentriert; lasse es leer und `centerBegin` und `centerEnd` treffen sich in der Mitte der Leiste.

Eine Regel, die es wert ist, verinnerlicht zu werden: **Sobald du deine eigene `shell.json` hast, ist sie die, die zählt**. Bis du etwas anpasst, liest die Shell Omarchys Standarddatei. In dem Moment, in dem du ein Widget ziehst, `omarchy bar` ausführst oder die Datei selbst bearbeitest, gehört sie dir. Omarchy führt seine Standards nicht in deine Datei zusammen, sodass neue Standard-Widgets in zukünftigen Omarchy-Releases nicht automatisch auf deiner Leiste erscheinen werden. `omarchy bar defaults` legt das ausgelieferte Layout zurück, wann immer du eine saubere Ausgangslage willst.

Dieselbe Datei hält auch deine Idle-Zeiten auf der obersten Ebene, außerhalb des `bar`-Schlüssels. Siehe [Idle](16-toggles-idle-screensaver.md#idle).
