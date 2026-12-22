# Branding

Der Bildschirmschoner und der Info-Bildschirm zeigen beide das Omarchy-Logo, gezeichnet aus Textzeichen. Du kannst es durch dein Firmenlogo, deine eigene Kunst oder ein paar Worte ersetzen. Beides änderst du unter _Darstellung > Branding_ im Omarchy-Menü (`Super + Space`).

### Bildschirmschoner

Ändere das Logo des Bildschirmschoners unter _Darstellung > Branding > Bildschirmschoner_. Es ist ein ASCII-Logo, du kannst den Text also direkt bearbeiten, aber du kannst ihm auch ein png- oder svg-Bild geben, und Omarchy wandelt das in ASCII um. Das sieht ziemlich cool aus.

![Der Bildschirmschoner, der das Omarchy-Logo aus Textzeichen animiert](images/branding-screensaver.webp)

In diesem Menü gibt es drei Einträge:

- **Text bearbeiten** öffnet `~/.config/omarchy/branding/screensaver.txt` in deinem Editor. Tippe oder füge ein, was du willst: ASCII-Kunst, deinen Namen, ein unanständiges Wort. Speichere und beende, und der Bildschirmschoner startet sofort, damit du es sehen kannst.
- **Aus Bild festlegen** öffnet eine Dateiauswahl für ein png oder svg, wandelt es in ASCII um und zeigt dir das Ergebnis. Logos mit einer klaren Silhouette funktionieren weitaus besser als Fotos.
- **Standard wiederherstellen** setzt das Omarchy-Logo zurück.

### Info-Bildschirm

Dieselben drei Optionen findest du unter _Darstellung > Branding > Info_ für den _Info_-Bildschirm, den du über das Omarchy-Menü aufrufst, und sie funktionieren identisch. Die Datei ist `~/.config/omarchy/branding/about.txt`, und das Info-Fenster poppt nach jeder Änderung auf. Die Info-Grafik wird in eine kleinere Größe umgewandelt als die des Bildschirmschoners, da sie in ein Fenster passen muss, statt deine Anzeige zu füllen.

Solange das Fenster geöffnet ist, fegt alle paar Sekunden ein Band aus hellem weißem Licht über die Grafik. Deine eigene Grafik bekommt das auch, solange jedes Zeichen darin eine Spalte breit ist, was bei allem der Fall ist, was _Aus Bild festlegen_ erzeugt. Aus Emoji oder Zeichen mit doppelter Breite gebaute Grafik bleibt still, und der Bildschirm bleibt es auch, wenn du eine eigene fastfetch-Konfiguration behältst. Das ist Absicht, kein Bug.

![Der Info-Bildschirm mit dem Omarchy-Logo neben Hardware- und Software-Details](images/branding-about.webp)

### Bilder selbst umwandeln

Beide _Aus Bild festlegen_-Optionen rufen nur `omarchy transcode ascii` auf, das du direkt ausführen kannst, wenn du die Kontrolle über die Umwandlung haben willst:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Es nimmt `--width` und `--height` in Terminalspalten und -zeilen, einen `--mode` von entweder `braille` (der Standard und viel feiner) oder `block`, einen `--threshold`-Prozentwert zur Entscheidung, welche Pixel als Teil des Logos zählen, und `--invert` für den Fall, dass dein Logo hell auf dunklem Hintergrund ist. Wenn eine Umwandlung als Klecks herauskommt, ist der Schwellenwert meist die Stellschraube, an der du drehen musst.

### Worte statt eines Logos

`omarchy ascii` zeichnet Text in Delta Corps Priest 1, der FIGlet-Schrift, in der auch die Omarchy-Wortmarke selbst gezeichnet ist, sodass ein Bildschirmschoner etwas sagen kann, statt ein Bild zu zeigen:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Es nimmt den Text als Argumente oder liest ihn aus einer Pipe, wenn keine angegeben sind. Die Schrift hat nur Buchstaben und Leerzeichen, keine Ziffern oder Satzzeichen, also wird alles andere weggelassen, und der Befehl sagt dir, welche Zeichen er verworfen hat.
