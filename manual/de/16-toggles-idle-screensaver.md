# Schalter, Leerlauf & der Bildschirmschoner

Vieles, was du im Alltag änderst, ist eigentlich keine Einstellung. Es ist ein Modus, den du für eine Stunde einschaltest und dann wieder ausschaltest: Nachtlicht, während du spät arbeitest, Nicht stören, während du präsentierst, wach bleiben, während du dir etwas anschaust. Omarchy nennt das Schalter, und sie funktionieren alle auf dieselbe Weise: eine Tastenkombination, ein Menüeintrag und ein Befehl, die alle denselben Schalter betätigen.

Dieses Kapitel behandelt auch, was passiert, wenn du dich entfernst: den Bildschirmschoner, die Leerlaufsperre und den Sperrbildschirm.

### Das Schalter-Menü

`Super + Ctrl + O` öffnet _Trigger > Toggle_ direkt, oder du gehst über das Omarchy-Menü (`Super + Space`) dorthin. Schalter dafür, wie der Desktop aussieht, sitzen direkt daneben, unter _Appearance_.

Vom Terminal aus sind dieselben Schalter `omarchy toggle <thing>`. Führe `omarchy toggle` für sich allein aus, um die ganze Gruppe zu sehen.

| Toggle | Hotkey | Command |
| ------ | ------ | ------- |
| Nachtlicht | — | `omarchy toggle nightlight` |
| Benachrichtigungen stummschalten | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Wach bleiben (keine Leerlaufsperre) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Absturz-Erfassung | — | `omarchy toggle crash-capture` |
| Bildschirmschoner | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) Theme-Synchronisierung | — | `omarchy toggle theme sync` |
| Obere Leiste | `Super + Shift + Space` | `omarchy toggle bar` |
| Vollbild-Desktop (keine Leiste, keine Abstände) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animationen, Weichzeichner und Schatten | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` key | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| Hybride GPU | — | `omarchy device gpu hybrid` |

Die Schalter für Touchpad, Touchscreen und hybride GPU liegen unter _Trigger > Hardware_ (`Super + Ctrl + H`) statt unter Toggle, denn sie werden nur angezeigt, wenn du diese Hardware tatsächlich hast. Ein Touchpad oder Touchscreen, das du ausschaltest, bleibt auch nach einem Neustart ausgeschaltet.

_Appearance_ enthält die obere Leiste (unter _Menu Bar_) und Animationen, plus ein paar Dinge, die keine `omarchy toggle`-Befehle sind, sich aber genauso verhalten: den Akkustand in Prozent in der oberen Leiste, das Standard-Workspace-Layout und unter _Windows_ die Fensterabstände (`Super + Shift + Backspace`) und das quadratische Seitenverhältnis bei 1 Fenster (`Super + Ctrl + Backspace`).

Wenn der Desktop keine GPU zum Zeichnen hat und stattdessen auf der CPU zeichnen muss, wie auf Macs, deren GPU noch nicht unterstützt wird, in den meisten virtuellen Maschinen oder wenn ein Grafiktreiber nicht lädt, schaltet Omarchy Animationen, Weichzeichner und Schatten für diese Sitzung aus und teilt dir das einmal per Benachrichtigung mit. _Appearance > Animations On_ bringt sie zurück, und Omarchy merkt sich das auch für spätere Sitzungen.

Um einen Schalter aus einem Skript zu prüfen, verwende `omarchy toggle enabled`, das mit seinem Exit-Code antwortet:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Die meisten Schalter sind eine Flag-Datei unter `~/.local/state/omarchy/toggles/`. Die Flags sind nach dem Aus-Zustand benannt (`screensaver-off`, `suspend-off`, `bar-off`), ihre Anwesenheit bedeutet also, dass die Funktion deaktiviert ist.

### Indikatoren in der oberen Leiste

Wenn ein Modus an ist, bekommst du ein kleines Zeichen in der Mitte der oberen Leiste neben der Uhr. Klicke es an, um den Modus wieder auszuschalten. Siehe [Indikatoren](09-the-top-bar.md#indicators), was jeder einzelne bedeutet und wie du sie immer sichtbar hältst.

### Nachtlicht

Nachtlicht wärmt den Bildschirm auf 4000K, und erneutes Umschalten stellt ihn auf 6500K zurück. Schalte es über das Schalter-Menü (`Super + Ctrl + O`) oder mit `omarchy toggle nightlight` um. Es wird von einem Programm namens hyprsunset gesteuert, das der Schalter für dich startet, falls es noch nicht läuft.

Standardmäßig bleibt der Bildschirm unberührt, bis du Wärme verlangst. Wenn er lieber nach der Uhr umschalten soll, öffne _Setup > Config > Hyprsunset_ und ersetze das Profil durch ein Zeitprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Starte hyprsunset dann beim Anmelden, indem du `o.launch_on_start("hyprsunset")` zu `~/.config/hypr/autostart.lua` hinzufügst. Das vom Schalter verwendete 4000K/6500K-Paar ist fest, also ist _Setup > Config > Hyprsunset_ auch der Ort, an den du gehst, wenn du eine andere Temperatur willst.

### Nicht stören

`Super + Ctrl + Alt + ,` schaltet Benachrichtigungen stumm, und der durchgestrichene Glocken-Indikator sitzt in der oberen Leiste, solange es an ist. Nichts geht verloren: Stummgeschaltete Benachrichtigungen werden zurückgehalten, und `Super + Shift + Alt + ,` bringt die letzten paar wieder auf den Bildschirm. Siehe [Benachrichtigungen stummschalten](12-notices.md#silencing-notifications), was trotzdem durchkommt.

### Leerlauf

Wenn du die Maschine nicht mehr benutzt, startet der Bildschirmschoner nach zweieinhalb Minuten und der Bildschirm sperrt nach fünf. Die Zeiten sind ein `idle`-Block auf oberster Ebene in `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Beide Zahlen sind Sekunden, gezählt ab dem Moment, in dem du in den Leerlauf gegangen bist, nicht voneinander. Mit den Standards übernimmt der Sperrbildschirm also bei fünf Minuten, ob der Bildschirmschoner lief oder nicht. Speichere die Datei, und die Shell übernimmt die neuen Zeiten sofort.

Wenn du den Bildschirmschoner vor der Sperrfrist wegklickst, zählt das als Aktivität, und die ausstehende Sperre wird abgebrochen. Du wirst nicht ausgesperrt, nur weil du einen Blick auf deine Maschine wirfst.

Um das Sperren im Leerlauf ganz zu stoppen, schaltet `Super + Ctrl + I` (oder `omarchy toggle idle`) Wach bleiben ein, und der Kaffeetassen-Indikator erscheint in der oberen Leiste. Das ist der, den du vor einer langen Präsentation oder einem Build, den du beobachten willst, drücken solltest. Drücke ihn erneut, um zum Normalzustand zurückzukehren. `omarchy toggle idle status` gibt den aktuellen Zustand als JSON aus, falls du ihn aus einem Skript brauchst.

Hier geht es um Sperren und den Bildschirmschoner, nicht um Energie. Suspend und Hibernation haben ihre eigene Einrichtung in [Systemschlaf](37-system-sleep.md).

### Der Bildschirmschoner

Omarchys Bildschirmschoner ist ASCII-Kunst, die durch zufällige Texteffekte läuft, eine Instanz pro Monitor. Jede Taste, jeder Klick, jedes Scrollen oder jede Mausbewegung schließt ihn.

Du kannst ihn bei Bedarf aus _System > Screensaver_ starten (`Super + Esc` öffnet das System-Menü), was ihn erzwingt, auch wenn du den Leerlauf-Bildschirmschoner ausgeschaltet hast. Er hat standardmäßig keine eigene Tastenkombination.

`omarchy toggle screensaver` ist das, was den Leerlauf-Bildschirmschoner ausschaltet, falls du lieber direkt von der Arbeit zur Sperre gehst.

Das Logo, das er zeichnet, kannst du ändern, unter _Appearance > Branding > Screensaver_. Lade ein png oder svg hoch, und Omarchy wandelt es in ASCII um. Siehe [Branding](42-branding.md).

Dieser hier heißt Terminal Effects und ist der Standard, aber er ist nicht der einzige. Wähle _Medusa_ unter _Appearance > Screensaver_ für durchscheinende Quallen, die in den Farben deines Themes auf das Licht zuschwimmen. Wenn du einen auswählst, wird er sofort angezeigt.

_Install_ unter der Liste fügt einen aus einem git-Repository hinzu (`omarchy screensaver install <url>`), und _Update_ und _Remove_ erscheinen, sobald du eigene hast. Oder lass deinen Agenten einen von Grund auf machen: Bitte um fliegende Toaster, ein Sternenfeld oder woran du dich gern erinnerst, und die omarchy-make-screensaver Skill übernimmt von dort. Ein Bildschirmschoner, den jemand anders gemacht hat, ist Code, der auf deiner Maschine läuft, wie ein [Plugin](46-shell-plugins.md), also installiere nur von Leuten, denen du vertraust. Auf einer Maschine ohne GPU zum Zeichnen, wie den meisten virtuellen Maschinen, zeigt Omarchy Terminal Effects, egal welchen du ausgewählt hast.

### Der Sperrbildschirm

`Super + Ctrl + L` sperrt die Maschine. Das führt den Sperrbildschirm aus der Omarchy-Shell aus, schaltet die Anzeige dunkel, setzt dein Tastaturlayout auf das erste zurück, damit du dein Passwort nicht im falschen Alphabet tippst, und sperrt, falls du es laufen hast, 1Password auf dem Weg hinaus.

Der Sperrbildschirm nimmt ein Passwort, und er nimmt auch einen Fingerabdruck, sobald du einen eingerichtet hast. Das und die anderen Authentifizierungsarten sind in [Hardware-Authentifizierung](38-hardware-authentication.md) behandelt.

`omarchy lock screen layout` wählt, wie er aussieht: `field` nur für das Passwortfeld, `clock` für eine große Uhr darüber, `corner` für eine kleine Uhr in der Ecke oder `splash` für denselben Bildschirm, der dein Laufwerk entsperrt. `omarchy lock screen blur off` lässt das Hintergrundbild scharf, und `omarchy-shell lock preview` zeigt das Ergebnis, ohne zu sperren. Manche Themes bringen einen eigenen Sperrbildschirm mit, und deiner ist zurück, wenn du zum nächsten Theme wechselst. Wenn du ein anderes Aussehen darüber auswählst, geht `omarchy lock screen layout theme` zurück zum Aussehen des Themes.
