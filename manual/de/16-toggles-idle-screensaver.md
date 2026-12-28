# Schalter, Inaktivität & der Bildschirmschoner

Vieles von dem, was du im Alltag änderst, ist eigentlich keine Einstellung. Es ist ein Modus, den du für eine Stunde einschaltest und danach wieder aus: Nachtlicht, wenn du lange arbeitest, Nicht stören, wenn du präsentierst, wach bleiben, wenn du etwas anschaust. Omarchy nennt diese Modi Toggles, und sie funktionieren alle gleich: ein Hotkey, ein Menüeintrag und ein Befehl, die alle denselben Schalter betätigen.

Dieses Kapitel behandelt auch, was passiert, wenn du weggehst: den Bildschirmschoner, die Sperre bei Inaktivität und den Sperrbildschirm.

### Das Toggle-Menü

`Super + Ctrl + O` öffnet _Trigger > Toggle_ direkt, oder du gehst über das Omarchy-Menü (`Super + Space`) dorthin. Schalter dafür, wie der Desktop aussieht, befinden sich daneben, unter _Appearance_.

Vom Terminal aus sind dieselben Schalter `omarchy toggle <thing>`. Führe `omarchy toggle` allein aus, um die ganze Gruppe zu sehen.

| Schalter | Hotkey | Befehl |
| ------ | ------ | ------- |
| Nachtlicht | — | `omarchy toggle nightlight` |
| Benachrichtigungen stummschalten | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Wach bleiben (keine Sperre bei Inaktivität) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Absturzerfassung | — | `omarchy toggle crash-capture` |
| Bildschirmschoner | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) Theme-Synchronisierung | — | `omarchy toggle theme sync` |
| Obere Leiste | `Super + Shift + Space` | `omarchy toggle bar` |
| Vollbild-Desktop (keine Leiste, keine Abstände) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animationen, Unschärfe und Schatten | — | `omarchy toggle animations` |
| Touchpad | Taste `Touchpad Toggle` | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Standby | — | `omarchy toggle suspend` |
| Hybride GPU | — | `omarchy device gpu hybrid` |

Die Schalter für Touchpad, Touchscreen und hybride GPU befinden sich unter _Trigger > Hardware_ (`Super + Ctrl + H`) statt unter Toggle, da sie nur angezeigt werden, wenn du diese Hardware tatsächlich hast. Ein Touchpad oder Touchscreen, den du ausschaltest, bleibt nach einem Neustart ausgeschaltet.

_Appearance_ enthält die obere Leiste (unter _Menu Bar_) und Animationen, plus ein paar Dinge, die keine `omarchy toggle`-Befehle sind, sich aber genauso verhalten: den Batterieprozentsatz in der oberen Leiste, das Standard-Layout für Arbeitsbereiche und unter _Windows_ die Fensterabstände (`Super + Shift + Backspace`) und das quadratische Seitenverhältnis bei 1 Fenster (`Super + Ctrl + Backspace`).

Wenn der Desktop keine GPU zum Zeichnen hat und stattdessen auf der CPU zeichnen muss, wie auf Macs, deren GPU noch nicht unterstützt wird, in den meisten virtuellen Maschinen oder wenn ein Grafiktreiber nicht lädt, schaltet Omarchy Animationen, Unschärfe und Schatten für diese Sitzung aus und teilt dir das einmal per Benachrichtigung mit. _Appearance > Animations On_ bringt sie zurück, und Omarchy merkt sich das auch für spätere Sitzungen.

Um einen Toggle aus einem Skript zu prüfen, verwende `omarchy toggle enabled`, das mit seinem Exit-Code antwortet:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Die meisten Toggles sind eine Flag-Datei unter `~/.local/state/omarchy/toggles/`. Die Flags sind nach dem Aus-Zustand benannt (`screensaver-off`, `suspend-off`, `bar-off`), ihre Anwesenheit bedeutet also, dass die Funktion deaktiviert ist.

### Indikatoren in der oberen Leiste

Wenn ein Modus aktiv ist, erhältst du ein kleines Symbol in der Mitte der oberen Leiste neben der Uhr. Klicke darauf, um den Modus wieder auszuschalten. Siehe [Indikatoren](09-the-top-bar.md#indicators) dazu, was jeder einzelne bedeutet und wie du sie immer sichtbar hältst.

### Nachtlicht

Nachtlicht wärmt den Bildschirm auf 4000K, und erneutes Umschalten stellt ihn auf 6500K zurück. Schalte es über das Toggle-Menü (`Super + Ctrl + O`) oder mit `omarchy toggle nightlight` um. Es wird von einem Programm namens hyprsunset gesteuert, das der Toggle für dich startet, falls es nicht bereits läuft.

Standardmäßig bleibt der Bildschirm unverändert, bis du Wärme anforderst. Wenn du lieber nach der Uhr umschalten möchtest, öffne _Setup > Config > Hyprsunset_ und ersetze das Profil durch ein Zeitprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Starte hyprsunset dann beim Anmelden, indem du `o.launch_on_start("hyprsunset")` zu `~/.config/hypr/autostart.lua` hinzufügst. Das vom Toggle verwendete Paar 4000K/6500K ist fest vorgegeben, also ist _Setup > Config > Hyprsunset_ auch der Ort, an den du gehst, wenn du eine andere Temperatur möchtest.

### Nicht stören

`Super + Ctrl + Alt + ,` schaltet Benachrichtigungen stumm, und der Indikator mit der durchgestrichenen Glocke sitzt in der oberen Leiste, solange er aktiv ist. Nichts geht verloren: stummgeschaltete Benachrichtigungen werden zurückgehalten, und `Super + Shift + Alt + ,` bringt die letzten paar wieder auf den Bildschirm. Siehe [Benachrichtigungen stummschalten](12-notices.md#silencing-notifications) dazu, was trotzdem durchkommt.

### Inaktivität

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

Beide Zahlen sind Sekunden, gezählt ab dem Moment, in dem du inaktiv wurdest, nicht voneinander. Mit den Standardeinstellungen übernimmt der Sperrbildschirm also nach fünf Minuten, unabhängig davon, ob der Bildschirmschoner lief oder nicht. Speichere die Datei, und die Shell übernimmt die neuen Zeiten sofort.

Wenn du den Bildschirmschoner vor der Sperrfrist schließt, zählt das als Aktivität, und die ausstehende Sperre wird abgebrochen. Du wirst nicht ausgesperrt, nur weil du kurz auf deine Maschine schaust.

Um die Sperre bei Inaktivität ganz zu stoppen, schaltet `Super + Ctrl + I` (oder `omarchy toggle idle`) Wachbleiben ein, und der Indikator mit der Kaffeetasse erscheint in der oberen Leiste. Den solltest du vor einer langen Präsentation drücken oder vor einem Build, den du beobachten willst. Drücke ihn erneut, um zum Normalzustand zurückzukehren. `omarchy toggle idle status` gibt den aktuellen Zustand als JSON aus, falls du ihn aus einem Skript brauchst.

Hier geht es um Sperren und den Bildschirmschoner, nicht um Stromversorgung. Standby und Ruhezustand haben ihre eigene Einrichtung in [Systemschlaf](37-system-sleep.md).

### Der Bildschirmschoner

Omarchys Bildschirmschoner ist ASCII-Kunst, die durch zufällige Texteffekte läuft, eine Instanz pro Monitor. Jede Taste, jeder Klick, jedes Scrollen oder jede Mausbewegung schließt ihn.

Du kannst ihn bei Bedarf über _System > Screensaver_ starten (`Super + Esc` öffnet das System-Menü), was ihn erzwingt, auch wenn du den Bildschirmschoner bei Inaktivität ausgeschaltet hast. Standardmäßig hat er keinen eigenen Hotkey.

`omarchy toggle screensaver` schaltet den bei Inaktivität aus, wenn du lieber direkt vom Arbeiten zum Gesperrtsein übergehen möchtest.

Das Logo, das er zeichnet, kannst du ändern, unter _Appearance > Branding > Screensaver_. Lade eine png oder svg hoch, und Omarchy wandelt sie in ASCII um. Siehe [Branding](42-branding.md).

Dieser heißt Terminal Effects und ist der Standard, aber er ist nicht der einzige. Wähle _Medusa_ unter _Appearance > Screensaver_ für durchscheinende Quallen, die in den Farben deines Themes zum Licht schwimmen. Wenn du einen auswählst, wird er sofort angezeigt.

_Install_ unter der Liste fügt einen aus einem git-Repository hinzu (`omarchy screensaver install <url>`), und _Update_ und _Remove_ werden angezeigt, sobald du eigene hast. Oder bitte deinen Agenten, einen von Grund auf zu erstellen: Bitte um fliegende Toaster, ein Sternenfeld oder woran du dich gern erinnerst, und der omarchy-make-screensaver Skill übernimmt von dort. Ein Bildschirmschoner, den jemand anderes erstellt hat, ist Code, der auf deiner Maschine läuft, wie ein [Plugin](46-shell-plugins.md), also installiere nur von Leuten, denen du vertraust. Auf einer Maschine ohne GPU zum Zeichnen, wie die meisten virtuellen Maschinen, zeigt Omarchy Terminal Effects an, egal welchen du ausgewählt hast.

### Der Sperrbildschirm

`Super + Ctrl + L` sperrt die Maschine. Das führt den Sperrbildschirm aus der Omarchy-Shell aus, schaltet die Anzeige dunkel, setzt dein Tastaturlayout auf das erste zurück, damit du dein Passwort nicht im falschen Alphabet tippst, und sperrt, falls es läuft, 1Password auf dem Weg nach draußen.

Der Sperrbildschirm nimmt ein Passwort an, und er nimmt auch einen Fingerabdruck an, sobald du einen eingerichtet hast. Das und die anderen Methoden zur Authentifizierung werden in [Hardware-Authentifizierung](38-hardware-authentication.md) behandelt.

`omarchy lock screen layout` wählt aus, wie er aussieht: `field` nur für das Passwortfeld, `clock` für eine große Uhr darüber, `corner` für eine kleine Uhr in der Ecke oder `splash` für denselben Bildschirm, der dein Laufwerk entsperrt. `omarchy lock screen blur off` lässt das Hintergrundbild scharf, und `omarchy-shell lock preview` zeigt das Ergebnis, ohne zu sperren. Manche Themes bringen einen eigenen Sperrbildschirm mit, und deiner ist wieder da, wenn du zum nächsten Theme wechselst.
