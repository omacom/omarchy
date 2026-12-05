# FAQ

### Wie wechsle ich zwischen Tastaturlayouts?

Wähle die gewünschten Layouts unter _Setup > Keyboard > Keyboard Inputs_ im Omarchy-Menü aus, drücke dann `Super + I`, um durch sie durchzuschalten, und `Super + Shift + I`, um zurückzugehen. Die Leiste zeigt dein aktuelles Layout an, sobald du mehr als eines hast, und du kannst auch darauf klicken, um zu wechseln. Siehe [Tastatur, Maus, Trackpad](34-keyboard-mouse-trackpad.md) für mehr.

### Wie stelle ich das Uhrformat auf 12 Stunden um?

Klicke mit der rechten Maustaste auf die Uhr in der Leiste, um durch die gängigen Formate durchzuschalten, einschließlich der 12-Stunden-Formate. Du kannst das Format auch direkt einstellen:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Dies zeigt Sonntag 10:55 AM an.

### Wie ändere ich meine Zeitzone?

Führe _Setup > Region > Timezone_ im Omarchy-Menü aus und wähle aus der Liste aus. Wenn die Zeitzone stimmt, aber die Uhr selbst auseinander gelaufen ist, startet _Update > Time_ die Zeitsynchronisierung für dich neu.

### Wie ändere ich meinen DNS, teile mein Wi-Fi oder prüfe meine Verbindungsgeschwindigkeit?

Das alles findest du unter [Netzwerk](35-networking.md).

### Wie prüfe ich, wie schnell meine Festplatte ist?

_Trigger > Speed Test > Disk Speed Test_ misst die aktuelle Lese- und Schreibgeschwindigkeit auf deinem Laufwerk, oder `omarchy disk speedtest` im Terminal.

### Wie füge ich einen Drucker hinzu?

Drucken ist eingerichtet und läuft ab Werk, und du fügst jeden Drucker selbst aus _Print Settings_ im App-Launcher (`Super + Alt + Space`) hinzu.

Wähle _Add_ und gib ihm einen Moment zum Suchen: Ein per USB angeschlossener Drucker und die meisten Netzwerkdrucker werden für dich gefunden. Wenn deiner nicht in der Liste ist, wähle _Network Printer > Internet Printing Protocol (ipp)_ und gib seine Adresse ein — das Display des Druckers selbst oder seine Webseite sagt dir, welche das ist, normalerweise so etwas wie `192.168.1.50` mit einer Warteschlange von `ipp/print`. _Forward_ bietet dann einen Treiber an, wobei ein moderner Drucker am besten mit dem treiberlosen _IPP Everywhere_-Profil arbeitet und ein älterer den eigenen Treiber des Modells will.

Klicke mit der rechten Maustaste auf einen Drucker und wähle _Set as Default_, um festzulegen, welchen deine Apps zuerst verwenden, und _Properties_, um Papiergröße, Duplex und Qualität einzustellen.

Die automatische Erkennung, bei der Drucker im Netzwerk erscheinen, ohne hinzugefügt zu werden, ist vorübergehend abgeschaltet, während sie überarbeitet wird, weshalb der erste Schritt oben deiner ist und nicht automatisch geschieht. Drucken in eine PDF-Datei funktioniert ganz ohne Drucker.

### Wie ändere ich, wo Screenshots oder Bildschirmaufnahmen gespeichert werden?

Gespeicherte Screenshots landen standardmäßig in `~/Pictures/Screenshots`. Um ein anderes Verzeichnis zu verwenden, füge dies zu einer Datei unter `~/.config/uwsm/env.d/` (wie `~/.config/uwsm/env.d/capture`) hinzu:

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Dasselbe kannst du für Bildschirmaufnahmen mit `OMARCHY_SCREENRECORD_DIR` tun.

Omasnap erstellt sein Screenshot-Verzeichnis automatisch. Erstelle das Verzeichnis für Bildschirmaufnahmen selbst, starte dann Omarchy neu, damit eine der beiden Umgebungsänderungen wirksam wird.

### Wie bekomme ich die Lautsprecher + Webcam an meinem Apple Studio Display zum Laufen?

Man sollte meinen, dass alles einfach funktionieren sollte, wenn man USB C einsteckt, aber leider ist das nicht der Fall. Die Lösung, die ich gefunden habe, damit es zuverlässig funktioniert, ist [das WJESOG DisplayPort + USB-A => USB-C-Kabel](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) zu verwenden. Dann funktionieren Lautsprecher und Webcam wie am Schnürchen.

Denke daran, dass du in Omarchy eine integrierte Helligkeitssteuerung für die Apple Displays (sowohl Studio als auch XDR) mit den regulären Helligkeitstasten der Tastatur hast.

### Wie werde ich all die zusätzliche Software los?

Wenn du Programme wie Obsidian oder LibreOffice oder irgendwelchen anderen vorinstallierten Kram nicht willst, kannst du ihn ganz einfach entfernen.

Führe _Remove > Package_ aus, um jedes installierte Paket zu sehen. Dann kannst du jedes Paket, das du entfernen möchtest, mit tab auswählen und mit return beginnen, alles Ausgewählte zu entfernen.

Und du kannst _Remove > Web App_ aus dem Omarchy-Menü verwenden, um jede der vorinstallierten Web-Apps zu entfernen, die du nicht willst.

Oder führe _Remove > Preinstalls_ aus, um alle vorinstallierten Extras — Web-Apps, TUIs und optionale Anwendungen — in einem Rutsch rauszuwerfen. Die Hotkeys, die sie gestartet haben, verschwinden mit ihnen, sodass dir eine saubere Ausgangslage von Bindings bleibt, die du in `~/.config/hypr/bindings.lua` mit deinen eigenen füllen kannst.

---

Bei Fehlern und kaputten Stellen siehe [den Abschnitt zur Fehlerbehebung](45-troubleshooting.md).
