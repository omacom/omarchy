# Tastatur, Maus, Trackpad

Tastaturlayouts und Eingabesprachen wählst du im Omarchy-Menü (`Super + Space`) unter _Setup > Keyboard_. Alles Feinere, wie die Wiederholgeschwindigkeit der Tasten, die Zeigerempfindlichkeit, natürliches Scrollen und Trackpad-Gesten, stellst du unter _Setup > Input_ ein, wodurch sich deine Eingabeeinstellungen in deinem Editor öffnen. Alles, was du dort einstellst, ersetzt die Standardeinstellungen von Omarchy.

## Tastaturlayouts

Wähle die Layouts, mit denen du tippst, etwa Englisch und Französisch, unter _Setup > Keyboard > Layouts_. Die Auswahl entspricht genau der, die auch das Installationsprogramm angeboten hat. Wenn du mehr als eines hast, drückst du `Super + I`, um durch sie zu wechseln, und `Super + Shift + I`, um rückwärts zu gehen, oder du nutzt die Tastaturanzeige, die rechts in der oberen Leiste erscheint.

## Tastatur, Maus und Trackpad fein abstimmen

Mit Hyprland kannst du alle deine Eingabegeräte bis ins Detail konfigurieren. Du kannst die Tastenwiederholung überirdisch schnell machen oder das Trackpad natürlich scrollen lassen. Hier ist ein Beispiel dafür, was du unter _Setup > Input_ eintragen kannst:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Du kannst [alle Eingabeoptionen ansehen](https://wiki.hypr.land/Configuring/Basics/Variables/#input) auf dem Hyprland-Wiki.

### Die Compose-Taste

CapsLock funktioniert als normale Feststelltaste, und `Shift + CapsLock` ist die Compose-Taste, die Taste, mit der du [schnelle Emojis](10-hotkeys.md#quick-emojis) und [andere Vervollständigungen](10-hotkeys.md#quick-completions) startest. Wenn du die Compose-Taste lieber woanders haben willst, ersetze `omarchy:shift_caps_compose` in `kb_options`. Mit dem folgenden Beispiel verschiebst du die Compose-Taste zum Beispiel auf Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt als Super verwenden

Bei manchen Tastaturen ist es unbequem, die Windows- oder Cmd-Taste als Super zu verwenden. Du kannst sie mit dieser Änderung mit Alt tauschen:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funktionstasten

Die oberste Reihe einer Laptop-Tastatur sendet standardmäßig die Medientasten (Lautstärke, Helligkeit und so weiter), und wenn du `Fn` gedrückt hältst, bekommst du F1-F12. Mit `Fn + Esc` sperrst du das in die andere Richtung, bis du die Kombination erneut drückst.

Die meisten Tastaturen merken sich diese Sperre selbst. ASUS-Laptops und Tastaturen im Apple-Stil überlassen das Linux, das sie bei jedem Start mit den Medientasten startet. Damit sie stattdessen mit F1-F12 starten, führst du `omarchy device keyboard toprow fnkeys` aus (und `omarchy device keyboard toprow mediakeys`, um zurückzugehen). Auf manchen Laptops wird das erst nach einem Neustart wirksam. Apple Silicon Macs behalten ihre eigene Einstellung.

## Trackpad-Gesten

Wische auf dem Trackpad, um dich auf dem Desktop zu bewegen:

| Geste | Aktion |
| --- | --- |
| Drei Finger nach links / rechts | Vorheriger / nächster Arbeitsbereich, einschließlich leerer |
| Drei Finger nach oben | AI-Konsole umschalten |
| Drei Finger nach unten | Omarchy-Menü öffnen |
| Vier Finger nach links / rechts | Aktives Fenster auf den vorherigen / nächsten Arbeitsbereich verschieben |
| Vier Finger nach unten | Vollbild umschalten |

Um eine davon zu ändern, hebe sie unter _Setup > Input_ auf, bevor du deine eigene [Touchpad-Geste](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) hinzufügst, denn Hyprland akzeptiert keine zwei Gesten mit denselben Fingern und derselben Richtung:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Um alle Gesten von Omarchy auszuschalten, setzt du `omarchy_default_gestures = false` nahe dem Anfang von `~/.config/hypr/hyprland.lua`, bevor die Standardeinstellungen von Omarchy geladen werden.

Auf Dell XPS-Laptops mit einem haptischen Touchpad kannst du außerdem unter _Trigger > Hardware > Touchpad Haptics_ die Klickstärke auf low, mid oder high einstellen.

## Auf Chinesisch, Japanisch und Koreanisch tippen

Diese Sprachen tippst du über eine Eingabemethode: Du tippst Laute oder Striche auf einer normalen Tastatur, und die Eingabemethode verwandelt sie in Zeichen. Omarchy richtet eine für dich ein und gibt jeder Sprache dieselben Tastenkürzel zum Wechseln.

### Einrichtung

Wähle bei der Installation Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) oder Hong Kong (Cangjie), wenn das Installationsprogramm nach deiner Tastatur fragt. Omarchy konfiguriert die Tastatur und die passende Eingabemethode automatisch, auch während der Offline-Einrichtung beim ersten Start.

| Auswahl im Installationsprogramm | Eingabemethode |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc mit einem US-Tastaturlayout |
| Korean | Standardmäßiges Hangul mit zwei Sätzen |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, in seiner standardmäßigen Zhuyin-Anordnung |
| Hong Kong (Cangjie) | Cangjie, mit Hongkonger Zeichenformen |

Nach der Installation fügst du Eingabemethoden unter _Setup > Keyboard > Input Methods_ hinzu oder entfernst sie dort. Wie bei _Layouts_ öffnet sich die Auswahl im Omarchy-Menü, und deine aktuellen Auswahlen sind angehakt. Klicke oder drücke `Enter`, um eine Auswahl umzuschalten, und jede Änderung gilt sofort. Wenn du eine Eingabemethode abwählst, wird sie aus dem Wechselzyklus entfernt, ohne sie zu deinstallieren, und das Tastaturlayout bleibt verfügbar.

Das Auswählen einer Eingabesprache ändert die Desktopsprache nicht. Umgekehrt fügt die Wahl von Japanese, Korean oder Chinese unter _Setup > Region > Language_ die zugehörige Eingabemethode hinzu, wenn du noch keine hast.

### Wechseln während du tippst

Das Tippen beginnt im Latin-Modus.

| Taste | Was sie tut |
| --- | --- |
| `Super + I` | Wechselt zur nächsten Eingabemethode oder zum nächsten Tastaturlayout |
| `Super + Shift + I` | Wechselt rückwärts, sodass du dich bei drei konfigurierten zwischen zwei Nachbarn hin- und herbewegen kannst |
| `Shift` allein antippen | Verlässt eine Eingabemethode wie Pinyin und wechselt zu lateinischen Buchstaben und beim nächsten Antippen wieder zurück, so wie Sogou, Microsoft Pinyin und macOS funktionieren. `Shift` plus ein Buchstabe tippt weiterhin einen Großbuchstaben. |
| 全角/半角 (japanische Tastaturen) | Schaltet die japanische Eingabe um |
| 変換 / 無変換 (japanische Tastaturen) | Schaltet die japanische Eingabe ein / aus |
| 한/영 (Korean) | Schaltet Hangul ein und aus |
| 한자 (Korean) | Wandelt in Hanja um |

Auf Koreanisch funktionieren 한/영 und 한자, egal ob deine Tastatur dafür eigene Tasten hat oder Right Alt und Right Ctrl sendet, wie viele Laptops es tun. Deshalb sind Right Alt und Right Ctrl dort keine gewöhnlichen Modifikatortasten, und die Diktierfunktion schaltet stattdessen mit `Alt + Space` um.

Die Tastaturanzeige erscheint rechts in der oberen Leiste, sobald du mehr als ein Tastaturlayout oder eine Eingabemethode hast. Klicke darauf, um die Eingabesprachen zu wechseln; Japanisch zeigt あ für Hiragana. Wenn du auch mehrere Tastaturlayouts hast, klickst du mit der rechten Maustaste auf die Anzeige, um durch diese zu wechseln.

Um zwischen japanischen Zeichenvorschlägen zu wählen, wechselst du zu Japanisch, tippst ein Wort wie `nihongo` und drückst dann zweimal `Space`. Drücke `Enter`, um deine Auswahl zu bestätigen.

### Gut zu wissen

- Die Tasten für Hangul, Zhuyin und Cangjie bleiben an ihren Standardpositionen, auch wenn du lateinische Buchstaben mit Dvorak, Colemak oder AZERTY tippst. Wenn das bei dir nicht so ist, weil du Hangul oder Chewing auf einer älteren Version von Omarchy hinzugefügt hast, wählst du es unter _Setup > Keyboard > Input Methods_ ab und wieder aus, um seine Tasten dorthin zu verschieben. Omarchy lässt eine Engine, mit der du bereits tippst, in Ruhe.
- `Ctrl + Space` bleibt für Tmux und Herdr verfügbar, und `Shift + CapsLock` bleibt die Compose-Taste.
- `Super + I` funktioniert neben allen Fcitx-Wechseltasten, die du bereits verwendest, und deine eigenen Wechseltasten bleiben erhalten. Du kannst das Tastenkürzel unter _Setup > Keyboard > Keybindings_ überschreiben.
- Quick, Boshiamy und Array sind im selben Paket wie Cangjie enthalten und erscheinen in der Auswahl _Input Methods_.
- Eingabemethoden und die Compose-Taste laufen beide über den [Fcitx5](https://fcitx-im.org/)-Dienst, der bereits in jeder Sitzung läuft. Für alternative Engine-Layouts oder Tasten installierst du dessen Einstellungswerkzeug mit `omarchy pkg add fcitx5-configtool` und startest es von einem Terminal aus.

### Vom Terminal aus

`omarchy setup keyboard` und `omarchy setup input` öffnen dieselben Auswahlen wie das Menü. Um eine Sprache direkt hinzuzufügen, verwendest du `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` oder `cangjie5`.
