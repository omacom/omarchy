# Umschalter, Leerlauf & der Bildschirmschoner

Vieles, was du im Alltag änderst, ist eigentlich keine Einstellung. Es ist ein Modus, den du für eine Stunde ein- und wieder ausschaltest: Nachtlicht, während du spät arbeitest, Nicht stören, während du präsentierst, wach bleiben, während du dir etwas anschaust. Omarchy nennt diese Dinge Umschalter, und sie funktionieren alle gleich: eine Tastenkombination, ein Menüeintrag und ein Befehl, die alle denselben Schalter betätigen.

Dieses Kapitel behandelt auch, was passiert, wenn du dich entfernst: den Bildschirmschoner, die Leerlauf-Sperre und den Sperrbildschirm.

### Das Umschalter-Menü

`Super + Ctrl + O` öffnet _Trigger > Toggle_ direkt, oder du gehst über das Omarchy-Menü (`Super + Space`) dorthin. Schalter dafür, wie der Desktop aussieht, sitzen daneben, unter _Appearance_.

Vom Terminal aus sind dieselben Schalter `omarchy toggle <thing>`. Führe `omarchy toggle` allein aus, um die ganze Gruppe zu sehen.

| Umschalter | Tastenkombination | Befehl |
| ------ | ------ | ------- |
| Nachtlicht | — | `omarchy toggle nightlight` |
| Benachrichtigungen stummschalten | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Wach bleiben (keine Leerlauf-Sperre) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Absturz-Erfassung | — | `omarchy toggle crash-capture` |
| Bildschirmschoner | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) Theme-Abgleich | — | `omarchy toggle theme sync` |
| Obere Leiste | `Super + Shift + Space` | `omarchy toggle bar` |
| Vollbild-Desktop (keine Leiste, keine Abstände) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animationen, Unschärfe und Schatten | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle`-Taste | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| Hybride GPU | — | `omarchy device gpu hybrid` |

Die Schalter für Touchpad, Touchscreen und hybride GPU befinden sich unter _Trigger > Hardware_ (`Super + Ctrl + H`) statt unter Toggle, da sie nur angezeigt werden, wenn du diese Hardware tatsächlich hast. Ein Touchpad oder Touchscreen, den du ausschaltest, bleibt auch nach einem Neustart ausgeschaltet.

_Appearance_ enthält die obere Leiste (unter _Menu Bar_) und Animationen, plus ein paar Dinge, die keine `omarchy toggle`-Befehle sind, sich aber genauso verhalten: die Batterieanzeige in Prozent in der oberen Leiste, das Standard-Workspace-Layout und unter _Windows_ die Fensterabstände (`Super + Shift + Backspace`) und das quadratische Seitenverhältnis bei 1 Fenster (`Super + Ctrl + Backspace`).

Wenn der Desktop keine GPU zum Zeichnen hat und stattdessen auf der CPU zeichnen muss, wie auf Macs, deren GPU noch nicht unterstützt wird, in den meisten virtuellen Maschinen oder wenn ein Grafiktreiber nicht lädt, schaltet Omarchy Animationen, Unschärfe und Schatten für diese Sitzung aus und teilt dir das einmal per Benachrichtigung mit. _Appearance > Animations On_ bringt sie zurück, und Omarchy merkt sich das auch für spätere Sitzungen.

Um einen Umschalter aus einem Skript zu prüfen, verwende `omarchy toggle enabled`, das über seinen Exit-Code antwortet:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Die meisten Umschalter sind eine Flag-Datei unter `~/.local/state/omarchy/toggles/`. Die Flags sind nach dem Aus-Zustand benannt (`screensaver-off`, `suspend-off`, `bar-off`), ihre Anwesenheit bedeutet also, dass die Funktion deaktiviert ist.

### Indikatoren in der oberen Leiste

Wenn ein Modus aktiv ist, bekommst du ein kleines Zeichen in der Mitte der oberen Leiste neben der Uhr. Klicke es an, um den Modus wieder auszuschalten. Siehe [Indikatoren](09-the-top-bar.md#indicators), was jedes einzelne bedeutet und wie du sie immer sichtbar hältst.

### Nachtlicht

Nachtlicht wärmt den Bildschirm auf 4000K, und erneutes Umschalten stellt ihn auf 6500K zurück. Schalte es über das Umschalter-Menü (`Super + Ctrl + O`) oder mit `omarchy toggle nightlight` um. Es wird von einem Programm namens hyprsunset gesteuert, das der Umschalter für dich startet, falls es nicht bereits läuft.

Standardmäßig bleibt der Bildschirm unberührt, bis du um Wärme bittest. Wenn er stattdessen nach der Uhr schalten soll, öffne _Setup > Config > Hyprsunset_ und ersetze das Profil durch ein Zeitprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Starte hyprsunset dann beim Login, indem du `o.launch_on_start("hyprsunset")` zu `~/.config/hypr/autostart.lua` hinzufügst. Das vom Umschalter genutzte Paar 4000K/6500K ist fest, deshalb ist _Setup > Config > Hyprsunset_ auch die Stelle, an die du gehst, wenn du eine andere Temperatur möchtest.

### Nicht stören

`Super + Ctrl + Alt + ,` schaltet Benachrichtigungen stumm, und der Indikator mit durchgestrichener Glocke sitzt in der oberen Leiste, solange er aktiv ist. Nichts geht verloren: Stummgeschaltete Benachrichtigungen werden zurückgehalten, und `Super + Shift + Alt + ,` bringt die letzten paar wieder auf den Bildschirm. Siehe [Benachrichtigungen stummschalten](12-notices.md#silencing-notifications), was trotzdem noch durchkommt.

### Leerlauf

Wenn du die Maschine nicht mehr benutzt, startet der Bildschirmschoner nach zweieinhalb Minuten und der Bildschirm sperrt sich nach fünf. Die Zeiten stehen in einem `idle`-Block auf oberster Ebene in `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Beide Zahlen sind Sekunden, gezählt ab dem Moment, in dem du in den Leerlauf gegangen bist, nicht voneinander. Mit den Standardeinstellungen übernimmt der Sperrbildschirm also nach fünf Minuten, egal, ob der Bildschirmschoner lief oder nicht. Speichere die Datei, und die Shell übernimmt die neuen Zeiten sofort.

Wenn du den Bildschirmschoner vor der Sperrfrist schließt, zählt das als Aktivität, und die ausstehende Sperre wird abgebrochen. Du wirst nicht ausgesperrt, nur weil du kurz auf deine Maschine geschaut hast.

Um das Sperren im Leerlauf ganz zu stoppen, schaltet `Super + Ctrl + I` (oder `omarchy toggle idle`) Wach bleiben ein, und der Indikator mit der Kaffeetasse erscheint in der oberen Leiste. Den drückst du vor einer langen Präsentation oder einem Build, den du beobachten willst. Drücke ihn erneut, um zum Normalzustand zurückzukehren. `omarchy toggle idle status` gibt den aktuellen Zustand als JSON aus, falls du ihn aus einem Skript brauchst.

Hier geht es um Sperren und den Bildschirmschoner, nicht um Energie. Suspend und Hibernation haben ihre eigene Einrichtung in [Systemschlaf](37-system-sleep.md).

### Der Bildschirmschoner

Der Bildschirmschoner von Omarchy ist ASCII-Art, die durch zufällige Texteffekte läuft, eine Instanz pro Monitor. Jede Taste, jeder Klick, jedes Scrollen oder jede Mausbewegung schließt ihn.

Du kannst ihn bei Bedarf über _System > Screensaver_ starten (`Super + Esc` öffnet das System-Menü), was ihn erzwingt, auch wenn du den Leerlauf-Bildschirmschoner ausgeschaltet hast. Standardmäßig hat er keine eigene Tastenkombination.

`omarchy toggle screensaver` ist das, was den Leerlauf-Bildschirmschoner ausschaltet, falls du lieber direkt vom Arbeiten zum Gesperrtsein übergehen willst.

Das Logo, das er zeichnet, kannst du ändern, unter _Appearance > Branding > Screensaver_. Lade ein png oder svg hoch, und Omarchy wandelt es in ASCII um. Siehe [Branding](42-branding.md).

Der heißt Terminal Effects und ist der Standard, aber er ist nicht der einzige. Wähle _Medusa_ unter _Appearance > Screensaver_ für durchscheinende Quallen, die in den Farben deines Themes zum Licht schwimmen. Wenn du einen auswählst, wird er sofort angezeigt.

_Install_ unterhalb der Liste fügt einen aus einem Git-Repository hinzu (`omarchy screensaver install <url>`), und _Update_ und _Remove_ erscheinen, sobald du eigene hast. Oder lass deinen Agenten einen von Grund auf erstellen: Bitte um fliegende Toaster, ein Sternenfeld oder woran du dich gern erinnerst, und das omarchy-make-screensaver Skill übernimmt von dort. Ein Bildschirmschoner, den jemand anderes gemacht hat, ist Code, der auf deiner Maschine läuft, wie ein [Plugin](46-shell-plugins.md), also installiere nur von Leuten, denen du vertraust. Auf einer Maschine ohne GPU zum Zeichnen, wie den meisten virtuellen Maschinen, zeigt Omarchy Terminal Effects, egal, welchen du ausgewählt hast.

### Der Sperrbildschirm

`Super + Ctrl + L` sperrt die Maschine. Das startet den Sperrbildschirm aus der Omarchy-Shell, dunkelt das Display ab, setzt dein Tastaturlayout auf das erste zurück, damit du dein Passwort nicht im falschen Alphabet tippst, und sperrt, falls es läuft, auf dem Weg nach draußen 1Password.

Der Sperrbildschirm akzeptiert ein Passwort, und er akzeptiert auch einen Fingerabdruck, sobald du einen eingerichtet hast. Das und die anderen Arten, dich zu authentifizieren, werden in [Hardware-Authentifizierung](38-hardware-authentication.md) behandelt.
