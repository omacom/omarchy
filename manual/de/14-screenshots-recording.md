# Screenshots & Bildschirmaufnahmen

Alles, was du vom Bildschirm abgreifen kannst, hängt an der Taste `Print Screen`. Die Taste allein macht ein Bild, und die Modifikatoren nehmen eine Aufzeichnung, eine Farbe oder den Text innerhalb eines Bereichs. Wenn deine Tastatur überhaupt keine `Print Screen`-Taste hat, macht `Super + Ctrl + Alt + C` denselben Screenshot, und `Super + Ctrl + C` öffnet das gesamte Set als Menü.

| Hotkey | Funktion |
| ------ | -------- |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot |
| `Alt + Print Screen` | Bildschirmaufzeichnung (oder die laufende stoppen) |
| `Super + Shift + Ctrl + Alt + C` | Bildschirmaufzeichnung ohne Audio, unter Überspringen des Menüs (erneut drücken zum Stoppen) |
| `Super + Print Screen` | Farbwähler |
| `Super + Ctrl + Print Screen` | Text aus einem Bereich extrahieren |
| `Super + Ctrl + C` | Capture-Menü |
| `Super + Ctrl + .` | Ein Bild oder Video transkodieren |

## Screenshots

Drücke `Print Screen` (oder `Super + Ctrl + Alt + C`), und Omasnap, Omarchys Screenshot-Tool, nimmt den fokussierten Monitor auf, bevor sein Overlay erscheint, sodass sich nichts unter dir verschiebt, während du zielst. Ziehe einen frei geformten Bereich auf, klicke auf ein Fenster, um es aufzunehmen, oder klicke auf eine freie Fläche, um den gesamten Monitor aufzunehmen. Drücke `S`, bevor du zeichnest, um einen scrollenden Bereich aufzunehmen. Anders überlegt? Drücke dieselbe Taste erneut, um Omasnap zu schließen.

Nachdem du einen Bereich ausgewählt hast, speichert Omasnap die Aufnahme, kopiert sie in die Zwischenablage und zeigt eine Benachrichtigung mit ihrer Miniaturansicht, so wie es eine gespeicherte Bildschirmaufzeichnung tut. Wähle Open, um den gespeicherten Shot in deinem Bildbetrachter anzusehen, oder Edit, um ihn mit Anmerkungen zu versehen.

Der Anmerkungseditor kann Pfeile, Linien, Formen, Hervorhebungen, nummerierte Markierungen, Text und sichere Schwärzungen zeichnen. Er kann auch einen Teil des Bildes zuschneiden oder ausschneiden, seinen Text extrahieren und einen Hintergrund hinzufügen. Drücke im Editor `Return`, um die fertige PNG zu kopieren und zu speichern, `Ctrl + C`, um sie ohne Speichern zu kopieren, oder `Ctrl + S`, um sie ohne Kopieren zu speichern.

Gespeicherte Screenshots landen standardmäßig in `~/Pictures/Screenshots`, mit einem Namen wie `screenshot-2026-08-13_14-22-05-firefox.png`. Setze die Umgebungsvariable `OMASNAP_SCREENSHOT_DIR`, um ein anderes Verzeichnis zu verwenden. Wo Umgebungsvariablen hingehören, steht in [den FAQ](51-faq.md). Omasnap erstellt das Verzeichnis, wenn es den ersten Shot speichert. Setze `[output] autosave = false` in `~/.config/omasnap/omasnap.conf`, um das automatische Speichern zu deaktivieren; Aufnahmen werden dann nur kopiert und 7 Sekunden lang in einer Vorschau gezeigt, die du mit ihrer Pin-Schaltfläche oder mit `Ctrl + P` auf dem Bildschirm halten kannst.

Vom Terminal aus öffnet `omarchy screenshot` dasselbe Overlay, und du kannst seinen Startmodus wählen: `omarchy capture screenshot region`, `windows`, `fullscreen` oder `scroll`. Ein zweites Argument `copy` oder `save` sendet den Shot direkt an dieses Ziel. Um vor der Ausgabe zu bearbeiten, verwende `omarchy screenshot --editor=overlay` für einen Vollbild-Editor oder `omarchy screenshot --editor=window` für ein separates Fenster.

### Die Auswahl per Tastatur steuern

Solange die Auswahl geöffnet ist, musst du die Maus überhaupt nicht benutzen:

| Key | Funktion |
| --- | -------- |
| `S` | Modus für scrollende Bereiche umschalten |
| `Super + Arrow keys` | Sich im Window-Modus zwischen Fenstern bewegen |
| `Return` | Das markierte Fenster aufnehmen |
| `Ctrl + A` | Den gesamten fokussierten Monitor aufnehmen |
| `R` | Den zuletzt in dieser Sitzung gezeichneten Bereich wiederherstellen |
| `Esc` | Omasnap schließen |

Diese Tastenkombinationen existieren nur, solange Omasnap geöffnet ist, sodass sie mit nichts in deiner eigenen Konfiguration kollidieren können.

## Bildschirmaufzeichnung

`Alt + Print Screen` öffnet _Trigger > Capture > Screenrecord_, das dich fragt, was du auf der Tonspur haben willst: kein Audio, Desktop-Audio, Desktop plus Mikrofon oder Desktop plus Mikrofon plus Webcam. Diese letzte Option erscheint nur, wenn du tatsächlich eine Kamera angeschlossen hast. Wähle eine aus, und Omarchys Auswahl für Aufzeichnungen lässt dich einen Bereich aufziehen oder auf ein Fenster oder einen Monitor klicken. Um das Menü zu überspringen und sofort ohne Audio aufzuzeichnen, drücke `Super + Shift + Ctrl + Alt + C`.

Das Ergebnis ist eine MP4 in `~/Videos` mit dem Namen `screenrecording-2026-08-13_14-22-05.mp4`. Setze `OMARCHY_SCREENRECORD_DIR`, um das zu ändern, aber beachte, dass dieses Verzeichnis, anders als das Screenshot-Verzeichnis, bereits existieren muss, sonst weigert sich die Aufzeichnung zu starten.

Die Aufzeichnung läuft mit gpu-screen-recorder, der auf der GPU mit 60fps kodiert und bei Bedarf auf die CPU zurückfällt. Alles, was größer als 4K ist, wird in 4K aufgezeichnet, damit die Datei überall abgespielt werden kann. Auf GPUs, die er nicht unterstützt, wie denen von Apple Silicon, zeichnet Omarchy stattdessen mit wf-recorder auf.

Während du aufzeichnest, erscheint eine kleine Anzeige in der oberen Leiste. Klicke darauf, um zu stoppen. Du kannst auch erneut mit `Alt + Print Screen` stoppen oder mit dem Eintrag _Stop Screenrecording_ unter _Trigger > Capture > Screenrecord_, der nur erscheint, solange tatsächlich etwas aufzeichnet.

Beim Stoppen wird noch ein wenig aufgeräumt, bevor dir die Datei übergeben wird: Das erste Bild wird weggeschnitten, und falls Audio vorhanden ist, wird seine Lautstärke angeglichen (auf -14 LUFS) und das Knacken ganz am Anfang wird stumm geschaltet. Dann erscheint eine Benachrichtigung mit einer Miniaturansicht aus der Aufzeichnung. Wähle _Open_, um die Datei in Omaview abzuspielen, oder _Cut_, um sie in Omacut zu schneiden.

### Sichtbare Hotkeys

Machst du einen Screencast? Schalte _Trigger > Toggle > Visible Hotkeys On_ ein (oder führe `omarchy toggle visible-hotkeys` aus), und jeder Hotkey, den du drückst, erscheint auf dem Bildschirm als eine Reihe von Tasten. Gezeigt werden nur Kombinationen mit `Super`, `Ctrl` oder `Alt`, niemals das, was du tippst, sodass kein Passwort in der Aufzeichnung landet. _Visible Hotkeys Off_ an derselben Stelle schaltet es wieder aus.

### Das Webcam-Overlay

Wenn du mit einer Webcam aufzeichnest, erscheint die Kamera als angeheftetes, zugeschnittenes Hochformat-Fenster in der rechten unteren Ecke dessen, was du gerade aufzeichnest. Wenn sie über etwas liegt, das du brauchst, ändere ihre Größe spontan:

| Hotkey | Funktion |
| ------ | -------- |
| `Super + Alt + [` | Das Webcam-Overlay kleiner machen |
| `Super + Alt + ]` | Das Webcam-Overlay größer machen |

Es gibt drei Größen (klein, mittel und groß), und die Hotkeys wechseln schrittweise zwischen ihnen. Mittel ist die Standardeinstellung. Sie sind proportional zur Aufzeichnung, sodass die Kamera denselben Anteil des Bildes einnimmt, egal ob du einen 1080p-Monitor oder einen 6K-Monitor aufzeichnest. Und wenn du einen Bereich statt einer ganzen Anzeige aufgezeichnet hast, verankert sich das Overlay an der Ecke dieses Bereichs statt an der des Monitors, sodass es innerhalb der Aufnahme bleibt.

Du kannst es auch direkt mit `omarchy capture webcam resize small` aufrufen oder mit `reset`, um zu mittel zurückzukehren.

## Den Bildschirm in einem Anruf teilen

Wenn du in einem Videoanruf auf die Teilen-Schaltfläche klickst, ob in Google Meet, Zoom, Teams oder Slack im Browser oder als Web-App, öffnet Omarchy seine eigene Auswahl und fragt, was die andere Seite sehen soll. Sie folgt deinem Theme und zeigt eine Vorschau jeder Auswahlmöglichkeit.

1. Beginne mit dem Teilen aus dem Anruf heraus, genauso wie auf jedem anderen System.
2. Wähle aus, was du teilen willst: einen deiner Bildschirme (das ist der Tab, auf dem die Auswahl startet), ein einzelnes Fenster oder einen Bereich, den du aufziehst.
3. Klicke auf die Vorschau. Ein Klick genügt.

Beende das Teilen aus dem Anruf selbst heraus.

Dieselbe Auswahl erscheint für jede andere App, die deinen Bildschirm erfassen will.

## Text, QR-Codes und Farben

`Super + Ctrl + Print Screen` wählt einen Bereich aus und legt den darin enthaltenen Text in die Zwischenablage. Das wird unter [Textextraktion](15-text-extraction-dictation.md#text-extraction) behandelt.

_Trigger > Capture > QR Code_ macht denselben Trick für QR-Codes. Wähle den Bereich mit dem Code darin aus, und der dekodierte Wert landet in der Zwischenablage. Es sucht nur nach QR-Codes, nicht nach anderen Barcodes.

Der dekodierte Wert landet in der Zwischenablage und sonst nirgendwo. Er wird nicht ausgegeben, er steht nicht in der Benachrichtigung, und er bleibt nicht im [Verlauf der Zwischenablage](11-unified-clipboard-history.md#clipboard-history) hängen. QR-Codes enthalten routinemäßig Geheimnisse wie den Einrichtungscode für die Zwei-Faktor-Authentifizierung, und so etwas willst du nicht in einem Protokoll haben. Einfügen funktioniert weiterhin problemlos.

`Super + Print Screen` (oder _Trigger > Capture > Color_) verwandelt den Cursor in eine Pipette. Klicke auf irgendetwas auf dem Bildschirm, und die Farbe landet in der Zwischenablage. Drücke den Hotkey erneut, um abzubrechen, ohne etwas auszuwählen.

## Vor dem Teilen transkodieren

Eine 4K-Bildschirmaufzeichnung oder eine rohe HEIC von deinem Telefon ist oft zu groß, um sie einfach zu senden. `Super + Ctrl + .` (oder _Trigger > Transcode_) behebt das. Es bietet dir eine Fuzzy-Dateiauswahl über `~/Pictures` und `~/Videos` und fragt dann nach einem Format und einer Größe.

Bilder werden zu jpg oder png in hoch, mittel oder niedrig, was die Breite auf 3160, 2160 und 1080 Pixel begrenzt. Videos werden zu mp4 oder einem animierten gif in 4k, 1080p oder 720p. Die konvertierte Datei wird neben dem Original geschrieben, mit der Auflösung im Namen (`demo-1080p.mp4`), und der Pfad wird als Datei-URI in die Zwischenablage kopiert, sodass du ihn direkt in eine App einfügen kannst, die Datei-Drops annimmt.

Es funktioniert auch vom Terminal aus, wenn du schon weißt, was du willst: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Es gibt auch `omarchy transcode ascii`, das ein Bild in ASCII-Art verwandelt. Das ist hauptsächlich für [Branding](42-branding.md) gedacht.

## Irgendwohin senden

Sobald du die Datei hast, öffnet `Super + Ctrl + S` das Share-Menü und sendet sie über LocalSend an ein anderes Gerät in deinem Netzwerk. Siehe dazu [LocalSend](20-guis.md#localsend).
