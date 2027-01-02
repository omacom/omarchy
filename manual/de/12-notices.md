# Benachrichtigungen & Hinweise

Benachrichtigungen von Apps und von Omarchy selbst landen in der oberen rechten Ecke des fokussierten Displays, es sei denn, dein Theme platziert sie woanders. Hinweise sind Benachrichtigungen, die du per Hotkey anforderst: das Datum und die Uhrzeit, den Akkustatus und das aktuelle Wetter.

## Benachrichtigungen

Benachrichtigungen derselben App oder Website stapeln sich zu einem Stapel, sodass ein geschwätziger Slack-Kanal nicht deinen fehlgeschlagenen Build vom Bildschirm schiebt. Bewege die Maus über einen Stapel, um ihn aufzufächern; nichts Neues rutscht unter deinen Zeiger, während du liest. Klicke auf eine Karte, um dorthin zu springen, wo sie herkommt. Schließe sie per Rechtsklick, Mittelklick oder über das ✕.

Karten bieten, was sie mitbringen: _Code kopieren_ für Bestätigungscodes (aus dem [Zwischenablageverlauf](11-unified-clipboard-history.md) herausgehalten und nach einer Minute gelöscht), plus alle Schaltflächen, die die App bereitstellt. Links im Text einer Benachrichtigung öffnen sich beim Anklicken.

### Hotkeys für Benachrichtigungen

| Hotkey | Funktion |
| --- | --- |
| `Super + ,` | Schließe die neueste Benachrichtigung, oder öffne, worauf sie zeigt, wenn sie das anbietet |
| `Super + Alt + ,` | Schließe nur die letzte |
| `Super + Shift + ,` | Schließe sie alle |
| `Super + Shift + Alt + ,` | Öffne den Verlauf |
| `Super + Ctrl + ,` | Steuere Benachrichtigungen mit der Tastatur |
| `Super + Ctrl + Alt + ,` | Schalte Benachrichtigungen stumm, oder hebe die Stummschaltung auf |

`Super + Ctrl + ,` lässt dich Benachrichtigungen ohne Maus nutzen. Die neueste Benachrichtigung ist ausgewählt und ihre Schaltflächen sind nummeriert: Drücke eine Zahl, um eine zu nutzen, `Return`, um die Benachrichtigung anzuklicken, `↑` und `↓`, um zwischen Benachrichtigungen zu wechseln, `Delete`, um eine zu schließen, und `Esc`, um die Tastatur zurückzugeben. Nach ein paar Sekunden ohne Eingabe gibt sie auch von selbst wieder frei.

### Benachrichtigungen stummschalten

`Super + Ctrl + Alt + ,` schaltet Benachrichtigungen stumm (nicht stören). Solange das aktiv ist, taucht nichts auf, und die durchgestrichene Glocke in der oberen Leiste erinnert dich daran, warum der Desktop so still geworden ist. Es steht auch unter _Trigger > Toggle_ im Omarchy-Menü, bei den anderen [Umschaltern](16-toggles-idle-screensaver.md).

Drei Arten von Nachrichten kommen trotzdem durch: Omarchys eigene Bestätigungen für etwas, das du gerade getan hast ("Theme changed", "Screenshot saved"), kritische Warnungen, die von der Kommandozeile gesendet werden, und Bestätigungscodes. Chat-Apps, die alles als kritisch markieren, um sich vor dich zu drängen, zählen nicht dazu.

Benachrichtigungen werden auf die gleiche Weise zurückgehalten, solange ein Fenster auf diesem Display im Vollbild ist, sodass ein Spiel oder ein Video nicht unterbrochen wird.

Verloren geht aber nichts. Hole die letzten paar zurück auf den Bildschirm, ob zurückgehalten oder nicht, mit `Super + Shift + Alt + ,`. Der Verlauf wird einen Tag lang aufbewahrt.

## Hinweise per Hotkey

### Datum & Uhrzeit

`Super + Ctrl + Alt + T`

![Ein Hinweis, der den Tag, die Uhrzeit, das Datum und die Wochennummer zeigt](images/notice-datetime.webp)

### Wetter

`Super + Ctrl + Alt + W`

![Ein Wetterhinweis mit der aktuellen Temperatur, Wind, Luftfeuchtigkeit und einer Drei-Tage-Vorhersage](images/notice-weather.webp)

Der Standort wird anhand deiner IP-Adresse ermittelt, was meist nah genug dran ist, aber nicht immer. Du kannst ihn mit `omarchy weather location --set Malibu` festlegen, oder es genau machen, indem du Koordinaten hinzufügst: `omarchy weather location --set Malibu 34.0259,-118.7798`. Führe `omarchy weather location` für sich aus, um zu sehen, wo es dich vermutet, und `--clear`, um zur automatischen Erkennung zurückzukehren.

Die Einheiten (°C oder °F) richten sich nach dem Land des festgelegten Orts, wenn eines gespeichert ist, und die Auswahl eines Suchvorschlags speichert dessen Land für dich. Über das Terminal übergibst du einen zweibuchstabigen Ländercode: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` lässt Melbourne in °C, selbst wenn deine Systemsprache US-Englisch ist. Ohne gespeichertes Land richten sich die Einheiten nach dem Land, das der Wetterdienst meldet, und dann nach der Sprache und den Formaten deines Systems.

### Akku

`Super + Ctrl + Alt + B`

![Ein Hinweis, der den Akkustand in Prozent, die Zeit bis zur vollständigen Ladung und die Leistungsaufnahme zeigt](images/notice-battery.webp)
