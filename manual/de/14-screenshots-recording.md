# Screenshots & Aufnahme

Alles, was du vom Bildschirm greifen kannst, hängt an der `Print Screen`-Taste. Eine Taste allein macht ein Bild, und die Modifikatoren machen eine Aufnahme, eine Farbe oder den Text innerhalb eines Bereichs. Wenn deine Tastatur überhaupt keine `Print Screen`-Taste hat, macht `Super + Ctrl + Alt + C` denselben Screenshot, und `Super + Ctrl + C` öffnet das ganze Set als Menü.

| Tastenkombination | Funktion |
| ------ | -------- |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot |
| `Alt + Print Screen` | Bildschirmaufnahme (oder die laufende stoppen) |
| `Super + Shift + Ctrl + Alt + C` | Bildschirmaufnahme ohne Audio, unter Überspringen des Menüs (erneut drücken zum Stoppen) |
| `Super + Print Screen` | Farbauswahl |
| `Super + Ctrl + Print Screen` | Text aus einem Bereich extrahieren |
| `Super + Ctrl + C` | Aufnahme-Menü |
| `Super + Ctrl + .` | Ein Bild oder Video transkodieren |

## Screenshots

Drück `Print Screen` (oder `Super + Ctrl + Alt + C`), und Omasnap, Omarchys Screenshot-Tool, erfasst den fokussierten Monitor, bevor sein Overlay erscheint, sodass sich nichts unter dir verschiebt, während du zielst. Zieh einen frei geformten Bereich auf, klick ein Fenster an, um es aufzunehmen, oder klick auf freien Raum, um den ganzen Monitor aufzunehmen. Drück `S`, bevor du zeichnest, um einen scrollenden Bereich aufzunehmen. Anders überlegt? Drück dieselbe Taste noch einmal, um Omasnap zu schließen.

Nachdem du einen Bereich ausgewählt hast, speichert Omasnap die Aufnahme, kopiert sie in die Zwischenablage und zeigt eine Benachrichtigung mit ihrem Thumbnail, so wie eine gespeicherte Bildschirmaufnahme es tut. Wähle Open, um den gespeicherten Shot in deinem Bildbetrachter anzusehen, oder Edit, um ihn zu annotieren.

Der Annotation-Editor kann Pfeile, Linien, Formen, Hervorhebungen, nummerierte Markierungen, Text und sichere Schwärzungen zeichnen. Er kann auch einen Teil des Bildes zuschneiden oder ausschneiden, seinen Text extrahieren und einen Hintergrund hinzufügen. Drück im Editor `Return`, um die fertige PNG zu kopieren und zu speichern, `Ctrl + C`, um sie ohne Speichern zu kopieren, oder `Ctrl + S`, um sie ohne Kopieren zu speichern.

Gespeicherte Screenshots landen standardmäßig in `~/Pictures/Screenshots`, mit einem Namen wie `screenshot-2026-08-13_14-22-05-firefox.png`. Setze die Umgebungsvariable `OMASNAP_SCREENSHOT_DIR`, um ein anderes Verzeichnis zu verwenden. Siehe [die FAQ](51-faq.md), wo Umgebungsvariablen hingehören. Omasnap erstellt das Verzeichnis, wenn es den ersten Shot speichert. Setze `[output] autosave = false` in `~/.config/omasnap/omasnap.conf`, um automatisches Speichern zu deaktivieren; Aufnahmen werden dann nur kopiert und für 7 Sekunden in einer Vorschau gezeigt, die du mit ihrer Pin-Schaltfläche oder `Ctrl + P` auf dem Bildschirm angeheftet lassen kannst.

Vom Terminal aus öffnet `omarchy screenshot` dasselbe Overlay, und du kannst seinen Startmodus wählen: `omarchy capture screenshot region`, `windows`, `fullscreen` oder `scroll`. Ein zweites Argument `copy` oder `save` schickt den Shot direkt an dieses Ziel. Um vor der Ausgabe zu bearbeiten, verwende `omarchy screenshot --editor=overlay` für einen Vollbild-Editor oder `omarchy screenshot --editor=window` für ein separates Fenster.

### Die Auswahl per Tastatur steuern

Solange die Auswahl geöffnet ist, musst du die Maus überhaupt nicht benutzen:

| Taste | Funktion |
| --- | -------- |
| `S` | Scroll-Bereichsmodus umschalten |
| `Super + Arrow keys` | Im Fenster-Modus zwischen Fenstern bewegen |
| `Return` | Das hervorgehobene Fenster aufnehmen |
| `Ctrl + A` | Den ganzen fokussierten Monitor aufnehmen |
| `R` | Den letzten in dieser Sitzung gezeichneten Bereich wiederherstellen |
| `Esc` | Omasnap schließen |

Diese Bindungen existieren nur, solange Omasnap geöffnet ist, sodass sie mit nichts in deiner eigenen Konfiguration kollidieren können.

## Bildschirmaufnahme

`Alt + Print Screen` öffnet _Trigger > Capture > Screenrecord_, das dich fragt, was du auf der Tonspur haben willst: kein Audio, Desktop-Audio, Desktop plus Mikrofon oder Desktop plus Mikrofon plus Webcam. Die letzte Option taucht nur auf, wenn du tatsächlich eine Kamera angeschlossen hast. Wähle eine aus, und Omarchys Aufnahme-Auswahl lässt dich einen Bereich aufziehen oder ein Fenster oder einen Monitor anklicken. Um das Menü zu überspringen und sofort ohne Audio aufzunehmen, drück `Super + Shift + Ctrl + Alt + C`.

Das Ergebnis ist eine MP4 in `~/Videos`, namens `screenrecording-2026-08-13_14-22-05.mp4`. Setze `OMARCHY_SCREENRECORD_DIR`, um das zu ändern, aber beachte, dass dieses Verzeichnis im Gegensatz zum Screenshot-Verzeichnis bereits existieren muss, sonst weigert sich die Aufnahme zu starten.

Die Aufnahme läuft auf gpu-screen-recorder, der auf der GPU mit 60fps kodiert und bei Bedarf auf die CPU zurückfällt. Alles, was größer als 4K ist, wird in 4K aufgenommen, damit die Datei überall abgespielt werden kann. Auf GPUs, die er nicht unterstützt, wie denen von Apple Silicon, nimmt Omarchy stattdessen mit wf-recorder auf.

Während du aufnimmst, taucht eine kleine Anzeige in der oberen Leiste auf. Klick sie an, um zu stoppen. Du kannst auch erneut mit `Alt + Print Screen` stoppen oder mit dem Eintrag _Stop Screenrecording_ unter _Trigger > Capture > Screenrecord_, der nur erscheint, solange tatsächlich etwas aufnimmt.

Das Stoppen räumt noch ein bisschen auf, bevor es dir die Datei übergibt: Das erste Bild wird abgeschnitten, und wenn es Audio gibt, wird dessen Lautstärke angeglichen (auf -14 LUFS) und der Knall ganz am Anfang wird stumm geschaltet. Dann erscheint eine Benachrichtigung mit einem Thumbnail aus der Aufnahme. Wähle _Open_, um die Datei in Omaview abzuspielen, oder _Cut_, um sie in Omacut zu trimmen.

### Sichtbare Tastenkombinationen

Du machst einen Screencast? Schalte _Trigger > Toggle > Visible Hotkeys On_ ein (oder führe `omarchy toggle visible-hotkeys` aus), und jede Tastenkombination, die du drückst, erscheint als Reihe von Tasten auf dem Bildschirm. Gezeigt werden nur Kombinationen mit `Super`, `Ctrl` oder `Alt`, niemals das, was du tippst, sodass ein Passwort nicht in der Aufnahme landet. _Visible Hotkeys Off_ an derselben Stelle schaltet es wieder aus.

### Das Webcam-Overlay

Wenn du mit einer Webcam aufnimmst, erscheint die Kamera als angeheftetes, zugeschnittenes Portrait-Fenster in der unteren rechten Ecke dessen, was du gerade aufnimmst. Wenn sie über etwas liegt, das du brauchst, ändere ihre Größe im laufenden Betrieb:

| Tastenkombination | Funktion |
| ------ | -------- |
| `Super + Alt + [` | Das Webcam-Overlay kleiner machen |
| `Super + Alt + ]` | Das Webcam-Overlay größer machen |

Es gibt drei Größen (klein, mittel und groß), und die Tastenkombinationen schalten zwischen ihnen durch. Mittel ist die Voreinstellung. Sie sind proportional zur Aufnahme, sodass die Kamera denselben Anteil des Bildes einnimmt, egal ob du einen 1080p-Monitor oder einen 6K-Monitor aufnimmst. Und wenn du einen Bereich statt eines ganzen Displays aufgenommen hast, verankert sich das Overlay an der Ecke dieses Bereichs statt an der des Monitors, sodass es innerhalb der Aufnahme bleibt.

Du kannst es auch direkt mit `omarchy capture webcam resize small` aufrufen, oder mit `reset`, um zu mittel zurückzukehren.

## Deinen Bildschirm in einem Anruf teilen

Wenn du in einem Videoanruf auf den Teilen-Button klickst, egal ob in Google Meet, Zoom, Teams oder Slack im Browser oder als Web-App, öffnet Omarchy seine eigene Auswahl und fragt, was die andere Seite sehen soll. Sie folgt deinem Theme und zeigt von jeder Option eine Vorschau.

1. Starte das Teilen aus dem Anruf heraus, genauso wie auf jedem anderen System.
2. Wähle aus, was du teilen willst: einen deiner Bildschirme (das ist der Tab, mit dem die Auswahl öffnet), ein einzelnes Fenster oder einen Bereich, den du aufziehst.
3. Klick die Vorschau an. Ein Klick reicht.

Beende das Teilen aus dem Anruf selbst heraus.

Dieselbe Auswahl taucht für jede andere App auf, die deinen Bildschirm aufnehmen will.

## Text, QR-Codes und Farben

`Super + Ctrl + Print Screen` wählt einen Bereich aus und legt den Text darin in die Zwischenablage. Das wird unter [Textextraktion](15-text-extraction-dictation.md#text-extraction) behandelt.

_Trigger > Capture > QR Code_ macht denselben Trick für QR-Codes. Wähle den Bereich mit dem Code darin aus, und der dekodierte Wert landet in der Zwischenablage. Es sucht nur nach QR-Codes, nicht nach anderen Barcodes.

Der dekodierte Wert landet in der Zwischenablage und sonst nirgendwo. Er wird nicht ausgegeben, er steht nicht in der Benachrichtigung, und er bleibt auch nicht im [Verlauf der Zwischenablage](11-unified-clipboard-history.md#clipboard-history) hängen. QR-Codes enthalten routinemäßig Geheimnisse, wie den Einrichtungscode für die Zwei-Faktor-Authentifizierung, und das willst du nicht in einem Log haben. Einfügen funktioniert trotzdem einwandfrei.

`Super + Print Screen` (oder _Trigger > Capture > Color_) verwandelt den Cursor in eine Pipette. Klick irgendetwas auf dem Bildschirm an, und die Farbe landet in der Zwischenablage. Drück die Tastenkombination noch einmal, um abzubrechen, ohne etwas auszuwählen.

## Transkodieren, bevor du teilst

Eine Bildschirmaufnahme in 4K oder ein rohes HEIC von deinem Handy ist oft zu groß, um es einfach zu verschicken. `Super + Ctrl + .` (oder _Trigger > Transcode_) behebt das. Es bietet dir eine Fuzzy-Dateiauswahl über `~/Pictures` und `~/Videos` und fragt dann nach einem Format und einer Größe.

Bilder werden zu jpg oder png in hoch, mittel oder niedrig, was die Breite auf 3160, 2160 und 1080 Pixel begrenzt. Videos werden zu mp4 oder einem animierten gif in 4k, 1080p oder 720p. Die konvertierte Datei wird neben dem Original geschrieben, mit der Auflösung im Namen (`demo-1080p.mp4`), und der Pfad wird als Datei-URI in die Zwischenablage kopiert, sodass du sie direkt in eine App einfügen kannst, die Datei-Drops annimmt.

Es funktioniert auch vom Terminal aus, wenn du schon weißt, was du willst: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Es gibt auch `omarchy transcode ascii`, das ein Bild in ASCII-Art verwandelt. Das ist hauptsächlich für [Branding](42-branding.md) gedacht.

### Hochskalieren und Transkribieren

Zwei weitere Befehle verwenden [lokale Modelle](32-ai.md#local-models), sodass nichts deinen Rechner verlässt:

- `omarchy media upscale photo.png --5k` macht ein Bild größer und speichert es neben dem Original. Richte das Modell zuerst mit `omarchy models use best upscale` ein.
- `omarchy media transcribe meeting.m4a` gibt aus, was in einer Aufnahme oder einem Video gesagt wird, und `omarchy media transcribe talk.mp4 -o talk.srt` erstellt Untertitel. Richte das Modell zuerst mit `omarchy models use best voice` ein.

## Es irgendwohin schicken

Sobald du die Datei hast, öffnet `Super + Ctrl + S` das Share-Menü und schickt sie über LocalSend an ein anderes Gerät in deinem Netzwerk. Siehe dazu [LocalSend](20-guis.md#localsend).
