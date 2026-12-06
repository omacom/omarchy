# Die obere Leiste

Der Streifen am oberen Rand deines Bildschirms ist die obere Leiste. Sie zeigt deine Arbeitsbereiche, die Uhr und den Zustand von Ton, Netzwerk, Akku und dem Rest, und jedes Symbol darauf öffnet ein Panel, in dem du diese Dinge änderst. Sie ist das einzige Stück des Desktops, das immer auf dem Bildschirm ist, also lohnt es sich zu wissen, was all diese kleinen Glyphen tun.

Die obere Leiste ist Teil der Omarchy-Shell, des einen Programms, das auch das Menü, die Benachrichtigungen, die Popups für Lautstärke und Helligkeit und den Sperrbildschirm zeichnet. Deshalb passt ihr Theme perfekt zu allem anderen und deshalb öffnet sich ein Panel sofort, statt eine neue App zu starten.

## Was standardmäßig darauf ist

Die obere Leiste hat drei Abschnitte:

- **Links:** das Omarchy-Logo (das das Omarchy-Menü öffnet) und die Arbeitsbereichsanzeigen.
- **Mitte:** die Status-[Indikatoren](#indicators), die Uhr, Elsewhen (eine Weltuhr), das Wetter und ein Omarchy-Update-Abzeichen.
- **Rechts:** die Systemablage (Symbole von laufenden Apps), das Tastaturlayout, Agents, Bluetooth, Audio, Netzwerk, Display und Power.

![Die linke Seite der oberen Leiste: das Omarchy-Logo und die Arbeitsbereichsnummern](images/top-bar-left.webp)
![Die Mitte der oberen Leiste: Statusindikatoren, die Uhr, die Weltuhr und das Wetter](images/top-bar-center.webp)

![Die rechte Seite der oberen Leiste: die Ablage, dann Agents, Bluetooth, Audio, Display, Netzwerk und Power](images/top-bar-right.webp)

Einige davon tauchen nur auf, wenn sie etwas zu sagen haben:

- Das Tastaturlayout erscheint nur, wenn du mehr als ein Layout oder eine Eingabemethode konfiguriert hast.
- Das Update-Abzeichen erscheint nur, wenn ein Omarchy-Update wartet.
- Ein Kamera-Widget erscheint rechts, während deine Webcam in Gebrauch ist, mit Gamma, Kontrast und Sättigung für ihr Bild.
- Ein Shure MV7+ Widget erscheint rechts, während dieses Mikrofon eingesteckt ist.

## Herumklicken

Fast jedes Widget tut etwas bei Links-, Rechts- und Mittelklick, und mehrere reagieren auf Scrollen. Das ist der Teil, den die Leute übersehen: Hinter der rechten und mittleren Taste versteckt sich viel von dem guten Zeug.

| Widget | Links | Rechts | Mitte / Scrollen |
| --- | --- | --- | --- |
| Menü | Omarchy-Menü | Neues Terminal | — |
| Arbeitsbereiche | Diesen Arbeitsbereich auf diesem Monitor fokussieren | — | Scrollen: nächster/vorheriger Arbeitsbereich |
| Uhr | Kalender-Popup | Das Beschriftungsformat durchschalten | Mitte: Zeitzonen-Auswahl |
| Weltuhr | Weltuhr-Panel | Aktualisieren | Mitte: aktualisieren |
| Wetter | Vorhersage-Popup | Komplettes Wetter als Benachrichtigung | Mitte: aktualisieren |
| Audio | Audio-Panel | Stumm schalten | Mitte: Panel · Scrollen: Lautstärke |
| Mikrofon | Das Mikrofon stumm schalten | — | Mitte: Audio-Panel · Scrollen: Eingabelautstärke |
| Netzwerk | Netzwerk-Panel | — | — |
| Bluetooth | Bluetooth-Panel | Das Funkmodul umschalten | — |
| Display | Display-Panel | — | Scrollen: Helligkeit |
| Power | Power-Panel | Die Akkuprozente umschalten | — |
| Medien | Abspielen/Pause | Cover-Art-Popup | Mitte: weiter · Scrollen: zurück/weiter |
| Agents | Agents-Panel | Deinen Agent starten | Mitte: Nutzung aktualisieren |
| Tray | Darüberfahren, um die Schublade zu zeigen | Rechtsklick auf das Chevron zum Verwalten | — |
| Omarchy-Update | Das Update ausführen | — | — |

Nicht alles in dieser Tabelle ist von Haus aus auf deiner oberen Leiste. Das Medien-Widget (was gerade spielt, mit scrollendem Track und Künstler) und das Mikrofon-Widget sind beide eingebaut, aber standardmäßig aus. Füge sie hinzu, wenn du sie willst, wie unter [die Leiste neu anordnen](#rearranging-the-bar) beschrieben.

## Die Panels

Ein Symbol auf der oberen Leiste anzuklicken öffnet ein Panel, was ein richtiges Popup mit Reglern, Listen und Tastaturnavigation ist statt eines Tooltips. Jedes hat auch einen Hotkey, sodass du nie auf eine 16-Pixel-Glyphe zielen musst:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Netzwerk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Weltuhr |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Das n-te Panel im rechten Abschnitt umschalten |

Die Panels sind keine reinen Anzeigen. Sie sind der Ort, wo du die Sache tatsächlich tust:

- **Audio** hat einen Hauptlautstärke-Regler, eine Ausgabegeräte-Auswahl und einen Mixer pro App, sodass du diesen einen Browser-Tab herunterdrehen kannst, ohne alles andere anzufassen.
- **Netzwerk** sucht nach Wi-Fi, zeigt die Signalstärke, verbindet und lässt dich einen DNS-Anbieter wählen.
- **Bluetooth** listet deine Geräte mit Verbinden/Trennen und Akkuständen auf. Ein neues Gerät zu koppeln wird unter [Ton und Bluetooth](#sound-and-bluetooth) behandelt.
- **Power** zeigt Ladung, Größe und Gesundheit deines Akkus und wie viel Akku der letzte Ruhezustand verbraucht hat. Es stellt die letzten 24 Stunden Akkustand und Zeit am Strom in einem Diagramm dar (fahre über eine Stunde, um zu sehen, was sie verbraucht hat), zusammen mit deiner Bildschirm-An-Zeit. Es begrenzt auch das Laden, um den Akku zu schonen (mit einer einmaligen Auffüllung auf 100% für Reisen), und wechselt Energieprofile (es merkt sich eine separate Wahl für Akku und AC).
- **Display** zeigt jeweils ein Display, mit seiner Helligkeit, Textgröße, Skalierung, Auflösung und Bildwiederholrate. Bei mehr als einem Bildschirm zeigt eine Karte darunter alle in ihren relativen Größen: Ziehe eines neben ein anderes, um sie anzuordnen, klicke mit der rechten Taste auf eines, um es zu drehen, oder wechsle das ganze Setup zwischen Extend und Mirror. Siehe [Monitore](34-monitors.md) für mehr.
- **Uhr** öffnet ein Monatsraster mit ISO-Wochennummern und Blättern durch die Monate.
- **Weltuhr** behält eine Zeile pro Stadt, mit ihrem Wetter und wie ihr Tag läuft. Die Suche findet Orte genauso wie Zeitzonen, also ist Fort Lauderdale Fort Lauderdale und nicht New York. Wenn die Zeile oben die falsche Stadt nennt, klicke sie an und sage, wo du bist. Wähle irgendwo in einer anderen Zeitzone und die Systemuhr zieht auch dorthin um, was praktisch ist, wenn du reist. Fahre über eine Stadt und klicke auf den Personen-Button, um zu sagen, wer dort wohnt: einfache Namen oder `@` GitHub-Handles, um ihre Gesichter mitzubringen.

Jedes Panel nimmt genauso die Tastatur wie die Maus: Die Pfeile bewegen, `Return` aktiviert, `Tab` schaltet zum benachbarten Panel weiter und `Esc` schließt.

`Super + Ctrl + 1-9` zählt die Panels im rechten Abschnitt von links nach rechts und überspringt dabei die Tray, da sie kein eigenes Panel hat. Also stimmt die Zahl mit dem Symbol überein, auf das du zeigen würdest.

### Tailscale und Dropbox

Zwei weitere Widgets erscheinen erst auf der oberen Leiste, sobald du den passenden Dienst aus _Install > Service_ installierst, und beide tun mehr, als nur Status zu melden. Siehe [kommerzielle Apps & Dienste](22-commercial-apps-services.md) für die Dienste selbst.

Das **Tailscale**-Panel verbindet und trennt dein Tailnet (das private Netzwerk, das Tailscale aus deinen Maschinen macht), wechselt zwischen Konten und wählt einen Exit Node, eine Maschine, durch die dein Internetverkehr austritt (deine eigenen Maschinen und Mullvad-Regionen tauchen beide in dieser Liste auf).

Es durchsucht auch deine Maschinen. Ist eine ausgewählt, sendet `s` Dateien per Taildrop an sie, Tailscales Dateiübertragung, was der schnellste Weg ist, eine Datei auf dein Telefon oder einen anderen Laptop zu bewegen. `c` kopiert die IP der Maschine, `n` ihren Namen und `d` ihren vollständigen DNS-Namen. Auf jeder Maschinenzeile gibt es auch einen Senden-Button, wenn du lieber klickst. Dasselbe aus dem Terminal ist `omarchy tailscale send <machine> [file...]`. Siehe [Netzwerk](36-networking.md) für mehr.

Das **Dropbox**-Panel übernimmt den Login, zeigt, wie viel Speicher du genutzt hast, und listet kürzlich synchronisierte Dateien auf.

Einen der beiden Dienste zu entfernen nimmt auch sein Widget wieder von der oberen Leiste.

## Ton und Bluetooth

Zwei Panels decken alles darüber ab, was du hörst und was dich hört: Audio auf `Super + Ctrl + A` und Bluetooth auf `Super + Ctrl + B`. Beide öffnen sich auch über ihre Symbole in der oberen Leiste.

### Bluetooth-Kopfhörer, -Lautsprecher, -Mäuse und -Tastaturen verbinden

1. Versetze das Gerät in den Kopplungsmodus. Das ist normalerweise ein langes Drücken auf seine Power- oder Bluetooth-Taste, bis ein Licht blinkt.
2. Öffne das Bluetooth-Panel mit `Super + Ctrl + B`. Es sucht, sobald es sich öffnet. Wenn Bluetooth aus ist, schalte es zuerst im Panel ein.
3. Finde das Gerät unter _AVAILABLE_ und drücke _Pair_.

Das war's. Das Gerät bewegt sich nach oben zu _CONNECTED_, und von da an verbindet es sich von selbst wieder, wenn es in der Nähe eingeschaltet wird. Es bleibt im Panel unter _PAIRED_, während es weg ist, wo du es von Hand über _Connect_ verbinden, über _Disconnect_ trennen oder über _Forget_ vergessen kannst, um von vorn anzufangen.

Wenn der Ton weiter aus dem Laptop kommt, nachdem sich Kopfhörer verbunden haben, wähle sie im Audio-Panel als Ausgabe aus.

### Auswählen, wo Ton herauskommt und hineingeht

Das Audio-Panel hat drei Teile:

- _OUTPUT_ hat die Lautstärke und jeden Ort, an den Ton gehen kann: Laptop-Lautsprecher, Kopfhörer, ein Monitor über HDMI, ein Bluetooth-Lautsprecher. Klicke einen an, um alles dorthin zu senden, auch das, was schon spielt.
- _INPUT_ tut dasselbe für Mikrofone.
- _SOURCES_ listet jede App auf, die gerade Ton macht, mit einer eigenen Lautstärke für jede, sodass du einen Browser-Tab oder ein Spiel herunterdrehen kannst, ohne den Rest anzufassen. Es taucht nur auf, während etwas spielt.

Auf der Tastatur tun die Tasten für Lautstärke und Stummschalten, was du erwartest, und `Alt` mit Lautstärke hoch oder runter bewegt sich in feineren Schritten. `Shift + Mute` springt zur nächsten Ausgabe, was der schnelle Weg ist, um zwischen Lautsprechern und Kopfhörern zu wechseln. Die Taste zum Stummschalten des Mikrofons schaltet das Mikrofon stumm.

### Aus dem Terminal

| Befehl | Was er tut |
| --- | --- |
| `omarchy bluetooth status` | Ob Bluetooth an ist und was verbunden ist |
| `omarchy bluetooth on`, `off`, `toggle` | Das Bluetooth-Funkmodul, über Neustarts hinweg gemerkt |
| `omarchy bluetooth scan` | Nach Geräten in der Nähe suchen |
| `omarchy bluetooth pair "AirPods Pro"` | Ein Gerät per Name oder Adresse koppeln, ihm vertrauen und es verbinden |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Dasselbe wie die Buttons im Panel |
| `omarchy audio output switch` | Zur nächsten Ausgabe springen |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Lautstärke, oder `+1` und `-1` für feine Schritte |
| `omarchy audio input mute` | Das Mikrofon stumm schalten oder die Stummschaltung aufheben |

Wenn Ton oder Bluetooth ganz aufhört zu funktionieren, siehe [Fehlerbehebung](50-troubleshooting.md).

## Indikatoren

Die kleine Gruppe in der Mitte ist das Indikatoren-Widget. Das sind Statusglyphen für Modi, die du eingeschaltet hast: Nicht stören, Nachtlicht, eine eingereihte [Erinnerung](13-reminders.md), eine aktive Bildschirmaufnahme und wach bleiben, plus rote Warnungen, während passwortloses sudo oder [passwortlose Anmeldung](49-security.md#passwordless-login) an ist. Sie leuchten auf, wenn der Modus aktiv ist, und bleiben sonst aus dem Weg. Fahre direkt neben sie, dorthin, wo die inaktiven sitzen würden, und diese blenden gedimmt ein, sodass du einen anklicken kannst, um ihn einzuschalten, ohne seinen Hotkey zu kennen. Einen aktiven anzuklicken schaltet ihn wieder aus. Einer mehr ist nur Status: Eine Remote-Sitzung leuchtet rot, während jemand über gliff mit dieser Maschine verbunden ist. Die Modi selbst werden in [Schalter](16-toggles-idle-screensaver.md) behandelt.

Wenn du sie lieber immer sichtbar hättest, setze `alwaysShow` auf dem `omarchy.indicators`-Eintrag in [der Konfigurationsdatei](#the-config-file) auf `true`. Und wenn dich nur einige davon interessieren, liste die, die du willst, in `items` auf: `["Dnd", "Reminder", "NightLight"]`. Du kannst mehr als ein Indikatoren-Widget haben, sodass verschiedene Abschnitte verschiedene Teilmengen zeigen können.

## Die Leiste neu anordnen

Du musst keine Konfigurationsdatei öffnen, um Dinge zu verschieben. Du tust es mit der Maus:

- **Die Leiste verschieben.** Greife eine leere Stelle der Leiste um die Mitte herum und ziehe sie zu einer anderen Bildschirmkante, und die Leiste bewegt sich dorthin. Links, rechts, oben oder unten funktionieren alle, und jedes Widget passt sich an (vertikale Leisten fallen auf kompakte Formen nur mit Symbolen zurück). Klicken und Halten startet denselben Ziehvorgang.
- **Ihren Hintergrund ändern.** Doppelklicke mit der linken Taste auf dieselbe leere Stelle, um den Hintergrund der Leiste von klar zu glasig zu undurchsichtig durchzuschalten.
- **Ein Widget verschieben.** Ziehe irgendein Widget, um es neu anzuordnen oder es in einen anderen Abschnitt zu werfen. Die anderen Widgets rutschen auseinander, um Platz zu machen, wo es landen wird.

Die Mitte der Leiste ist eine Box: Was darin ist, bleibt als eine Gruppe zentriert, und die Widgets auf beiden Seiten davon hängen an ihren Kanten. Während du ein Widget ziehst, zeigt sich die Box als Umriss, oder als Linie quer über die Leiste, wenn sie leer ist, und du kannst in sie hinein oder neben sie ablegen. Wenn ein Ablegen in der Box landen würde, wächst die Box, um das Widget aufzunehmen.

Ein Widget, das du in der Nähe haben willst, aber nicht immer im Blick, kann in die Schublade der Tray gehen: Ziehe es auf die Tray, und die Schublade öffnet sich, um es aufzunehmen. Es sitzt dort hinter den App-Symbolen, taucht auf, wann immer die Schublade es tut, und hält seine Schublade offen, während sein Panel oben ist. Ziehe es zurück auf die Leiste heraus, um es zurückzulegen.

Wenn du lieber aus einem Menü wählen willst, hat _Appearance > Menu Bar_ die Position, und _Bar Background_ wählt, wie die Leiste gezeichnet wird: _Opaque Bar_, _Glassy Bar_ (durchsichtig, mit dem, was dahinter ist, verschwommen) oder _Clear Bar_.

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

## Die Leiste verstecken

`Super + Shift + Space` schaltet die Leiste aus und wieder ein. Panels und Hotkeys funktionieren weiter, du bekommst nur die Pixel zurück. Es steht auch im Menü unter _Appearance > Menu Bar > Hide Bar_.

## Die Konfigurationsdatei

All das wird in `~/.config/omarchy/shell.json` unter dem `bar`-Schlüssel gespeichert. Hier ist eine gekürzte Version:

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

Jedes Widget ist ein Eintrag in einem der fünf Layout-Arrays, und seine Einstellungen sitzen inline auf diesem Eintrag. Es gibt keine separate Einstellungsdatei und kein `config`-Unterobjekt. Die `format`, `formatAlt` (wozu ein Rechtsklick durchschaltet) und `verticalFormat` der Uhr leben alle direkt dort auf `{ "id": "omarchy.clock" }`.

`center` ist die Box in der Mitte der Leiste: Alles darin wird als eine Gruppe auf dem Bildschirm zentriert. `centerBegin` und `centerEnd` hängen an beiden Seiten der Box, wodurch die Uhr exakt in der Mitte bleibt, selbst wenn das Wetter und das Update-Abzeichen kommen und gehen. Lege mehr als ein Widget in `center` und sie werden zusammen zentriert; lass es leer und `centerBegin` und `centerEnd` treffen sich in der Mitte der Leiste.

Eine Regel, die es wert ist, verinnerlicht zu werden: **Sobald du dein eigenes `shell.json` hast, ist es das, das zählt**. Bis du irgendetwas anpasst, liest die Shell Omarchys Standarddatei. In dem Moment, in dem du ein Widget ziehst, `omarchy bar` ausführst oder die Datei selbst bearbeitest, gehört sie dir. Omarchy führt seine Standards nicht in deine Datei zusammen, sodass neue Standard-Widgets in zukünftigen Omarchy-Veröffentlichungen nicht automatisch auf deiner Leiste erscheinen werden. `omarchy bar defaults` legt das mitgelieferte Layout zurück, wann immer du eine saubere Ausgangslage willst.

Dieselbe Datei enthält auch deine Leerlauf-Zeiten auf der obersten Ebene, außerhalb des `bar`-Schlüssels. Siehe [Leerlauf](16-toggles-idle-screensaver.md#idle).
