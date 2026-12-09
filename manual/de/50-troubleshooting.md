# Fehlerbehebung

Dieses Kapitel ist für den Fall, dass etwas kaputt ist. Finde unten dein Symptom. Für „Wie mache ich …“-Fragen siehe [die FAQ](51-faq.md).

Wenn dein Problem hier nicht aufgeführt ist, führe `omarchy debug` in einem Terminal aus. Wähle _Upload log_ und teile den Link in #omarchy-help auf [Discord](https://omarchy.org/discord). Wenn du offline bist, wähle _Save in current directory_ und teile das Protokoll, wenn du wieder online bist.

## Installation und Start

### Der USB-Stick bootet nicht

Schalte **Secure Boot** in deinen UEFI-Einstellungen (dem Firmware-Einrichtungsbildschirm, auch BIOS genannt) aus, bevor du den Stick bootest, aber lasse **TPM 2.0** eingeschaltet. Der Installer kann mit eingeschaltetem Secure Boot nicht starten. Du [richtest Secure Boot wieder ein](49-security.md#secure-boot), sobald Omarchy installiert ist. Siehe [Omarchy installieren](02-getting-started.md).

### Ich kann beim Start das Festplattenpasswort nicht eingeben

Du verwendest wahrscheinlich eine Bluetooth-Tastatur. Das Festplattenpasswort kann beim Start damit nicht eingegeben werden, genauso wie du mit einer Bluetooth-Tastatur nicht ins BIOS eines PCs kommst. Verwende eine Tastatur mit Kabel oder einem 2.4GHz-Dongle. Siehe [Omarchy installieren](02-getting-started.md).

### Windows ist aus dem Boot-Menü verschwunden

Führe `omarchy boot backend` aus, um zu sehen, welchen Bootloader du hast. Bei `systemd-boot` halte `Space` gedrückt, während der Computer startet, um das Menü anzuzeigen, und wenn Windows nicht aufgeführt ist, wähle stattdessen Windows Boot Manager aus dem eigenen Boot-Menü deines Computers. Bei `limine` führe `limine-scan` aus, um Windows hinzuzufügen. Siehe [Dual Boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows fragt nach einem BitLocker-Wiederherstellungsschlüssel

Das passiert, wenn Windows mit BitLocker aus dem Boot-Menü von Omarchy gestartet wird. Starte es stattdessen aus dem eigenen Boot-Menü deines Computers. Siehe [Dual Boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Die Secure-Boot-Einrichtung schlägt fehl oder meldet einen Fehler

Siehe die [Tabelle zur Secure-Boot-Fehlerbehebung](49-security.md#troubleshooting).

## Updates

### Ein Update hat mein System kaputt gemacht

Mache ein Rollback auf den Snapshot, der direkt vor dem Update erstellt wurde: Siehe [System-Snapshots](48-system-snapshots.md). Wenn das nicht hilft, führe `omarchy debug` aus, wähle _Upload log_ und teile den Link in #omarchy-help auf [Discord](https://omarchy.org/discord). Als letzten Ausweg stellt `omarchy reinstall` jedes Standardpaket und jede Standardkonfiguration wieder her und überschreibt deine eigenen Konfigurationsänderungen. Siehe [Auf die Standardeinstellungen zurücksetzen](44-dotfiles.md#resetting-to-the-defaults).

## Anmelden

### Mein Passwort wird bei der Anmeldung oder bei sudo abgelehnt

Du hast es wahrscheinlich zehnmal falsch eingegeben und wurdest ausgesperrt. Die Sperre hebt sich nach zwei Minuten von selbst wieder auf.

Wenn du ein anderes Administratorkonto hast, drücke `Ctrl + Alt + F2`, um dich damit an einer Textkonsole anzumelden, und führe `sudo faillock --reset --user <your-username>` aus. Andernfalls warte, bis die Sperre aufgehoben ist, bevor du es erneut versuchst.

### Mein Passwort wird akzeptiert, aber ich lande wieder auf dem Anmeldebildschirm

Eine kaputte Umgebungsdatei der Sitzung kann verhindern, dass der Desktop startet, selbst wenn dein Passwort korrekt ist. Das ist besonders einen Blick wert, nachdem du `~/.config/uwsm/env.d/` bearbeitet hast.

Drücke `Ctrl + Alt + F2`, melde dich mit deinem normalen Benutzernamen und Passwort an und sieh dir das Benutzer-Journal des aktuellen Boots an:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Suche nach einem Fehler, der eine deiner Umgebungsdateien benennt, etwa `bad substitution`, direkt vor einer Meldung, dass die Markierung für die Umgebungsausgabe nicht gefunden wurde. Verschiebe diese Datei aus `env.d`, bevor du versuchst, dich erneut anzumelden. Wenn der Fehler zum Beispiel `99-custom` benennt:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, der Sitzungsmanager, der den Desktop startet, überspringt eine Datei mit einem Syntaxfehler, aber ein schwerwiegender Fehler, der erst beim Ausführen der Datei sichtbar wird, wie `bad substitution`, kann trotzdem verhindern, dass der Desktop startet. Ein Rollback auf einen System-Snapshot repariert diese Dateien nicht, weil `/home` nicht zurückgerollt wird.

Sobald du dich anmelden kannst, repariere die gespeicherte Kopie, bevor du sie zurückverschiebst. `sh -n` erkennt Syntaxfehler, ohne die Datei auszuführen, kann aber nicht jeden Fehler erkennen, der beim Einlesen auftritt. Halte ein funktionierendes Terminal offen, während du Änderungen testest.

### Der Desktop startet nicht, oder die Maschine hat zu wenig Speicher dafür

Tiny ist Omarchy, bei dem alles außer dem Fenstermanager entfernt wurde. Du bekommst Hyprland mit deinen Hotkeys und echten Fenstern, eine kleine Statusleiste mit den Workspaces, der Uhr und dem Akku sowie einen kleinen Launcher auf `Super + Space`, der Apps öffnet und neu startet oder herunterfährt. Die obere Leiste, Panels, Benachrichtigungen und Animationen bleiben aus.

Du willst es in zwei Fällen: als Weg zurück, wenn der vollständige Desktop nicht hochkommt, oder um eine Maschine mit sehr wenig Speicher (ein 2 GB-Laptop, ein Raspberry Pi) zu betreiben oder eine, die ihren gesamten Speicher für eine einzige Aufgabe hergeben soll, etwa ein lokales Modell.

So kommst du für einen Boot hinein, wenn der Desktop kaputt ist:

1. Rufe das Boot-Menü auf, während der Computer startet. Bei systemd-boot halte `Space` gedrückt. Bei Limine drücke eine beliebige Taste, sobald es erscheint. (`omarchy boot backend` hat dir gesagt, welchen du hast, damals, als noch alles funktioniert hat; wenn du es nicht weißt, probiere beides.)
2. Bei systemd-boot wähle _Tiny Omarchy_. Bei Limine drücke `e` beim Omarchy-Eintrag und füge `omarchy.tiny` am Ende der Kernel-Kommandozeile hinzu.
3. Melde dich an, öffne ein Terminal und repariere, was kaputt ist. Der nächste Boot ist wieder der vollständige Desktop.

So bleibst du in Tiny, bis du etwas anderes sagst:

1. Öffne das Systemmenü (`Super + Escape`), halte `Ctrl` gedrückt, und _Reboot_ wird zu _Reboot into Tiny_. Oder führe `omarchy system tiny on` aus.
2. Um zurückzukommen, führe `omarchy system tiny off` aus, das in den vollständigen Desktop neu startet.

`omarchy system tiny status` sagt dir, in welchem du gerade bist und welcher beim nächsten Boot kommt.

Ein paar Dinge funktionieren in Tiny anders, weil die Teile, die das normalerweise erledigen, nicht laufen:

- Das Sperren mit `Super + Ctrl + L`, das Schließen des Deckels oder das Versetzen in den Ruhezustand meldet dich zum Anmeldebildschirm ab. Nichts sperrt sich, wenn die Maschine untätig herumsitzt, aber auf einem Laptop geht der Bildschirm nach zehn Minuten ohne Tippen oder Bewegen des Zeigers aus (Scrollen, Klicken oder Berühren allein zählt nicht), und jede Taste schaltet ihn wieder ein. Videos und Spiele halten ihn an.
- Es gibt keine Benachrichtigungen.
- Wi-Fi und Bluetooth werden aus dem Terminal eingerichtet: `nmtui` für Wi-Fi und `omarchy bluetooth start`, um Bluetooth einzuschalten, bevor du `omarchy bluetooth` verwendest.
- Alles, was ein Passwort-Popup anzeigen würde, braucht stattdessen `sudo` in einem Terminal.
- Themes werden mit `omarchy theme set` gewechselt.

## Tastatur und Anzeige

### Alle meine Super-Hotkeys funktionieren nicht mehr

Auf manchen ASUS ROG- und TUF-Laptops ist `Fn + Super` eine leicht zu übersehende Tastenkombination, die eine Windows-Tastensperre in der Firmware umschaltet (für Gaming gedacht, damit du ein Spiel nicht versehentlich verlässt). Nichts auf dem Bildschirm sagt dir, dass das passiert ist. Solange die Sperre aktiv ist, gibt Super überhaupt nichts aus, also hört jeder Omarchy-Hotkey, der Super verwendet, einfach auf zu funktionieren, und es sieht so aus, als wäre Hyprland kaputt.

Drücke einmal `Fn + Super`, bevor du dich in `~/.config/hypr/` eingräbst, und wenn das Super nicht zurückbringt, drücke es noch einmal, damit du die Sperre nicht eingeschaltet lässt. Das ist nicht Fn-Lock, das nur ändert, was die F-Tastenreihe macht.

### Manche Apps sind auf meiner Anzeige riesig

GTK- und X11-Apps werden zunächst für eine 2x-Anzeige gezeichnet. Wenn du eine 1x-Anzeige hast, wähle im Anzeige-Panel (`Super + Ctrl + D`) 1x dafür aus und starte dann jede App neu, die übergroß ist. Siehe [Monitore](34-monitors.md#when-some-apps-come-out-oversized).

Für Spotify kannst du `Ctrl + Minus` verwenden, um die Benutzeroberfläche zu verkleinern (und `Ctrl + Plus`, um sie zu vergrößern).

## Hardware

### Funktioniert meine gesamte Hardware?

Führe `omarchy rollcall` in einem Terminal aus. Es prüft die Dinge, die auf neuer oder ungewöhnlicher Hardware gerne fehlen, und sagt für jede Prüfung pass, fail oder skip, jeweils mit dem Grund:

| Prüfung | Bestanden, wenn |
| --- | --- |
| `wifi` | Der Wi-Fi-Adapter hat einen Treiber und NetworkManager kann ihn verwenden |
| `bluetooth` | Der Bluetooth-Controller hat einen Treiber und ist eingeschaltet |
| `audio-output` | Lautsprecher oder Kopfhörer erreichen das Soundsystem |
| `audio-input` | Das eingebaute Mikrofon auch (Laptops) |
| `panel` | Der eingebaute Bildschirm ist verbunden (Laptops) |
| `backlight` | Die Helligkeit des eingebauten Bildschirms kann eingestellt werden (Laptops) |
| `touchpad` | Das eingebaute Touchpad wird erkannt (Laptops) |
| `graphics` | Der Desktop wird von der GPU gezeichnet, nicht von der CPU |
| `battery` | Akkuladung und -zustand können ausgelesen werden |
| `services` | Kein Systemdienst ist ausgefallen |

Hardware, die deine Maschine nicht hat, wird übersprungen, und ein Funkmodul, das du selbst ausgeschaltet hast, ebenfalls. Hardware, die da ist, aber keinen funktionierenden Treiber hat, ist ein Fehlschlag.

Benenne die Prüfungen, um nur einige auszuführen, etwa `omarchy rollcall wifi bluetooth`. Es ändert nichts und braucht kein Passwort.

Der Bericht lässt alles Persönliche weg, wie Netzwerknamen, Seriennummern und deinen Benutzernamen, sodass du ihn direkt in ein [GitHub-Issue](https://github.com/omacom/omarchy/issues) oder in #omarchy-help auf Discord einfügen kannst.

### Wi-Fi, Bluetooth, Audio oder das Trackpad haben gerade aufgehört zu funktionieren

Versuche, bevor du neu startest, das betreffende Teil für sich allein neu zu starten. _Update > Hardware_ im Omarchy-Menü (`Super + Space`) bietet Wi-Fi, Bluetooth, Audio und Trackpad, und das erneute Laden eines davon klärt die Mehrheit der „es hat vor fünf Minuten noch funktioniert“-Situationen: ein Bluetooth-Headset, das sich nicht wieder verbinden will, ein Trackpad, das nach einem Suspend tot war, Sound, der verschwunden ist, als du einen Monitor ausgesteckt hast.

### Meine externen Lautsprecher spielen nichts ab

Wahrscheinlich, weil sie nicht als primäre Ausgabe eingestellt sind. Klicke auf das Lautsprechersymbol auf der rechten Seite der oberen Leiste, und es öffnet sich das Lautstärke-Panel, in dem du das Ausgabegerät auswählen (und auch die Lautstärken pro App mischen) kannst.

### Meine Laptop-Lautsprecher klingen komisch

Auf manchen Laptops wendet Omarchy automatisch eine Lautsprecherabstimmung an, die den Frequenzgang der eingebauten Lautsprecher korrigiert. `omarchy audio tuning status` sagt dir, ob eine auf deiner Maschine aktiv ist, und `omarchy audio tuning off` schaltet sie aus, wenn du die Lautsprecher lieber roh hören willst.

### Suspend oder Ruhezustand funktioniert nicht zuverlässig

Nicht alle Hardware schläft gut. Du kannst Suspend mit `omarchy toggle suspend` ausblenden und den Ruhezustand mit `omarchy hibernation remove` entfernen. Siehe [Energie, Schlaf und Ruhezustand](37-system-sleep.md).

### Die Kamera auf meinem Intel Mac wird nicht angezeigt

Ihre Firmware wird heruntergeladen, sobald der Mac online gewesen ist. Siehe [die FaceTime HD-Kamera](05-mac-support.md#the-facetime-hd-camera).

## Apps

### Die Autorisierungsabfragen von 1Password für den SSH-Agenten oder die CLI erscheinen nicht

Dafür gibt es zwei mögliche Gründe:

1. Die Hardwarebeschleunigung ist aus. Damit die ausführliche Genehmigungsabfrage erscheint, muss _Settings > Advanced > Use Hardware Acceleration_ in 1Password eingeschaltet sein. Das erfordert einen Neustart, um zu wirken.
2. Du hast 1Password seit dem Hochfahren nicht gestartet. Starte es, und die Abfragen erscheinen.

![Die erweiterten Einstellungen von 1Password mit aktiviertem Use Hardware Acceleration](images/troubleshooting-1password.webp)
