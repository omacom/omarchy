# Mac-Unterstützung

Omarchy läuft auf beiden Arten von Mac, aber die beiden Installationen haben wenig gemeinsam:

- **[Apple Silicon Macs](#omarchy-for-apple-silicon)** (M1, M2, M3 und das MacBook Neo) installieren von macOS aus, und Omarchy lebt neben macOS.
- **[Intel Macs](#intel-macs)** installieren von einem USB-Stick wie ein PC, und Omarchy ersetzt macOS.

Hast du einen Hinweis zu Omarchy Mac erhalten? Gehe zu [Von Omarchy Mac kommend](#coming-from-omarchy-mac).

## Omarchy für Apple Silicon

Omarchy für Apple Silicon ist eine offizielle Omacom-Lösung. Es wird neben macOS installiert, und du wählst beim Start deines Mac zwischen den beiden.

Es läuft auf diesen Macs:

| Mac | Chips |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 und neuere Macs werden noch nicht unterstützt. Die M4-Unterstützung wird im Edge-Channel getestet und kommt als Nächstes. Der Installer prüft deinen Mac, bevor er etwas ändert.

Auf jedem Apple Silicon Mac, einschließlich M4 und neuer, kannst du Omarchy in einer virtuellen Maschine mit [Try Omarchy](https://github.com/omacom/try-omarchy) ausführen.

### Was du brauchst

- macOS 15 Sequoia oder neuer, und ein Administratorkonto
- Freien Speicherplatz für Omarchy. Der Installer schlägt eine Größe vor und lässt dich diese ändern.
- Ein Backup deines Mac, Strom und eine Internetverbindung. Die Installation lädt mehrere Gigabyte herunter.

### Installation

Du installierst von macOS aus. macOS bleibt auf der Festplatte und es ist kein USB-Laufwerk nötig.

1. Hole dir den Omarchy Installer. Entweder installiere ihn mit [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Oder lade ihn von [omarchy.org](https://omarchy.org/#install) herunter und öffne ihn.

2. Führe den Installer aus. Er prüft deinen Mac, zeigt dir den Plan und schafft Platz für Omarchy, indem er die macOS-Partition verkleinert.
3. Wenn die erste Phase abgeschlossen ist, schließe die Einrichtung in macOS Recovery ab, während dich der Installer hindurchführt: Fahre herunter, halte die Einschalttaste gedrückt, bis "Loading startup options" erscheint, wähle Omarchy und folge den Schritten.
4. Wähle beim ersten Start das Passwort, das die Festplatte von Omarchy verschlüsselt. Es gibt keinen Wiederherstellungsschlüssel: Wenn du das Passwort vergisst, können deine Omarchy-Dateien nicht wiederhergestellt werden.

### Zwischen Omarchy und macOS wechseln

Fahre herunter, halte dann die Einschalttaste gedrückt, bis die Startoptionen erscheinen, und wähle eine aus.

### Gut zu wissen

- Bei M1- und M2-MacBooks weckst du den Rechner durch Öffnen des Deckels oder Drücken der Einschalttaste aus dem Ruhezustand auf.
- Neue Installationen starten auf dem Edge-[Channel](47-updates.md#four-channels). Es gibt einen Stable-Channel wie auf jedem anderen Omarchy-Rechner: Wechsle unter _Update > Channel_ im Omarchy-Menü.
- Hibernation und Secure Boot sind auf Apple Silicon Macs nicht verfügbar.
- Fragen oder Probleme: Frage im [Discord](https://discord.gg/tXFUdasqhY).

Das [README des Installers](https://github.com/omacom/omarchy-mac-installer#readme) behandelt Release-Channels, das Aktualisieren des Installers und das Entfernen von Omarchy.

## Intel Macs

In einem einfachen Test gewann ein MacBook Pro von 2019 allein durch die Installation von Omarchy 36 % an Leistung.

![Dieselbe Testsuite, die unter macOS in 396 Sekunden und unter Omarchy in 253 Sekunden fertig wird](images/macbook-omarchy.webp)

Auf einem Intel Mac muss Omarchy das **einzige** installierte OS sein. Während der Installation wird das Laufwerk gelöscht und macOS ist danach nicht mehr bootfähig. Du kannst macOS später bei Bedarf trotzdem über Internet Recovery wiederherstellen.

### Auf einem Intel Mac installieren

Lies zuerst [Omarchy installieren](02-getting-started.md) und halte deinen USB-Stick mit der x86 ISO bereit. Dann gibt es zwei Mac-spezifische Teile: den Mac vom USB booten lassen und vom Stick starten.

#### 1. Secure Boot deaktivieren

Secure Boot von Apple muss aus sein, um sowohl den USB-Stick als auch Omarchy selbst zu booten:

1. Schalte deinen Mac aus.
2. Schalte ihn ein und halte _sofort_ `Cmd + R` gedrückt, bis du den Ladebildschirm erscheinen siehst.
3. Wähle deinen Benutzer und gib dein Passwort ein, falls du dazu aufgefordert wirst.
4. Wähle auf dem Wiederherstellungsbildschirm _Utilities > Startup Security Utility_ aus der Menüleiste.
5. Gib dein Passwort ein, wenn du zur Authentifizierung aufgefordert wirst.
6. Wähle **No Security** aus den Secure Boot-Optionen.
7. Wähle **Allow booting from external or removable media** aus den External Boot-Optionen.

#### 2. Die Installation starten

1. Stecke den USB-Stick ein.
2. Starte deinen Mac neu und halte _sofort_ `Option` gedrückt, bis du einen Bildschirm mit Boot-Geräten siehst.
3. Wähle das orangefarbene EFI Boot-Gerät.
4. Fahre mit der [normalen Installation](02-getting-started.md) fort.

Der Installer erkennt Mac-Hardware und wendet die benötigten Fixes automatisch an:

- Broadcom Wi-Fi-Treiber und -Firmware.
- Der FaceTime HD-Kameratreiber auf Rechnern mit einem Broadcom 1570. Seine Firmware wird von Apple heruntergeladen, sobald der Mac online ist, da der Installer offline arbeitet.
- Der SPI-Tastaturtreiber auf den MacBook-Modellen, die ihn benötigen, und ein NVMe-Suspend-Fix für dieselben Modelle.

### Welche Intel Macs funktionieren, und wie gut

Was funktioniert, hängt hauptsächlich davon ab, welchen Apple-Sicherheitschip der Mac hat.

| Mac | Modell | Chip | Was dich erwartet |
| --- | --- | --- | --- |
| MacBook Pro 13-Zoll (2016, zwei Thunderbolt 3-Anschlüsse) | A1706 | T1 | Touch Bar und Sound funktionieren nicht |
| MacBook Pro 13-Zoll (2016, vier Thunderbolt 3-Anschlüsse) | A1708 | T1 | Touch Bar und Sound funktionieren nicht |
| MacBook Pro 15-Zoll (2016) | A1707 | T1 | Touch Bar und Sound funktionieren nicht |
| iMac (Retina 5K, 27-Zoll, 2017) | A1419 | Keiner | Siehe [unten](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Wird automatisch eingerichtet |
| MacBook Pro 13-Zoll (2018, vier Thunderbolt 3-Anschlüsse) | A1989 | T2 | Wird automatisch eingerichtet |
| MacBook Pro 15-Zoll (2018) | A1990 | T2 | Wird automatisch eingerichtet |
| MacBook Air (Retina, 13-Zoll, 2018) | A1932 | T2 | Wird automatisch eingerichtet |
| Mac mini (2018) | A1998 | T2 | Wird automatisch eingerichtet |
| MacBook Pro 13-Zoll (2019, zwei Thunderbolt 3-Anschlüsse) | A2159 | T2 | Wird automatisch eingerichtet |
| MacBook Pro 13-Zoll (2019, vier Thunderbolt 3-Anschlüsse) | A2178 | T2 | Wird automatisch eingerichtet |
| MacBook Pro 15-Zoll (2019) | A1990 | T2 | Wird automatisch eingerichtet |
| iMac (Retina 5K, 27-Zoll, 2020) | A2115 (iMac20,1 und iMac20,2) | T2 | Wird automatisch eingerichtet |
| MacBook Pro 13-Zoll (2020, zwei Thunderbolt 3-Anschlüsse) | A2265 | T2 | Wird automatisch eingerichtet |
| MacBook Pro 15-Zoll (2020) | A1990 | T2 | Wird automatisch eingerichtet |

Der T1-Chip wurde nur in den MacBook Pro-Modellen der ersten Generation mit Touch Bar ab Ende 2016 verwendet. Der T2-Chip folgte 2017 und blieb bis zum Wechsel zu Apple Silicon im Jahr 2020.

Auf T2-Modellen richtet der Installer automatisch den gepatchten `linux-t2`-Kernel, die T2-Audiokonfiguration, Apples Broadcom Wi-Fi/Bluetooth-Firmware und die Lüftersteuerung über `t2fanrd` ein. Die Touch Bar läuft mit der im Kernel integrierten Unterstützung im Boot Camp-Stil.

Die Community arbeitet ständig an den verbleibenden Lücken, also schaue, wenn eine für dich ein Problem ist, in #omarchy-on-other im [Discord](https://discord.gg/tXFUdasqhY) vorbei und sieh nach, ob es einen aktuellen Fix gibt.

#### iMac Retina 5K (2017)

Der 27-Zoll iMac von 2017 hat keinen T2-Chip, daher richtet ihn der Installer wie die anderen Intel Macs ein. Er hat diese bekannten Probleme:

- Das Display läuft nicht mit seiner nativen Auflösung von 5120×2880: Das Panel besteht aus zwei Kacheln, und der Standardtreiber aktiviert nur eine.
- Sound funktioniert nicht.
- Die Helligkeitssteuerung hat keine Wirkung.
- Der Ruhezustand lässt den Rechner hängen, und nur ein Aus- und Wiedereinschalten stellt ihn wieder her.

Ein Community-Patcher für dieses Modell behebt Display, Sound und Helligkeit: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Die FaceTime HD-Kamera

Zwei Dinge, die du über die eingebaute Kamera auf Intel Macs wissen solltest:

**Sie funktioniert erst, wenn der Mac online war.** Die Firmware der Kamera wird von Apple heruntergeladen. Der Download startet beim Booten und wird alle 15 Minuten erneut versucht, solange das Netzwerk das Problem ist; wenn sich Apples Datei geändert hat, stoppt er und wartet auf ein Omarchy-Update. Wenn die Kamera nicht erscheint:

| Befehl | Was er macht |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Sagt, warum der Download fehlgeschlagen ist |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Versucht den Download erneut |

Wenn der Download abgeschlossen ist, die Kamera aber immer noch nicht da ist, starte neu, um den Treiber zu laden.

**Schließe Kamera-Apps, bevor du in den Ruhezustand wechselst.** Der Kameratreiber lässt den Rechner einfrieren, wenn er geladen ist, wenn der Mac in den Ruhezustand wechselt, daher entlädt Omarchy ihn zuerst, und er kann nicht entladen werden, solange eine App die Kamera geöffnet hat. In diesem Fall wird der Ruhezustand mit einer Benachrichtigung abgebrochen, die die App nennt: Schließe sie und wechsle erneut in den Ruhezustand. Das schließt das automatische Wechseln in den Ruhezustand bei kritischem Akkustand und Suspend-then-Hibernate ein, das abgelehnt wird, bevor es suspendiert. Gewöhnliches Suspend wird vom Treiber selbst abgelehnt, solange die Kamera geöffnet ist, ohne eine Benachrichtigung.

## Von Omarchy Mac kommend

Omarchy Mac, das frühere Omarchy für Apple Silicon Macs, ist jetzt Teil von Omarchy für Apple Silicon, und jeder Mac, auf dem es lief, wird unterstützt. Deine aktuelle Installation läuft weiter, und ihre Systempakete werden weiterhin aktualisiert, aber sie erhält keine Omarchy-Updates mehr.

Es gibt keine Frist und kein In-Place-Upgrade: Du sicherst, entfernst die alte Installation, installierst frisch und stellst wieder her. Die Schritte 2 bis 5 finden in macOS statt, also öffne diese Seite auf deinem Telefon, bevor du neu startest.

1. **Sichere von Omarchy aus, außerhalb des Mac.** Das Entfernen der alten Installation löscht sie, und macOS kann die Omarchy-Festplatte nicht lesen. Kopiere deinen Home-Ordner auf ein externes Laufwerk oder einen anderen Computer, einschließlich SSH- und GPG-Schlüssel, Browserprofile und nicht gepushter Arbeit. Speichere deine Paketliste mit `pacman -Qqe > ~/packages.txt`. Sichere auch macOS, da sowohl das Entfernen als auch das Installieren seine Festplatte in der Größe ändern.
2. **Starte deinen Mac in macOS.** Fahre herunter, halte die Einschalttaste gedrückt, bis die Startoptionen erscheinen, und wähle macOS.
3. **Installiere den Omarchy Installer**, wie unter [Installation](#installing) gezeigt.
4. **Entferne die alte Installation.** Öffne den Omarchy Installer und wähle _Installation > Remove Omarchy_. Er zeigt, was er löschen wird, und gibt den Speicherplatz an macOS zurück. Wenn er deine Installation nicht erkennt, stoppt er, ohne die Festplatte zu ändern. Bitte im [Discord](https://discord.gg/tXFUdasqhY) um Hilfe, anstatt Partitionen von Hand zu löschen, was macOS löschen kann.
5. **Installiere Omarchy für Apple Silicon** mit dem Installer.
6. **Stelle deine Dateien wieder her.** Bringe deine Einstellungen Stück für Stück zurück, anstatt die gesamten `~/.config` über die neuen Standardeinstellungen zu kopieren, da alte Einstellungen diese überschreiben können.
