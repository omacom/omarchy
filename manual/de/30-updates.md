# Aktualisierungen

Omarchy und deine Pakete werden über _Update > Omarchy_ im Omarchy-Menü (`Super + Space`) auf dem neuesten Stand gehalten.

Omarchy selbst wird als reguläre pacman-Pakete aus dem [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs) installiert, sodass eine Aktualisierung [die neueste Omarchy-Version](https://github.com/omacom/omarchy/releases) installiert, alle ausstehenden Migrationen ausführt, um dein System mit der neuesten Version zu synchronisieren, und alle Systempakete aus dem [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) und [AUR](https://aur.archlinux.org/) aktualisiert (falls du AUR-Pakete installiert hast).

Wenn neue Versionen veröffentlicht werden, erscheint rechts neben deiner Uhr ein Symbol mit einem kreisförmigen Pfeil. Klicke darauf, und der Aktualisierungsvorgang startet.

![update-available](images/update-available.webp)

### Vier Kanäle

Omarchy wird über vier Kanäle aktualisiert: stable, RC, edge und dev. Neue Installationen starten auf dem stable-Kanal (edge auf Apple Silicon, wo du unter _Update > Channel_ stable auswählen kannst), der den [offiziellen Veröffentlichungen](https://github.com/omacom/omarchy/releases/) folgt sowie dem [stabilen Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror), der einen Monat hinter der neuesten Version zurückliegt, damit wir alle neuen Inkompatibilitäten, die Konfigurationsänderungen erfordern, erkennen können, bevor sie den Leuten Probleme bereiten.

Aber wenn du helfen möchtest, diese potenziellen Probleme aufzuspüren, kannst du den edge-Kanal verwenden. Dadurch folgen deine Omarchy-Pakete den neuesten Entwicklungs-Builds, und du kannst auf die neuesten Arch-Pakete aktualisieren, sobald sie verfügbar sind. Du solltest das nur tun, wenn du Erfahrung mit Linux hast und weißt, wie man ein System mit Problemen wiederherstellt.

Vor jeder neuen größeren Veröffentlichung führen wir die abschließende Validierung über den RC-Kanal durch. Wenn du beim letzten Feinschliff helfen möchtest, komm in #omarchy-release-candidates auf dem Discord vorbei.

Schließlich gibt es den dev-Kanal, der Omarchy direkt mit einem git-Checkout des Quellcodes in `~/omarchy` verknüpft, kombiniert mit den edge-Paketen. Du solltest diesen Kanal nur verwenden, wenn du ein erfahrener Linux-Benutzer bist, direkt an Omarchy arbeitest und bereit bist, Defekte in Kauf zu nehmen.

Du kannst zwischen den Kanälen über _Update > Channel_ im Omarchy-Menü wechseln (oder mit `omarchy channel set <stable|rc|edge|dev>` im Terminal, mit `omarchy channel current`, um zu sehen, wo du dich befindest).

### Kernel wechseln

Omarchy startet seinen eigenen `linux-omarchy`-Kernel, aber du kannst daneben andere installiert lassen, wie den Standard-Arch-`linux`-Kernel oder einen experimentellen Build, den du testest. Wenn mehr als einer vorhanden ist, listet _Update > Kernel_ im Omarchy-Menü sie mit einem Häkchen neben demjenigen auf, der standardmäßig startet. Wähle einen anderen aus, gib einmal dein Passwort ein, und er startet nach dem nächsten Neustart. Die anderen Kernel bleiben im Boot-Menü, sodass du weiterhin von Hand einen auswählen kannst, falls der neue Standard dir Probleme bereitet. Im Terminal ist es `omarchy kernel`, um den aktuellen Standard zu sehen, `omarchy kernel list` für das, was installiert ist, und `omarchy kernel set <kernel>` zum Wechseln.

### Firmware-Aktualisierungen

Deine Pakete sind nicht das Einzige, was veraltet. Viele Laptops und Peripheriegeräte liefern BIOS-, SSD- und Dock-Firmware über den Linux Vendor Firmware Service aus, und _Update > Firmware_ im Omarchy-Menü holt und installiert alles, was für deine Hardware bereitliegt. Beim ersten Ausführen installiert es `fwupd`. Viel Firmware kann nur während eines Neustarts geschrieben werden, also wundere dich nicht, wenn du zu einem aufgefordert wirst.

Wenn du eine Einstellung im BIOS selbst ändern musst, halte `Alt` im Systemmenü (`Super + Escape`) gedrückt, und _Reboot_ wird zu _Reboot to BIOS_, was direkt in das Firmware-Setup neu startet, ohne beim Booten die richtige Taste erwischen zu müssen. Vom Terminal aus ist es `omarchy system firmware`.

### Warnung zu direkten pacman/yay-Aktualisierungen

Wenn du bereits mit Arch vertraut bist, könntest du versucht sein, einfach selbst `pacman -Syu` oder `yay -Syu` auszuführen, aber wenn du das tust, verpasst du den Snapshot, die Migrationen und die Konfigurationsaktualisierungen, die Omarchy zusammen mit neuen Paketen ausführt. Deshalb stoppt Omarchy tatsächlich ein direktes System-Upgrade und verweist dich stattdessen auf `omarchy update`. (Wenn du wirklich weißt, was du tust, sagt dir die Schutzfunktion, wie du sie für eine einzelne Transaktion umgehen kannst.)

### Schlechte Aktualisierungen zurückrollen

Wenn du nach einer Aktualisierung jemals ein Problem hast, kannst du dein System auf den Snapshot zurückrollen, der vor der Aktualisierung erstellt wurde. Wähle bei neuen Installationen _System > Snapshots_ im Omarchy-Menü oder halte `Space` gedrückt, während der Rechner startet, und wähle den Snapshot von vor der Aktualisierung. Drücke bei älteren Installationen, die mit Limine booten, eine beliebige Taste, wenn Limine startet, und wähle dort den Snapshot aus. Siehe [System-Snapshots](47-system-snapshots.md), um einen Snapshot wieder zu deinem System zu machen.

![bootloader](images/bootloader.webp)

Falls deine Konfigurationsdateien irgendwie beschädigt wurden, kannst du auch eine Omarchy-Neuinstallation mit `omarchy reinstall` im Terminal durchführen. Dadurch werden alle standardmäßigen Omarchy-Pakete neu installiert, du wirst auf stable gesetzt (edge auf Apple Silicon) und alle Pakete, die zu neu sind, werden herabgestuft, und alle Konfigurationsdateien werden zurückgesetzt. Beachte, dass alle deine Benutzerkonfigurationsänderungen an den Omarchy-Standards dabei überschrieben werden!
