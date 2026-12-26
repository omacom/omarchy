# Häufige Anpassungen

Das sind die kleinen Änderungen am Aussehen von Omarchy, die die meisten Leute am häufigsten vornehmen. Wo die Konfigurationsdateien liegen und wie sie funktionieren, steht unter [Konfigurationsdateien](44-dotfiles.md).

Gelegentlich muss ein Systemupdate eine Konfiguration in ihren ursprünglichen Zustand zurückversetzen. Wenn das passiert, gehen deine Änderungen nicht verloren, sondern landen in einer `.bak.<timestamp>`-Datei neben dem Original.

Wenn du etwas vermasselst, kannst du eine einzelne Konfiguration über _Update > Config_ im Omarchy-Menü (`Super + Space`) wiederherstellen. Wenn du _wirklich_ alles vermasselst, siehe [Zurücksetzen auf die Standardeinstellungen](44-dotfiles.md#resetting-to-the-defaults).

### Alle Tray-Icons immer anzeigen

Standardmäßig sind Tray-Icons wie Dropbox, 1Password oder Steam hinter dem Pfeil zum Erweitern des Trays in der oberen Leiste versteckt, der sie anzeigt, wenn du mit dem Mauszeiger darüberfährst. Wenn du sie ständig sichtbar haben möchtest, klicke mit der rechten Maustaste auf den Erweiterungspfeil, um den Manager für Tray-Icons zu öffnen, und hefte dann die Icons an, die sichtbar bleiben sollen. Du kannst auch diejenigen ausblenden, die du nie sehen willst.

### Abgerundete Fensterecken

Das Standarddesign von Omarchy setzt auf eckige Ecken, aber wenn du das etwas weicher machen möchtest, wähle _Appearance > Windows > Corners > Rounded_ im Omarchy-Menü oder führe `omarchy hyprland corners rounded` aus. Mit _Theme_ kehrst du zu dem zurück, was das Theme jeweils verwendet.

Um deinen eigenen Radius zu wählen, bleibe bei _Theme_ (`omarchy hyprland corners theme`), da Rounded und Sharp nach deiner Konfiguration geladen werden und sie überschreiben. Hebe dann die Auskommentierung der Rundung in `~/.config/hypr/looknfeel.lua` auf:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Fensterabstände entfernen

Auf Laptop-Displays ziehen es manche Leute vor, keine Pixel für Fensterabstände zu verschwenden (oder sogar für eine obere Leiste, die du mit `Super + Shift + Space` aus- und einblenden kannst). Schalte alle Abstände und Rahmen mit _Appearance > Windows > Gaps Off_ im Omarchy-Menü oder mit `Super + Shift + Backspace` aus. Sie bleiben aus, bis du sie wieder einschaltest.

### Dinge leichter erkennbar machen

Omarchy bietet eine Handvoll Einstellungen für Situationen, in denen der Bildschirm schwer zu lesen ist oder zu unruhig wirkt:

- **Den gesamten Bildschirm zoomen.** `Super + Ctrl + Z` zoomt dorthin, wo sich der Zeiger befindet, und die Ansicht folgt dem Zeiger, wenn du ihn bewegst. Drücke die Kombination erneut für mehr Zoom und `Super + Ctrl + Alt + Z`, um wieder ganz herauszuzoomen.
- **Überall größerer Text.** Das Anzeige-Panel in der oberen Leiste hat eine Einstellung für die Textgröße, die Text in Omarchys eigenen Menüs und Panels, in Apps und in Terminals skaliert, ohne alles andere größer zu machen. `omarchy display text size 16` macht das von einem Terminal aus, und `omarchy display text size reset` setzt es zurück.
- **Alles größer.** `Super + /` erhöht die Bildschirmskalierung stufenweise, und `Super + Alt + /` verringert sie stufenweise. Siehe [Monitore](34-monitors.md).
- **Keine Bewegung.** _Appearance > Animations Off_ im Omarchy-Menü schaltet Animationen, Unschärfe und Schatten aus.
- **Undurchsichtige Fenster.** _Appearance > Windows > Opacity > Opaque_ verhindert, dass irgendetwas hinter dem, was du gerade liest, durchscheint.
- **Diktieren statt tippen.** Halte `Right Alt` gedrückt und sprich. Siehe [Diktierfunktion](15-text-extraction-dictation.md).

Bei Omarchy sind kein Screenreader, keine Bildschirmtastatur und keine Einrasttasten dabei.
