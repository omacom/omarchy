# Die obere Leiste

Der Streifen am oberen Rand deines Bildschirms ist die obere Leiste. Sie zeigt deine Workspaces, die Uhr und den Status von Sound, Netzwerk, Akku und dem Rest, und jedes Symbol darauf öffnet ein Panel, in dem du diese Dinge änderst. Es ist der eine Teil des Desktops, der immer auf dem Bildschirm ist, deshalb lohnt es sich zu wissen, was all diese kleinen Glyphen tun.

Die obere Leiste ist Teil der Omarchy-Shell, dem einzigen Programm, das auch das Menü, die Benachrichtigungen, die Popups für Lautstärke und Helligkeit und den Sperrbildschirm zeichnet. Deshalb passt ihr Theme perfekt zu allem anderen und deshalb öffnet sich ein Panel sofort, statt eine neue App zu starten.

## Was standardmäßig darauf ist

Die obere Leiste hat drei Abschnitte:

- **Links:** das Omarchy-Logo (das das Omarchy-Menü öffnet) und die Workspace-Indikatoren.
- **Mitte:** die Status-[Indikatoren](#indicators), die Uhr, Elsewhen (eine Weltuhr), das Wetter und ein Omarchy-Update-Badge.
- **Rechts:** die Systemablage (Symbole von laufenden Apps), das Tastaturlayout, Agenten, Bluetooth, Audio, Netzwerk, Display und Power.

![Die linke Seite der oberen Leiste: das Omarchy-Logo und die Workspace-Nummern](images/top-bar-left.webp)
![Die Mitte der oberen Leiste: Status-Indikatoren, die Uhr, die Weltuhr und das Wetter](images/top-bar-center.webp)

![Die rechte Seite der oberen Leiste: die Ablage, dann Agenten, Bluetooth, Audio, Display, Netzwerk und Power](images/top-bar-right.webp)

Ein paar davon tauchen nur auf, wenn sie etwas zu sagen haben:

- Das Tastaturlayout erscheint nur, wenn du mehr als ein Layout oder eine Eingabemethode konfiguriert hast.
- Das Update-Badge erscheint nur, wenn ein Omarchy-Update wartet.
- Ein Kamera-Widget erscheint rechts, während deine Webcam verwendet wird, mit Gamma, Kontrast und Sättigung für ihr Bild.
- Ein Shure MV7+ Widget erscheint rechts, während dieses Mikrofon eingesteckt ist.

## Herumklicken

Fast jedes Widget tut etwas bei Links-, Rechts- und Mittelklick, und mehrere reagieren auf Scrollen. Das ist der Teil, den die Leute übersehen: Unter der rechten und mittleren Taste versteckt sich ein Großteil der guten Sachen.

| Widget | Links | Rechts | Mitte / Scrollen |
| --- | --- | --- | --- |
| Menü | Omarchy-Menü | Neues Terminal | — |
| Workspaces | Diesen Workspace auf diesem Monitor fokussieren | — | Scrollen: nächster/vorheriger Workspace |
| Uhr | Kalender-Popup | Das Label-Format durchwechseln | Mitte: Zeitzonen-Auswahl |
| Weltuhr | Weltuhr-Panel | Aktualisieren | Mitte: aktualisieren |
| Wetter | Vorhersage-Popup | Vollständiges Wetter als Benachrichtigung | Mitte: aktualisieren |
| Audio | Audio-Panel | Stummschalten | Mitte: Panel · Scrollen: Lautstärke |
| Mikrofon | Das Mikrofon stummschalten | — | Mitte: Audio-Panel · Scrollen: Eingabelautstärke |
| Netzwerk | Netzwerk-Panel | — | — |
| Bluetooth | Bluetooth-Panel | Den Funk ein-/ausschalten | — |
| Display | Display-Panel | — | Scrollen: Helligkeit |
| Power | Power-Panel | Die Akku-Prozentanzeige ein-/ausschalten | — |
| Medien | Abspielen/Pause | Cover-Art-Popup | Mitte: weiter · Scrollen: zurück/weiter |
| Agenten | Agenten-Panel | Deinen Agenten starten | Mitte: Nutzung aktualisieren |
| Ablage | Darüberfahren, um die Schublade zu zeigen | Rechtsklick auf den Chevron zum Verwalten | — |
| Omarchy-Update | Das Update ausführen | — | — |

Nicht alles in dieser Tabelle ist von Haus aus auf deiner oberen Leiste. Das Medien-Widget (was gerade läuft, mit scrollendem Track und Künstler) und das Mikrofon-Widget sind beide eingebaut, aber standardmäßig aus. Füge sie hinzu, wenn du sie willst, wie unter [die Leiste umordnen](#rearranging-the-bar) beschrieben.

## Die Panels

Ein Symbol auf der oberen Leiste anzuklicken öffnet ein Panel, das ist ein richtiges Popup mit Reglern, Listen und Tastaturnavigation statt eines Tooltips. Jedes hat auch eine Tastenkombination, damit du nie auf eine 16-Pixel-Glyphe zielen musst:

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

Die Panels sind keine reinen Anzeigen. In ihnen tust du tatsächlich die Sache:

- **Audio** hat einen Master-Lautstärkeregler, eine Auswahl für das Ausgabegerät und einen Mixer pro App, damit du diesen einen Browser-Tab herunterdrehen kannst, ohne alles andere anzufassen.
- **Network** sucht nach Wi-Fi, zeigt die Signalstärke, verbindet und lässt dich einen DNS-Anbieter auswählen.
- **Bluetooth** listet deine Geräte mit Verbinden/Trennen und Akkuständen. Ein neues Gerät zu koppeln wird unter [Sound und Bluetooth](#sound-and-bluetooth) behandelt.
- **Power** zeigt Ladung, Größe und Gesundheit deines Akkus und wie viel Akku der letzte Schlaf verbraucht hat. Es stellt die letzten 24 Stunden Akkustand und Zeit am Netz dar (fahre über eine Stunde, um zu sehen, was sie verbraucht hat), zusammen mit deiner Bildschirm-An-Zeit. Es begrenzt auch das Laden, um den Akku zu schonen (mit einer einmaligen Vollladung auf 100 % für unterwegs), und wechselt Power-Profile (es merkt sich eine separate Auswahl für Akku und AC).
- **Display** zeigt ein Display nach dem anderen, mit seiner Helligkeit, Textgröße, Skalierung, Auflösung und Bildwiederholrate. Bei mehr als einem Bildschirm zeigt eine Karte unten alle in ihren relativen Größen: Ziehe eins neben ein anderes, um sie anzuordnen, klicke rechts auf eins, um es zu drehen, oder wechsle das ganze Setup zwischen Extend und Mirror. Siehe [Monitore](34-monitors.md) für mehr.
- **Clock** öffnet ein Monatsraster mit ISO-Wochennummern und Monatsschritten.
- **World clock** hält eine Zeile pro Stadt, mit ihrem Wetter und wie ihr Tag läuft. Die Suche findet Orte ebenso wie Zeitzonen, deshalb ist Fort Lauderdale Fort Lauderdale und nicht New York. Wenn die Zeile oben die falsche Stadt nennt, klicke sie an und sage, wo du bist. Wähle einen Ort in einer anderen Zeitzone und die Systemuhr zieht dorthin um, was praktisch ist, wenn du reist. Fahre über eine Stadt und klicke den Personen-Button, um zu sagen, wer dort lebt: einfache Namen, oder `@` GitHub-Handles, um ihre Gesichter mitzubringen.

Jedes Panel nimmt ebenso die Tastatur wie die Maus: Die Pfeile bewegen, `Return` aktiviert, `Tab` geht zum benachbarten Panel weiter, und `Esc` schließt.

`Super + Ctrl + 1-9` zählt Panels von links nach rechts im rechten Abschnitt und überspringt die Ablage, weil sie kein eigenes Panel hat. Deshalb passt die Nummer zu dem Symbol, auf das du zeigen würdest.

### Tailscale und Dropbox

Zwei weitere Widgets erscheinen auf der oberen Leiste erst, wenn du den passenden Dienst aus _Install > Service_ installierst, und beide tun mehr, als nur Status zu melden. Siehe [kommerzielle Apps & Services](22-commercial-apps-services.md) für die Dienste selbst.

Das **Tailscale**-Panel verbindet und trennt dein Tailnet (das private Netzwerk, das Tailscale aus deinen Maschinen macht), wechselt zwischen Konten und wählt einen Exit-Node, eine Maschine, durch die dein Internetverkehr austritt (deine eigenen Maschinen und Mullvad-Regionen tauchen beide in dieser Liste auf).

Es durchsucht auch deine Maschinen. Mit einer ausgewählten Maschine sendet `s` Dateien an sie über Taildrop, Tailscales Dateiübertragung, was der schnellste Weg ist, eine Datei auf dein Telefon oder einen anderen Laptop zu bewegen. `c` kopiert die IP der Maschine, `n` ihren Namen und `d` ihren vollständigen DNS-Namen. Es gibt auch einen Senden-Button in jeder Maschinenzeile, falls du lieber klickst. Dasselbe vom Terminal aus ist `omarchy tailscale send <machine> [file...]`. Siehe [Netzwerk](36-networking.md) für mehr.

Das **Dropbox**-Panel kümmert sich um die Anmeldung, zeigt, wie viel Speicher du verbraucht hast, und listet kürzlich synchronisierte Dateien.

Wenn du einen der beiden Dienste entfernst, verschwindet sein Widget wieder von der oberen Leiste.

## Sound und Bluetooth

Zwei Panels decken alles ab, was du hörst und was dich hört: Audio mit `Super + Ctrl + A` und Bluetooth mit `Super + Ctrl + B`. Beide öffnen sich auch über ihre Symbole in der oberen Leiste.

### Bluetooth-Kopfhörer, -Lautsprecher, -Mäuse und -Tastaturen verbinden

1. Versetze das Gerät in den Kopplungsmodus. Das ist meist ein langes Drücken seiner Power- oder Bluetooth-Taste, bis ein Licht blinkt.
2. Öffne das Bluetooth-Panel mit `Super + Ctrl + B`. Es scannt, sobald es sich öffnet. Wenn Bluetooth aus ist, schalte es zuerst im Panel ein.
3. Finde das Gerät unter _AVAILABLE_ und drücke _Pair_.

Das war's. Das Gerät wandert hoch zu _CONNECTED_, und von da an verbindet es sich von selbst wieder, wenn es in der Nähe eingeschaltet wird. Es bleibt im Panel unter _PAIRED_, während es weg ist, wo du es von Hand _Connect_-en, _Disconnect_-en oder _Forget_-en kannst, um von vorn anzufangen.

Wenn der Sound weiter aus dem Laptop kommt, nachdem sich Kopfhörer verbunden haben, wähle sie im Audio-Panel als Ausgabe aus.

### Auswählen, wo Sound herauskommt und hineingeht

Das Audio-Panel hat drei Teile:

- _OUTPUT_ hat die Lautstärke und jeden Ort, an den Sound gehen kann: Laptop-Lautsprecher, Kopfhörer, ein Monitor über HDMI, ein Bluetooth-Lautsprecher. Klicke einen an, um alles dorthin zu senden, auch das, was schon spielt. AirPods mit Geräuschunterdrückung zeigen hier auch ihren Akku und drei Hörmodi: _Noiseless_ blendet die Welt aus, _Adaptive_ passt sich an sie an, und _Transparent_ lässt sie herein.
- _INPUT_ tut dasselbe für Mikrofone.
- _SOURCES_ listet jede App, die gerade Sound macht, mit einer eigenen Lautstärke, damit du einen Browser-Tab oder ein Spiel herunterdrehen kannst, ohne den Rest anzufassen. Es taucht nur auf, während etwas spielt.

Auf der Tastatur tun die Lautstärke- und Stummschalt-Tasten, was du erwarten würdest, und `Alt` mit Lautstärke hoch oder runter bewegt sich in feineren Schritten. `Shift + Mute` springt zur nächsten Ausgabe, was der schnelle Weg ist, zwischen Lautsprechern und Kopfhörern zu wechseln. Die Mikrofon-Stummschalt-Taste schaltet das Mikrofon stumm.

### Vom Terminal aus

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Ob Bluetooth an ist und was verbunden ist |
| `omarchy bluetooth on`, `off`, `toggle` | Das Bluetooth-Funkmodul, über Neustarts hinweg gemerkt |
| `omarchy bluetooth scan` | Nach Geräten in der Nähe suchen |
| `omarchy bluetooth pair "AirPods Pro"` | Ein Gerät koppeln, ihm vertrauen und es verbinden, per Name oder Adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Dasselbe wie die Buttons im Panel |
| `omarchy audio output switch` | Zur nächsten Ausgabe springen |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Lautstärke, oder `+1` und `-1` für feine Schritte |
| `omarchy audio input mute` | Das Mikrofon stumm- oder laut schalten |

Wenn Sound oder Bluetooth ganz aufhören zu funktionieren, siehe [Fehlerbehebung](50-troubleshooting.md).

## Indikatoren

Das kleine Bündel in der Mitte ist das Indikatoren-Widget. Das sind Status-Glyphen für Modi, die du eingeschaltet hast: Nicht stören, Nachtlicht, eine anstehende [Erinnerung](13-reminders.md), eine aktive Bildschirmaufnahme und wach bleiben, plus rote Warnungen, während passwortloses sudo oder [passwortlose Anmeldung](49-security.md#passwordless-login) an ist. Sie leuchten auf, wenn der Modus aktiv ist, und halten sich sonst zurück. Fahre direkt neben sie, wo die inaktiven sitzen würden, und diese blenden abgedunkelt ein, damit du einen anklicken kannst, um ihn einzuschalten, ohne seine Tastenkombination zu kennen. Einen aktiven anzuklicken schaltet ihn wieder aus. Einer mehr ist nur Status: Eine Remote-Sitzung leuchtet rot, während jemand über gliff mit dieser Maschine verbunden ist. Die Modi selbst werden in [Schalter](16-toggles-idle-screensaver.md) behandelt.

Während [Omarchy Dictation](15-text-extraction-dictation.md) zuhört, erscheint ein Mikrofon in der Leiste. Klicke es an, um die Aufnahme zu stoppen und den Text einzufügen.

Wenn du sie lieber immer sichtbar hättest, setze `alwaysShow` auf `true` beim Eintrag `omarchy.indicators` in [der Konfigurationsdatei](#the-config-file). Und wenn dich nur einige davon interessieren, liste die gewünschten in `items` auf: `["Dnd", "Reminder", "NightLight"]`. Du kannst mehr als ein Indikatoren-Widget haben, damit verschiedene Abschnitte verschiedene Teilmengen zeigen können.

## Die Leiste umordnen

Du musst keine Konfigurationsdatei öffnen, um Dinge zu verschieben. Du tust es mit der Maus:

- **Die Leiste verschieben.** Greif dir eine leere Stelle der Leiste um die Mitte herum und ziehe sie zu einer anderen Bildschirmkante, und die Leiste wandert dorthin. Links, rechts, oben oder unten funktionieren alle, und jedes Widget passt sich an (vertikale Leisten fallen auf kompakte Formen nur mit Symbolen zurück). Ein Klicken-und-Halten startet denselben Zug.
- **Ihren Hintergrund ändern.** Mache einen Doppel-Linksklick auf dieselbe leere Stelle, um den Hintergrund der Leiste von klar zu glasig zu undurchsichtig durchzuwechseln.
- **Ein Widget verschieben.** Ziehe irgendein Widget, um es umzuordnen oder es in einen anderen Abschnitt zu werfen. Die anderen Widgets rücken auseinander, um dort Platz zu machen, wo es landen wird.

Die Mitte der Leiste ist eine Box: Was darin ist, bleibt als eine Gruppe zentriert, und die Widgets auf beiden Seiten hängen an ihren Kanten. Während du ein Widget ziehst, zeigt sich die Box als Umriss, oder als Linie quer über die Leiste, wenn sie leer ist, und du kannst in sie hinein oder neben sie fallen lassen. Wenn ein Fallenlassen in der Box landen würde, wächst die Box, um das Widget aufzunehmen.

Ein Widget, das du in der Nähe haben willst, aber nicht immer im Blick, kann in die Schublade der Ablage: Ziehe es auf die Ablage, und die Schublade öffnet sich, um es aufzunehmen. Es sitzt dort hinter den App-Symbolen, taucht auf, wann immer die Schublade es tut, und hält seine Schublade offen, während sein Panel oben ist. Ziehe es zurück auf die Leiste, um es zurückzulegen.

Wenn du lieber aus einem Menü auswählst, hat _Appearance > Menu Bar_ die Position, und _Background_ wählt aus, wie die Leiste gezeichnet wird: _Opaque_, _Glassy_ (durchsichtig, mit dem dahinter verschwommen) oder _Clear_.

Dieselben Dinge haben Befehle, was du für ein [dotfiles](44-dotfiles.md)-Setup willst:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Um ein Widget ganz hinzuzufügen oder zu entfernen, benutze die Plugin-Befehle. `omarchy plugin list` gibt jedes Widget aus, das die Shell kennt, mit seiner ID, und dann:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Eine Taskleiste oder eine Menüleiste

Drei weitere Widgets sind eingebaut und standardmäßig aus, für eine Leiste, die wie die an dem Computer funktioniert, von dem du kommst. Sie zeigen sich auf einer Leiste oben oder unten.

| Widget | Was es ist | Einschalten |
| --- | --- | --- |
| Fensterliste | Die Fenster des Workspace nach Symbol und Titel. Klicke eins an, um es zu fokussieren, oder um das zu minimieren, in dem du bist; Mittelklick schließt es | `omarchy plugin enable omarchy.window-list` |
| Menüleiste | Menüs für die App, in der du bist, und ihre Fenster, und eins für das System, wenn das Omarchy-Menü nicht auf der Leiste ist | `omarchy plugin enable omarchy.menu-bar` |
| Bildschirmtitel | Die Omarchy-Version und der freie Speicher | `omarchy plugin enable omarchy.screen-title` |

Die Fensterliste und die Menüleiste bringen auch minimierte Fenster zurück. Ohne beide kommt ein Dock, das aus ist, heraus, während ein Fenster minimiert ist.

Das Omarchy-Menü kann ein Wort neben seinem Logo tragen, etwa Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Die Leiste ausblenden

`Super + Shift + Space` schaltet die Leiste aus und wieder ein. Panels und Tastenkombinationen funktionieren weiter, du bekommst nur die Pixel zurück. Es steht auch im Menü unter _Appearance > Menu Bar > Hide_.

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

Jedes Widget ist ein Eintrag in einem der fünf Layout-Arrays, und seine Einstellungen sitzen direkt an diesem Eintrag. Es gibt keine separate Einstellungsdatei und kein `config`-Unterobjekt. Das `format`, `formatAlt` (wohin der Rechtsklick durchwechselt) und `verticalFormat` der Uhr leben alle direkt dort an `{ "id": "omarchy.clock" }`.

`center` ist die Box in der Mitte der Leiste: Alles darin wird als eine Gruppe auf dem Bildschirm zentriert. `centerBegin` und `centerEnd` hängen an beiden Seiten der Box, wodurch die Uhr genau in der Mitte bleibt, auch wenn Wetter und Update-Badge kommen und gehen. Lege mehr als ein Widget in `center` und sie werden zusammen zentriert; lasse es leer und `centerBegin` und `centerEnd` treffen sich in der Mitte der Leiste.

Eine Regel, die es wert ist, verinnerlicht zu werden: **Sobald du dein eigenes `shell.json` hast, ist es das, das zählt**. Bis du irgendetwas anpasst, liest die Shell Omarchys Standarddatei. In dem Moment, in dem du ein Widget ziehst, `omarchy bar` ausführst oder die Datei selbst bearbeitest, gehört sie dir. Omarchy führt seine Standards nicht in deine Datei zusammen, deshalb werden neue Standard-Widgets in künftigen Omarchy-Veröffentlichungen nicht automatisch auf deiner Leiste erscheinen. `omarchy bar defaults` legt das ausgelieferte Layout zurück, wann immer du eine saubere Ausgangslage willst.

Dieselbe Datei hält auch deine Leerlauf-Zeiten auf der obersten Ebene, außerhalb des Schlüssels `bar`. Siehe [Leerlauf](16-toggles-idle-screensaver.md#idle).
