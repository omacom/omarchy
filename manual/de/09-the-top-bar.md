# Die obere Leiste

Der Streifen am oberen Rand deines Bildschirms ist die obere Leiste. Sie zeigt deine Arbeitsbereiche, die Uhr und den Status von Ton, Netzwerk, Akku und dem Rest, und jedes Symbol darauf öffnet ein Panel, in dem du diese Dinge änderst. Es ist der einzige Teil des Desktops, der immer auf dem Bildschirm ist, also lohnt es sich zu wissen, was all diese kleinen Glyphen machen.

Die obere Leiste ist Teil der Omarchy-Shell, dem einzigen Programm, das auch das Menü, die Benachrichtigungen, die Popups für Lautstärke und Helligkeit und den Sperrbildschirm zeichnet. Deshalb stimmt sie thematisch perfekt mit allem anderen überein und deshalb öffnet sich ein Panel sofort, statt eine neue App zu starten.

## Was standardmäßig darauf ist

Die obere Leiste hat drei Abschnitte:

- **Links:** das Omarchy-Logo (das das Omarchy-Menü öffnet) und die Arbeitsbereichsanzeigen.
- **Mitte:** die Status[anzeigen](#indicators), die Uhr, Elsewhen (eine Weltuhr), das Wetter und ein Omarchy-Update-Abzeichen.
- **Rechts:** das System-Tray (Symbole von laufenden Apps), das Tastaturlayout, Agents, Bluetooth, Audio, Netzwerk, Anzeige und Energie.

![Die linke Seite der oberen Leiste: das Omarchy-Logo und die Arbeitsbereichsnummern](images/top-bar-left.webp)
![Die Mitte der oberen Leiste: Statusanzeigen, die Uhr, die Weltuhr und das Wetter](images/top-bar-center.webp)

![Die rechte Seite der oberen Leiste: das Tray, dann Agents, Bluetooth, Audio, Anzeige, Netzwerk und Energie](images/top-bar-right.webp)

Einige davon tauchen nur auf, wenn sie etwas zu sagen haben:

- Das Tastaturlayout erscheint nur, wenn du mehr als ein Layout oder eine Eingabemethode konfiguriert hast.
- Das Update-Abzeichen erscheint nur, wenn ein Omarchy-Update wartet.
- Ein Kamera-Widget erscheint rechts, während deine Webcam in Benutzung ist, mit Gamma, Kontrast und Sättigung für ihr Bild.
- Ein Shure MV7+ Widget erscheint rechts, während dieses Mikrofon eingesteckt ist.

## Herumklicken

Fast jedes Widget macht etwas bei Links-, Rechts- und Mittelklick, und mehrere reagieren auf Scrollen. Das ist der Teil, den die Leute verpassen: Die Rechts- und Mitteltasten sind dort, wo sich viel vom guten Zeug versteckt.

| Widget | Links | Rechts | Mitte / Scrollen |
| --- | --- | --- | --- |
| Menü | Omarchy-Menü | Neues Terminal | — |
| Arbeitsbereiche | Diesen Arbeitsbereich auf diesem Monitor fokussieren | — | Scrollen: nächster/voriger Arbeitsbereich |
| Uhr | Kalender-Popup | Das Label-Format durchschalten | Mitte: Zeitzonen-Auswahl |
| Weltuhr | Weltuhr-Panel | Aktualisieren | Mitte: aktualisieren |
| Wetter | Vorhersage-Popup | Vollständiges Wetter als Benachrichtigung | Mitte: aktualisieren |
| Audio | Audio-Panel | Stummschalten | Mitte: Panel · Scrollen: Lautstärke |
| Mikrofon | Das Mikrofon stummschalten | — | Mitte: Audio-Panel · Scrollen: Eingabelautstärke |
| Netzwerk | Netzwerk-Panel | — | — |
| Bluetooth | Bluetooth-Panel | Den Funk umschalten | — |
| Anzeige | Anzeige-Panel | — | Scrollen: Helligkeit |
| Energie | Energie-Panel | Die Akkuprozentanzeige umschalten | — |
| Medien | Wiedergabe/Pause | Cover-Art-Popup | Mitte: nächstes · Scrollen: voriges/nächstes |
| Agents | Agents-Panel | Deinen Agent starten | Mitte: Nutzung aktualisieren |
| Tray | Darüber schweben, um die Schublade offenzulegen | Rechtsklick auf das Chevron zum Verwalten | — |
| Omarchy-Update | Das Update ausführen | — | — |

Nicht alles in dieser Tabelle ist von Haus aus auf deiner oberen Leiste. Das Medien-Widget (was gerade läuft, mit scrollendem Track und Künstler) und das Mikrofon-Widget sind beide eingebaut, aber standardmäßig aus. Füge sie hinzu, wenn du sie willst, wie unter [die Leiste neu anordnen](#rearranging-the-bar) beschrieben.

## Die Panels

Ein Klick auf ein Symbol auf der oberen Leiste öffnet ein Panel, das ein richtiges Popup mit Schiebereglern, Listen und Tastaturnavigation ist statt ein Tooltip. Jedes hat auch einen Hotkey, so musst du nie auf eine 16-Pixel-Glyphe zielen:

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

Die Panels sind keine reinen Anzeigen. Dort erledigst du die Sache tatsächlich:

- **Audio** hat einen Master-Lautstärkeregler, eine Ausgabegerät-Auswahl und einen Mixer pro App, so kannst du diesen einen Browser-Tab herunterdrehen, ohne alles andere anzufassen.
- **Netzwerk** sucht nach Wi-Fi, zeigt die Signalstärke, verbindet und lässt dich einen DNS-Anbieter wählen.
- **Bluetooth** listet deine Geräte mit Verbinden/Trennen und Akkuständen. Ein neues zu koppeln wird unter [Ton und Bluetooth](#sound-and-bluetooth) behandelt.
- **Energie** zeigt Ladung, Größe und Gesundheit deines Akkus und wie viel Akku der letzte Schlaf verbraucht hat. Es stellt die letzten 24 Stunden Akkustand und Zeit am Strom dar (fahre mit der Maus über eine Stunde, um zu sehen, was sie verbraucht hat), zusammen mit deiner Bildschirm-An-Zeit. Es begrenzt auch das Laden, um den Akku zu schonen (mit einem einmaligen Auffüllen auf 100 %, wenn du reist), und wechselt Energieprofile (es merkt sich eine separate Auswahl für Akku und AC).
- **Anzeige** zeigt eine Anzeige auf einmal, mit ihrer Helligkeit, Textgröße, Skalierung, Auflösung und Bildwiederholrate. Bei mehr als einem Bildschirm zeigt eine Karte darunter alle in ihren relativen Größen: Ziehe einen neben einen anderen, um sie anzuordnen, rechtsklicke einen, um ihn zu drehen, oder wechsle das ganze Setup zwischen Extend und Mirror. Siehe [Monitore](34-monitors.md) für mehr.
- **Uhr** öffnet ein Monatsraster mit ISO-Wochennummern und Monatsschritten.
- **Weltuhr** hält eine Zeile pro Stadt, mit ihrem Wetter und wie ihr Tag läuft. Die Suche findet Städte ebenso wie Zeitzonen, also ist Fort Lauderdale Fort Lauderdale und nicht New York. Wenn die Zeile oben die falsche Stadt nennt, klicke sie an und sag, wo du bist. Wähle einen Ort in einer anderen Zeitzone und die Systemuhr zieht auch dorthin, was praktisch ist, wenn du reist. Fahre mit der Maus über eine Stadt und klicke auf den Personen-Button, um zu sagen, wer dort lebt: einfache Namen oder `@` GitHub-Handles, um ihre Gesichter mitzubringen.

Jedes Panel nimmt sowohl die Tastatur als auch die Maus: Die Pfeile bewegen, `Return` aktiviert, `Tab` wechselt zum benachbarten Panel und `Esc` schließt.

`Super + Ctrl + 1-9` zählt Panels von links nach rechts im rechten Abschnitt, wobei das Tray übersprungen wird, da es kein eigenes Panel hat. Also entspricht die Nummer dem Symbol, auf das du zeigen würdest.

### Tailscale und Dropbox

Zwei weitere Widgets erscheinen auf der oberen Leiste erst, wenn du den passenden Dienst aus _Install > Service_ installierst, und beide tun mehr, als nur Status zu melden. Siehe [kommerzielle Apps & Dienste](22-commercial-apps-services.md) für die Dienste selbst.

Das **Tailscale**-Panel verbindet und trennt dein Tailnet (das private Netzwerk, das Tailscale aus deinen Maschinen macht), wechselt zwischen Konten und wählt einen Exit-Node, eine Maschine, durch die dein Internetverkehr austritt (deine eigenen Maschinen und Mullvad-Regionen tauchen beide in dieser Liste auf).

Es durchsucht auch deine Maschinen. Mit einer ausgewählten sendet `s` Dateien an sie über Taildrop, Tailscales Dateiübertragung, was der schnellste Weg ist, eine Datei auf dein Telefon oder einen anderen Laptop zu bewegen. `c` kopiert die IP der Maschine, `n` ihren Namen und `d` ihren vollständigen DNS-Namen. Auf jeder Maschinenzeile gibt es auch einen Senden-Button, falls du lieber klickst. Dasselbe vom Terminal aus ist `omarchy tailscale send <machine> [file...]`. Siehe [Netzwerk](36-networking.md) für mehr.

Das **Dropbox**-Panel kümmert sich um den Login, zeigt, wie viel Speicher du genutzt hast, und listet kürzlich synchronisierte Dateien auf.

Das Entfernen eines der beiden Dienste nimmt sein Widget wieder von der oberen Leiste.

## Ton und Bluetooth

Zwei Panels decken alles ab, was du hörst und was dich hört: Audio auf `Super + Ctrl + A` und Bluetooth auf `Super + Ctrl + B`. Beide öffnen sich auch über ihre Symbole in der oberen Leiste.

### Bluetooth-Kopfhörer, -Lautsprecher, -Mäuse und -Tastaturen verbinden

1. Versetze das Gerät in den Kopplungsmodus. Das ist üblicherweise ein langes Drücken auf seine Power- oder Bluetooth-Taste, bis ein Licht blinkt.
2. Öffne das Bluetooth-Panel mit `Super + Ctrl + B`. Es scannt, sobald es sich öffnet. Wenn Bluetooth aus ist, schalte es zuerst im Panel ein.
3. Finde das Gerät unter _AVAILABLE_ und drücke _Pair_.

Das war's. Das Gerät wandert hoch nach _CONNECTED_, und von da an verbindet es sich von selbst wieder, wenn es in der Nähe eingeschaltet wird. Es bleibt im Panel unter _PAIRED_, während es weg ist, wo du es von Hand _Connect_-en, _Disconnect_-en oder _Forget_-en kannst, um von vorn zu beginnen.

Wenn der Ton weiter aus dem Laptop kommt, nachdem sich Kopfhörer verbunden haben, wähle sie als Ausgabe im Audio-Panel.

### Auswählen, wo Ton herauskommt und hineingeht

Das Audio-Panel hat drei Teile:

- _OUTPUT_ hat die Lautstärke und jeden Ort, an den Ton gehen kann: Laptop-Lautsprecher, Kopfhörer, ein Monitor über HDMI, ein Bluetooth-Lautsprecher. Klicke einen an, um alles dorthin zu senden, einschließlich dessen, was bereits läuft.
- _INPUT_ macht dasselbe für Mikrofone.
- _SOURCES_ listet jede App, die gerade Ton macht, mit einer eigenen Lautstärke, so kannst du einen Browser-Tab oder ein Spiel herunterdrehen, ohne den Rest anzufassen. Es taucht nur auf, während etwas läuft.

Auf der Tastatur machen die Lautstärke- und Stummschalttasten, was du erwartest, und `Alt` mit Lautstärke hoch oder runter bewegt sich in feineren Schritten. `Shift + Mute` springt zur nächsten Ausgabe, was der schnelle Weg ist, zwischen Lautsprechern und Kopfhörern zu wechseln. Die Mikrofon-Stummschalttaste schaltet das Mikrofon stumm.

### Vom Terminal aus

| Befehl | Was er macht |
| --- | --- |
| `omarchy bluetooth status` | Ob Bluetooth an ist und was verbunden ist |
| `omarchy bluetooth on`, `off`, `toggle` | Der Bluetooth-Funk, über Neustarts hinweg gemerkt |
| `omarchy bluetooth scan` | Nach Geräten in der Nähe suchen |
| `omarchy bluetooth pair "AirPods Pro"` | Ein Gerät koppeln, ihm vertrauen und es verbinden, nach Name oder Adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Dasselbe wie die Buttons des Panels |
| `omarchy audio output switch` | Zur nächsten Ausgabe springen |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Lautstärke, oder `+1` und `-1` für feine Schritte |
| `omarchy audio input mute` | Das Mikrofon stummschalten oder die Stummschaltung aufheben |

Wenn Ton oder Bluetooth ganz aufhört zu funktionieren, siehe [Fehlerbehebung](50-troubleshooting.md).

## Anzeigen

Der kleine Haufen in der Mitte ist das Anzeigen-Widget. Das sind Statusglyphen für Modi, die du eingeschaltet hast: Nicht stören, Nachtlicht, eine eingereihte [Erinnerung](13-reminders.md), eine aktive Bildschirmaufnahme und wach bleiben, plus rote Warnungen, während passwortloses sudo oder [passwortloses Login](49-security.md#passwordless-login) an ist. Sie leuchten auf, wenn der Modus aktiv ist, und bleiben sonst aus dem Weg. Fahre mit der Maus knapp daneben, wo die inaktiven sitzen würden, und jene blenden gedimmt ein, so kannst du eine anklicken, um sie einzuschalten, ohne ihren Hotkey zu kennen. Ein Klick auf eine aktive schaltet sie wieder aus. Eine weitere ist nur Status: Eine Remote-Sitzung leuchtet rot, während jemand über gliff mit dieser Maschine verbunden ist. Die Modi selbst werden in [Umschalter](16-toggles-idle-screensaver.md) behandelt.

Wenn du sie lieber immer sichtbar hättest, setze `alwaysShow` auf `true` beim `omarchy.indicators`-Eintrag in [der Konfigurationsdatei](#the-config-file). Und wenn dich nur einige davon interessieren, liste die, die du willst, in `items`: `["Dnd", "Reminder", "NightLight"]`. Du kannst mehr als ein Anzeigen-Widget haben, so können verschiedene Abschnitte verschiedene Teilmengen zeigen.

## Die Leiste neu anordnen

Du musst keine Konfigurationsdatei öffnen, um Dinge zu verschieben. Du machst es mit der Maus:

- **Die Leiste verschieben.** Greife ein leeres Stück der Leiste um die Mitte herum und ziehe es zu einer anderen Bildschirmkante, und die Leiste wandert dorthin. Links, rechts, oben oder unten funktionieren alle, und jedes Widget passt sich an (vertikale Leisten fallen auf kompakte Nur-Symbol-Formen zurück). Ein Klicken-und-Halten startet denselben Zug.
- **Ihren Hintergrund ändern.** Doppel-links-klicke dieselbe leere Stelle, um den Leistenhintergrund von durchsichtig über glasig bis undurchsichtig durchzuschalten.
- **Ein Widget verschieben.** Ziehe ein beliebiges Widget, um es neu anzuordnen oder es in einen anderen Abschnitt zu werfen. Die anderen Widgets gleiten auseinander, um Platz zu machen, wo es landen wird.

Die Mitte der Leiste ist eine Box: Was auch immer darin ist, bleibt als eine Gruppe zentriert, und die Widgets auf beiden Seiten davon hängen an ihren Kanten. Während du ein Widget ziehst, zeigt sich die Box als Umriss oder als Linie über die Leiste, wenn sie leer ist, und du kannst hinein oder daneben fallen lassen. Wenn ein Fallenlassen in der Box landen würde, wächst die Box, um das Widget aufzunehmen.

Ein Widget, das du in der Nähe, aber nicht immer im Blick haben willst, kann in die Schublade des Trays gehen: Ziehe es auf das Tray, und die Schublade öffnet sich, um es aufzunehmen. Es sitzt dort nach den App-Symbolen, taucht auf, wann immer die Schublade es tut, und hält seine Schublade offen, während sein Panel oben ist. Ziehe es zurück auf die Leiste, um es zurückzulegen.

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

Um ein Widget ganz hinzuzufügen oder zu entfernen, nutze die Plugin-Befehle. `omarchy plugin list` druckt jedes Widget, das die Shell kennt, mit seiner id, und dann:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Die Leiste verstecken

`Super + Shift + Space` schaltet die Leiste aus und wieder ein. Panels und Hotkeys funktionieren weiter, du bekommst nur die Pixel zurück. Es ist auch im Menü unter _Appearance > Menu Bar > Hide_.

## Die Konfigurationsdatei

Alles davon ist in `~/.config/omarchy/shell.json` unter dem `bar`-Schlüssel gespeichert. Hier ist eine gekürzte Version:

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

Jedes Widget ist ein Eintrag in einem der fünf Layout-Arrays, und seine Einstellungen sitzen inline an diesem Eintrag. Es gibt keine separate Einstellungsdatei und kein `config`-Unterobjekt. Das `format`, `formatAlt` (wohin Rechtsklick durchschaltet) und `verticalFormat` der Uhr leben alle genau dort auf `{ "id": "omarchy.clock" }`.

`center` ist die Box in der Mitte der Leiste: Alles darin ist als eine Gruppe auf dem Bildschirm zentriert. `centerBegin` und `centerEnd` hängen an beiden Seiten der Box, wodurch die Uhr exakt in der Mitte bleibt, auch wenn Wetter und Update-Abzeichen kommen und gehen. Lege mehr als ein Widget in `center` und sie werden zusammen zentriert; lasse es leer und `centerBegin` und `centerEnd` treffen sich in der Mitte der Leiste.

Eine Regel, die es wert ist, verinnerlicht zu werden: **Sobald du deine eigene `shell.json` hast, ist sie die, die zählt**. Bis du irgendetwas anpasst, liest die Shell Omarchys Standarddatei. In dem Moment, in dem du ein Widget ziehst, `omarchy bar` ausführst oder die Datei selbst bearbeitest, gehört sie dir. Omarchy führt seine Standards nicht in deine Datei zusammen, also werden neue Standard-Widgets in zukünftigen Omarchy-Releases nicht automatisch auf deiner Leiste erscheinen. `omarchy bar defaults` legt das ausgelieferte Layout zurück, wann immer du eine saubere Ausgangslage willst.

Dieselbe Datei hält auch deine Idle-Zeiten auf oberster Ebene, außerhalb des `bar`-Schlüssels. Siehe [Idle](16-toggles-idle-screensaver.md#idle).
