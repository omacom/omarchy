# Fehlerbehebung

Dieses Kapitel ist für den Fall, dass etwas kaputt ist. Finde unten dein Symptom. Fragen der Art „Wie mache ich ...?“ findest du in [den FAQ](51-faq.md).

Wenn dein Problem hier nicht steht, führe `omarchy debug` in einem Terminal aus. Wähle _Log hochladen_ und teile den Link in #omarchy-help auf [Discord](https://omarchy.org/discord). Wenn du offline bist, wähle _Im aktuellen Verzeichnis speichern_ und teile das Log, sobald du wieder online bist.

## Installation und Start

### Der USB-Stick bootet nicht

Schalte **Secure Boot** in deinen UEFI-Einstellungen (dem Bildschirm zur Firmware-Einrichtung, auch BIOS genannt) aus, bevor du vom Stick bootest, lass **TPM 2.0** aber eingeschaltet. Das Installationsprogramm kann mit eingeschaltetem Secure Boot nicht starten. Du [richtest Secure Boot wieder ein](49-security.md#secure-boot), sobald Omarchy installiert ist. Siehe [Omarchy installieren](02-getting-started.md).

### Ich kann das Festplattenkennwort beim Start nicht eingeben

Du verwendest wahrscheinlich eine Bluetooth-Tastatur. Das Festplattenkennwort kann beim Start nicht mit einer solchen eingegeben werden, genauso wenig wie du mit einer Bluetooth-Tastatur das BIOS eines PCs aufrufen kannst. Verwende eine Tastatur mit Kabel oder mit einem 2.4GHz-Dongle. Siehe [Omarchy installieren](02-getting-started.md).

### Windows fehlt im Boot-Menü

Führe `omarchy boot backend` aus, um zu sehen, welchen Bootloader du hast. Halte bei `systemd-boot` während des Starts des Computers `Space` gedrückt, um das Menü anzuzeigen, und wenn Windows dort nicht aufgeführt ist, wähle stattdessen Windows Boot Manager aus dem eigenen Boot-Menü deines Computers. Führe bei `limine` den Befehl `limine-scan` aus, um Windows hinzuzufügen. Siehe [Dual-Boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows verlangt einen BitLocker-Wiederherstellungsschlüssel

Das passiert, wenn Windows mit BitLocker aus dem Boot-Menü von Omarchy gestartet wird. Starte es stattdessen aus dem eigenen Boot-Menü deines Computers. Siehe [Dual-Boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Die Einrichtung von Secure Boot schlägt fehl oder meldet einen Fehler

Siehe die [Tabelle zur Fehlerbehebung bei Secure Boot](49-security.md#troubleshooting).

## Updates

### Ein Update hat mein System kaputt gemacht

Kehre zu dem Snapshot zurück, der unmittelbar vor dem Update erstellt wurde: Siehe [System-Snapshots](48-system-snapshots.md). Wenn das nicht hilft, führe `omarchy debug` aus, wähle _Log hochladen_ und teile den Link in #omarchy-help auf [Discord](https://omarchy.org/discord). Als letzten Ausweg stellt `omarchy reinstall` jedes Standardpaket und jede Standardkonfiguration wieder her und überschreibt deine eigenen Konfigurationsänderungen. Siehe [Auf die Standardwerte zurücksetzen](44-dotfiles.md#resetting-to-the-defaults).

## Anmeldung

### Mein Kennwort wird bei der Anmeldung oder bei sudo abgelehnt

Du hast es wahrscheinlich zehnmal falsch eingegeben und wurdest ausgesperrt. Die Sperre hebt sich nach zwei Minuten von selbst auf.

Wenn du ein weiteres Administratorkonto hast, drücke `Ctrl + Alt + F2`, um dich damit an einer Textkonsole anzumelden, und führe `sudo faillock --reset --user <your-username>` aus. Warte andernfalls, bis die Sperre aufgehoben ist, bevor du es erneut versuchst.

### Mein Kennwort wird akzeptiert, aber ich lande wieder auf dem Anmeldebildschirm

Eine defekte Datei für die Sitzungsumgebung kann verhindern, dass der Desktop startet, selbst wenn dein Kennwort korrekt ist. Das ist besonders nach dem Bearbeiten von `~/.config/uwsm/env.d/` eine Prüfung wert.

Drücke `Ctrl + Alt + F2`, melde dich mit deinem normalen Benutzernamen und Kennwort an und sieh dir das Benutzer-Journal des aktuellen Bootvorgangs an:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Suche nach einem Fehler, der eine deiner Umgebungsdateien benennt, etwa `bad substitution`, unmittelbar vor einer Meldung, dass die Markierung für die Umgebungsausgabe nicht gefunden wurde. Verschiebe diese Datei aus `env.d`, bevor du versuchst, dich erneut anzumelden. Wenn der Fehler zum Beispiel `99-custom` benennt:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, der Sitzungsmanager, der den Desktop startet, überspringt eine Datei mit einem Syntaxfehler, aber ein schwerwiegender Fehler, der erst beim Ausführen der Datei auftritt, wie `bad substitution`, kann den Start des Desktops trotzdem verhindern. Ein Rollback auf einen System-Snapshot repariert diese Dateien nicht, weil `/home` nicht zurückgesetzt wird.

Sobald du dich anmelden kannst, repariere die gespeicherte Kopie, bevor du sie zurückverschiebst. `sh -n` findet Syntaxfehler, ohne die Datei auszuführen, kann aber nicht jeden Fehler finden, der beim Einlesen der Datei auftritt. Lass ein funktionierendes Terminal offen, während du Änderungen testest.

### Der Desktop startet nicht, oder der Rechner hat zu wenig Arbeitsspeicher dafür

Tiny ist Omarchy, bei dem alles außer dem Fenstermanager weggelassen wurde. Du bekommst Hyprland mit deinen Hotkeys und echten Fenstern, eine kleine Statusleiste mit den Arbeitsflächen, der Uhr und dem Akku sowie einen kleinen Launcher auf `Super + Space`, der Apps öffnet und neu startet oder herunterfährt. Die obere Leiste, Panels, Benachrichtigungen und Animationen bleiben aus.

Du willst es in zwei Fällen: als Weg zurück, wenn der vollständige Desktop nicht hochkommt, oder um einen Rechner mit sehr wenig Arbeitsspeicher zu betreiben (einen Laptop mit 2 GB, einen Raspberry Pi) oder einen, der seinen gesamten Arbeitsspeicher einem einzigen Job geben soll, etwa einem lokalen Modell.

So kommst du für einen Bootvorgang hinein, wenn der Desktop kaputt ist:

1. Rufe beim Start des Computers das Boot-Menü auf. Halte bei systemd-boot `Space` gedrückt. Drücke bei Limine eine beliebige Taste, sobald es erscheint. (`omarchy boot backend` hat dir verraten, welchen du hast, als noch alles funktionierte; wenn du es nicht weißt, probiere beides.)
2. Wähle bei systemd-boot _Tiny Omarchy_. Drücke bei Limine beim Omarchy-Eintrag `e` und hänge `omarchy.tiny` ans Ende der Kernel-Befehlszeile.
3. Melde dich an, öffne ein Terminal und repariere, was kaputt ist. Beim nächsten Boot kommt wieder der vollständige Desktop.

So bleibst du in Tiny, bis du es anders sagst:

1. Öffne das Systemmenü (`Super + Escape`), halte `Ctrl` gedrückt, und _Neu starten_ wird zu _In Tiny neu starten_. Oder führe `omarchy system tiny on` aus.
2. Um zurückzukommen, führe `omarchy system tiny off` aus, was einen Neustart in den vollständigen Desktop auslöst.

`omarchy system tiny status` verrät dir, in welchem Modus du bist und welcher beim nächsten Boot kommt.

Ein paar Dinge funktionieren in Tiny anders, weil die Teile, die sie normalerweise erledigen, nicht laufen:

- Sperren mit `Super + Ctrl + L`, das Schließen des Deckels oder Suspendieren meldet dich ab und bringt dich zum Anmeldebildschirm. Nichts sperrt, wenn der Rechner untätig herumsteht.
- Es gibt keine Benachrichtigungen.
- Wi-Fi und Bluetooth werden aus dem Terminal eingerichtet: `nmtui` für Wi-Fi und `omarchy bluetooth start`, um Bluetooth einzuschalten, bevor du `omarchy bluetooth` verwendest.
- Alles, was eine Kennwortabfrage einblenden würde, braucht stattdessen `sudo` in einem Terminal.
- Themes werden mit `omarchy theme set` geändert.

## Tastatur und Display

### Alle meine Super-Hotkeys funktionieren nicht mehr

Bei manchen ASUS ROG- und TUF-Laptops ist `Fn + Super` eine leicht zu übersehende Tastenkombination, die eine firmware-seitige Sperre der Windows-Taste umschaltet (fürs Gaming gedacht, damit du ein Spiel nicht aus Versehen verlässt). Nichts auf dem Bildschirm verrät dir, dass das passiert ist. Solange die Sperre aktiv ist, gibt Super überhaupt nichts aus, also fällt jeder Omarchy-Hotkey mit Super einfach aus, und es sieht so aus, als wäre Hyprland kaputt.

Drücke einmal `Fn + Super`, bevor du dich in `~/.config/hypr/` vergräbst, und wenn das Super nicht zurückbringt, drücke es erneut, damit du die Sperre nicht eingeschaltet lässt. Das ist nicht die Fn-Sperre, die nur ändert, was die F-Tastenreihe tut.

### Manche Apps sind auf meinem Display riesig

GTK- und X11-Apps werden zunächst für ein 2x-Display gezeichnet. Wenn du ein 1x-Display hast, wähle im Display-Panel (`Super + Ctrl + D`) dafür 1x aus und starte dann jede App neu, die übergroß ist. Siehe [Monitore](34-monitors.md#when-some-apps-come-out-oversized).

Bei Spotify kannst du mit `Ctrl + Minus` die UI verkleinern (und mit `Ctrl + Plus` vergrößern).

## Hardware

### Funktioniert meine gesamte Hardware?

Führe `omarchy rollcall` in einem Terminal aus. Es prüft die Dinge, die bei neuer oder ungewöhnlicher Hardware gern fehlen, und sagt für jede Prüfung bestanden, fehlgeschlagen oder übersprungen, mit dem Grund:

| Prüfung | Bestanden, wenn |
| --- | --- |
| `wifi` | Der Wi-Fi-Adapter hat einen Treiber und NetworkManager kann ihn verwenden |
| `bluetooth` | Der Bluetooth-Controller hat einen Treiber und ist eingeschaltet |
| `audio-output` | Lautsprecher oder Kopfhörer erreichen das Soundsystem |
| `audio-input` | Das eingebaute Mikrofon ebenfalls (Laptops) |
| `panel` | Der eingebaute Bildschirm ist angeschlossen (Laptops) |
| `backlight` | Die Helligkeit des eingebauten Bildschirms kann eingestellt werden (Laptops) |
| `touchpad` | Das eingebaute Touchpad wird erkannt (Laptops) |
| `graphics` | Der Desktop wird von der GPU gezeichnet, nicht von der CPU |
| `battery` | Akkuladung und Akkuzustand können ausgelesen werden |
| `services` | Kein Systemdienst ist fehlgeschlagen |

Hardware, die dein Rechner nicht hat, wird übersprungen, ebenso ein Funkmodul, das du selbst ausgeschaltet hast. Hardware, die vorhanden ist, aber keinen funktionierenden Treiber hat, ist ein Fehlschlag.

Benenne die Prüfungen, um nur einige auszuführen, etwa `omarchy rollcall wifi bluetooth`. Das ändert nichts und braucht kein Kennwort.

Der Bericht lässt alles Persönliche weg, etwa Netzwerknamen, Seriennummern und deinen Benutzernamen, sodass du ihn direkt in ein [GitHub-Issue](https://github.com/omacom/omarchy/issues) oder in #omarchy-help auf Discord einfügen kannst.

### Wi-Fi, Bluetooth, Audio oder das Trackpad hat gerade aufgehört zu funktionieren

Bevor du neu startest, versuche, das betroffene Teil für sich allein neu zu starten. _Update > Hardware_ im Omarchy-Menü (`Super + Space`) bietet Wi-Fi, Bluetooth, Audio und Trackpad, und das erneute Laden eines davon beseitigt die Mehrheit der Situationen der Art „vor fünf Minuten hat es noch funktioniert“: ein Bluetooth-Headset, das sich nicht wieder verbinden will, ein Trackpad, das nach einem Suspend tot war, Ton, der verschwand, als du einen Monitor ausgesteckt hast.

### Meine externen Lautsprecher geben keinen Ton aus

Wahrscheinlich, weil sie nicht als primäre Ausgabe eingestellt sind. Klicke auf das Lautsprechersymbol auf der rechten Seite der oberen Leiste, und es öffnet sich das Lautstärke-Panel, in dem du das Ausgabegerät auswählen (und auch die Lautstärken pro App mischen) kannst.

### Meine Laptop-Lautsprecher klingen komisch

Bei manchen Laptops wendet Omarchy automatisch eine Lautsprecherabstimmung an, die den Frequenzgang der eingebauten Lautsprecher korrigiert. `omarchy audio tuning status` verrät dir, ob eine auf deinem Rechner aktiv ist, und `omarchy audio tuning off` schaltet sie aus, wenn du die Lautsprecher lieber pur hören willst.

### Suspend oder Hibernation funktioniert nicht zuverlässig

Nicht jede Hardware schläft gut. Du kannst Suspend mit `omarchy toggle suspend` ausblenden und Hibernation mit `omarchy hibernation remove` entfernen. Siehe [Energie, Ruhezustand und Hibernation](37-system-sleep.md).

### Die Kamera an meinem Intel Mac wird nicht angezeigt

Ihre Firmware wird heruntergeladen, sobald der Mac online war. Siehe [die FaceTime HD Kamera](05-mac-support.md#the-facetime-hd-camera).

## Apps

### Die Autorisierungsabfragen von 1Password für den SSH-Agenten oder die CLI erscheinen nicht

Dafür gibt es zwei mögliche Gründe:

1. Die Hardwarebeschleunigung ist aus. Damit die hochwertige Genehmigungsabfrage erscheint, muss in 1Password unter _Einstellungen > Erweitert > Hardwarebeschleunigung verwenden_ eingeschaltet sein. Das erfordert einen Neustart, um zu wirken.
2. Du hast 1Password seit dem Hochfahren nicht gestartet. Starte es, und die Abfragen erscheinen.

![Die erweiterten Einstellungen von 1Password mit aktivierter Hardwarebeschleunigung](images/troubleshooting-1password.webp)
