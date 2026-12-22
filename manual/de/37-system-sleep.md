# Energie, Ruhezustand & Tiefschlaf

In diesem Kapitel geht es darum, wie deine Maschine Strom spart: das Energieprofil, in dem sie läuft, Suspend (Schlafmodus, bei dem deine Sitzung im Speicher bleibt) und Tiefschlaf (deine Sitzung wird auf die Festplatte gespeichert und die Maschine ausgeschaltet). Suspend ist standardmäßig aktiviert. Tiefschlaf ist mit einem einzigen Befehl eingerichtet. Wenn sich eines davon auf deiner Hardware nicht richtig verhält, kannst du es abschalten.

### Energieprofile

Ein Energieprofil wägt Leistung gegen Akkulaufzeit ab. Auf einem Laptop merkt sich Omarchy dein Profil getrennt für Netzbetrieb und Akkubetrieb und wechselt zwischen den beiden, wenn du das Netzteil ein- oder aussteckst. Ab Werk bedeutet das Performance am Netzstrom und Balanced im Akkubetrieb.

Am schnellsten änderst du es über das Energie-Panel in der oberen Leiste (`Super + Ctrl + P`), das die Profile auflistet, die deine Maschine anbietet. Auf unterstützten Laptops legt es auch ein Ladelimit fest, mit einer Auffüllung auf 100%, wenn du unterwegs bist.

![Das Energie-Panel mit Akkuladung, Gesundheitszustand, einem Tag Akkuverlauf und den drei Energieprofilen](images/power-panel.webp)

Vom Terminal aus:

| Command | What it does |
| --- | --- |
| `omarchy powerprofiles list` | Shows the profiles your machine offers |
| `omarchy powerprofiles set autodetect power-saver` | Sets the profile for the state you're currently in |
| `omarchy powerprofiles set battery power-saver` | Sets the profile for a state by name, without unplugging anything |

Was auch immer du auswählst, ist das, was du beim nächsten Mal in diesem Zustand zurückbekommst.

Auf einer Maschine mit sehr wenig Speicher, oder einer, die alles, was sie hat, für eine einzige Aufgabe geben soll, kannst du Omarchy ganz ohne obere Leiste, Panels und Animationen betreiben. Siehe [Winzig](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Suspend umschalten

Suspend findest du im Systemmenü, unter _System_ im Omarchy-Menü oder über `Super + Esc`. Wenn du den Deckel eines Laptops im Akkubetrieb schließt, wird ebenfalls suspendiert (siehe [Monitore](34-monitors.md#extending-and-mirroring-laptop-displays) dazu, was der Deckel macht, wenn du am Netzstrom bist).

Wenn Suspend auf deiner Maschine nicht zuverlässig funktioniert, führe `omarchy toggle suspend` im Terminal aus, um die Option aus dem Systemmenü auszublenden. Derselbe Befehl bringt sie zurück.

### Tiefschlaf umschalten

Tiefschlaf ist nicht eingerichtet, bis du danach fragst:

1. Stelle sicher, dass du genug Speicherplatz hast. Der Tiefschlaf erstellt ein `/swap`-Volume auf deinem Boot-Laufwerk in der Größe deines RAM, also brauchst du auf einer 32GB-Maschine dafür immer 32GB+ frei.
2. Führe `omarchy hibernation setup` im Terminal aus.
3. Suche nach der Tiefschlaf-Option im Systemmenü (_System_ oder `Super + Esc`) und prüfe, ob sie auf deinem System zuverlässig funktioniert.

Wenn nicht, entferne sie wieder mit `omarchy hibernation remove`.

Der Tiefschlaf funktioniert mit beiden Bootloadern (systemd-boot oder Limine), aber nicht, solange [Secure Boot](49-security.md#secure-boot) aktiviert ist, und er ist auf Apple Silicon Macs nicht verfügbar.

### NVIDIA DGX Spark und andere GB10-Maschinen

Auf NVIDIA GB10-Maschinen, wie der DGX Spark und der ASUS Ascent GX10, sind Suspend und Tiefschlaf abgeschaltet, so wie in NVIDIAs DGX OS, weil Schlafmodus auf dieser Hardware bisher nicht als funktionierend nachgewiesen wurde. Der Suspend-Schalter und die Tiefschlaf-Einrichtung gelten dort nicht.

Um den Schlafmodus trotzdem wieder einzuschalten, entferne `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` mit `sudo rm`. Suspend kehrt dann ins Menü zurück, und der Tiefschlaf kann wie auf anderen Maschinen eingerichtet werden. `sudo omarchy apply hardware --install-user "$USER"` stellt die Datei wieder her.
