# FAQ

Kurze Antworten auf die Fragen, die Leute in ihren ersten Wochen stellen, mit einem Link zum Kapitel, in dem die ganze Geschichte steht. Wenn etwas eher kaputt als unbekannt ist, siehe [Fehlerbehebung](50-troubleshooting.md).

## Erster Tag

### Wie öffne ich das Menü oder starte eine App?

Drücke `Super + Space`. Damit öffnest du das Omarchy-Menü, das auch der App-Launcher ist: Tippe einfach den Namen einer App ein und drücke `Enter`. `Super + Alt + Space` zeigt jede App als Raster. Siehe [Fenster und Workspaces](08-navigation.md).

### Wie schließe ich ein Fenster?

`Super + W`. Siehe [Fenster und Workspaces](08-navigation.md) fürs Verschieben, Ändern der Größe und alles Weitere.

### Wie sehe ich alle Hotkeys?

`Super + K` zeigt alle wichtigen direkt auf dem Bildschirm. Siehe [Hotkeys](10-hotkeys.md) für die vollständige Referenz.

### Wie installiere ich eine App?

Wähle _Install > Package_ im Omarchy-Menü und tippe ihren Namen ein. Wenn sie dort nicht zu finden ist, versuche _Install > AUR_. Siehe [Software installieren und entfernen](17-other-packages.md).

### Wie werde ich die ganze zusätzliche Software los?

Wenn du Programme wie Obsidian oder LibreOffice oder irgendeinen anderen vorinstallierten Kram nicht willst, kannst du ihn ganz einfach entfernen:

- **Ein Paket nach dem anderen:** Führe _Remove > Package_ aus, um jedes installierte Paket zu sehen. Wähle mit `Tab` alle aus, die du entfernen möchtest, und entferne dann alles Ausgewählte mit `Return`.
- **Web-Apps:** Verwende _Remove > Web App_, um alle vorinstallierten Web-Apps zu entfernen, die du nicht willst.
- **Alles auf einmal:** Führe _Remove > Preinstalls_ aus, um alle vorinstallierten Extras (Web-Apps, TUIs und optionale Anwendungen) in einem Rutsch rauszuwerfen. Die Hotkeys, die sie gestartet haben, verschwinden mit ihnen, sodass du mit einer sauberen Tafel von Tastenkombinationen zurückbleibst, die du unter _Setup > Keyboard > Keybindings_ mit deinen eigenen füllen kannst.

### Wie mache ich ein Update rückgängig, das schiefgelaufen ist?

Starte wieder in den Snapshot, den Omarchy vor dem Update erstellt hat. Siehe [System-Snapshots](48-system-snapshots.md).

### Wie ändere ich mein Passwort?

_Update > Password_ im Omarchy-Menü ändert dein Login-Passwort und das Festplattenpasswort zusammen. Siehe [Sicherheit](49-security.md#changing-your-passwords).

### Wie betreibe ich Omarchy neben Windows?

Siehe [Dual Boot mit Windows](04-dual-boot-install.md). Um Windows stattdessen innerhalb von Omarchy auszuführen, siehe [Windows VM](24-windows-vm.md).

## Tastatur, Uhr und Region

### Wie wechsle ich zwischen Tastaturlayouts?

Wähle die gewünschten Layouts unter _Setup > Keyboard > Layouts_ im Omarchy-Menü, drücke dann `Super + I`, um durch sie durchzuwechseln, und `Super + Shift + I`, um zurückzugehen. Die obere Leiste zeigt dein aktuelles Layout an, sobald du mehr als eines hast, und du kannst auch darauf klicken, um zu wechseln. Siehe [Tastatur, Maus, Trackpad](35-keyboard-mouse-trackpad.md).

### Wie ändere ich das Uhrformat auf 12 Stunden?

Rechtsklicke auf die Uhr in der oberen Leiste, um durch die gängigen Formate zu wechseln, einschließlich der 12-Stunden-Formate. Du kannst das Format auch direkt festlegen:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Das zeigt Sonntag 10:55 AM an.

### Wie ändere ich meine Zeitzone?

Führe _Setup > Region > Timezone_ im Omarchy-Menü aus und wähle aus der Liste. Wenn du reist, bemerkt Omarchy, dass die lokale Zeit anders ist, und bietet an zu wechseln. Wenn die Zeitzone stimmt, aber die Uhr selbst abgedriftet ist, startet _Update > Time_ die Zeitsynchronisierung für dich neu.

## Netzwerk und Festplatten

### Wie ändere ich meinen DNS, teile mein Wi-Fi oder prüfe meine Verbindungsgeschwindigkeit?

DNS findest du unter _Setup > Network > DNS_, _Setup > Network > QR Code_ zeigt einen Code, den ein Telefon scannen kann, um sich mit deinem Wi-Fi zu verbinden, und _Trigger > Speed Test > Network_ misst deine Verbindung. Siehe [Netzwerk](36-networking.md).

### Wie prüfe ich, wie schnell meine Festplatte ist?

_Trigger > Speed Test > Disk_ misst die aktuelle Lese- und Schreibgeschwindigkeit auf deinem Laufwerk, oder `omarchy disk speedtest` aus dem Terminal.

## Drucker und Bildschirme

### Wie füge ich einen Drucker hinzu?

Das Drucken ist sofort eingerichtet und läuft, aber Drucker im Netzwerk tauchen nicht von selbst auf, also fügst du jeden selbst hinzu:

1. Öffne _Print Settings_ aus dem App-Raster (`Super + Alt + Space`).
2. Wähle _Add_ und gib ihm einen Moment Zeit zum Suchen. Ein über USB angeschlossener Drucker und die meisten Netzwerkdrucker werden für dich gefunden.
3. Wenn deiner nicht in der Liste ist, wähle _Network Printer > Internet Printing Protocol (ipp)_ und gib seine Adresse ein. Das eigene Display des Druckers oder seine Webseite verrät dir, was das ist, normalerweise etwas wie `192.168.1.50` mit einer Warteschlange von `ipp/print`.
4. Wähle _Forward_ und nimm einen Treiber. Ein moderner Drucker funktioniert am besten mit dem treiberlosen Profil _IPP Everywhere_, und ein älterer möchte den eigenen Treiber des Modells.

Rechtsklicke auf einen Drucker und wähle _Set as Default_, um festzulegen, welchen deine Apps zuerst verwenden, und _Properties_, um Papiergröße, Duplex und Qualität festzulegen.

Das Drucken in eine PDF-Datei funktioniert ganz ohne Drucker.

### Wie bekomme ich die Lautsprecher + Webcam an meinem Apple Studio Display zum Laufen?

Man sollte meinen, das alles funktioniert einfach per USB-C, aber leider ist das nicht der Fall. Die Lösung, die ich gefunden habe, damit es zuverlässig funktioniert, ist [das WJESOG DisplayPort + USB-A => USB-C-Kabel](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Dann funktionieren Lautsprecher und Webcam wunderbar.

Die Helligkeitssteuerung für Apple-Displays (sowohl Studio als auch XDR) ist eingebaut, über die normalen Tastatur-Helligkeitstasten. Siehe [Monitore](34-monitors.md#apple-displays).

## Dateien

### Wie ändere ich, wo Screenshots oder Bildschirmaufnahmen gespeichert werden?

Screenshots werden standardmäßig in `~/Pictures/Screenshots` gespeichert. Um ein anderes Verzeichnis zu verwenden, füge dies zu einer Datei unter `~/.config/uwsm/env.d/` (wie `~/.config/uwsm/env.d/capture`) hinzu:

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Dasselbe kannst du für Bildschirmaufnahmen mit `OMARCHY_SCREENRECORD_DIR` machen.

Omasnap, das Screenshot-Tool, erstellt sein Screenshot-Verzeichnis automatisch. Erstelle das Verzeichnis für Bildschirmaufnahmen selbst und starte dann Omarchy neu, damit eine der beiden Änderungen wirksam wird.
