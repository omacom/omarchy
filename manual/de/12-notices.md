# Benachrichtigungen & Hinweise

Benachrichtigungen von Apps und von Omarchy selbst landen in der oberen rechten Ecke des fokussierten Bildschirms. Hinweise sind Benachrichtigungen, die du per Hotkey anforderst: Datum und Uhrzeit, Akkustatus und aktuelles Wetter.

## Benachrichtigungen

Benachrichtigungen derselben App oder Website stapeln sich zu einem Stapel, damit ein geschwätziger Slack-Kanal deinen fehlgeschlagenen Build nicht vom Bildschirm schiebt. Fahre mit dem Mauszeiger über einen Stapel, um ihn aufzufächern; während du liest, rutscht nichts Neues unter deinen Zeiger. Klicke auf eine Karte, um zu der Stelle zu springen, von der sie stammt. Rechtsklicke, mittelklicke oder tippe auf das ✕, um sie zu schließen.

Karten bieten an, was sie mitbringen: _Code kopieren_ für Verifizierungscodes (aus dem [Zwischenablageverlauf](11-unified-clipboard-history.md) herausgehalten und nach einer Minute gelöscht) sowie alle Schaltflächen, die die App bereitstellt. Links im Text einer Benachrichtigung öffnen sich beim Anklicken.

### Hotkeys für Benachrichtigungen

| Hotkey | Funktion |
| --- | --- |
| `Super + ,` | Die neueste Benachrichtigung schließen oder das öffnen, worauf sie zeigt, wenn sie das anbietet |
| `Super + Alt + ,` | Nur die letzte schließen |
| `Super + Shift + ,` | Alle schließen |
| `Super + Shift + Alt + ,` | Den Verlauf öffnen |
| `Super + Ctrl + ,` | Benachrichtigungen mit der Tastatur steuern |
| `Super + Ctrl + Alt + ,` | Benachrichtigungen stummschalten oder die Stummschaltung wieder aufheben |

Mit `Super + Ctrl + ,` kannst du Benachrichtigungen ohne Maus nutzen. Die neueste Benachrichtigung ist ausgewählt und ihre Schaltflächen sind nummeriert: Drücke eine Zahl, um eine zu verwenden, `Return`, um auf die Benachrichtigung zu klicken, `↑` und `↓`, um zwischen Benachrichtigungen zu wechseln, `Delete`, um eine zu schließen, und `Esc`, um die Tastatur wieder freizugeben. Nach ein paar Sekunden ohne Eingabe gibt sie sie auch von selbst wieder frei.

### Benachrichtigungen stummschalten

`Super + Ctrl + Alt + ,` schaltet Benachrichtigungen stumm (nicht stören). Während die Stummschaltung aktiv ist, poppt nichts auf, und das durchgestrichene Glockensymbol sitzt in der oberen Leiste, um dich daran zu erinnern, warum es auf dem Desktop so ruhig geworden ist. Die Funktion befindet sich auch unter _Trigger > Toggle_ im Omarchy-Menü, zusammen mit den anderen [Umschaltern](16-toggles-idle-screensaver.md).

Drei Arten von Nachrichten kommen trotzdem durch: Omarchys eigene Bestätigungen für etwas, das du gerade getan hast („Design geändert“, „Screenshot gespeichert“), kritische Warnungen, die von der Befehlszeile gesendet wurden, und Verifizierungscodes. Chat-Apps, die alles als kritisch markieren, um sich dir aufzudrängen, fallen nicht darunter.

Benachrichtigungen werden auf dieselbe Weise zurückgehalten, während sich ein Fenster auf diesem Bildschirm im Vollbildmodus befindet, damit ein Spiel oder ein Video nicht unterbrochen wird.

Trotzdem geht nichts verloren. Hole die letzten paar mit `Super + Shift + Alt + ,` wieder auf den Bildschirm, ob sie zurückgehalten wurden oder nicht. Der Verlauf wird einen Tag lang aufbewahrt.

## Hinweise per Hotkey

### Datum & Uhrzeit

`Super + Ctrl + Alt + T`

![Ein Hinweis mit Tag, Uhrzeit, Datum und Wochennummer](images/notice-datetime.webp)

### Wetter

`Super + Ctrl + Alt + W`

![Ein Wetterhinweis mit der aktuellen Temperatur, Wind, Luftfeuchtigkeit und einer Vorhersage für drei Tage](images/notice-weather.webp)

Der Standort wird anhand deiner IP-Adresse erkannt, was normalerweise genau genug ist, aber nicht immer. Du kannst ihn mit `omarchy weather location --set Malibu` festlegen oder es mit Koordinaten ganz genau machen: `omarchy weather location --set Malibu 34.0259,-118.7798`. Führe `omarchy weather location` allein aus, um zu sehen, wo das System dich vermutet, und `--clear`, um zur automatischen Erkennung zurückzukehren.

Die Einheiten (°C oder °F) richten sich nach dem Land des festgelegten Ortes, wenn eines gespeichert ist, und die Auswahl eines Suchvorschlags speichert dessen Land für dich. Über das Terminal übergibst du einen zweibuchstabigen Ländercode: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` sorgt dafür, dass Melbourne in °C bleibt, auch wenn deine Systemsprache US English ist. Ohne ein gespeichertes Land richten sich die Einheiten nach dem Land, das der Wetterdienst meldet, und danach nach der Sprache und den Formaten deines Systems.

### Akku

`Super + Ctrl + Alt + B`

![Ein Hinweis mit Akkuprozentsatz, Zeit bis zur vollständigen Ladung und Leistungsaufnahme](images/notice-battery.webp)
