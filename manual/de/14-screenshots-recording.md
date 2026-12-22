# Screenshots & Bildschirmaufnahme

Alles, was du vom Bildschirm greifen kannst, hängt an der `Print Screen`-Taste. Die Taste allein macht ein Bild, und die Modifikatoren machen eine Aufnahme, eine Farbe oder den Text innerhalb einer Region. Wenn deine Tastatur überhaupt keine `Print Screen`-Taste hat, macht `Super + Ctrl + Alt + C` denselben Screenshot, und `Super + Ctrl + C` öffnet die gesamte Auswahl als Menü.

| Tastenkombination | Funktion |
| ------ | -------- |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot |
| `Alt + Print Screen` | Bildschirmaufnahme (oder die laufende stoppen) |
| `Super + Shift + Ctrl + Alt + C` | Bildschirmaufnahme ohne Audio, ohne Menü (erneut drücken zum Stoppen) |
| `Super + Print Screen` | Farbauswahl |
| `Super + Ctrl + Print Screen` | Text aus einer Region extrahieren |
| `Super + Ctrl + C` | Erfassungsmenü |
| `Super + Ctrl + .` | Ein Bild oder Video transkodieren |

## Screenshots

Drücke `Print Screen` (oder `Super + Ctrl + Alt + C`), und Omasnap, Omarchys Screenshot-Tool, erfasst den fokussierten Monitor, bevor sein Overlay erscheint, sodass sich nichts unter dir verschiebt, während du zielst. Ziehe eine Freiform-Region, klicke auf ein Fenster, um es zu erfassen, oder klicke auf freien Raum, um den gesamten Monitor zu erfassen. Drücke `S`, bevor du zeichnest, um eine scrollende Region zu erfassen. Anders entschieden? Drücke dieselbe Taste erneut, um Omasnap zu schließen.

Nachdem du einen Bereich ausgewählt hast, speichert Omasnap die Aufnahme, kopiert sie in die Zwischenablage und zeigt eine Benachrichtigung mit ihrer Miniaturansicht, wie es eine gespeicherte Bildschirmaufnahme tut. Wähle Open, um die gespeicherte Aufnahme in deinem Bildbetrachter anzusehen, oder Edit, um sie zu annotieren.

Der Annotationseditor kann Pfeile, Linien, Formen, Hervorhebungen, nummerierte Markierungen, Text und sichere Schwärzungen zeichnen. Er kann auch einen Teil des Bildes zuschneiden oder herausschneiden, seinen Text extrahieren und einen Hintergrund hinzufügen. Drücke im Editor `Return`, um die fertige PNG zu kopieren und zu speichern, `Ctrl + C`, um sie ohne Speichern zu kopieren, oder `Ctrl + S`, um sie ohne Kopieren zu speichern.

Gespeicherte Screenshots landen standardmäßig in `~/Pictures/Screenshots`, mit einem Namen wie `screenshot-2026-08-13_14-22-05-firefox.png`. Setze die Umgebungsvariable `OMASNAP_SCREENSHOT_DIR`, um ein anderes Verzeichnis zu verwenden. Siehe [die FAQ](51-faq.md), wo Umgebungsvariablen hingehören. Omasnap erstellt das Verzeichnis, wenn es die erste Aufnahme speichert. Setze `[output] autosave = false` in `~/.config/omasnap/omasnap.conf`, um das automatische Speichern zu deaktivieren; Aufnahmen werden dann nur kopiert und 7 Sekunden lang in einer Vorschau gezeigt, die du mit ihrer Pin-Schaltfläche oder `Ctrl + P` auf dem Bildschirm halten kannst.

Vom Terminal aus öffnet `omarchy screenshot` dasselbe Overlay, und du kannst seinen Startmodus wählen: `omarchy capture screenshot region`, `windows`, `fullscreen` oder `scroll`. Ein zweites Argument `copy` oder `save` sendet die Aufnahme direkt an dieses Ziel. Um vor der Ausgabe zu bearbeiten, verwende `omarchy screenshot --editor=overlay` für einen Vollbild-Editor oder `omarchy screenshot --editor=window` für ein separates Fenster.

### Die Auswahl per Tastatur steuern

Während die Auswahl geöffnet ist, musst du die Maus überhaupt nicht benutzen:

| Taste | Funktion |
| --- | -------- |
| `S` | Scroll-Region-Modus umschalten |
| `Super + Arrow keys` | Zwischen Fenstern im Fenster-Modus wechseln |
| `Return` | Das hervorgehobene Fenster erfassen |
| `Ctrl + A` | Den gesamten fokussierten Monitor erfassen |
| `R` | Die zuletzt in dieser Sitzung gezeichnete Region wiederherstellen |
| `Esc` | Omasnap schließen |

Diese Belegungen existieren nur, solange Omasnap geöffnet ist, sodass sie mit nichts in deiner eigenen Konfiguration kollidieren können.

## Bildschirmaufnahme

`Alt + Print Screen` öffnet _Trigger > Capture > Screenrecord_, das dich fragt, was du auf der Tonspur haben willst: kein Audio, Desktop-Audio, Desktop plus Mikrofon oder Desktop plus Mikrofon plus Webcam. Die letzte Option taucht nur auf, wenn du tatsächlich eine Kamera angeschlossen hast. Wähle eine aus, und Omarchys Aufnahme-Auswahl lässt dich eine Region ziehen oder auf ein Fenster oder einen Monitor klicken. Um das Menü zu überspringen und sofort ohne Audio aufzunehmen, drücke `Super + Shift + Ctrl + Alt + C`.

Das Ergebnis ist eine MP4 in `~/Videos` mit dem Namen `screenrecording-2026-08-13_14-22-05.mp4`. Setze `OMARCHY_SCREENRECORD_DIR`, um das zu ändern, aber beachte, dass dieses Verzeichnis im Gegensatz zum Screenshot-Verzeichnis bereits existieren muss, sonst weigert sich die Aufnahme zu starten.

Die Aufnahme läuft mit gpu-screen-recorder, der auf der GPU mit 60fps kodiert und bei Bedarf auf die CPU zurückfällt. Alles, was größer als 4K ist, wird in 4K aufgenommen, damit die Datei überall abgespielt wird. Auf GPUs, die er nicht unterstützt, wie Apple Silicon, nimmt Omarchy stattdessen mit wf-recorder auf.

Während du aufnimmst, erscheint eine kleine Anzeige in der oberen Leiste. Klicke darauf, um zu stoppen. Du kannst auch erneut mit `Alt + Print Screen` stoppen oder mit dem Eintrag _Stop Screenrecording_ unter _Trigger > Capture > Screenrecord_, der nur erscheint, solange tatsächlich etwas aufnimmt.

Das Stoppen räumt noch ein wenig auf, bevor es dir die Datei übergibt: Das erste Bild wird weggeschnitten, und wenn Audio vorhanden ist, wird seine Lautstärke ausgeglichen (auf -14 LUFS) und das Knacken ganz am Anfang wird stummgeschaltet. Dann erscheint eine Benachrichtigung mit einer Miniaturansicht aus der Aufnahme. Wähle _Open_, um die Datei in Omaview abzuspielen, oder _Cut_, um sie in Omacut zu schneiden.

### Das Webcam-Overlay

Wenn du mit einer Webcam aufnimmst, erscheint die Kamera als angeheftetes, zugeschnittenes Porträtfenster in der unteren rechten Ecke dessen, was du aufnimmst. Wenn sie auf etwas sitzt, das du brauchst, ändere ihre Größe spontan:

| Tastenkombination | Funktion |
| ------ | -------- |
| `Super + Alt + [` | Das Webcam-Overlay kleiner machen |
| `Super + Alt + ]` | Das Webcam-Overlay größer machen |

Es gibt drei Größen (klein, mittel und groß), und die Tastenkombinationen wechseln zwischen ihnen. Mittel ist die Standardeinstellung. Sie sind proportional zur Aufnahme, sodass die Kamera denselben Anteil des Bildes einnimmt, egal ob du einen 1080p-Monitor oder einen 6K-Monitor aufnimmst. Und wenn du eine Region statt einer ganzen Anzeige aufgenommen hast, verankert sich das Overlay an der Ecke dieser Region statt an der des Monitors, sodass es innerhalb der Aufnahme bleibt.

Du kannst es auch direkt mit `omarchy capture webcam resize small` aufrufen oder mit `reset`, um zu Mittel zurückzukehren.

## Deinen Bildschirm in einem Anruf teilen

Wenn du in einem Videoanruf auf die Teilen-Schaltfläche klickst, egal ob in Google Meet, Zoom, Teams oder Slack im Browser oder als Web-App, öffnet Omarchy seine eigene Auswahl und fragt, was die andere Seite sehen soll. Sie folgt deinem Theme und zeigt eine Vorschau jeder Auswahl.

1. Beginne mit dem Teilen aus dem Anruf heraus, genauso wie auf jedem anderen System.
2. Wähle aus, was du teilen willst: einen deiner Bildschirme (das ist der Tab, auf dem die Auswahl öffnet), ein einzelnes Fenster oder eine Region, die du ziehst.
3. Klicke auf die Vorschau. Ein Klick reicht.

Beende das Teilen aus dem Anruf selbst heraus.

Dieselbe Auswahl erscheint für jede andere App, die deinen Bildschirm erfassen will.

## Text, QR-Codes und Farben

`Super + Ctrl + Print Screen` wählt eine Region aus und legt den Text darin in die Zwischenablage. Das wird in [Textextraktion](15-text-extraction-dictation.md#text-extraction) behandelt.

_Trigger > Capture > QR Code_ macht denselben Trick für QR-Codes. Wähle die Region mit dem Code darin aus, und der dekodierte Wert landet in der Zwischenablage. Es sucht nur nach QR-Codes, nicht nach anderen Barcodes.

Der dekodierte Wert landet in der Zwischenablage und sonst nirgendwo. Er wird nicht ausgedruckt, er steht nicht in der Benachrichtigung, und er bleibt nicht im [Zwischenablageverlauf](11-unified-clipboard-history.md#clipboard-history) hängen. QR-Codes tragen routinemäßig Geheimnisse, wie den Setup-Code für Zwei-Faktor-Authentifizierung, und das willst du nicht in einem Log haben. Einfügen funktioniert trotzdem einwandfrei.

`Super + Print Screen` (oder _Trigger > Capture > Color_) verwandelt den Cursor in eine Pipette. Klicke auf irgendetwas auf dem Bildschirm, und die Farbe landet in der Zwischenablage. Drücke die Tastenkombination erneut, um ohne Auswahl abzubrechen.

## Transkodieren, bevor du teilst

Eine 4K-Bildschirmaufnahme oder ein rohes HEIC von deinem Telefon ist oft zu groß, um es einfach zu senden. `Super + Ctrl + .` (oder _Trigger > Transcode_) behebt das. Es bietet dir eine Fuzzy-Dateiauswahl über `~/Pictures` und `~/Videos` und fragt dann nach einem Format und einer Größe.

Bilder gehen nach jpg oder png in hoch, mittel oder niedrig, was die Breite auf 3160, 2160 und 1080 Pixel begrenzt. Videos gehen nach mp4 oder ein animiertes gif in 4k, 1080p oder 720p. Die konvertierte Datei wird neben dem Original mit der Auflösung im Namen geschrieben (`demo-1080p.mp4`), und der Pfad wird als Datei-URI in die Zwischenablage kopiert, sodass du sie direkt in eine App einfügen kannst, die Datei-Drops akzeptiert.

Es funktioniert auch vom Terminal aus, wenn du bereits weißt, was du willst: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Es gibt auch `omarchy transcode ascii`, das ein Bild in ASCII-Art verwandelt. Das ist hauptsächlich für [Branding](42-branding.md).

## Es irgendwohin senden

Sobald du die Datei hast, öffnet `Super + Ctrl + S` das Share-Menü und sendet sie über LocalSend an ein anderes Gerät in deinem Netzwerk. Siehe [LocalSend](20-guis.md#localsend) dazu.
