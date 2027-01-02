# Häufige Anpassungen

Dies sind die kleinen Änderungen, die Leute an Omarchy am häufigsten vornehmen. Wo die Konfigurationsdateien liegen und wie sie funktionieren, steht unter [Konfigurationsdateien](44-dotfiles.md).

Gelegentlich muss ein Systemupdate eine Konfiguration in ihren ursprünglichen Zustand zurückversetzen. In dem Fall gehen deine Änderungen nicht verloren, sondern landen in einer `.bak.<timestamp>`-Datei neben dem Original.

Wenn du etwas vermasselst, kannst du eine einzelne Konfiguration über _Update > Config_ im Omarchy-Menü (`Super + Space`) wiederherstellen. Wenn du *wirklich* alles vermasselst, siehe [Zurücksetzen auf die Standardeinstellungen](44-dotfiles.md#resetting-to-the-defaults).

### Alle Tray-Icons immer anzeigen

Standardmäßig sind Tray-Icons wie Dropbox, 1Password oder Steam hinter dem Pfeil zum Erweitern des Trays in der oberen Leiste versteckt, der sie anzeigt, wenn du mit dem Mauszeiger darüberfährst. Wenn du sie immer sichtbar haben willst, klicke mit der rechten Maustaste auf den Erweiterungspfeil, um den Tray-Icon-Manager zu öffnen, und hefte dann die Icons an, die sichtbar bleiben sollen. Du kannst auch diejenigen ausblenden, die du nie sehen willst.

### Abgerundete Fensterecken

Omarchys Standarddesign setzt auf eckige Ecken, aber wenn du das ein wenig weicher magst, wähle _Appearance > Windows > Corners > Rounded_ im Omarchy-Menü oder führe `omarchy hyprland corners rounded` aus. _Theme_ geht zu dem zurück, was das jeweilige Theme verwendet.

Um deinen eigenen Radius zu wählen, bleibe bei _Theme_ (`omarchy hyprland corners theme`), da Rounded und Sharp nach deiner Konfiguration geladen werden und sie überschreiben. Entferne dann die Kommentarzeichen bei der Abrundung in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Fensterabstände entfernen

Auf Laptop-Displays ziehen es manche Leute vor, keine Pixel für Fensterabstände zu verschwenden (oder sogar für eine obere Leiste, die du mit `Super + Shift + Space` ein- und ausschalten kannst). Schalte alle Abstände und Rahmen mit _Appearance > Windows > Gaps Off_ im Omarchy-Menü oder mit `Super + Shift + Backspace` aus. Sie bleiben aus, bis du sie wieder einschaltest.

### Dinge leichter erkennbar machen

Omarchy hat eine Handvoll Einstellungen für den Fall, dass der Bildschirm schwer zu lesen oder zu unruhig ist:

- **Den gesamten Bildschirm zoomen.** `Super + Ctrl + Z` zoomt dorthin, wo sich der Mauszeiger befindet, und die Ansicht folgt dem Mauszeiger, während du ihn bewegst. Drücke die Tastenkombination erneut für mehr und `Super + Ctrl + Alt + Z`, um vollständig wieder herauszuzoomen.
- **Überall größerer Text.** Das Display-Panel in der oberen Leiste hat eine Einstellung für die Textgröße, die Text in Omarchys eigenen Menüs und Panels, in Apps und in Terminals skaliert, ohne alles andere größer zu machen. `omarchy display text size 16` macht das von einem Terminal aus, und `omarchy display text size reset` geht zurück.
- **Alles größer.** `Super + /` erhöht die Display-Skalierung schrittweise und `Super + Alt + /` senkt sie ab. Siehe [Monitore](34-monitors.md).
- **Keine Bewegung.** _Appearance > Animations Off_ im Omarchy-Menü schaltet Animationen, Unschärfe und Schatten aus.
- **Undurchsichtige Fenster.** _Appearance > Windows > Opacity > Opaque_ verhindert, dass hinter dem, was du gerade liest, etwas durchscheint.
- **Diktieren statt tippen.** Halte `Right Alt` gedrückt und sprich. Siehe [Diktat](15-text-extraction-dictation.md).

Omarchy bringt keinen Bildschirmvorleser, keine Bildschirmtastatur und keine Einrastfunktion mit.

### Sprache und Region

Omarchy spricht 50 Sprachen, dieselbe Auswahl wie omarchy.org, und Englisch ist der Standard. Um zu wechseln, öffne das Omarchy-Menü und gehe zu _Setup > Region > Language_ oder führe `omarchy language <code>` in einem Terminal aus (`omarchy language list` zeigt die Codes). Menü, Desktop und Omarchys eigene Benachrichtigungen wechseln die Sprache sofort, und jede App, die du danach öffnest, zieht mit. Apps, die bereits geöffnet waren, wechseln, sobald du sie neu startest.

![Das Omarchy-Menü beim Wechsel zwischen Englisch, Katalanisch, Griechisch, Polnisch und Singhalesisch](images/language-menu.webp)

Um die Sprache zu behalten, aber Daten, Zeiten, Zahlen, Geld, Einheiten und Papierformate so zu schreiben, wie es eine andere Region tut (etwa Englisch mit europäischen Datumsformaten und einer 24-Stunden-Uhr), wähle eine Region unter _Setup > Region > Formats_, wo jede Auswahl ein Beispiel zeigt, oder führe `omarchy region formats <code>` aus (`omarchy region formats list` zeigt die Codes). _Same as language_ geht zu den Formaten der Sprache selbst zurück. Wie ein Sprachwechsel erreicht auch das die Apps, die du danach öffnest.

Omarchy gibt es in zwei Editionen. Die China-Edition hat Omarchys China-Spiegelserver (die Server, von denen Updates heruntergeladen werden) und Apps, die im chinesischen Festland funktionieren, anstelle der dort blockierten, samt ihren Tastenkürzeln. Die globale Edition ist alles Übrige. Das Installationsprogramm wählt die China-Edition anhand einer Zeitzone des chinesischen Festlands.

Um zu wechseln, wähle _China_ oder _Global_ unter _Setup > Region > Edition_ oder führe `omarchy region set cn` oder `omarchy region set global` aus. Das fügt die Apps und Tastenkürzel der Edition hinzu und aktualisiert das System sofort von deren Spiegelservern; Entwicklerwerkzeuge wie npm, pip und Go ziehen nach deinem nächsten Neustart nach.
