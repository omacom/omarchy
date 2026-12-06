# FAQ

Kurze Antworten auf die Fragen, die Leute in ihren ersten Wochen stellen, mit einem Link zu dem Kapitel, das die ganze Geschichte enthält. Wenn etwas kaputt ist und nicht nur unbekannt, siehe [Fehlerbehebung](50-troubleshooting.md).

## Erster Tag

### Wie öffne ich das Menü oder starte eine App?

Drücke `Super + Space`. Das öffnet das Omarchy-Menü, das auch der App-Launcher ist: Tippe einfach den Namen einer App ein und drücke `Enter`. `Super + Alt + Space` zeigt jede App als Raster. Siehe [Fenster und Arbeitsbereiche](08-navigation.md).

### Wie schließe ich ein Fenster?

`Super + W`. Siehe [Fenster und Arbeitsbereiche](08-navigation.md) zum Verschieben, Ändern der Größe und allem anderen.

### Wie sehe ich alle Hotkeys?

`Super + K` zeigt alle wichtigsten auf dem Bildschirm. Siehe [Hotkeys](10-hotkeys.md) für die vollständige Referenz.

### Wie installiere ich eine App?

Wähle _Installieren > Paket_ im Omarchy-Menü und tippe ihren Namen ein. Wenn sie nicht da ist, versuche _Installieren > AUR_. Siehe [Software installieren und entfernen](17-other-packages.md).

### Wie werde ich all die zusätzliche Software los?

Wenn du Programme wie Obsidian oder LibreOffice oder irgendwelches andere vorinstallierte Zeug nicht willst, kannst du es ganz einfach entfernen:

- **Ein Paket nach dem anderen:** Führe _Entfernen > Paket_ aus, um jedes installierte Paket zu sehen. Wähle alle, die du entfernen möchtest, mit `Tab` aus, dann entferne alles Ausgewählte mit `Return`.
- **Web-Apps:** Verwende _Entfernen > Web-App_, um jede der vorinstallierten Web-Apps zu entfernen, die du nicht willst.
- **Alles auf einmal:** Führe _Entfernen > Vorinstallierte_ aus, um alle vorinstallierten Extras (Web-Apps, TUIs und optionale Anwendungen) in einem Durchgang zu entfernen. Die Hotkeys, die sie gestartet haben, verschwinden mit ihnen, sodass du eine saubere Ausgangsbasis von Tastenbelegungen hast, die du unter _Einrichtung > Tastatur > Tastenbelegungen_ mit deinen eigenen füllen kannst.

### Wie mache ich ein Update rückgängig, das schiefgelaufen ist?

Starte zurück in den Snapshot, den Omarchy vor dem Update erstellt hat. Siehe [System-Snapshots](48-system-snapshots.md).

### Wie ändere ich mein Passwort?

_Aktualisieren > Passwort_ im Omarchy-Menü ändert dein Login-Passwort und das Laufwerk-Passwort zusammen. Siehe [Sicherheit](49-security.md#changing-your-passwords).

### Wie betreibe ich Omarchy neben Windows?

Siehe [Dual-Boot mit Windows](04-dual-boot-install.md). Um stattdessen Windows innerhalb von Omarchy zu betreiben, siehe [Windows VM](24-windows-vm.md).

## Tastatur, Uhr und Region

### Wie wechsle ich zwischen Tastaturlayouts?

Wähle die gewünschten Layouts unter _Einrichtung > Tastatur > Tastatureingaben_ im Omarchy-Menü, drücke dann `Super + I`, um durch sie zu wechseln, und `Super + Shift + I`, um zurückzugehen. Die obere Leiste zeigt dein aktuelles Layout, sobald du mehr als eines hast, und du kannst auch darauf klicken, um zu wechseln. Siehe [Tastatur, Maus, Trackpad](35-keyboard-mouse-trackpad.md).

### Wie ändere ich das Uhrformat auf 12 Stunden?

Klicke mit der rechten Maustaste auf die Uhr in der oberen Leiste, um durch die gängigen Formate zu wechseln, einschließlich der 12-Stunden-Formate. Du kannst das Format auch direkt festlegen:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Damit wird Sonntag 10:55 AM angezeigt.

### Wie ändere ich meine Zeitzone?

Führe _Einrichtung > Region > Zeitzone_ im Omarchy-Menü aus und wähle aus der Liste. Wenn die Zeitzone stimmt, die Uhr selbst aber abgedriftet ist, startet _Aktualisieren > Zeit_ die Zeitsynchronisierung für dich neu.

## Netzwerk und Laufwerke

### Wie ändere ich meinen DNS, teile mein Wi-Fi oder prüfe meine Verbindungsgeschwindigkeit?

DNS steht unter _Einrichtung > Netzwerk > DNS_, _Einrichtung > Netzwerk > QR Code_ zeigt einen Code, den ein Telefon scannen kann, um sich mit deinem Wi-Fi zu verbinden, und _Auslöser > Geschwindigkeitstest > Netzwerk-Geschwindigkeitstest_ misst deine Verbindung. Siehe [Netzwerk](36-networking.md).

### Wie prüfe ich, wie schnell mein Laufwerk ist?

_Auslöser > Geschwindigkeitstest > Laufwerk-Geschwindigkeitstest_ misst die Live-Lese- und Schreibgeschwindigkeit auf deinem Laufwerk, oder `omarchy disk speedtest` aus dem Terminal.

## Drucker und Displays

### Wie füge ich einen Drucker hinzu?

Drucken ist sofort eingerichtet und läuft, aber Drucker im Netzwerk erscheinen nicht von allein, also fügst du jeden selbst hinzu:

1. Öffne _Druckeinstellungen_ aus dem App-Raster (`Super + Alt + Space`).
2. Wähle _Hinzufügen_ und gib ihm einen Moment zum Suchen. Ein über USB angeschlossener Drucker und die meisten Netzwerkdrucker werden für dich gefunden.
3. Wenn deiner nicht in der Liste ist, wähle _Netzwerkdrucker > Internet Printing Protocol (ipp)_ und gib seine Adresse ein. Das Display des Druckers selbst oder seine Webseite verrät dir, wie sie lautet, meist so etwas wie `192.168.1.50` mit einer Warteschlange von `ipp/print`.
4. Wähle _Weiter_ und wähle einen Treiber. Ein moderner Drucker arbeitet am besten mit dem treiberlosen Profil _IPP Everywhere_, und ein älterer möchte den eigenen Treiber des Modells.

Klicke mit der rechten Maustaste auf einen Drucker und wähle _Als Standard festlegen_, um zu bestimmen, welchen deine Apps zuerst verwenden, und _Eigenschaften_, um Papierformat, Duplex und Qualität festzulegen.

In eine PDF-Datei zu drucken funktioniert auch ganz ohne Drucker.

### Wie bekomme ich die Lautsprecher + Webcam an meinem Apple Studio Display zum Laufen?

Man sollte meinen, dass alles einfach durch Einstecken von USB-C funktioniert, aber leider ist das nicht der Fall. Die Lösung, die ich gefunden habe, damit es zuverlässig funktioniert, ist, [das WJESOG DisplayPort + USB-A => USB-C-Kabel](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) zu verwenden. Dann funktionieren Lautsprecher und Webcam wie am Schnürchen.

Die Helligkeitssteuerung für Apple-Displays (sowohl Studio als auch XDR) ist eingebaut, über die normalen Helligkeitstasten der Tastatur. Siehe [Monitore](34-monitors.md#apple-displays).

## Dateien

### Wie ändere ich, wo Screenshots oder Bildschirmaufnahmen gespeichert werden?

Gespeicherte Screenshots landen standardmäßig in `~/Pictures/Screenshots`. Um ein anderes Verzeichnis zu verwenden, füge dies zu einer Datei unter `~/.config/uwsm/env.d/` hinzu (wie `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Dasselbe kannst du für Bildschirmaufnahmen mit `OMARCHY_SCREENRECORD_DIR` tun.

Omasnap, das Screenshot-Tool, erstellt sein Screenshot-Verzeichnis automatisch. Erstelle das Verzeichnis für Bildschirmaufnahmen selbst, starte dann Omarchy neu, damit eine der beiden Änderungen wirksam wird.
