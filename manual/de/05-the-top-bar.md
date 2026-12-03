# Die obere Leiste

Der Streifen am oberen Rand deines Bildschirms ist die Omarchy-Leiste. Sie ist keine nachträglich angeschraubte Statusleiste, sondern Teil der Omarchy-Shell, des einzigen, lang laufenden Quickshell-Prozesses, der auch das Menü, die Benachrichtigungen, die OSD-Popups und den Sperrbildschirm zeichnet. Deshalb passt ihr Theme perfekt zu allem anderen, und deshalb öffnet sich ein Panel sofort, statt eine neue App zu starten.

Sie ist auch das einzige Stück des Desktops, das immer auf dem Bildschirm ist, also lohnt es sich zu wissen, was all diese kleinen Glyphen tun.

## Was standardmäßig darauf ist

Die Leiste hat drei Abschnitte. Links sitzen das Omarchy-Logo (der Menü-Launcher) und die Workspace-Indikatoren. In der Mitte bekommst du die Statusindikatoren, die Uhr, Elsewhen (eine Weltuhr), das Wetter und ein Omarchy-Update-Badge. Rechts: der System-Tray, das Tastaturlayout (wenn mehr als ein Layout oder eine Eingabemethode konfiguriert ist), Agents, Bluetooth, Netzwerk, Audio, Anzeige und Energie.

Einige davon tauchen nur auf, wenn sie etwas zu sagen haben. Das Tastaturlayout erscheint nur, wenn du mehr als ein Layout oder eine Eingabemethode konfiguriert hast. Das Update-Badge erscheint nur, wenn ein Omarchy-Update wartet.

## Herumklicken

Fast jedes Widget tut etwas bei Links-, Rechts- und Mittelklick, und mehrere reagieren auf Scrollen. Das ist der Teil, den die Leute übersehen — hinter der rechten und mittleren Taste versteckt sich viel von dem guten Zeug.

| Widget | Links | Rechts | Mitte / Scrollen |
| --- | --- | --- | --- |
| Menü | Omarchy-Menü | Neues Terminal | — |
| Workspaces | Diesen Workspace auf diesem Monitor fokussieren | — | Scrollen: nächster/vorheriger Workspace |
| Uhr | Kalender-Popup | Das Format der Beschriftung durchwechseln | Mitte: Zeitzonen-Auswahl |
| Weltuhr | Weltuhr-Panel | Aktualisieren | Mitte: aktualisieren |
| Wetter | Vorhersage-Popup | Vollständiges Wetter als Benachrichtigung | Mitte: aktualisieren |
| Audio | Audio-Panel | Stummschalten | Mitte: Panel · Scrollen: Lautstärke |
| Mikrofon | Das Mikrofon stummschalten | — | Mitte: Audio-Panel · Scrollen: Eingabelautstärke |
| Netzwerk | Netzwerk-Panel | — | — |
| Bluetooth | Bluetooth-Panel | Das Funkmodul umschalten | — |
| Anzeige | Anzeige-Panel | — | Scrollen: Helligkeit |
| Energie | Energie-Panel | Die Batterieprozentanzeige umschalten | — |
| Medien | Abspielen/Pausieren | Cover-Art-Popup | Mitte: weiter · Scrollen: zurück/weiter |
| Agents | Agents-Panel | Deinen Agent starten | Mitte: Nutzung aktualisieren |
| Tray | Darüberfahren, um die Schublade zu zeigen | Rechtsklick auf den Chevron zur Verwaltung | — |
| Omarchy-Update | Das Update ausführen | — | — |

Nicht alles in dieser Tabelle ist ab Werk auf deiner Leiste. Das Medien-Widget (MPRIS Now-Playing, mit einem scrollenden Track und Künstler) und das Mikrofon-Widget sind beide eingebaut, aber standardmäßig aus — füge sie hinzu, wenn du sie willst, wie unten beschrieben.

## Die Panels

Ein Klick auf ein Leisten-Symbol öffnet ein Panel, also ein richtiges Popup mit Reglern, Listen und Tastaturnavigation statt eines Tooltips. Jedes hat auch einen Hotkey, sodass du nie auf eine 16-Pixel-Glyphe zielen musst:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Netzwerk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Anzeige |
| `Super + Ctrl + P` | Energie |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Weltuhr |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Das n-te Panel im rechten Abschnitt umschalten |

Die Panels sind keine reinen Anzeigen. In ihnen erledigst du die Sache tatsächlich:

- **Audio** hat einen Master-Lautstärkeregler, eine Auswahl für das Ausgabegerät und einen Mixer pro App, sodass du diesen einen Browser-Tab leiser stellen kannst, ohne alles andere anzufassen.
- **Netzwerk** sucht nach Wi-Fi, zeigt die Signalstärke, verbindet und lässt dich einen DNS-Anbieter auswählen.
- **Bluetooth** listet deine Geräte mit Verbinden/Trennen und Batterieständen auf.
- **Energie** zeigt Batteriestatistiken, stellt die letzten 24 Stunden von Batteriestand und Zeit am Netz in einem Diagramm dar (fahre mit der Maus über eine Stunde, um zu sehen, was sie verbraucht hat), zusammen mit deiner Bildschirm-An-Zeit, begrenzt das Laden, um die Batterie zu schonen, wechselt Energieprofile (sie merkt sich eine separate Auswahl für Batterie und AC) und gibt einige Systeminfos aus.
- **Anzeige** bringt einen Helligkeitsregler, Textgröße, Presets für die Monitor-Skalierung und — wenn du mehr als einen Bildschirm hast — Steuerelemente pro Monitor mit. Siehe [Monitore](33-monitors.md) für die tiefergehende Geschichte.
- **Uhr** öffnet ein Monatsraster mit ISO-Wochennummern und Monatsschritten.
- **Weltuhr** hält eine Zeile pro Stadt, mit ihrem Wetter und wie ihr Tag gerade läuft. Die Suche findet Kleinstädte ebenso wie Zeitzonen, also ist Fort Lauderdale Fort Lauderdale und nicht New York. Wenn die Zeile oben die falsche Stadt nennt, klicke sie an und sage, wo du bist; wähle einen Ort in einer anderen Zeitzone aus, und die Systemuhr zieht dorthin mit um, was praktisch ist, wenn du reist. Fahre mit der Maus über eine Stadt und klicke auf den Personen-Button, um zu sagen, wer dort lebt — einfache Namen, oder `@`-GitHub-Handles, um ihre Gesichter mitzubringen.

Jedes Panel nimmt ebenso die Tastatur wie die Maus: Pfeile bewegen, Return aktiviert, Tab springt zum benachbarten Panel, und Escape schließt.

`Super + Ctrl + 1-9` zählt die Panels von links nach rechts im rechten Abschnitt und überspringt dabei den Tray, da er kein eigenes Panel hat. Also entspricht die Zahl dem Symbol, auf das du zeigen würdest.

### Tailscale und Dropbox

Zwei weitere Widgets erscheinen nur auf der Leiste, sobald du den passenden Dienst aus **Install → Service** installierst, und beide sollte man kennen, weil sie mehr tun, als nur den Status zu melden.

Das **Tailscale**-Panel verbindet und trennt das Tailnet, wechselt zwischen Accounts und wählt einen Exit Node aus (deine eigenen Maschinen und Mullvad-Regionen tauchen beide in dieser Liste auf). Es durchsucht auch deine Maschinen — und wenn eine ausgewählt ist, sendet `s` Dateien über Taildrop an sie, was der schnellste Weg ist, eine Datei auf dein Telefon oder einen anderen Laptop zu bewegen. `c` kopiert die IP der Maschine, `n` ihren Namen und `d` ihren vollständigen DNS-Namen. Auf jeder Maschinenzeile gibt es auch einen Senden-Button, falls du lieber klickst. Dasselbe aus dem Terminal ist `omarchy tailscale send <machine> [file...]`.

Das **Dropbox**-Panel übernimmt den Login, zeigt, wie viel Speicher du verbraucht hast, und listet kürzlich synchronisierte Dateien auf.

Das Entfernen eines der beiden Dienste nimmt sein Widget wieder von der Leiste.

## Indikatoren

Der kleine Cluster in der Mitte ist das Indikatoren-Widget. Das sind Statusglyphen für Modi, die du eingeschaltet hast: Nicht stören, Nachtlicht, eine eingereihte [Erinnerung](09-reminders.md), eine aktive Bildschirmaufnahme und Wach bleiben, plus Warnungen, solange passwortloses sudo an ist oder jemand mit einer Remote-Sitzung verbunden ist. Sie leuchten auf, wenn der Modus aktiv ist, und halten sich sonst aus dem Weg — fahre mit der Maus direkt daneben, dorthin, wo die inaktiven sitzen würden, um einen Blick auf sie zu werfen. Ein Klick auf einen Indikator schaltet diesen Modus um. Einer mehr ist reine Statusanzeige: Eine Remote-Sitzung leuchtet rot, solange jemand über gliff mit dieser Maschine verbunden ist.

Wenn du sie lieber immer sichtbar hättest, setze `alwaysShow` auf dem Widget auf `true`. Und wenn dich nur einige davon interessieren, liste in `items` die auf, die du willst: `["Dnd", "Reminder", "NightLight"]`. Du kannst mehr als ein Indikatoren-Widget haben, sodass verschiedene Abschnitte verschiedene Teilmengen zeigen können.

## Die Leiste umsortieren

Die Leiste konfiguriert sich selbst. Du musst keine Konfigurationsdatei öffnen, um Dinge zu verschieben.

Greife dir eine leere Stelle der Leiste um die Mitte herum und ziehe sie in Richtung eines anderen Bildschirmrands, und die Leiste bewegt sich dorthin — links, rechts, oben oder unten funktionieren alle, und jedes Widget passt sich an (vertikale Leisten fallen auf kompakte, reine Symbolformen zurück). Ein Klicken-und-Halten startet denselben Ziehvorgang. Doppelklicke mit der linken Taste auf dieselbe leere Stelle, um den Leistenhintergrund von durchsichtig zu glasig zu undurchsichtig durchzuwechseln. Und ziehe ein beliebiges Widget, um es umzusortieren oder in einen anderen Abschnitt zu werfen; die anderen Widgets rücken auseinander, um dort Platz zu schaffen, wo es landen wird.

Die Mitte der Leiste ist eine Box: Was auch immer darin ist, bleibt als eine Gruppe zentriert, und die Widgets auf beiden Seiten davon hängen an ihren Rändern. Während du ein Widget ziehst, zeigt sich die Box als Umriss, oder als Linie quer über die Leiste, wenn sie leer ist, und du kannst in sie hinein oder daneben fallen lassen. Wenn ein Ablegen in der Box landen würde, wächst die Box, um das Widget aufzunehmen.

Ein Widget, das du in der Nähe haben, aber nicht immer im Blick haben willst, kann in die Schublade des Tray: Ziehe es auf den Tray, und die Schublade öffnet sich, um es aufzunehmen. Es sitzt dort nach den App-Symbolen, taucht immer auf, wenn die Schublade es tut, und hält seine Schublade offen, solange sein Panel oben ist. Ziehe es zurück hinaus auf die Leiste, um es zurückzulegen.

Wenn du lieber aus einem Menü auswählst, hat **Appearance → Menu Bar** die Position, und **Bar Background** wählt aus, wie die Leiste gezeichnet wird: **Opaque Bar**, **Glassy Bar** (durchsichtig, mit dem dahinter Liegenden verschwommen) oder **Clear Bar**.

Dieselben Dinge haben Befehle, was das ist, was du für ein [dotfiles](31-dotfiles.md)-Setup willst:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Zum Hinzufügen oder vollständigen Entfernen eines Widgets verwende die Plugin-Befehle. `omarchy plugin list` gibt jedes Widget aus, das die Shell kennt, mit seiner ID, und dann:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Die Leiste ausblenden

`Super + Shift + Space` schaltet die Leiste aus und wieder ein, ohne die Shell zu töten — Panels und Hotkeys funktionieren weiter, du bekommst nur die Pixel zurück. Es steht auch im Menü unter **Appearance → Menu Bar → Hide Bar**.

## Die Konfigurationsdatei

All das wird in `~/.config/omarchy/shell.json` gespeichert, unter dem Schlüssel `bar`. Hier ist eine gekürzte Version:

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

Jedes Widget ist ein Eintrag in einem der fünf Layout-Arrays, und seine Einstellungen sitzen inline auf diesem Eintrag — es gibt keine separate Einstellungsdatei und kein `config`-Unterobjekt. Das `format`, `formatAlt` (wohin ein Rechtsklick weiterwechselt) und `verticalFormat` der Uhr leben alle direkt dort auf `{ "id": "omarchy.clock" }`.

`center` ist die Box in der Mitte der Leiste: Alles darin wird als eine Gruppe auf dem Bildschirm zentriert. `centerBegin` und `centerEnd` hängen an beiden Seiten der Box, und so bleibt die Uhr exakt in der Mitte, selbst wenn Wetter und Update-Badge kommen und gehen. Lege mehr als ein Widget in `center`, und sie werden zusammen zentriert; lasse es leer, und `centerBegin` und `centerEnd` treffen sich in der Mitte der Leiste.

Eine Regel, die es wert ist, verinnerlicht zu werden: **Sobald du deine eigene `shell.json` hast, ist sie kanonisch**. Bis du irgendetwas anpasst, liest die Shell Omarchys Standarddatei. In dem Moment, in dem du ein Widget ziehst, `omarchy bar` ausführst oder die Datei selbst bearbeitest, gehört sie dir — es gibt kein tiefes Mergen, also werden neue Standard-Widgets in zukünftigen Omarchy-Releases nicht automatisch auf deiner Leiste erscheinen. `omarchy bar defaults` legt das ausgelieferte Layout zurück, wann immer du eine saubere Ausgangslage willst.

Dieselbe Datei hält auch deine Leerlaufzeiten auf der obersten Ebene, außerhalb des `bar`-Schlüssels: `idle.screensaver` und `idle.lock`, beide in Sekunden, seit du in den Leerlauf gegangen bist. Also setzt der Standard-Bildschirmschoner bei 150 Sekunden ein und die Sperre bei 300.
