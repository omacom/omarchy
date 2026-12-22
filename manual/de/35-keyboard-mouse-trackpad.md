# Tastatur, Maus, Trackpad

Tastaturlayouts und Eingabesprachen werden im Omarchy-Menü (`Super + Space`) unter _Setup > Keyboard_ ausgewählt. Alles Feinere, wie die Geschwindigkeit der Tastenwiederholung, die Zeigerempfindlichkeit, natürliches Scrollen und Trackpad-Gesten, wird unter _Setup > Input_ eingestellt, wodurch deine Eingabeeinstellungen in deinem Editor geöffnet werden. Alles, was du dort einstellst, ersetzt Omarchys Standardwerte.

## Tastaturlayouts

Wähle die Layouts, mit denen du tippst, zum Beispiel Englisch und Französisch, unter _Setup > Keyboard > Keyboard Inputs_. Die Auswahl ist dieselbe, die auch das Installationsprogramm angeboten hat. Bei mehr als einem Layout drückst du `Super + I`, um durch sie zu wechseln, und `Super + Shift + I`, um zurückzugehen, oder du verwendest die Tastaturanzeige, die rechts in der oberen Leiste erscheint.

## Tastatur, Maus und Trackpad fein einstellen

Hyprland lässt dich alle deine Eingabegeräte bis ins Detail konfigurieren. Du kannst die Tastenwiederholung überschallschnell machen oder das Trackpad natürlich scrollen lassen. Hier ist ein Beispiel dafür, was du unter _Setup > Input_ eintragen kannst:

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

Alle Eingabeoptionen kannst du [im Hyprland-Wiki ansehen](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Die Compose-Taste

CapsLock funktioniert als normale Feststelltaste, und `Shift + CapsLock` ist die Compose-Taste, die Taste, mit der [schnelle Emojis](10-hotkeys.md#quick-emojis) und [andere Vervollständigungen](10-hotkeys.md#quick-completions) beginnen. Wenn du die Compose-Taste lieber woanders haben möchtest, ersetze `omarchy:shift_caps_compose` in `kb_options`. Dieses Beispiel verschiebt die Compose-Taste zum Beispiel auf Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt als Super verwenden

Auf manchen Tastaturen ist es nicht bequem, die Windows- oder Cmd-Taste als Super zu verwenden. Du kannst sie mit dieser Änderung mit Alt vertauschen:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funktionstasten

Die obere Reihe einer Laptop-Tastatur sendet standardmäßig die Medientasten (Lautstärke, Helligkeit und so weiter), und wenn du `Fn` gedrückt hältst, erhältst du F1-F12. `Fn + Esc` sperrt sie umgekehrt, bis du sie erneut drückst.

Die meisten Tastaturen merken sich diese Sperre selbst. ASUS-Laptops und Tastaturen im Apple-Stil überlassen sie Linux, das sie bei jedem Start mit den Medientasten startet. Damit sie stattdessen mit F1-F12 starten, führe `omarchy device keyboard toprow fnkeys` aus (und `omarchy device keyboard toprow mediakeys`, um zurückzuwechseln). Auf manchen Laptops wird dies erst nach einem Neustart wirksam. Apple Silicon Macs behalten ihre eigene Einstellung.

## Trackpad-Gesten

Wische auf dem Trackpad, um dich auf dem Desktop zu bewegen:

| Geste | Aktion |
| --- | --- |
| Drei Finger nach links / rechts | Vorheriger / nächster Arbeitsbereich, einschließlich leerer |
| Drei Finger nach oben | KI-Konsole umschalten |
| Drei Finger nach unten | Omarchy-Menü öffnen |
| Vier Finger nach links / rechts | Aktives Fenster zum vorherigen / nächsten Arbeitsbereich verschieben |
| Vier Finger nach unten | Vollbild umschalten |

Um eine Geste zu ändern, hebe sie unter _Setup > Input_ auf, bevor du deine eigene [Touchpad-Geste](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) hinzufügst, da Hyprland nicht zwei Gesten für dieselben Finger und dieselbe Richtung akzeptiert:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Um alle Gesten von Omarchy auszuschalten, setze `omarchy_default_gestures = false` oben in `~/.config/hypr/hyprland.lua`, bevor Omarchys Standardwerte geladen werden.

Auf Dell XPS-Laptops mit einem haptischen Touchpad kannst du die Klickstärke außerdem unter _Trigger > Hardware > Touchpad Haptics_ auf niedrig, mittel oder hoch einstellen.

## Auf Chinesisch, Japanisch und Koreanisch tippen

Diese Sprachen werden über eine Eingabemethode getippt: Du tippst Laute oder Striche auf einer regulären Tastatur, und die Eingabemethode verwandelt sie in Zeichen. Omarchy richtet eine für dich ein und gibt jeder Sprache dieselben Umschalttasten.

### Einrichtung

Wähle bei der Installation Japanisch, Koreanisch, Chinesisch (Vereinfacht, Pinyin), Taiwan (Zhuyin) oder Hong Kong (Cangjie), wenn das Installationsprogramm nach deiner Tastatur fragt. Omarchy konfiguriert die Tastatur und die passende Eingabemethode automatisch, auch während der Offline-Einrichtung beim ersten Start.

| Auswahl im Installationsprogramm | Eingabemethode |
| --- | --- |
| Japanisch | Mozc |
| Japanisch (US-Tastatur) | Mozc mit einem US-Tastaturlayout |
| Koreanisch | Standardmäßiges zweireihiges Hangul |
| Chinesisch (Vereinfacht, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing in seiner standardmäßigen Zhuyin-Anordnung |
| Hong Kong (Cangjie) | Cangjie mit Zeichenformen aus Hong Kong |

Füge nach der Installation Eingabemethoden unter _Setup > Keyboard > Input Methods_ hinzu oder entferne sie dort. Wie _Keyboard Inputs_ öffnet sich die Auswahl im Omarchy-Menü, wobei deine aktuellen Auswahlmöglichkeiten angehakt sind. Klicke oder drücke `Enter`, um eine Auswahl umzuschalten, und jede Änderung wird sofort wirksam. Das Abwählen einer Eingabemethode entfernt sie aus dem Wechselzyklus, ohne sie zu deinstallieren, und das Tastaturlayout bleibt verfügbar.

Die Auswahl einer Eingabesprache ändert die Desktop-Sprache nicht. Umgekehrt fügt die Auswahl von Japanisch, Koreanisch oder Chinesisch unter _Setup > Region > Language_ deren Eingabemethode hinzu, wenn du noch keine hast.

### Während des Tippens wechseln

Das Tippen beginnt im lateinischen Modus.

| Taste | Was sie bewirkt |
| --- | --- |
| `Super + I` | Wechselt zur nächsten Eingabemethode oder zum nächsten Tastaturlayout |
| `Super + Shift + I` | Wechselt zurück, sodass du bei drei konfigurierten Methoden zwischen zwei benachbarten wechseln kannst |
| `Shift` allein antippen | Verlässt eine Eingabemethode wie Pinyin und wechselt zu lateinischen Buchstaben, und beim nächsten Antippen wieder zurück, so wie Sogou, Microsoft Pinyin und macOS arbeiten. `Shift` plus einem Buchstaben tippt weiterhin einen Großbuchstaben. |
| 全角/半角 (japanische Tastaturen) | Schaltet die japanische Eingabe um |
| 変換 / 無変換 (japanische Tastaturen) | Schaltet die japanische Eingabe ein / aus |
| 한/영 (Koreanisch) | Schaltet Hangul ein und aus |
| 한자 (Koreanisch) | Wandelt in Hanja um |

Bei Koreanisch funktionieren 한/영 und 한자 unabhängig davon, ob deine Tastatur eigene Tasten dafür hat oder dafür Right Alt und Right Ctrl sendet, wie es viele Laptops tun. Right Alt und Right Ctrl sind dort also keine normalen Modifikatortasten, und die Diktierfunktion wird stattdessen mit `Alt + Space` umgeschaltet.

Die Tastaturanzeige erscheint rechts in der oberen Leiste, sobald du mehr als ein Tastaturlayout oder eine Eingabemethode hast. Klicke sie an, um die Eingabesprachen zu wechseln; Japanisch zeigt あ für Hiragana an. Wenn du außerdem mehrere Tastaturlayouts hast, klicke mit der rechten Maustaste auf die Anzeige, um durch sie zu wechseln.

Um aus japanischen Zeichenvorschlägen auszuwählen, wechsle zu Japanisch, tippe ein Wort wie `nihongo` und drücke dann zweimal `Space`. Drücke `Enter`, um deine Auswahl zu bestätigen.

### Gut zu wissen

- Die Tasten für Hangul, Zhuyin und Cangjie bleiben an ihren Standardpositionen, selbst wenn du lateinische Buchstaben mit Dvorak, Colemak oder AZERTY tippst. Wenn deine das nicht tun, weil du Hangul oder Chewing mit einer älteren Version von Omarchy hinzugefügt hast, wähle sie unter _Setup > Keyboard > Input Methods_ ab und wieder aus, um ihre Tasten dorthin zu verschieben. Omarchy lässt eine Engine, mit der du bereits tippst, in Ruhe.
- `Ctrl + Space` bleibt für Tmux und Herdr verfügbar, und `Shift + CapsLock` bleibt die Compose-Taste.
- `Super + I` funktioniert neben allen Fcitx-Umschalttasten, die du bereits verwendest, und deine eigenen Umschalttasten bleiben erhalten. Du kannst die Tastenkombination unter _Setup > Keyboard > Keybindings_ überschreiben.
- Quick, Boshiamy und Array sind im selben Paket wie Cangjie enthalten und erscheinen in der Auswahl _Input Methods_.
- Eingabemethoden und die Compose-Taste laufen beide auf dem [Fcitx5](https://fcitx-im.org/)-Dienst, der bereits in jeder Sitzung läuft. Für alternative Engine-Layouts oder -Tasten installiere dessen Einstellungsprogramm mit `omarchy pkg add fcitx5-configtool` und starte es von einem Terminal aus.

### Vom Terminal aus

`omarchy setup keyboard` und `omarchy setup input` öffnen dieselben Auswahlen wie das Menü. Um eine Sprache direkt hinzuzufügen, verwende `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` oder `cangjie5`.
