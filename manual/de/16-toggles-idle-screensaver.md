# Umschalter, Leerlauf & der Bildschirmschoner

Vieles, was du im Alltag änderst, ist eigentlich keine Einstellung. Es ist ein Modus, den du für eine Stunde einschaltest und danach wieder aus: Nachtlicht, wenn du spät arbeitest, Nicht stören, wenn du präsentierst, wach bleiben, wenn du etwas anschaust. Omarchy nennt diese Dinge Umschalter, und sie funktionieren alle gleich: eine Tastenkombination, ein Menüeintrag und ein Befehl, die alle denselben Schalter betätigen.

Dieses Kapitel behandelt auch, was passiert, wenn du weggehst: den Bildschirmschoner, die Leerlaufsperre und den Sperrbildschirm.

### Das Umschalter-Menü

`Super + Ctrl + O` öffnet direkt _Trigger > Toggle_, oder du gelangst über das Omarchy-Menü (`Super + Space`) dorthin. Schalter für das Aussehen des Desktops befinden sich daneben unter _Appearance_.

Vom Terminal aus sind dieselben Schalter `omarchy toggle <thing>`. Führe `omarchy toggle` allein aus, um die gesamte Gruppe zu sehen.

| Umschalter | Tastenkombination | Befehl |
| ------ | ------ | ------- |
| Nachtlicht | — | `omarchy toggle nightlight` |
| Benachrichtigungen stummschalten | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Wach bleiben (keine Leerlaufsperre) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Absturzaufzeichnung | — | `omarchy toggle crash-capture` |
| Bildschirmschoner | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) Theme-Synchronisierung | — | `omarchy toggle theme sync` |
| Obere Leiste | `Super + Shift + Space` | `omarchy toggle bar` |
| Vollbild-Desktop (keine Leiste, keine Abstände) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animationen, Blur und Schatten | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle`-Taste | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Bereitschaft | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Die Schalter für Touchpad, Touchscreen und Hybrid GPU befinden sich unter _Trigger > Hardware_ (`Super + Ctrl + H`) statt unter Toggle, da sie nur erscheinen, wenn du diese Hardware tatsächlich hast. Ein Touchpad oder Touchscreen, das du ausschaltest, bleibt auch nach einem Neustart ausgeschaltet.

_Appearance_ enthält die obere Leiste (unter _Menu Bar_) und Animationen sowie einige Dinge, die keine `omarchy toggle`-Befehle sind, sich aber genauso verhalten: den Akkustand in Prozent in der oberen Leiste, das Standardlayout für Arbeitsbereiche und unter _Windows_ die Fensterabstände (`Super + Shift + Backspace`) und das quadratische Seitenverhältnis bei 1 Fenster (`Super + Ctrl + Backspace`).

Wenn der Desktop keine GPU zum Zeichnen hat und stattdessen auf der CPU zeichnen muss, wie auf Macs, deren GPU noch nicht unterstützt wird, in den meisten virtuellen Maschinen oder wenn ein Grafiktreiber nicht lädt, schaltet Omarchy Animationen, Blur und Schatten für diese Sitzung aus und informiert dich einmal per Benachrichtigung darüber. _Appearance > Animations On_ bringt sie zurück, und Omarchy merkt sich das auch für spätere Sitzungen.

Um einen Umschalter aus einem Skript zu prüfen, verwende `omarchy toggle enabled`, das über seinen Exit-Code antwortet:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Die meisten Umschalter sind eine Flag-Datei unter `~/.local/state/omarchy/toggles/`. Die Flags sind nach dem Aus-Zustand benannt (`screensaver-off`, `suspend-off`, `bar-off`), ihre Anwesenheit bedeutet also, dass die Funktion deaktiviert ist.

### Indikatoren in der oberen Leiste

Wenn ein Modus aktiv ist, erhältst du ein kleines Symbol in der Mitte der oberen Leiste neben der Uhr. Klicke darauf, um den Modus wieder auszuschalten. Siehe [Indikatoren](09-the-top-bar.md#indicators) für die Bedeutung der einzelnen Symbole und wie du sie immer sichtbar hältst.

### Nachtlicht

Nachtlicht erwärmt den Bildschirm auf 4000K, und erneutes Umschalten stellt ihn auf 6500K zurück. Schalte es über das Umschalter-Menü (`Super + Ctrl + O`) oder mit `omarchy toggle nightlight` um. Es wird von einem Programm namens hyprsunset gesteuert, das der Umschalter für dich startet, falls es nicht bereits läuft.

Standardmäßig bleibt der Bildschirm unberührt, bis du Wärme anforderst. Wenn du lieber nach der Uhr umschalten möchtest, öffne _Setup > Config > Hyprsunset_ und ersetze das Profil durch ein Zeitprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Dann starte hyprsunset bei der Anmeldung, indem du `o.launch_on_start("hyprsunset")` zu `~/.config/hypr/autostart.lua` hinzufügst. Das vom Umschalter verwendete Paar 4000K/6500K ist fest, daher ist _Setup > Config > Hyprsunset_ auch der Ort, an den du gehst, wenn du eine andere Temperatur möchtest.

### Nicht stören

`Super + Ctrl + Alt + ,` schaltet Benachrichtigungen stumm, und der durchgestrichene Glocken-Indikator sitzt in der oberen Leiste, solange es aktiv ist. Nichts geht verloren: stummgeschaltete Benachrichtigungen werden zurückgehalten, und `Super + Shift + Alt + ,` bringt die letzten paar wieder auf den Bildschirm. Siehe [Benachrichtigungen stummschalten](12-notices.md#silencing-notifications), was trotzdem durchkommt.

### Leerlauf

Wenn du die Maschine nicht mehr benutzt, startet der Bildschirmschoner nach zweieinhalb Minuten und der Bildschirm sperrt sich nach fünf Minuten. Die Zeitangaben sind ein `idle`-Block auf oberster Ebene in `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Beide Zahlen sind Sekunden, gezählt ab dem Moment, in dem du in den Leerlauf gegangen bist, nicht voneinander. Mit den Standardeinstellungen übernimmt der Sperrbildschirm also nach fünf Minuten, unabhängig davon, ob der Bildschirmschoner lief oder nicht. Speichere die Datei, und die Shell übernimmt die neuen Zeitangaben sofort.

Wenn du den Bildschirmschoner vor der Sperrfrist schließt, zählt das als Aktivität und die ausstehende Sperre wird abgebrochen. Du wirst nicht ausgesperrt, weil du einen Blick auf deine Maschine wirfst.

Um die Sperre bei Leerlauf vollständig zu stoppen, schaltet `Super + Ctrl + I` (oder `omarchy toggle idle`) Wach bleiben ein, und der Kaffeetassen-Indikator erscheint in der oberen Leiste. Den solltest du vor einer langen Präsentation oder einem Build drücken, den du beobachten möchtest. Drücke ihn erneut, um zum Normalzustand zurückzukehren. `omarchy toggle idle status` gibt den aktuellen Zustand als JSON aus, falls du ihn aus einem Skript benötigst.

Hier geht es um Sperren und den Bildschirmschoner, nicht um Strom. Bereitschaft und Ruhezustand haben ihre eigene Einrichtung in [Systemruhezustand](37-system-sleep.md).

### Der Bildschirmschoner

Omarchys Bildschirmschoner ist ASCII-Kunst, die durch zufällige Texteffekte läuft, eine Instanz pro Monitor. Jede Taste, jeder Klick, jedes Scrollen oder jede Mausbewegung schließt ihn.

Du kannst ihn bei Bedarf über _System > Screensaver_ starten (`Super + Esc` öffnet das System-Menü), was ihn erzwingt, auch wenn du den Leerlauf-Bildschirmschoner ausgeschaltet hast. Standardmäßig hat er keine eigene Tastenkombination.

`omarchy toggle screensaver` schaltet den Leerlauf-Bildschirmschoner aus, wenn du lieber direkt vom Arbeiten zum Gesperrtsein übergehen möchtest.

Das Logo, das er zeichnet, kannst du unter _Appearance > Branding > Screensaver_ ändern. Lade eine png- oder svg-Datei hoch, und Omarchy wandelt sie in ASCII um. Siehe [Branding](42-branding.md).

### Der Sperrbildschirm

`Super + Ctrl + L` sperrt die Maschine. Das führt den Sperrbildschirm aus der Omarchy-Shell aus, schaltet die Anzeige dunkel, setzt dein Tastaturlayout auf das erste zurück, damit du dein Passwort nicht im falschen Alphabet tippst, und sperrt, falls es läuft, 1Password auf dem Weg nach draußen.

Der Sperrbildschirm akzeptiert ein Passwort, und er akzeptiert auch einen Fingerabdruck, sobald du einen eingerichtet hast. Das und die anderen Authentifizierungsmethoden werden in [Hardware-Authentifizierung](38-hardware-authentication.md) behandelt.
