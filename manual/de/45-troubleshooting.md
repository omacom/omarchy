# Fehlerbehebung

### Ich habe mein System mit einem Update kaputt gemacht!

Versuche zuerst, [dein System zurückzusetzen](47-system-snapshots.md) auf die Version vor deinem letzten Update. Wenn das nicht funktioniert, verwende `omarchy-debug`, um dein Problem auf #omarchy-help im Discord zu teilen. Und wenn alles andere fehlschlägt, kannst du die Standard-Konfigurationen und -Pakete mit `omarchy-reinstall` neu installieren.

### Warum sind manche Apps auf meinem Display so groß?

Omarchy geht bei GTK- und X11-Apps von einem hochauflösenden 2x-Display aus, daher setzt es `GDK_SCALE` auf 2, bis du im Display-Panel eine Skalierung wählst (`Super + Ctrl + D`). Wenn du ein 1x-Display hast und GTK- oder X11-Apps überdimensioniert dargestellt werden, wähle im Display-Panel 1x dafür aus, oder füge `hl.env("GDK_SCALE", "1")` zu `~/.config/hypr/monitors.lua` hinzu (und starte dann jede überdimensionierte App neu). Siehe [das Handbuch zu Monitoren](33-monitors.md).

Für Spotify kannst du `Ctrl + Minus` verwenden, um die UI zu verkleinern (und `Ctrl + Plus`, um sie zu vergrößern).

### Warum funktionieren alle meine Super-Tastenkombinationen plötzlich nicht mehr?

Bei einigen ASUS ROG- und TUF-Laptops ist `Fn + Super` eine leicht zu übersehende Tastenkombination, die eine Firmware-Sperre für die Windows-Taste umschaltet (gedacht für Gaming, damit du ein Spiel nicht versehentlich verlässt). Nichts auf dem Bildschirm zeigt dir an, dass das passiert ist. Während die Sperre aktiv ist, sendet Super überhaupt nichts — sodass jede Omarchy-Tastenkombination, die Super verwendet, einfach nicht mehr funktioniert, und es so aussieht, als wäre Hyprland kaputt.

Drücke einmal `Fn + Super`, bevor du dich in `~/.config/hypr/` vertiefst, und wenn das Super nicht zurückbringt, drücke sie erneut, damit du die Sperre nicht aktiviert lässt. Das ist nicht die Fn-Sperre, die nur ändert, was die F-Tastenreihe tut.

### Mein Wi-Fi, Bluetooth, Audio oder Trackpad hat einfach aufgehört zu funktionieren

Bevor du neu startest, versuche, das betroffene Subsystem für sich allein neu zu starten. _Update > Hardware_ im Omarchy-Menü enthält Wi-Fi, Bluetooth, Audio und Trackpad, und das Neuladen eines davon behebt die Mehrheit der „vor fünf Minuten hat es noch funktioniert“-Situationen — ein Bluetooth-Headset, das sich nicht wieder verbinden will, ein Trackpad, das nach einem Suspend tot ist, Sound, der verschwunden ist, als du einen Monitor ausgesteckt hast.

### Warum spielen meine externen Lautsprecher nichts ab?

Wahrscheinlich, weil sie nicht als primäre Ausgabe eingestellt sind. Klicke auf das Lautsprecher-Symbol auf der rechten Seite der Leiste, dann öffnet sich das Lautstärke-Popup, in dem du das Ausgabegerät auswählen kannst (und auch die Lautstärke pro App mischen kannst).

### Meine Laptop-Lautsprecher klingen komisch

Bei einigen Laptops wendet Omarchy automatisch ein Lautsprecher-Tuning an, das den Frequenzgang der eingebauten Lautsprecher korrigiert. `omarchy audio tuning status` sagt dir, ob eines auf deinem Rechner aktiv ist, und `omarchy audio tuning off` schaltet es aus, wenn du die Lautsprecher lieber pur hören möchtest.

### Warum kann ich mich nicht mit meinem Passwort einloggen oder sudo verwenden?

Du hast es wahrscheinlich zehnmal falsch eingegeben und wurdest ausgesperrt. Die Sperre hebt sich nach zwei Minuten von selbst auf. Wenn du nicht warten kannst und das auf dem Sperrbildschirm passiert, kannst du `CTRL + ALT + F2` drücken, um ein neues TTY zu starten, in dem du dich als root einloggen kannst, und dann `faillock --reset --user [your-username]` ausführen. Das setzt die Sperre zurück, und du kannst weitermachen.

### Mein Passwort wird akzeptiert, aber ich lande wieder auf dem Login-Bildschirm

Eine kaputte Datei für die Sitzungsumgebung kann verhindern, dass der Desktop startet, selbst wenn dein Passwort korrekt ist. Das lohnt sich besonders zu prüfen, nachdem du `~/.config/uwsm/env.d/` bearbeitet hast.

Drücke `Ctrl + Alt + F2`, logge dich mit deinem normalen Benutzernamen und Passwort ein und sieh dir das Benutzer-Journal des aktuellen Boots an:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Suche nach einem Fehler, der eine deiner Umgebungsdateien benennt, wie zum Beispiel `bad substitution`, direkt vor einer Meldung, dass die Markierung für die Env-Ausgabe nicht gefunden wurde. Verschiebe diese Datei aus `env.d`, bevor du versuchst, dich erneut einzuloggen. Wenn der Fehler zum Beispiel `99-custom` benennt:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM überspringt eine Datei mit einem Syntaxfehler, aber ein fataler Fehler, der erst auftritt, während die Datei läuft, wie `bad substitution`, kann trotzdem verhindern, dass der Desktop startet. Ein Rollback auf einen System-Snapshot repariert diese Dateien nicht, weil `/home` nicht zurückgesetzt wird.

Sobald du dich einloggen kannst, korrigiere die gespeicherte Kopie, bevor du sie zurückverschiebst. `sh -n` fängt Syntaxfehler ab, ohne die Datei auszuführen, kann aber nicht jeden Fehler abfangen, der auftritt, wenn sie gesourct wird. Lass ein funktionierendes Terminal offen, während du Änderungen testest.

### Warum erscheinen die 1Password-Autorisierungs-Prompts für 1Password SSH Agent / CLI nicht?

Das kann aus 2 Gründen passieren:

Damit der ausführliche Genehmigungs-Prompt erscheint, muss Settings > Advanced > Use Hardware Acceleration aktiviert sein. _Hinweis: Dafür ist ein Neustart erforderlich, damit es zu funktionieren beginnt._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Oder wenn du 1Password seit dem Hochfahren nicht gestartet hast, wird der Prompt nicht erscheinen.
