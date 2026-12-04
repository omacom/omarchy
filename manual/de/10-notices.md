# Hinweise

Benachrichtigungen landen in der oberen rechten Ecke des fokussierten Displays. Mit den Hotkey-Hinweisen kannst du außerdem schnell auf Datum und Uhrzeit, Akkustatus und das aktuelle Wetter zugreifen.

## Benachrichtigungen

Benachrichtigungen von derselben App oder Website stapeln sich zu einem Stapel, sodass ein gesprächiger Slack-Kanal deinen fehlgeschlagenen Build nicht vom Bildschirm drängt. Fahre mit der Maus über einen Stapel, um ihn aufzufächern; während du liest, rutscht nichts Neues unter deinen Zeiger. Klicke auf eine Karte, um dorthin zu springen, wo sie herkommt, klicke mit der rechten Maustaste, mit der mittleren Maustaste oder auf das ✕, um sie zu schließen.

Karten bieten das an, was sie mitbringen: _Code kopieren_ für Verifizierungscodes (bleiben aus dem [Verlauf der Zwischenablage](08-unified-clipboard-history.md) heraus und werden nach einer Minute gelöscht), plus alle Buttons, die die App bereitstellt. Links im Text einer Benachrichtigung öffnen sich beim Anklicken.

`Super + ,` schließt die neueste Benachrichtigung oder öffnet das, worauf sie zeigt, wenn sie das anbietet, `Super + Alt + ,` schließt nur die letzte, `Super + Shift + ,` schließt sie alle, und `Super + Shift + Alt + ,` öffnet den Verlauf. Um sie ohne Maus zu nutzen, drücke `Super + Ctrl + ,`. Die neueste Benachrichtigung wird ausgewählt und ihre Buttons nummeriert: Drücke eine Zahl, um einen zu nutzen, `Enter`, um die Benachrichtigung anzuklicken, `↑` und `↓`, um zwischen Benachrichtigungen zu wechseln, `Delete`, um eine zu schließen, und `Esc`, um die Tastatur wieder freizugeben. Nach ein paar Sekunden ohne Eingabe wird sie auch von selbst wieder freigegeben.

Das Stummschalten von Benachrichtigungen hält sie zurück, außer Omarchys eigenen Bestätigungen, Notfallwarnungen und Verifizierungscodes, um die du gerade erst gebeten hast. Hole die letzten paar mit `Super + Shift + Alt + ,` wieder auf den Bildschirm, zurückgehalten oder nicht. Der Verlauf wird einen Tag lang aufbewahrt.

## Hotkey-Hinweise

### Datum & Uhrzeit

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Wetter

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Der Standort wird anhand deiner IP-Adresse ermittelt, was meist nah genug dran ist, aber nicht immer. Du kannst ihn mit `omarchy weather location --set Malibu` festlegen oder es mit Koordinaten genau machen: `omarchy weather location --set Malibu 34.0259,-118.7798`. Führe `omarchy weather location` allein aus, um zu sehen, wo es dich vermutet, und `--clear`, um zur automatischen Erkennung zurückzukehren.

Einheiten richten sich nach dem Land des festgelegten Ortes, wenn eines gespeichert ist, und wenn du einen Suchvorschlag auswählst, wird dessen Land für dich gespeichert. Über die CLI gibst du einen zweibuchstabigen Code an: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` behält Melbourne auch auf einer `en_US`-Sitzung in °C, selbst wenn wttr.in nicht verfügbar ist. Ohne gespeichertes Land richten sich die Einheiten nach dem von wttr.in gemeldeten Land und dann nach dem Locale der Sitzung.

### Akku

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
