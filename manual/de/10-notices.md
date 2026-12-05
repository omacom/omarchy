# Hinweise

Benachrichtigungen landen in der oberen rechten Ecke des fokussierten Displays. Mit den Tastenkürzel-Hinweisen greifst du außerdem schnell auf Datum und Uhrzeit, Akkustatus und das aktuelle Wetter zu.

## Benachrichtigungen

Benachrichtigungen derselben App oder Website stapeln sich zu einem Stapel, damit ein geschwätziger Slack-Kanal deine Build-Fehlermeldung nicht vom Bildschirm schiebt. Fahre mit der Maus über einen Stapel, um ihn aufzufächern; während du liest, rutscht nichts Neues unter deinen Zeiger. Klicke auf eine Karte, um zu ihrer Quelle zu springen, klicke mit der rechten oder mittleren Maustaste oder klicke auf das ✕, um sie zu schließen.

Karten bieten an, was sie mitbringen: _Code kopieren_ für Bestätigungscodes (die nicht in den [Verlauf der Zwischenablage](08-unified-clipboard-history.md) aufgenommen und nach einer Minute gelöscht werden), plus alle Schaltflächen, die die App bereitstellt. Links im Text einer Benachrichtigung öffnen sich beim Anklicken.

`Super + ,` schließt die neueste Benachrichtigung oder öffnet das, worauf sie verweist, wenn sie das anbietet, `Super + Alt + ,` schließt nur die letzte, `Super + Shift + ,` schließt alle, und `Super + Shift + Alt + ,` öffnet den Verlauf. Um sie ohne Maus zu bedienen, drücke `Super + Ctrl + ,`. Die neueste Benachrichtigung ist ausgewählt und ihre Schaltflächen sind nummeriert: Drücke eine Zahl, um eine zu benutzen, `Enter`, um die Benachrichtigung anzuklicken, `↑` und `↓`, um zwischen Benachrichtigungen zu wechseln, `Delete`, um eine zu schließen, und `Esc`, um die Tastatur zurückzugeben. Nach ein paar Sekunden ohne Eingabe gibt sie auch von selbst wieder frei.

Das Stummschalten von Benachrichtigungen hält sie zurück, außer Omarchys eigenen Bestätigungen, Notfallwarnungen und Bestätigungscodes, um die du gerade erst gebeten hast. Genauso werden Benachrichtigungen zurückgehalten, solange ein Fenster auf diesem Display im Vollbildmodus ist, damit ein Spiel oder ein Video nicht unterbrochen wird. Hole die letzten paar mit `Super + Shift + Alt + ,` wieder auf den Bildschirm, zurückgehalten oder nicht. Der Verlauf wird einen Tag lang aufbewahrt.

## Hinweise per Tastenkürzel

### Datum & Uhrzeit

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Wetter

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Der Standort wird anhand deiner IP-Adresse erkannt, was meist nah genug dran ist, aber nicht immer. Du kannst ihn mit `omarchy weather location --set Malibu` festlegen oder es durch Hinzufügen von Koordinaten exakt machen: `omarchy weather location --set Malibu 34.0259,-118.7798`. Führe `omarchy weather location` für sich allein aus, um zu sehen, wo es dich vermutet, und `--clear`, um zur automatischen Erkennung zurückzukehren.

Einheiten richten sich nach dem Land des festgelegten Orts, wenn eines gespeichert ist, und die Auswahl eines Suchvorschlags speichert dessen Land für dich. Über die CLI übergibst du einen zweibuchstabigen Code: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` behält Melbourne in °C in einer `en_US`-Sitzung, selbst wenn wttr.in nicht verfügbar ist. Ohne gespeichertes Land richten sich die Einheiten nach dem von wttr.in gemeldeten Land, dann nach dem Gebietsschema der Sitzung.

### Akku

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
