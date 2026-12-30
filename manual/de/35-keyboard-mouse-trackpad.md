# Tastatur, Maus, Trackpad

Tastaturlayouts und Eingabesprachen werden im Omarchy-Menü (`Super + Space`) unter _Setup > Keyboard_ ausgewählt. Alles Feinere, wie die Wiederholgeschwindigkeit der Tasten, die Zeigerempfindlichkeit, natürliches Scrollen und Trackpad-Gesten, wird unter _Setup > Hardware > Input_ eingestellt, wodurch deine Eingabeeinstellungen in deinem Editor geöffnet werden. Alles, was du dort einstellst, ersetzt die Standardeinstellungen von Omarchy.

## Tastaturlayouts

Wähle die Layouts, mit denen du tippst, wie Englisch und Französisch, unter _Setup > Keyboard > Layouts_. Die Auswahl ist dieselbe, die auch das Installationsprogramm angeboten hat. Bei mehr als einem Layout drückst du `Super + I`, um durch sie zu wechseln, und `Super + Shift + I`, um zurückzugehen, oder du verwendest die Tastaturanzeige, die rechts in der oberen Leiste erscheint.

## Tastatur, Maus und Trackpad abstimmen

Mit Hyprland kannst du alle deine Eingabegeräte sehr detailliert konfigurieren. Du kannst die Tastenwiederholung überschallschnell machen oder das Trackpad natürliches Scrollen verwenden lassen. Hier ist ein Beispiel dafür, was du unter _Setup > Hardware > Input_ eintragen kannst:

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

Du kannst [alle Eingabeoptionen](https://wiki.hypr.land/Configuring/Basics/Variables/#input) im Hyprland-Wiki ansehen.

### Die Compose-Taste

CapsLock funktioniert als normale Caps Lock-Taste, und `Shift + CapsLock` ist die Compose-Taste, die Taste, die [Schnell-Emojis](10-hotkeys.md#quick-emojis) und [andere Vervollständigungen](10-hotkeys.md#quick-completions) startet. Wenn du die Compose-Taste lieber woanders haben möchtest, ersetze `omarchy:shift_caps_compose` in `kb_options`. Dieses Beispiel verschiebt die Compose-Taste zum Beispiel auf Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt als Super verwenden

Bei manchen Tastaturen ist es nicht praktisch, die Windows- oder Cmd-Taste als Super zu verwenden. Mit dieser Änderung kannst du sie mit Alt tauschen:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funktionstasten

Die obere Reihe einer Laptop-Tastatur sendet standardmäßig die Medientasten (Lautstärke, Helligkeit usw.), und wenn du `Fn` gedrückt hältst, erhältst du F1-F12. `Fn + Esc` sperrt das in die andere Richtung, bis du sie erneut drückst.

Die meisten Tastaturen merken sich diese Sperre selbst. ASUS-Laptops und Tastaturen im Apple-Stil überlassen sie Linux, das sie bei jedem Start mit den Medientasten startet. Damit sie stattdessen mit F1-F12 starten, führe `omarchy device keyboard toprow fnkeys` aus (und `omarchy device keyboard toprow mediakeys`, um zurückzuwechseln). Bei manchen Laptops wird das erst nach einem Neustart wirksam. Apple Silicon Macs behalten ihre eigene Einstellung.

## Trackpad-Gesten

Wische auf dem Trackpad, um dich auf dem Desktop zu bewegen:

| Geste | Aktion |
| --- | --- |
| Drei Finger nach links / rechts | Vorheriger / nächster Arbeitsbereich, einschließlich leerer |
| Drei Finger nach oben | KI-Konsole umschalten |
| Drei Finger nach unten | Omarchy-Menü öffnen |
| Vier Finger nach links / rechts | Aktives Fenster auf den vorherigen / nächsten Arbeitsbereich verschieben |
| Vier Finger nach unten | Vollbild umschalten |

Um eine zu ändern, hebe ihre Zuweisung unter _Setup > Hardware > Input_ auf, bevor du deine eigene [Touchpad-Geste](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) hinzufügst, denn Hyprland akzeptiert keine zwei Gesten mit denselben Fingern und derselben Richtung:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Um alle Gesten von Omarchy auszuschalten, setze `omarchy_default_gestures = false` nahe am Anfang von `~/.config/hypr/hyprland.lua`, bevor die Standardeinstellungen von Omarchy geladen werden.

Auf Dell XPS-Laptops mit einem haptischen Touchpad kannst du außerdem unter _Trigger > Hardware > Touchpad Haptics_ die Klickstärke auf niedrig, mittel oder hoch einstellen.

## Auf Chinesisch, Japanisch und Koreanisch tippen

Diese Sprachen werden über eine Eingabemethode getippt: Du tippst Laute oder Striche auf einer normalen Tastatur, und die Eingabemethode verwandelt sie in Zeichen. Omarchy richtet eine für dich ein und gibt jeder Sprache dieselben Tastenkürzel zum Umschalten.

### Einrichten

Wähle bei der Installation Japanisch, Koreanisch, Chinesisch (vereinfacht, Pinyin), Taiwan (Zhuyin) oder Hongkong (Cangjie), wenn das Installationsprogramm nach deiner Tastatur fragt. Omarchy konfiguriert die Tastatur und die passende Eingabemethode automatisch, auch während der Offline-Einrichtung beim ersten Start.

| Auswahl im Installationsprogramm | Eingabemethode |
| --- | --- |
| Japanisch | Mozc |
| Japanisch (US-Tastatur) | Mozc mit einem US-Tastaturlayout |
| Koreanisch | Standardmäßiges zweiteiliges Hangul |
| Chinesisch (vereinfacht, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, in seiner standardmäßigen Zhuyin-Anordnung |
| Hongkong (Cangjie) | Cangjie, mit Hongkong-Zeichenformen |

Nach der Installation fügst du Eingabemethoden unter _Setup > Keyboard > Input Methods_ hinzu oder entfernst sie. Wie bei _Layouts_ öffnet sich die Auswahl im Omarchy-Menü, wobei deine aktuellen Auswahlmöglichkeiten angehakt sind. Klicke oder drücke `Enter`, um eine Auswahl umzuschalten, und jede Änderung wird sofort wirksam. Wenn du eine Eingabemethode abwählst, wird sie aus dem Wechselzyklus entfernt, ohne deinstalliert zu werden, und das Tastaturlayout bleibt verfügbar.

Die Auswahl einer Eingabesprache ändert die Desktopsprache nicht. Umgekehrt fügt die Auswahl von Japanisch, Koreanisch oder Chinesisch unter _Setup > Region > Language_ ihre Eingabemethode hinzu, wenn du noch keine hast.

### Während des Tippens umschalten

Das Tippen beginnt im lateinischen Modus.

| Taste | Was sie tut |
| --- | --- |
| `Super + I` | Wechselt zur nächsten Eingabemethode oder zum nächsten Tastaturlayout |
| `Super + Shift + I` | Wechselt zurück, sodass du dich bei drei konfigurierten zwischen zwei Nachbarn bewegen kannst |
| `Shift` allein antippen | Verlässt eine Eingabemethode wie Pinyin und wechselt zu lateinischen Buchstaben, und beim nächsten Antippen wieder zurück, so wie Sogou, Microsoft Pinyin und macOS funktionieren. `Shift` plus ein Buchstabe tippt weiterhin einen Großbuchstaben. |
| 全角/半角 (Japanische Tastaturen) | Schaltet die japanische Eingabe um |
| 変換 / 無変換 (Japanische Tastaturen) | Schaltet die japanische Eingabe ein / aus |
| 한/영 (Koreanisch) | Schaltet Hangul ein und aus |
| 한자 (Koreanisch) | Wandelt in Hanja um |

Im Koreanischen funktionieren 한/영 und 한자, egal ob deine Tastatur dafür eigene Tasten hat oder dafür Right Alt und Right Ctrl sendet, wie es viele Laptops tun. Deshalb sind Right Alt und Right Ctrl dort keine einfachen Modifikatortasten, und die Diktierfunktion wird stattdessen mit `Alt + Space` umgeschaltet.

Die Tastaturanzeige erscheint rechts in der oberen Leiste, sobald du mehr als ein Tastaturlayout oder eine Eingabemethode hast. Klicke darauf, um die Eingabesprachen zu wechseln; Japanisch zeigt あ für Hiragana an. Wenn du außerdem mehrere Tastaturlayouts hast, klicke mit der rechten Maustaste auf die Anzeige, um durch diese zu wechseln.

Um zwischen japanischen Zeichenvorschlägen zu wählen, wechsle zu Japanisch, tippe ein Wort wie `nihongo` und drücke dann zweimal `Space`. Drücke `Enter`, um deine Auswahl zu übernehmen.

### Gut zu wissen

- Die Tasten für Hangul, Zhuyin und Cangjie bleiben an ihren Standardpositionen, auch wenn du lateinische Buchstaben mit Dvorak, Colemak oder AZERTY tippst. Wenn deine das nicht tun, weil du Hangul oder Chewing unter einer älteren Version von Omarchy hinzugefügt hast, wähle es unter _Setup > Keyboard > Input Methods_ ab und wieder aus, um seine Tasten dorthin zu verschieben. Omarchy lässt eine Engine, mit der du bereits tippst, in Ruhe.
- `Ctrl + Space` bleibt für Tmux und Herdr verfügbar, und `Shift + CapsLock` bleibt die Compose-Taste.
- `Super + I` funktioniert neben allen Fcitx-Umschalttasten, die du bereits verwendest, und deine eigenen Umschalttasten bleiben erhalten. Du kannst das Tastenkürzel unter _Setup > Keyboard > Keybindings_ überschreiben.
- Quick, Boshiamy und Array sind im selben Paket wie Cangjie enthalten und erscheinen in der _Input Methods_-Auswahl.
- Eingabemethoden und die Compose-Taste laufen beide über den [Fcitx5](https://fcitx-im.org/)-Dienst, der bereits in jeder Sitzung läuft. Für alternative Engine-Layouts oder Tasten installiere sein Einstellungstool mit `omarchy pkg add fcitx5-configtool` und starte es von einem Terminal aus.

### Vom Terminal aus

`omarchy setup keyboard` und `omarchy setup input` öffnen dieselben Auswahlen wie das Menü. Um eine Sprache direkt hinzuzufügen, verwende `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` oder `cangjie5`.
