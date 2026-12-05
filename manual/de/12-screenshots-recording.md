# Screenshots & Bildschirmaufnahmen

Alles, was du vom Bildschirm abgreifen kannst, hängt an der Print Screen-Taste. Eine Taste allein macht ein Bild, und die Modifier machen eine Aufnahme, eine Farbe oder den Text innerhalb eines Bereichs. Wenn deine Tastatur überhaupt keine Print Screen-Taste hat, macht `Super + Ctrl + Alt + C` denselben Screenshot, und `Super + Ctrl + C` öffnet das ganze Set als Menü.

| Tastenkombination | Funktion |
| ------ | -------- |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot |
| `Alt + Print Screen` | Bildschirmaufnahme (oder die laufende stoppen) |
| `Super + Shift + Ctrl + Alt + C` | Bildschirmaufnahme ohne Audio, unter Überspringen des Menüs (erneut drücken zum Stoppen) |
| `Super + Print Screen` | Farbauswahl |
| `Super + Ctrl + Print Screen` | Text aus einem Bereich extrahieren |
| `Super + Ctrl + C` | Aufnahmemenü |
| `Super + Ctrl + .` | Ein Bild oder Video transkodieren |

## Screenshots

Drücke `Print Screen` (oder `Super + Ctrl + Alt + C`), und Omasnap erfasst den fokussierten Monitor, bevor sein Overlay erscheint, sodass sich nichts unter dir verschiebt, während du zielst. Ziehe einen frei geformten Bereich auf, klicke auf ein Fenster, um es aufzunehmen, oder klicke auf eine freie Fläche, um den ganzen Monitor aufzunehmen. Drücke `S`, bevor du zeichnest, um einen scrollenden Bereich aufzunehmen. Anders überlegt? Drücke dieselbe Taste erneut, um Omasnap zu schließen.

Nachdem du einen Bereich ausgewählt hast, speichert Omasnap die Aufnahme, kopiert sie in die Zwischenablage und zeigt eine Benachrichtigung mit ihrer Miniaturansicht, wie es eine gespeicherte Bildschirmaufnahme tut. Wähle Open, um den gespeicherten Screenshot in deinem Bildbetrachter anzusehen, oder Edit, um ihn zu kommentieren.

Der Editor für Anmerkungen kann Pfeile, Linien, Formen, Hervorhebungen, nummerierte Markierungen, Text und sichere Schwärzungen zeichnen; einen Teil des Bildes zuschneiden oder herausschneiden; seinen Text per OCR erkennen; und einen Hintergrund hinzufügen. Drücke im Editor `Enter`, um das fertige PNG zu kopieren und zu speichern, `Ctrl + C`, um es ohne Speichern zu kopieren, oder `Ctrl + S`, um es ohne Kopieren zu speichern.

Gespeicherte Screenshots landen standardmäßig in `~/Pictures/Screenshots`, mit einem Namen wie `screenshot-2026-08-13_14-22-05-firefox.png`. Setze `OMASNAP_SCREENSHOT_DIR`, um ein anderes Verzeichnis zu verwenden — siehe [die FAQ](46-faq.md) dazu, wo Session-Umgebungsvariablen hingehören. Omasnap erstellt das Verzeichnis, wenn es den ersten Screenshot speichert. Setze `[output] autosave = false` in `~/.config/omasnap/omasnap.conf`, um das automatische Speichern zu deaktivieren; Aufnahmen werden dann nur kopiert und 7 Sekunden lang in einer Vorschau gezeigt, die du mit ihrer Anheft-Schaltfläche oder `Ctrl + P` auf dem Bildschirm behalten kannst.

Vom Terminal aus öffnet `omarchy screenshot` dasselbe Overlay, und du kannst seinen Startmodus wählen: `omarchy capture screenshot region`, `windows`, `fullscreen` oder `scroll`. Ein zweites Argument mit `copy` oder `save` schickt den Screenshot direkt an dieses Ziel. Um ihn vor der Ausgabe zu bearbeiten, verwende `omarchy screenshot --editor=overlay` für einen Vollbild-Editor oder `omarchy screenshot --editor=window` für ein separates Fenster.

### Die Auswahl per Tastatur steuern

Während die Auswahl geöffnet ist, musst du die Maus überhaupt nicht benutzen:

| Taste | Funktion |
| --- | -------- |
| `S` | Modus für scrollenden Bereich umschalten |
| `Super + Arrow keys` | Im Fenster-Modus zwischen Fenstern wechseln |
| `Return` | Das hervorgehobene Fenster aufnehmen |
| `Ctrl + A` | Den gesamten fokussierten Monitor aufnehmen |
| `R` | Den letzten in dieser Session gezeichneten Bereich wiederherstellen |
| `Esc` | Omasnap schließen |

Diese Bindungen existieren nur, solange Omasnap geöffnet ist, sodass sie mit nichts in deiner eigenen Konfiguration kollidieren können.

## Bildschirmaufnahme

`Alt + Print Screen` öffnet _Trigger > Capture > Screenrecord_, das fragt, was du auf der Tonspur haben willst: kein Audio, Desktop-Audio, Desktop plus Mikrofon oder Desktop plus Mikrofon plus Webcam. Die letzte Option taucht nur auf, wenn du tatsächlich eine Kamera angeschlossen hast. Wähle eine aus, und Omarchys Aufnahmeauswahl lässt dich einen Bereich aufziehen oder auf ein Fenster oder einen Monitor klicken. Um das Menü zu überspringen und sofort ohne Audio aufzunehmen, drücke `Super + Shift + Ctrl + Alt + C`.

Die Aufnahme läuft über gpu-screen-recorder, der auf der GPU mit 60fps kodiert und notfalls auf die CPU zurückfällt. Alles, was größer als 4K ist, wird in 4K aufgenommen, damit die Datei überall abgespielt werden kann. Auf GPUs, die er nicht unterstützt, wie der von Apple Silicon, nimmt Omarchy stattdessen mit wf-recorder auf. Das Ergebnis ist ein MP4 in `~/Videos` mit dem Namen `screenrecording-2026-08-13_14-22-05.mp4`. Setze `OMARCHY_SCREENRECORD_DIR`, um das zu ändern — aber beachte, dass dieses Verzeichnis, anders als das Screenshot-Verzeichnis, bereits existieren muss, sonst weigert sich die Aufnahme zu starten.

Während du aufnimmst, erscheint eine kleine Anzeige in der Leiste. Klicke sie an, um zu stoppen. Du kannst auch erneut mit `Alt + Print Screen` stoppen oder mit dem Eintrag _Stop Screenrecording_ unter _Trigger > Capture > Screenrecord_, der nur erscheint, solange tatsächlich etwas aufnimmt.

Das Stoppen räumt noch ein bisschen auf, bevor es dir die Datei übergibt: Das erste Bild wird weggeschnitten, und falls Audio vorhanden ist, wird es auf -14 LUFS normalisiert, wobei das PipeWire-Aufnahme-Ploppen ganz am Anfang stummgeschaltet wird. Dann erscheint eine Benachrichtigung mit einer Miniaturansicht aus der Aufnahme. Wähle _Open_, um die Datei in Omaview abzuspielen, oder _Cut_, um sie in Omacut zuzuschneiden.

### Das Webcam-Overlay

Wenn du mit einer Webcam aufnimmst, erscheint die Kamera als angeheftetes, zugeschnittenes Porträtfenster in der rechten unteren Ecke dessen, was du gerade aufnimmst. Wenn sie über etwas liegt, das du brauchst, ändere ihre Größe spontan:

| Tastenkombination | Funktion |
| ------ | -------- |
| `Super + Alt + [` | Das Webcam-Overlay kleiner machen |
| `Super + Alt + ]` | Das Webcam-Overlay größer machen |

Es gibt drei Größen — klein, mittel und groß — und die Tastenkombinationen schalten zwischen ihnen durch. Mittel ist die Standardeinstellung. Sie sind proportional zur Aufnahme, sodass die Kamera denselben Anteil des Bildes einnimmt, egal ob du einen 1080p-Monitor oder einen 6K-Monitor aufnimmst. Und wenn du einen Bereich statt eines ganzen Displays aufgenommen hast, verankert sich das Overlay an der Ecke dieses Bereichs statt an der des Monitors, sodass es innerhalb der Aufnahme bleibt.

Du kannst es auch direkt mit `omarchy-capture-webcam-resize small` aufrufen oder mit `reset`, um zu mittel zurückzukehren.

## Text, QR-Codes und Farben

`Super + Ctrl + Print Screen` wählt einen Bereich aus und erkennt seinen Text per OCR in die Zwischenablage. Das wird in [Texterkennung & Diktat](11-text-extraction-dictation.md) ausführlich behandelt.

_Trigger > Capture > QR Code_ macht denselben Trick für QR-Codes. Wähle den Bereich mit dem Code darin aus, und der dekodierte Wert landet in der Zwischenablage. Es sucht nur nach QR-Codes — dichter Bildschirminhalt neigt sonst dazu, fälschlich als Barcode erkannt zu werden. Gut zu wissen: Der dekodierte Wert landet in der Zwischenablage und sonst nirgendwo. Er wird nicht gedruckt, er steht nicht in der Benachrichtigung, und er ist als sensibel markiert, sodass er nicht im [Verlauf der Zwischenablage](08-unified-clipboard-history.md) hängen bleibt. QR-Codes transportieren routinemäßig Geheimnisse — zum Beispiel die `otpauth://`-URI hinter einem 2FA-Einrichtungscode — und die willst du nicht in einem Log haben. Einfügen funktioniert trotzdem einwandfrei.

`Super + Print Screen` (oder _Trigger > Capture > Color_) verwandelt den Cursor in eine Pipette. Klicke irgendetwas auf dem Bildschirm an, und die Farbe landet in der Zwischenablage. Drücke die Tastenkombination erneut, um abzubrechen, ohne etwas auszuwählen.

## Vor dem Teilen transkodieren

Eine 4K-Bildschirmaufnahme oder ein rohes HEIC von deinem Telefon ist oft zu groß, um es einfach zu verschicken. `Super + Ctrl + .` (oder _Trigger > Transcode_) behebt das. Es bietet dir eine unscharfe Dateiauswahl über `~/Pictures` und `~/Videos` und fragt dann nach einem Format und einer Größe.

Bilder werden zu jpg oder png in hoch, mittel oder niedrig, was die Breite auf 3160, 2160 und 1080 Pixel begrenzt. Videos werden zu mp4 oder einem animierten gif in 4k, 1080p oder 720p. Die konvertierte Datei wird neben dem Original geschrieben, mit der Auflösung im Namen — `demo-1080p.mp4` — und der Pfad wird als Datei-URI in die Zwischenablage kopiert, sodass du sie direkt in eine App einfügen kannst, die Dateiablagen annimmt.

Es funktioniert auch vom Terminal aus, wenn du schon weißt, was du willst: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Es gibt auch `omarchy transcode ascii`, das ein Bild in ASCII-Art verwandelt — das ist hauptsächlich für [Branding](41-branding.md) gedacht.

## Irgendwohin senden

Sobald du die Datei hast, öffnet `Super + Ctrl + S` das Share-Menü und sendet sie über LocalSend an ein anderes Gerät in deinem Netzwerk. Siehe [GUIs](22-guis.md) dazu.
