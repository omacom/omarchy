# Häufige Anpassungen

Dies sind die kleinen Änderungen, die Leute am häufigsten am Aussehen von Omarchy vornehmen. Wo die Konfigurationsdateien liegen und wie sie funktionieren, erfährst du unter [Konfigurationsdateien](44-dotfiles.md).

Gelegentlich muss ein Systemupdate eine Konfiguration in ihren ursprünglichen Zustand zurückversetzen. Wenn das passiert, gehen deine Änderungen nicht verloren, sondern landen in einer `.bak.<timestamp>`-Datei neben dem Original.

Wenn du etwas vermasselst, kannst du eine einzelne Konfiguration über _Update > Config_ im Omarchy-Menü (`Super + Space`) wiederherstellen. Wenn du _wirklich_ alles vermasselst, siehe [auf die Standardeinstellungen zurücksetzen](44-dotfiles.md#resetting-to-the-defaults).

### Alle Tray-Icons immer einblenden

Standardmäßig sind Tray-Icons wie Dropbox, 1Password oder Steam hinter dem Pfeil zum Erweitern des Tray-Bereichs in der oberen Leiste versteckt, der sie einblendet, wenn du mit dem Mauszeiger darüberfährst. Wenn du sie die ganze Zeit sichtbar haben möchtest, klicke mit der rechten Maustaste auf den Erweiterungspfeil, um den Manager für Tray-Icons zu öffnen, und hefte dann die Icons an, die sichtbar bleiben sollen. Du kannst auch diejenigen ausblenden, die du nie sehen willst.

### Abgerundete Fensterecken

Omarchys Standarddesign setzt auf eckige Ecken, aber wenn du das ein bisschen weicher machen möchtest, wähle _Appearance > Windows > Window Corners > Rounded Corners_ im Omarchy-Menü oder führe `omarchy hyprland corners rounded` aus. Mit _Theme Corners_ kehrst du zu dem zurück, was das Theme verwendet.

Um deinen eigenen Radius zu wählen, bleibe bei _Theme Corners_ (`omarchy hyprland corners theme`), da Rounded und Sharp nach deiner Konfiguration geladen werden und sie überschreiben. Entkommentiere dann rounding in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Fensterabstände entfernen

Auf Laptop-Displays ziehen es manche Leute vor, keine Pixel für Fensterabstände zu verschwenden (oder sogar für eine obere Leiste, die du mit `Super + Shift + Space` ausblenden kannst). Schalte alle Abstände und Rahmen mit _Appearance > Windows > Window Gaps Off_ im Omarchy-Menü oder mit `Super + Shift + Backspace` aus. Sie bleiben aus, bis du sie wieder einschaltest.

### Dinge leichter erkennbar machen

Omarchy hat eine Handvoll Einstellungen für Fälle, in denen der Bildschirm schwer zu lesen oder zu unruhig ist:

- **Den ganzen Bildschirm zoomen.** `Super + Ctrl + Z` zoomt dorthin, wo sich der Zeiger befindet, und die Ansicht folgt dem Zeiger, wenn du ihn bewegst. Drücke die Kombination erneut für mehr, und `Super + Ctrl + Alt + Z`, um wieder ganz herauszuzoomen.
- **Überall größerer Text.** Das Display-Panel in der oberen Leiste hat eine Einstellung für die Textgröße, die Text in Omarchys eigenen Menüs und Panels, in Apps und in Terminals skaliert, ohne alles andere größer zu machen. `omarchy display text size 16` erledigt das von einem Terminal aus, und `omarchy display text size reset` stellt den Standard wieder her.
- **Alles größer.** `Super + /` erhöht die Display-Skalierung schrittweise, und `Super + Alt + /` verringert sie schrittweise. Siehe [Monitore](34-monitors.md).
- **Keine Bewegung.** _Appearance > Animations Off_ im Omarchy-Menü schaltet Animationen, Unschärfe und Schatten aus.
- **Undurchsichtige Fenster.** _Appearance > Windows > Window Opacity > Opaque Windows_ verhindert, dass irgendetwas hinter dem durchscheint, was du gerade liest.
- **Diktieren statt tippen.** Halte `Right Alt` gedrückt und sprich. Siehe [Diktieren](15-text-extraction-dictation.md).

Omarchy wird ohne Screenreader, Bildschirmtastatur oder Einrasttasten ausgeliefert.
