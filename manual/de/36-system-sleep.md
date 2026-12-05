# System-Schlaf

Omarchy aktiviert den Bereitschaftsmodus standardmäßig und den Ruhezustand, sobald er eingerichtet ist, aber wenn du mit einem von beiden Probleme auf deinem Rechner hast, kannst du sie abschalten.

Auf NVIDIA GB10-Rechnern, wie dem DGX Spark und dem ASUS Ascent GX10, sind Bereitschaftsmodus und Ruhezustand abgeschaltet, wie auch in NVIDIAs DGX OS, weil Schlaf auf dieser Hardware bisher nachweislich nicht funktioniert. Der Schalter für den Bereitschaftsmodus und die Einrichtung des Ruhezustands gelten dort nicht. Um den Schlaf wieder einzuschalten, entferne `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` mit `sudo rm`; der Bereitschaftsmodus kehrt dann ins Menü zurück, und der Ruhezustand kann wie auf anderen Rechnern eingerichtet werden. Mit `sudo omarchy apply hardware --install-user "$USER"` stellst du die Datei wieder her.

### Energieprofile

Auf einem Laptop merkt sich Omarchy dein Energieprofil getrennt für Netzbetrieb und Akkubetrieb und wechselt zwischen den beiden, wenn du das Netzteil einsteckst und aussteckst. Von Haus aus bedeutet das Performance am Netz und Balanced im Akkubetrieb.

Am schnellsten änderst du es über das Energie-Panel in der oberen Leiste (`Super + Ctrl + P`), das die Profile auflistet, die dein Rechner anbietet. Auf unterstützten Laptops legt es auch ein Ladelimit fest, mit einer Auffüllung auf 100% für die Zeit, wenn du reist.

Du siehst, was dein Rechner anbietet, mit `omarchy powerprofiles list`, und stellst das gewünschte Profil für den Zustand, in dem du dich gerade befindest, mit `omarchy powerprofiles set autodetect power-saver` ein. Um den anderen Zustand einzustellen, ohne irgendetwas auszustecken, benenne ihn direkt: `omarchy powerprofiles set battery power-saver`. Was auch immer du auswählst, bekommst du beim nächsten Mal, wenn du dich in diesem Zustand befindest, wieder zurück.

### Bereitschaftsmodus umschalten

Du schaltest den Bereitschaftsmodus um, indem du `omarchy toggle suspend` im Terminal ausführst. Das zeigt/verbirgt nur die Option unter _System_ (oder `Super + Esc`), und dann kannst du sehen, ob er auf deinem System zuverlässig funktioniert. Wenn nicht, kannst du ihn mit demselben Befehl wieder verbergen.

### Ruhezustand umschalten

Du richtest den Ruhezustand ein, indem du `omarchy hibernation setup` im Terminal ausführst (er ist auf Apple Silicon Macs nicht verfügbar). Der Ruhezustand erstellt ein /swap-Subvolume auf deinem Boot-Laufwerk in der Größe deiner physischen RAM-Zuteilung, also stell sicher, dass du reichlich Platz übrig hast. Auf einem 32GB-Rechner brauchst du für dieses Volume immer 32GB+ frei. Der Ruhezustand funktioniert sowohl mit systemd-boot als auch mit Limine, aber nicht, solange [Secure Boot](48-security.md#secure-boot) eingeschaltet ist.

Nach der Einrichtung siehst du die Ruhezustand-Option unter _System_ (oder `Super + Esc`), und dann kannst du sehen, ob er auf deinem System zuverlässig funktioniert. Wenn nicht, kannst du ihn wieder entfernen, indem du `omarchy hibernation remove` ausführst.
