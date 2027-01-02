# Energie, Standby & Ruhezustand

Dieses Kapitel behandelt, wie dein Rechner Energie spart: das Energieprofil, in dem er läuft, Standby (Schlafmodus, bei dem deine Sitzung im Arbeitsspeicher bleibt) und Ruhezustand (deine Sitzung wird auf die Festplatte gespeichert und der Rechner wird ausgeschaltet). Standby ist standardmäßig aktiviert. Der Ruhezustand ist mit einem Befehl eingerichtet. Wenn sich eines von beiden auf deiner Hardware fehlerhaft verhält, kannst du es ausschalten.

### Energieprofile

Ein Energieprofil wägt Leistung gegen Akkulaufzeit ab. Auf einem Laptop merkt sich Omarchy dein Profil getrennt dafür, ob er am Netz hängt oder im Akkubetrieb läuft, und wechselt zwischen den beiden, wenn du ihn ein- und aussteckst. Standardmäßig heißt das Performance bei Netzstrom und Balanced im Akkubetrieb.

Am schnellsten änderst du es über das Energie-Panel in der oberen Leiste (`Super + Ctrl + P`), das die Profile auflistet, die dein Rechner anbietet. Wenn dein Laptop eine Performance-Taste hat, schaltet sie nacheinander durch sie durch. Auf unterstützten Laptops legt es außerdem eine Ladegrenze fest, mit Aufladung auf 100% für unterwegs.

![Das Energie-Panel mit Akkuladung, Zustand, einem Tag Akkuverlauf und den drei Energieprofilen](images/power-panel.webp)

Aus dem Terminal:

| Befehl | Was er tut |
| --- | --- |
| `omarchy powerprofiles list` | Zeigt die Profile, die dein Rechner anbietet |
| `omarchy powerprofiles set autodetect power-saver` | Legt das Profil für den Zustand fest, in dem du dich gerade befindest |
| `omarchy powerprofiles set battery power-saver` | Legt das Profil für einen Zustand namentlich fest, ohne irgendetwas auszustecken |

Was auch immer du wählst, bekommst du beim nächsten Mal, wenn du in diesem Zustand bist, wieder.

Auf einem Rechner mit sehr wenig Arbeitsspeicher oder einem, der alles, was er hat, einer einzigen Aufgabe geben soll, kannst du Omarchy komplett ohne obere Leiste, Panels und Animationen laufen lassen. Siehe [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Standby ein- und ausschalten

Standby befindet sich im Systemmenü, unter _System_ im Omarchy-Menü oder auf `Super + Esc`. Den Deckel eines Laptops im Akkubetrieb zu schließen, versetzt ihn ebenfalls in den Standby (siehe [Monitore](34-monitors.md#extending-and-mirroring-laptop-displays) dazu, was der Deckel tut, wenn du am Netz hängst).

Wenn Standby auf deinem Rechner nicht zuverlässig funktioniert, führe `omarchy toggle suspend` im Terminal aus, um die Option aus dem Systemmenü auszublenden. Derselbe Befehl bringt sie zurück.

### Ruhezustand ein- und ausschalten

Der Ruhezustand ist nicht eingerichtet, bis du danach fragst:

1. Stelle sicher, dass du genug Festplattenplatz hast. Der Ruhezustand erstellt ein `/swap`-Volume auf deinem Boot-Laufwerk in der Größe deines RAM, auf einem Rechner mit 32GB brauchst du dafür also immer 32GB+ frei.
2. Führe `omarchy hibernation setup` im Terminal aus.
3. Suche nach der Ruhezustand-Option im Systemmenü (_System_ oder `Super + Esc`) und prüfe, ob sie auf deinem System zuverlässig funktioniert.

Wenn nicht, entferne sie wieder mit `omarchy hibernation remove`.

Der Ruhezustand funktioniert mit beiden Bootloadern (systemd-boot oder Limine), aber nicht, solange [Secure Boot](49-security.md#secure-boot) aktiviert ist, und er ist auf Apple Silicon Macs nicht verfügbar.

### NVIDIA DGX Spark und andere GB10-Rechner

Auf NVIDIA GB10-Rechnern wie dem DGX Spark und dem ASUS Ascent GX10 sind Standby und Ruhezustand ausgeschaltet, so wie in NVIDIAs DGX OS, weil noch nicht nachgewiesen wurde, dass Schlaf auf dieser Hardware funktioniert. Der Standby-Schalter und die Einrichtung des Ruhezustands gelten dort nicht.

Um den Schlafmodus trotzdem wieder einzuschalten, entferne `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` mit `sudo rm`. Standby kehrt dann ins Menü zurück, und der Ruhezustand kann wie auf anderen Rechnern eingerichtet werden. `sudo omarchy apply hardware --install-user "$USER"` auszuführen, legt die Datei wieder an.
