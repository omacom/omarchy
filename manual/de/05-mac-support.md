# Mac-Unterstützung

Omarchy läuft auf beiden Arten von Mac, aber die beiden Installationen haben wenig gemeinsam:

- **[Apple-Silicon-Macs](#omarchy-for-apple-silicon)** (M1, M2, M3 und das MacBook Neo) installieren von macOS aus, und Omarchy lebt neben macOS.
- **[Intel-Macs](#intel-macs)** installieren von einem USB-Stick wie ein PC, und Omarchy ersetzt macOS.

Hast du eine Meldung zu Omarchy Mac bekommen? Geh zu [Umstieg von Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy für Apple Silicon

Omarchy für Apple Silicon ist eine offizielle Omacom-Lösung. Es installiert neben macOS, und du wählst beim Start deines Mac zwischen den beiden.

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

M4 und neuere Macs werden noch nicht unterstützt. Die M4-Unterstützung wird im Edge-Channel getestet und kommt als Nächstes. Der Installer prüft deinen Mac, bevor er irgendetwas ändert.

Auf jedem Apple-Silicon-Mac, einschließlich M4 und neuer, kannst du Omarchy in einer virtuellen Maschine mit [Try Omarchy](https://github.com/omacom/try-omarchy) ausführen.

### Was du brauchst

- macOS 15 Sequoia oder neuer und ein Administratorkonto
- Freien Speicherplatz für Omarchy. Der Installer schlägt eine Größe vor und lässt dich diese ändern.
- Ein Backup deines Mac, Stromversorgung und eine Internetverbindung. Die Installation lädt mehrere Gigabyte herunter.

### Installieren

Du installierst von macOS aus. macOS bleibt auf der Platte und kein USB-Laufwerk ist nötig.

1. Hol dir den Omarchy Installer. Installiere ihn entweder mit [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Oder lade ihn von [omarchy.org](https://omarchy.org/#install) herunter und öffne ihn.

2. Führe den Installer aus. Er prüft deinen Mac, zeigt dir den Plan und schafft Platz für Omarchy, indem er die macOS-Partition verkleinert.
3. Wenn die erste Phase abgeschlossen ist, schließe die Einrichtung in macOS Recovery ab, während der Installer dich hindurchführt: Fahre herunter, halte die Einschalttaste gedrückt, bis „Loading startup options“ erscheint, wähle Omarchy und folge den Schritten.
4. Wähle beim ersten Start das Passwort, das Omarchys Platte verschlüsselt. Es gibt keinen Wiederherstellungsschlüssel: Wenn du das Passwort vergisst, können deine Omarchy-Dateien nicht wiederhergestellt werden.

### Zwischen Omarchy und macOS wechseln

Fahre herunter, halte dann die Einschalttaste gedrückt, bis die Startoptionen erscheinen, und wähle eine aus.

### Gut zu wissen

- Bei M1- und M2-MacBooks weckst du aus dem Ruhezustand auf, indem du den Deckel öffnest oder die Einschalttaste drückst.
- Neue Installationen starten auf dem Edge-[Channel](47-updates.md#four-channels). Es gibt einen Stable-Channel wie auf jeder anderen Omarchy-Maschine: Wechsle unter _Update > Channel_ im Omarchy-Menü.
- Hibernation und Secure Boot sind auf Apple-Silicon-Macs nicht verfügbar.
- Fragen oder Probleme: Frag im [Discord](https://discord.gg/tXFUdasqhY).

Der [README des Installers](https://github.com/omacom/omarchy-mac-installer#readme) behandelt Release-Channels, das Aktualisieren des Installers und das Entfernen von Omarchy.

## Intel-Macs

In einem einfachen Test gewann ein MacBook Pro von 2019 allein durch die Installation von Omarchy 36 % an Leistung.

![Dieselbe Testsuite, die unter macOS in 396 Sekunden und unter Omarchy in 253 Sekunden fertig wird](images/macbook-omarchy.webp)

Auf einem Intel-Mac muss Omarchy das **einzige** installierte OS sein. Während der Installation wird das Laufwerk gelöscht und macOS ist danach nicht mehr startfähig. Du kannst macOS später bei Bedarf trotzdem über Internet Recovery wiederherstellen.

### Auf einem Intel-Mac installieren

Lies zuerst [Omarchy installieren](02-getting-started.md) und halte deinen USB-Stick mit der x86-ISO bereit. Dann gibt es zwei Mac-spezifische Teile: dem Mac zu erlauben, von USB zu starten, und vom Stick zu starten.

#### 1. Secure Boot deaktivieren

Apples Secure Boot muss aus sein, um sowohl den USB-Stick als auch Omarchy selbst zu starten:

1. Schalte deinen Mac aus.
2. Schalte ihn ein und halte _sofort_ `Cmd + R` gedrückt, bis du siehst, wie der Ladebildschirm erscheint.
3. Wähle deinen Benutzer und gib dein Passwort ein, wenn du dazu aufgefordert wirst.
4. Sobald du im Wiederherstellungsbildschirm bist, wähle _Utilities > Startup Security Utility_ aus der Menüleiste.
5. Gib dein Passwort ein, wenn du zur Authentifizierung aufgefordert wirst.
6. Wähle **No Security** aus den Secure-Boot-Optionen.
7. Wähle **Allow booting from external or removable media** aus den Optionen für External Boot.

#### 2. Die Installation starten

1. Stecke den USB-Stick ein.
2. Starte deinen Mac neu und halte _sofort_ `Option` gedrückt, bis du einen Bildschirm mit Startgeräten siehst.
3. Wähle das orangefarbene EFI Boot-Gerät.
4. Fahre mit der [Installation wie gewohnt](02-getting-started.md) fort.

Der Installer erkennt Mac-Hardware und wendet die benötigten Fixes automatisch an:

- Broadcom Wi-Fi-Treiber und -Firmware.
- Der FaceTime HD-Kameratreiber auf Maschinen mit einem Broadcom 1570. Seine Firmware wird von Apple heruntergeladen, sobald der Mac online ist, da der Installer offline arbeitet.
- Der SPI-Tastaturtreiber auf den MacBook-Modellen, die ihn brauchen, und ein NVMe-Suspend-Fix für dieselben Modelle.

### Welche Intel-Macs funktionieren, und wie gut

Was funktioniert, hängt hauptsächlich davon ab, welchen Apple-Sicherheitschip der Mac hat.

| Mac | Modell | Chip | Was dich erwartet |
| --- | --- | --- | --- |
| MacBook Pro 13-Zoll (2011) | A1278 (MacBookPro8,1) | Keiner | Wird automatisch eingerichtet |
| MacBook Pro 13-Zoll (2016, zwei Thunderbolt 3-Ports) | A1706 | T1 | Touch Bar und Ton funktionieren nicht |
| MacBook Pro 13-Zoll (2016, vier Thunderbolt 3-Ports) | A1708 | T1 | Touch Bar und Ton funktionieren nicht |
| MacBook Pro 15-Zoll (2016) | A1707 | T1 | Touch Bar und Ton funktionieren nicht |
| iMac (Retina 5K, 27-Zoll, 2017) | A1419 | Keiner | Siehe [unten](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Wird automatisch eingerichtet |
| MacBook Pro 13-Zoll (2018, vier Thunderbolt 3-Ports) | A1989 | T2 | Wird automatisch eingerichtet |
| MacBook Pro 15-Zoll (2018) | A1990 | T2 | Wird automatisch eingerichtet |
| MacBook Air (Retina, 13-Zoll, 2018) | A1932 | T2 | Wird automatisch eingerichtet |
| Mac mini (2018) | A1998 | T2 | Wird automatisch eingerichtet |
| MacBook Pro 13-Zoll (2019, zwei Thunderbolt 3-Ports) | A2159 | T2 | Wird automatisch eingerichtet |
| MacBook Pro 13-Zoll (2019, vier Thunderbolt 3-Ports) | A2178 | T2 | Wird automatisch eingerichtet |
| MacBook Pro 15-Zoll (2019) | A1990 | T2 | Wird automatisch eingerichtet |
| iMac (Retina 5K, 27-Zoll, 2020) | A2115 (iMac20,1 und iMac20,2) | T2 | Wird automatisch eingerichtet |
| MacBook Pro 13-Zoll (2020, zwei Thunderbolt 3-Ports) | A2265 | T2 | Wird automatisch eingerichtet |
| MacBook Pro 15-Zoll (2020) | A1990 | T2 | Wird automatisch eingerichtet |

Der T1-Chip wurde nur in den MacBook Pro-Modellen der ersten Generation mit Touch Bar ab Ende 2016 verwendet. Der T2-Chip folgte 2017 und blieb bis zum Wechsel zu Apple Silicon im Jahr 2020.

Bei T2-Modellen richtet der Installer automatisch den gepatchten `linux-t2`-Kernel, die T2-Audiokonfiguration, Apples Broadcom Wi-Fi/Bluetooth-Firmware und die Lüftersteuerung über `t2fanrd` ein. Die Touch Bar läuft mit der im Kernel eingebauten, Boot Camp-artigen Unterstützung.

Die Community arbeitet ständig an den verbleibenden Lücken, also tritt, wenn eine davon ein Problem für dich ist, #omarchy-on-other im [Discord](https://discord.gg/tXFUdasqhY) bei und schau, ob es einen aktuellen Fix gibt.

#### iMac Retina 5K (2017)

Der 27-Zoll-iMac von 2017 hat keinen T2-Chip, also richtet der Installer ihn wie die anderen Intel-Macs ein. Er hat diese bekannten Probleme:

- Das Display läuft nicht mit seiner nativen Auflösung von 5120×2880: Das Panel besteht aus zwei Kacheln, und der Standardtreiber aktiviert nur eine.
- Ton funktioniert nicht.
- Die Helligkeitssteuerung hat keine Wirkung.
- Der Ruhezustand hängt die Maschine auf, und nur ein Aus- und Wiedereinschalten stellt sie wieder her.

Ein Community-Patcher für dieses Modell behebt Display, Ton und Helligkeit: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Die FaceTime HD-Kamera

Zwei Dinge, die du über die eingebaute Kamera auf Intel-Macs wissen solltest:

**Sie funktioniert erst, sobald der Mac online gewesen ist.** Die Firmware der Kamera wird von Apple heruntergeladen. Der Download startet beim Booten und wird alle 15 Minuten erneut versucht, solange das Netzwerk das Problem ist; wenn sich Apples Datei geändert hat, stoppt er und wartet auf ein Omarchy-Update. Wenn die Kamera nicht auftaucht:

| Befehl | Was er tut |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Sagt, warum der Download fehlgeschlagen ist |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Versucht den Download erneut |

Wenn der Download abgeschlossen ist, die Kamera aber immer noch nicht da ist, starte neu, um den Treiber zu laden.

**Schließe Kamera-Apps, bevor du hibernierst.** Der Kameratreiber hängt die Maschine auf, wenn er geladen ist, während der Mac hiberniert, also entlädt Omarchy ihn zuerst, und er kann nicht entladen werden, solange eine App die Kamera geöffnet hat. In diesem Fall wird die Hibernation mit einer Benachrichtigung abgebrochen, die die App benennt: Schließe sie und hiberniere erneut. Das umfasst das automatische Hibernieren bei kritischem Akku und Suspend-then-Hibernate, das abgelehnt wird, bevor es suspendiert. Gewöhnliches Suspend wird vom Treiber selbst abgelehnt, solange die Kamera geöffnet ist, ohne eine Benachrichtigung.

## Umstieg von Omarchy Mac

Omarchy Mac, das frühere Omarchy für Apple-Silicon-Macs, ist jetzt Teil von Omarchy für Apple Silicon, und jeder Mac, auf dem es lief, wird unterstützt. Deine aktuelle Installation läuft weiter, und ihre Systempakete aktualisieren sich weiterhin, aber sie bekommt keine Omarchy-Updates mehr.

Es gibt keine Frist und kein In-Place-Upgrade: Du sicherst, entfernst die alte Installation, installierst frisch und stellst wieder her. Die Schritte 2 bis 5 passieren in macOS, also öffne diese Seite auf deinem Telefon, bevor du neu startest.

1. **Sichere von Omarchy aus, weg vom Mac.** Das Entfernen der alten Installation löscht sie, und macOS kann die Omarchy-Platte nicht lesen. Kopiere deinen Home-Ordner auf ein externes Laufwerk oder einen anderen Computer, einschließlich SSH- und GPG-Schlüssel, Browserprofile und nicht gepushter Arbeit. Speichere deine Paketliste mit `pacman -Qqe > ~/packages.txt`. Sichere auch macOS, da sowohl das Entfernen als auch das Installieren seine Platte in der Größe verändern.
2. **Starte deinen Mac in macOS.** Fahre herunter, halte die Einschalttaste gedrückt, bis die Startoptionen erscheinen, und wähle macOS.
3. **Installiere den Omarchy Installer**, wie unter [Installieren](#installing) gezeigt.
4. **Entferne die alte Installation.** Öffne den Omarchy Installer und wähle _Installation > Remove Omarchy_. Er zeigt, was er löschen wird, und gibt den Speicherplatz an macOS zurück. Wenn er deine Installation nicht erkennt, stoppt er, ohne die Platte zu ändern. Bitte im [Discord](https://discord.gg/tXFUdasqhY) um Hilfe, statt Partitionen von Hand zu löschen, was macOS löschen kann.
5. **Installiere Omarchy für Apple Silicon** mit dem Installer.
6. **Stelle deine Dateien wieder her.** Bringe deine Einstellungen Stück für Stück zurück, statt die gesamte `~/.config` über die neuen Standardeinstellungen zu kopieren, da alte Einstellungen diese überschreiben können.
