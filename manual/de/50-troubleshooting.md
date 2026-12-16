# Fehlerbehebung

Dieses Kapitel ist für den Fall, dass etwas kaputt ist. Finde dein Symptom unten. Für Fragen der Art „Wie mache ich ...?“ siehe [die FAQ](51-faq.md).

Wenn dein Problem hier nicht steht, führe `omarchy debug` in einem Terminal aus. Wähle _Upload log_ und teile den Link in #omarchy-help auf [Discord](https://omarchy.org/discord). Wenn du offline bist, wähle _Save in current directory_ und teile das Log, wenn du wieder online bist.

## Installation und Start

### Der USB-Stick bootet nicht

Schalte **Secure Boot** in deinen UEFI-Einstellungen (der Bildschirm für die Firmware-Einrichtung, auch BIOS genannt) aus, bevor du den Stick startest, aber lasse **TPM 2.0** an. Der Installer kann mit aktiviertem Secure Boot nicht starten. Du [richtest Secure Boot](49-security.md#secure-boot) wieder ein, sobald Omarchy installiert ist. Siehe [Omarchy installieren](02-getting-started.md).

### Ich kann beim Start das Festplattenpasswort nicht eingeben

Du verwendest wahrscheinlich eine Bluetooth-Tastatur. Das Festplattenpasswort kann beim Start nicht über eine solche eingegeben werden, genauso wie du mit einer Bluetooth-Tastatur kein BIOS auf einem PC öffnen kannst. Verwende eine Tastatur mit Kabel oder mit einem 2.4GHz-Dongle. Siehe [Omarchy installieren](02-getting-started.md).

### Windows ist aus dem Boot-Menü verschwunden

Führe `omarchy boot backend` aus, um zu sehen, welchen Bootloader du hast. Halte bei `systemd-boot` während des Starts des Computers `Space` gedrückt, um das Menü anzuzeigen, und wenn Windows dort nicht aufgeführt ist, wähle stattdessen Windows Boot Manager aus dem eigenen Boot-Menü deines Computers. Führe bei `limine` den Befehl `limine-scan` aus, um Windows hinzuzufügen. Siehe [Dual Boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows fragt nach einem BitLocker-Wiederherstellungsschlüssel

Das passiert, wenn Windows mit BitLocker aus dem Boot-Menü von Omarchy gestartet wird. Starte es stattdessen aus dem eigenen Boot-Menü deines Computers. Siehe [Dual Boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Die Einrichtung von Secure Boot schlägt fehl oder meldet einen Fehler

Siehe die [Tabelle zur Fehlerbehebung bei Secure Boot](49-security.md#troubleshooting).

## Aktualisierungen

### Ein Update hat mein System kaputt gemacht

Kehre zu dem Snapshot zurück, der direkt vor dem Update erstellt wurde: Siehe [System-Snapshots](48-system-snapshots.md). Wenn das nicht hilft, führe `omarchy debug` aus, wähle _Upload log_ und teile den Link in #omarchy-help auf [Discord](https://omarchy.org/discord). Als letztes Mittel stellt `omarchy reinstall` jedes Standardpaket und jede Standardkonfiguration wieder her und überschreibt deine eigenen Konfigurationsänderungen. Siehe [Zurücksetzen auf die Standardwerte](44-dotfiles.md#resetting-to-the-defaults).

## Anmeldung

### Mein Passwort wird bei der Anmeldung oder bei sudo abgelehnt

Du hast es wahrscheinlich zehnmal falsch eingegeben und wurdest ausgesperrt. Die Sperre hebt sich nach zwei Minuten von selbst auf.

Wenn du ein anderes Administratorkonto hast, drücke `Ctrl + Alt + F2`, um dich damit an einer Textkonsole anzumelden, und führe `sudo faillock --reset --user <your-username>` aus. Warte andernfalls, bis die Sperre aufgehoben ist, bevor du es erneut versuchst.

### Mein Passwort wird akzeptiert, aber ich kehre zum Anmeldebildschirm zurück

Eine defekte Datei für die Sitzungsumgebung kann verhindern, dass der Desktop startet, selbst wenn dein Passwort korrekt ist. Das ist besonders dann eine Prüfung wert, nachdem du `~/.config/uwsm/env.d/` bearbeitet hast.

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

Ein fataler Fehler während der Ausführung eines Overrides kann verhindern, dass der Desktop startet. Ein Rollback auf einen System-Snapshot lässt diese Dateien in `/home` so, wie sie sind.

Sobald du dich anmelden kannst, repariere die gespeicherte Kopie, bevor du sie zurückverschiebst. `bash -n` findet Syntaxfehler, ohne die Datei auszuführen. Halte ein funktionierendes Terminal offen, während du Änderungen testest.

### Der Desktop startet nicht, oder die Maschine hat zu wenig Speicher dafür

Tiny ist Omarchy, bei dem alles außer dem Window Manager entfernt wurde. Du bekommst Hyprland mit deinen Hotkeys und echten Fenstern, eine kleine Statusleiste mit den Workspaces, der Uhr und dem Akku sowie einen kleinen Launcher auf `Super + Space`, der Apps öffnet und neu startet oder herunterfährt. Die obere Leiste, die Panels, die Benachrichtigungen und die Animationen bleiben aus.

Du brauchst es in zwei Fällen: als Weg zurück, wenn der vollständige Desktop nicht hochkommt, oder um eine Maschine mit sehr wenig Speicher zu betreiben (ein Laptop mit 2 GB, ein Raspberry Pi) oder eine, die ihren gesamten Speicher für eine Aufgabe hergeben soll, etwa ein lokales Modell.

Um für einen Boot hineinzukommen, wenn der Desktop kaputt ist:

1. Rufe das Boot-Menü auf, während der Computer startet. Halte bei systemd-boot `Space` gedrückt. Drücke bei Limine eine beliebige Taste, sobald es erscheint. (`omarchy boot backend` hat dir gesagt, welchen du hast, als noch alles funktionierte; wenn du es nicht weißt, probiere beides.)
2. Wähle bei systemd-boot _Tiny Omarchy_. Drücke bei Limine `e` beim Omarchy-Eintrag und füge `omarchy.tiny` am Ende der Kernel-Kommandozeile hinzu.
3. Melde dich an, öffne ein Terminal und repariere, was kaputt ist. Der nächste Boot ist wieder der vollständige Desktop.

Um in Tiny zu bleiben, bis du etwas anderes sagst:

1. Öffne das System-Menü (`Super + Escape`), halte `Ctrl` gedrückt, und _Reboot_ verwandelt sich in _Reboot into Tiny_. Oder führe `omarchy system tiny on` aus.
2. Um zurückzukommen, führe `omarchy system tiny off` aus, wodurch in den vollständigen Desktop neu gestartet wird.

`omarchy system tiny status` sagt dir, in welchem Modus du bist und welcher beim nächsten Boot verwendet wird.

Einige Dinge funktionieren in Tiny anders, weil die Teile, die sie normalerweise erledigen, nicht laufen:

- Das Sperren mit `Super + Ctrl + L`, das Schließen des Deckels oder das Suspendieren meldet dich ab und bringt dich zum Anmeldebildschirm. Nichts sperrt, wenn die Maschine untätig herumsteht, aber auf einem Laptop schaltet sich der Bildschirm nach zehn Minuten ohne Tippen oder Bewegen des Zeigers aus (Scrollen, Klicken oder Berühren allein zählt nicht), und jede Taste schaltet ihn wieder ein. Videos und Spiele halten ihn an.
- Es gibt keine Benachrichtigungen.
- Wi-Fi und Bluetooth werden über das Terminal eingerichtet: `nmtui` für Wi-Fi und `omarchy bluetooth start`, um Bluetooth einzuschalten, bevor du `omarchy bluetooth` verwendest.
- Alles, was sonst eine Passwortabfrage anzeigen würde, braucht stattdessen `sudo` in einem Terminal.
- Themes werden mit `omarchy theme set` geändert.

## Tastatur und Anzeige

### Alle meine Super-Hotkeys funktionieren nicht mehr

Auf einigen ASUS ROG und TUF Laptops ist `Fn + Super` eine leicht zu übersehende Tastenkombination, die eine Windows-Tastensperre in der Firmware umschaltet (für Gaming gedacht, damit du ein Spiel nicht aus Versehen verlässt). Nichts auf dem Bildschirm sagt dir, dass es passiert ist. Während die Sperre aktiv ist, sendet Super überhaupt nichts, sodass jeder Omarchy-Hotkey, der Super verwendet, einfach aufhört zu funktionieren, und es sieht so aus, als sei Hyprland kaputt.

Drücke einmal `Fn + Super`, bevor du dich in `~/.config/hypr/` eingräbst, und wenn das Super nicht zurückbringt, drücke es erneut, damit du die Sperre nicht aktiviert lässt. Das ist nicht Fn-Lock, das nur ändert, was die F-Tastenreihe tut.

### Einige Apps sind auf meiner Anzeige riesig

GTK- und X11-Apps werden zunächst für eine 2x-Anzeige gezeichnet. Wenn du eine 1x-Anzeige hast, wähle im Anzeige-Panel (`Super + Ctrl + D`) 1x dafür aus und starte dann jede App neu, die zu groß ist. Siehe [Monitore](34-monitors.md#when-some-apps-come-out-oversized).

Für Spotify kannst du `Ctrl + Minus` verwenden, um die UI zu verkleinern (und `Ctrl + Plus`, um sie zu vergrößern).

## Hardware

### Funktioniert meine gesamte Hardware?

Führe `omarchy rollcall` in einem Terminal aus. Es prüft die Dinge, die auf neuer oder ungewöhnlicher Hardware gern fehlen, und meldet für jede Prüfung pass, fail oder skip, samt dem Grund:

| Prüfung | Besteht, wenn |
| --- | --- |
| `wifi` | Der Wi-Fi-Adapter hat einen Treiber und NetworkManager kann ihn verwenden |
| `bluetooth` | Der Bluetooth-Controller hat einen Treiber und ist eingeschaltet |
| `audio-output` | Lautsprecher oder Kopfhörer erreichen das Soundsystem |
| `audio-input` | Das eingebaute Mikrofon ebenso (Laptops) |
| `panel` | Der eingebaute Bildschirm ist verbunden (Laptops) |
| `backlight` | Die Helligkeit des eingebauten Bildschirms lässt sich einstellen (Laptops) |
| `touchpad` | Das eingebaute Touchpad wird erkannt (Laptops) |
| `graphics` | Der Desktop wird von der GPU gezeichnet, nicht von der CPU |
| `battery` | Akkuladung und Akkuzustand lassen sich auslesen |
| `services` | Kein Systemdienst ist fehlgeschlagen |

Hardware, die deine Maschine nicht hat, wird übersprungen, genauso wie ein Funkmodul, das du selbst ausgeschaltet hast. Hardware, die vorhanden ist, aber keinen funktionierenden Treiber hat, ist ein Fehler.

Benenne die Prüfungen, um nur einige auszuführen, etwa `omarchy rollcall wifi bluetooth`. Es ändert nichts und braucht kein Passwort.

Der Bericht lässt alles Persönliche weg, wie Netzwerknamen, Seriennummern und deinen Benutzernamen, sodass du ihn direkt in ein [GitHub Issue](https://github.com/omacom/omarchy/issues) oder in #omarchy-help auf Discord einfügen kannst.

### Wi-Fi, Bluetooth, Audio oder das Trackpad haben gerade aufgehört zu funktionieren

Bevor du neu startest, versuche, das betroffene Teil für sich allein neu zu starten. _Update > Hardware_ im Omarchy-Menü (`Super + Space`) enthält Wi-Fi, Bluetooth, Audio und Trackpad, und das erneute Laden eines davon beseitigt die Mehrheit der Situationen der Art „vor fünf Minuten ging es noch“: ein Bluetooth-Headset, das sich nicht wiederverbindet, ein Trackpad, das nach einem Suspend tot war, Sound, der verschwunden ist, als du einen Monitor abgesteckt hast.

### Meine externen Lautsprecher spielen nichts ab

Wahrscheinlich, weil sie nicht als primäre Ausgabe eingestellt sind. Klicke auf das Lautsprechersymbol auf der rechten Seite der oberen Leiste, und es öffnet sich das Lautstärke-Panel, in dem du das Ausgabegerät auswählen kannst (und auch die Lautstärke pro App mischen).

### Die Lautsprecher meines Laptops klingen komisch

Auf einigen Laptops wendet Omarchy automatisch ein Speaker-Tuning an, das den Frequenzgang der eingebauten Lautsprecher korrigiert. `omarchy audio tuning status` sagt dir, ob eines auf deiner Maschine aktiv ist, und `omarchy audio tuning off` schaltet es aus, wenn du die Lautsprecher lieber roh hören willst.

### Suspend oder Hibernation funktioniert nicht zuverlässig

Nicht alle Hardware schläft gut. Du kannst Suspend mit `omarchy toggle suspend` ausblenden und Hibernation mit `omarchy hibernation remove` entfernen. Siehe [Strom, Ruhezustand und Hibernation](37-system-sleep.md).

### Die Kamera an meinem Intel Mac wird nicht angezeigt

Ihre Firmware wird heruntergeladen, sobald der Mac online war. Siehe [die FaceTime HD Kamera](05-mac-support.md#the-facetime-hd-camera).

## Apps

### Die Autorisierungsabfragen von 1Password für den SSH-Agent oder die CLI erscheinen nicht

Dafür gibt es zwei mögliche Gründe:

1. Die Hardwarebeschleunigung ist aus. Damit die ausführliche Genehmigungsabfrage erscheint, muss _Settings > Advanced > Use Hardware Acceleration_ in 1Password eingeschaltet sein. Dafür ist ein Neustart nötig, bevor es funktioniert.
2. Du hast 1Password seit dem Hochfahren nicht gestartet. Starte es, und die Abfragen erscheinen.

![Erweiterte Einstellungen von 1Password mit aktivierter Option Use Hardware Acceleration](images/troubleshooting-1password.webp)
