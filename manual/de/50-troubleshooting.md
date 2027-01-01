# Fehlerbehebung

Dieses Kapitel ist für den Fall, dass etwas kaputt ist. Finde unten dein Symptom. Für Fragen der Art „Wie mache ich ...?“ siehe [die FAQ](51-faq.md).

Wenn dein Problem hier nicht steht, führe `omarchy debug` in einem Terminal aus. Wähle _Upload log_ und teile den Link in #omarchy-help auf [Discord](https://omarchy.org/discord). Wenn du offline bist, wähle _Save in current directory_ und teile das Log, sobald du wieder online bist.

## Installation und Start

### Der USB-Stick bootet nicht

Schalte **Secure Boot** in deinen UEFI-Einstellungen (der Firmware-Einrichtungsbildschirm, auch BIOS genannt) aus, bevor du den Stick bootest, aber lasse **TPM 2.0** an. Der Installer kann mit aktivem Secure Boot nicht starten. Du [richtest Secure Boot](49-security.md#secure-boot) wieder ein, sobald Omarchy installiert ist. Siehe [Omarchy installieren](02-getting-started.md).

### Ich kann beim Start das Festplattenpasswort nicht eingeben

Du nutzt wahrscheinlich eine Bluetooth-Tastatur. Das Festplattenpasswort kann beim Start nicht über eine solche eingegeben werden, genauso wie du eine Bluetooth-Tastatur nicht verwenden kannst, um auf einem PC ins BIOS zu gelangen. Verwende eine Tastatur mit Kabel oder einem 2.4GHz-Dongle. Siehe [Omarchy installieren](02-getting-started.md).

### Windows ist aus dem Boot-Menü verschwunden

Führe `omarchy boot backend` aus, um zu sehen, welchen Bootloader du hast. Halte bei `systemd-boot` `Space`, während der Computer startet, um das Menü anzuzeigen, und wenn Windows nicht aufgelistet ist, wähle stattdessen Windows Boot Manager aus dem eigenen Boot-Menü deines Computers. Führe bei `limine` `limine-scan` aus, um Windows hinzuzufügen. Siehe [Dual Boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows fragt nach einem BitLocker-Wiederherstellungsschlüssel

Das passiert, wenn Windows mit BitLocker aus dem Boot-Menü von Omarchy gestartet wird. Starte es stattdessen aus dem eigenen Boot-Menü deines Computers. Siehe [Dual Boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Die Einrichtung von Secure Boot schlägt fehl oder meldet einen Fehler

Siehe die [Tabelle zur Fehlerbehebung bei Secure Boot](49-security.md#troubleshooting).

## Updates

### Ein Update hat mein System kaputt gemacht

Kehre zum Snapshot zurück, der unmittelbar vor dem Update erstellt wurde: siehe [Systemsnapshots](48-system-snapshots.md). Wenn das nicht hilft, führe `omarchy debug` aus, wähle _Upload log_ und teile den Link in #omarchy-help auf [Discord](https://omarchy.org/discord). Als letztes Mittel stellt `omarchy reinstall` jedes Standardpaket und jede Standardkonfiguration wieder her und überschreibt deine eigenen Konfigurationsänderungen. Siehe [Auf die Standardeinstellungen zurücksetzen](44-dotfiles.md#resetting-to-the-defaults).

## Anmeldung

### Mein Passwort wird bei der Anmeldung oder bei sudo abgelehnt

Du hast es wahrscheinlich zehnmal falsch eingegeben und wurdest ausgesperrt. Die Sperrung hebt sich nach zwei Minuten von selbst auf.

Wenn du ein weiteres Administratorkonto hast, drücke `Ctrl + Alt + F2`, um dich damit an einer Textkonsole anzumelden, und führe `sudo faillock --reset --user <your-username>` aus. Warte andernfalls, bis die Sperrung aufgehoben ist, bevor du es erneut versuchst.

### Mein Passwort wird akzeptiert, aber ich kehre zum Anmeldebildschirm zurück

Eine defekte Datei für die Sitzungsumgebung kann verhindern, dass der Desktop startet, selbst wenn dein Passwort korrekt ist. Das solltest du besonders dann prüfen, wenn du `~/.config/uwsm/env.d/` bearbeitet hast.

Drücke `Ctrl + Alt + F2`, melde dich mit deinem normalen Benutzernamen und Passwort an und untersuche das Benutzer-Journal des aktuellen Boots:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Suche nach einem Fehler, der eine deiner Umgebungsdateien nennt, und verschiebe diese Datei aus `env.d`, bevor du versuchst, dich erneut anzumelden. Wenn der Fehler zum Beispiel `99-custom` nennt:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Ein schwerwiegender Fehler, während ein Override läuft, kann verhindern, dass der Desktop startet. Ein Rollback auf einen Systemsnapshot belässt diese Dateien in `/home`, wie sie sind.

Sobald du dich anmelden kannst, repariere die gespeicherte Kopie, bevor du sie zurückverschiebst. `bash -n` findet Syntaxfehler, ohne die Datei auszuführen. Lass beim Testen von Änderungen ein funktionierendes Terminal offen.

### Der Desktop startet nicht, oder die Maschine hat zu wenig Speicher dafür

Tiny ist Omarchy, bei dem alles außer dem Window Manager entfernt wurde. Du bekommst Hyprland mit deinen Hotkeys und echten Fenstern, eine kleine Statusleiste mit den Workspaces, der Uhr und dem Akku sowie einen kleinen Launcher auf `Super + Space`, der Apps öffnet und neu startet oder herunterfährt. Die obere Leiste, Panels, Benachrichtigungen und Animationen bleiben aus.

Du möchtest es in zwei Fällen: als Weg zurück hinein, wenn der vollständige Desktop nicht hochkommt, oder um eine Maschine mit sehr wenig Speicher (ein 2 GB-Laptop, ein Raspberry Pi) zu betreiben oder eine, die ihren gesamten Speicher für eine Aufgabe hergeben soll, etwa ein lokales Modell.

Um für einen Boot hineinzukommen, wenn der Desktop defekt ist:

1. Rufe beim Start des Computers das Boot-Menü auf. Halte bei systemd-boot `Space`. Drücke bei Limine eine beliebige Taste, sobald es erscheint. (`omarchy boot backend` hat dir gesagt, welches du hast, als noch alles funktionierte; wenn du es nicht weißt, probiere beides.)
2. Wähle bei systemd-boot _Tiny Omarchy_. Drücke bei Limine `e` beim Omarchy-Eintrag und füge `omarchy.tiny` ans Ende der Kernel-Kommandozeile an.
3. Melde dich an, öffne ein Terminal und repariere, was defekt ist. Beim nächsten Boot ist wieder der vollständige Desktop da.

Um in Tiny zu bleiben, bis du etwas anderes sagst:

1. Öffne das System-Menü (`Super + Escape`), halte `Ctrl`, und _Reboot_ wird zu _Reboot into Tiny_. Oder führe `omarchy system tiny on` aus.
2. Um zurückzukommen, führe `omarchy system tiny off` aus, das in den vollständigen Desktop neu startet.

`omarchy system tiny status` sagt dir, in welchem du dich befindest und welcher beim nächsten Boot kommt.

Ein paar Dinge funktionieren in Tiny anders, weil die Teile, die sie normalerweise erledigen, nicht laufen:

- Sperren mit `Super + Ctrl + L`, Zuklappen des Deckels oder Suspend meldet dich zum Anmeldebildschirm ab. Nichts sperrt, wenn die Maschine untätig sitzt, aber bei einem Laptop schaltet sich der Bildschirm nach zehn Minuten ohne Tippen oder Bewegen des Zeigers aus (Scrollen, Klicken oder Berühren allein zählt nicht), und jede Taste schaltet ihn wieder ein. Videos und Spiele halten ihn an.
- Es gibt keine Benachrichtigungen.
- Wi-Fi und Bluetooth werden aus dem Terminal eingerichtet: `nmtui` für Wi-Fi und `omarchy bluetooth start`, um Bluetooth einzuschalten, bevor du `omarchy bluetooth` verwendest.
- Alles, was normalerweise eine Passwortabfrage einblenden würde, braucht stattdessen `sudo` in einem Terminal.
- Themes werden mit `omarchy theme set` geändert.

## Tastatur und Anzeige

### Alle meine Super-Hotkeys haben aufgehört zu funktionieren

Bei manchen ASUS ROG- und TUF-Laptops ist `Fn + Super` eine leicht zu übersehende Tastenkombination, die eine Firmware-Sperre für die Windows-Taste umschaltet (für Gaming gedacht, damit du ein Spiel nicht versehentlich verlässt). Nichts auf dem Bildschirm sagt dir, dass das passiert ist. Während die Sperre an ist, sendet Super überhaupt nichts, sodass jeder Omarchy-Hotkey, der Super verwendet, einfach aufhört, und es so aussieht, als wäre Hyprland kaputt.

Drücke einmal `Fn + Super`, bevor du dich in `~/.config/hypr/` gräbst, und wenn das Super nicht zurückbringt, drücke es erneut, damit du die Sperre nicht an lässt. Das ist nicht Fn-lock, das nur ändert, was die F-Tastenreihe tut.

### Manche Apps sind auf meiner Anzeige zu groß oder zu klein

GTK- und X11-Apps teilen sich eine Skalierung über alle Anzeigen. Mit mehreren angeschlossenen Bildschirmen können Apps auf dem dichteren kleiner wirken. Wenn Apps überdimensioniert sind, prüfe, ob es ein `GDK_SCALE`-Override in `~/.config/hypr/monitors.lua` gibt. Wähle im Anzeige-Panel (`Super + Ctrl + D`) eine Skalierung für deine Anzeige und starte die betroffenen Apps neu. Siehe [Monitore](34-monitors.md#when-some-apps-come-out-oversized).

Bei Spotify kannst du `Ctrl + Minus` verwenden, um die UI zu verkleinern (und `Ctrl + Plus`, um sie zu vergrößern).

## Hardware

### Funktioniert meine gesamte Hardware?

Führe `omarchy rollcall` in einem Terminal aus. Es prüft die Dinge, die bei neuer oder ungewöhnlicher Hardware gern fehlen, und sagt für jedes pass, fail oder skip, mit dem Grund:

| Prüfung | Besteht, wenn |
| --- | --- |
| `wifi` | Der Wi-Fi-Adapter hat einen Treiber und NetworkManager kann ihn verwenden |
| `bluetooth` | Der Bluetooth-Controller hat einen Treiber und ist eingeschaltet |
| `audio-output` | Lautsprecher oder Kopfhörer erreichen das Soundsystem |
| `audio-input` | Das eingebaute Mikrofon tut es auch (Laptops) |
| `panel` | Der eingebaute Bildschirm ist verbunden (Laptops) |
| `backlight` | Die Helligkeit des eingebauten Bildschirms kann eingestellt werden (Laptops) |
| `touchpad` | Das eingebaute Touchpad wird erkannt (Laptops) |
| `graphics` | Der Desktop wird von der GPU gezeichnet, nicht von der CPU |
| `battery` | Akkuladung und -zustand können ausgelesen werden |
| `services` | Kein Systemdienst ist ausgefallen |

Hardware, die deine Maschine nicht hat, wird übersprungen, und ebenso ein Funkmodul, das du selbst ausgeschaltet hast. Hardware, die da ist, aber ohne funktionierenden Treiber, ist ein Fehler.

Nenne die Prüfungen, um nur einige auszuführen, etwa `omarchy rollcall wifi bluetooth`. Es ändert nichts und braucht kein Passwort.

Der Bericht lässt alles Persönliche aus, etwa Netzwerknamen, Seriennummern und deinen Benutzernamen, sodass du ihn direkt in ein [GitHub-Issue](https://github.com/omacom/omarchy/issues) oder #omarchy-help auf Discord einfügen kannst.

### Wi-Fi, Bluetooth, Audio oder das Trackpad haben gerade aufgehört zu funktionieren

Versuche vor einem Neustart, das betroffene Teil für sich neu zu starten. _Update > Hardware_ im Omarchy-Menü (`Super + Space`) enthält Wi-Fi, Bluetooth, Audio und Trackpad, und eines davon neu zu laden räumt die Mehrzahl der „es hat vor fünf Minuten noch funktioniert“-Situationen auf: ein Bluetooth-Headset, das sich nicht wiederverbindet, ein Trackpad, das nach einem Suspend tot war, Sound, der verschwunden ist, als du einen Monitor ausgesteckt hast.

### Meine externen Lautsprecher spielen nichts ab

Wahrscheinlich, weil sie nicht als primäre Ausgabe eingestellt sind. Klicke auf das Lautsprechersymbol auf der rechten Seite der oberen Leiste, und es öffnet das Lautstärke-Panel, in dem du das Ausgabegerät auswählen kannst (und auch die Lautstärken pro App mischen kannst).

### Meine Laptop-Lautsprecher klingen falsch

Bei manchen Laptops wendet Omarchy automatisch eine Lautsprecher-Abstimmung an, die den Frequenzgang der eingebauten Lautsprecher korrigiert. `omarchy audio tuning status` sagt dir, ob eine auf deiner Maschine aktiv ist, und `omarchy audio tuning off` schaltet sie aus, wenn du die Lautsprecher lieber roh hören möchtest.

### Suspend oder Ruhezustand funktioniert nicht zuverlässig

Nicht alle Hardware schläft gut. Du kannst Suspend mit `omarchy toggle suspend` ausblenden und den Ruhezustand mit `omarchy hibernation remove` entfernen. Siehe [Energie, Schlaf und Ruhezustand](37-system-sleep.md).

### Die Kamera auf meinem Intel Mac wird nicht angezeigt

Ihre Firmware wird heruntergeladen, sobald der Mac online gewesen ist. Siehe [die FaceTime HD-Kamera](05-mac-support.md#the-facetime-hd-camera).

## Apps

### Die Genehmigungsabfragen von 1Password für den SSH-Agenten oder die CLI erscheinen nicht

Dafür gibt es zwei mögliche Gründe:

1. Die Hardwarebeschleunigung ist aus. Damit die ausführliche Genehmigungsabfrage erscheint, muss _Settings > Advanced > Use Hardware Acceleration_ in 1Password eingeschaltet sein. Das erfordert einen Neustart, um zu wirken.
2. Du hast 1Password seit dem Hochfahren nicht gestartet. Starte es, und die Abfragen erscheinen.

![Erweiterte Einstellungen von 1Password mit aktiviertem Use Hardware Acceleration](images/troubleshooting-1password.webp)
