# FAQ

Kurze Antworten auf die Fragen, die Leute in ihren ersten Wochen stellen, mit einem Link zum Kapitel mit der vollständigen Geschichte. Wenn etwas eher kaputt als unbekannt ist, siehe [Fehlerbehebung](50-troubleshooting.md).

## Erster Tag

### Wie öffne ich das Menü oder starte eine App?

Drücke `Super + Space`. Damit öffnest du das Omarchy-Menü, das auch der App-Launcher ist: Tippe einfach den Namen einer App ein und drücke `Enter`. `Super + Alt + Space` zeigt alle Apps als Raster. Siehe [Fenster und Workspaces](08-navigation.md).

### Wie schließe ich ein Fenster?

`Super + W`. Siehe [Fenster und Workspaces](08-navigation.md) zum Verschieben, Ändern der Größe und allem Übrigen.

### Wie sehe ich alle Hotkeys?

`Super + K` zeigt alle wichtigen auf dem Bildschirm. Die vollständige Referenz findest du unter [Hotkeys](10-hotkeys.md).

### Wie installiere ich eine App?

Wähle _Install > Package_ im Omarchy-Menü und tippe ihren Namen ein. Wenn sie dort nicht zu finden ist, versuche es mit _Install > AUR_. Siehe [Software installieren und entfernen](17-other-packages.md).

### Wie werde ich die ganze zusätzliche Software los?

Wenn du Programme wie Obsidian oder LibreOffice oder den anderen vorinstallierten Kram nicht willst, kannst du ihn ganz einfach entfernen:

- **Ein Paket nach dem anderen:** Führe _Remove > Package_ aus, um jedes installierte Paket zu sehen. Wähle alle, die du entfernen möchtest, mit `Tab` aus und entferne dann alles Ausgewählte mit `Return`.
- **Web-Apps:** Nutze _Remove > Web App_, um alle vorinstallierten Web-Apps zu entfernen, die du nicht willst.
- **Alles auf einmal:** Führe _Remove > Preinstalls_ aus, um alle vorinstallierten Extras (Web-Apps, TUIs und optionale Anwendungen) in einem Durchgang zu entfernen. Die Hotkeys, mit denen sie gestartet wurden, verschwinden mit ihnen, sodass dir eine saubere Ausgangslage an Belegungen bleibt, die du unter _Setup > Keyboard > Keybindings_ mit deinen eigenen füllen kannst.

### Wie mache ich ein Update rückgängig, das schiefgelaufen ist?

Boote zurück in den Snapshot, den Omarchy vor dem Update erstellt hat. Siehe [System-Snapshots](48-system-snapshots.md).

### Wie ändere ich mein Passwort?

_Update > Password_ im Omarchy-Menü ändert dein Login-Passwort und das Festplattenpasswort zusammen. Siehe [Sicherheit](49-security.md#changing-your-passwords).

### Wie lasse ich Omarchy neben Windows laufen?

Siehe [Dual Boot mit Windows](04-dual-boot-install.md). Um Windows stattdessen innerhalb von Omarchy laufen zu lassen, siehe [Windows VM](24-windows-vm.md).

## Tastatur, Uhr und Region

### Wie wechsle ich zwischen Tastaturlayouts?

Wähle die gewünschten Layouts unter _Setup > Keyboard > Layouts_ im Omarchy-Menü, drücke dann `Super + I`, um durch sie zu wechseln, und `Super + Shift + I`, um zurück zu gehen. Die obere Leiste zeigt dein aktuelles Layout, sobald du mehr als eines hast, und du kannst auch darauf klicken, um zu wechseln. Siehe [Tastatur, Maus, Trackpad](35-keyboard-mouse-trackpad.md).

### Wie ändere ich das Uhrformat auf 12-Stunden?

Klicke mit der rechten Maustaste auf die Uhr in der oberen Leiste, um durch die gängigen Formate zu wechseln, einschließlich der 12-Stunden-Formate. Du kannst das Format auch direkt setzen:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Das zeigt Sonntag 10:55 AM an.

### Wie ändere ich meine Zeitzone?

Führe _Setup > Region > Timezone_ im Omarchy-Menü aus und wähle aus der Liste. Wenn die Zeitzone stimmt, aber die Uhr selbst abgewichen ist, startet _Update > Time_ die Zeitsynchronisierung für dich neu.

## Netzwerk und Festplatten

### Wie ändere ich meinen DNS, teile mein Wi-Fi oder prüfe meine Verbindungsgeschwindigkeit?

DNS findest du unter _Setup > Network > DNS_, _Setup > Network > QR Code_ zeigt einen Code, den ein Telefon scannen kann, um sich mit deinem Wi-Fi zu verbinden, und _Trigger > Speed Test > Network_ misst deine Verbindung. Siehe [Netzwerk](36-networking.md).

### Wie prüfe ich, wie schnell meine Festplatte ist?

_Trigger > Speed Test > Disk_ misst die Live-Lese- und Schreibgeschwindigkeit deines Laufwerks, oder `omarchy disk speedtest` im Terminal.

## Drucker und Displays

### Wie füge ich einen Drucker hinzu?

Drucken ist eingerichtet und läuft sofort, aber Drucker im Netzwerk erscheinen nicht von allein, also fügst du jeden selbst hinzu:

1. Öffne _Print Settings_ aus dem App-Raster (`Super + Alt + Space`).
2. Wähle _Add_ und gib ihm einen Moment zum Suchen. Ein über USB angeschlossener Drucker und die meisten Netzwerkdrucker werden für dich gefunden.
3. Wenn deiner nicht in der Liste ist, wähle _Network Printer > Internet Printing Protocol (ipp)_ und gib seine Adresse ein. Das Display des Druckers selbst oder seine Webseite verrät dir, was das ist, normalerweise etwas wie `192.168.1.50` mit einer Warteschlange von `ipp/print`.
4. Wähle _Forward_ und nimm einen Treiber. Ein moderner Drucker funktioniert am besten mit dem treiberlosen Profil _IPP Everywhere_, und ein älterer will den eigenen Treiber des Modells.

Klicke mit der rechten Maustaste auf einen Drucker und wähle _Set as Default_, um auszuwählen, welchen deine Apps zuerst verwenden, und _Properties_, um Papiergröße, Duplex und Qualität einzustellen.

In eine PDF-Datei zu drucken funktioniert ganz ohne Drucker.

### Wie bekomme ich die Lautsprecher + Webcam an meinem Apple Studio Display zum Laufen?

Man sollte meinen, dass alles einfach durch Einstecken von USB-C funktionieren sollte, aber leider ist das nicht der Fall. Die Lösung, die ich gefunden habe, damit es zuverlässig funktioniert, ist [das WJESOG DisplayPort + USB-A => USB-C-Kabel](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Dann funktionieren Lautsprecher und Webcam wie ein Traum.

Die Helligkeitssteuerung für Apple-Displays (sowohl Studio als auch XDR) ist eingebaut, über die normalen Helligkeitstasten der Tastatur. Siehe [Monitore](34-monitors.md#apple-displays).

## Dateien

### Wie ändere ich, wo Screenshots oder Bildschirmaufnahmen gespeichert werden?

Gespeicherte Screenshots landen standardmäßig in `~/Pictures/Screenshots`. Um ein anderes Verzeichnis zu verwenden, füge dies zu einer Datei unter `~/.config/uwsm/env.d/` hinzu (wie `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Dasselbe kannst du für Bildschirmaufnahmen mit `OMARCHY_SCREENRECORD_DIR` tun.

Omasnap, das Screenshot-Tool, erstellt sein Screenshot-Verzeichnis automatisch. Erstelle das Verzeichnis für Bildschirmaufnahmen selbst und starte dann Omarchy neu, damit eine der beiden Änderungen wirksam wird.
