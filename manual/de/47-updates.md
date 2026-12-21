# Aktualisierungen

Ein einziger Menüeintrag hält alles aktuell: _Update > Omarchy_ im Omarchy-Menü (`Super + Space`) oder `omarchy update` im Terminal. Er aktualisiert Omarchy selbst und jedes Paket auf dem System und erstellt vorher einen [Snapshot](48-system-snapshots.md), sodass ein fehlerhaftes Update nie mehr als einen Neustart vom Rückgängigmachen entfernt ist.

Wenn eine neue Version verfügbar ist, erscheint rechts neben deiner Uhr ein Symbol mit einem kreisförmigen Pfeil. Klicke darauf, und der Update-Prozess startet.

![Das Update-Symbol neben der Uhr in der oberen Leiste](images/update-available.webp)

### Was ein Update tut

Omarchy selbst wird als reguläre pacman-Pakete (pacman ist der Paketmanager von Arch) aus dem [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs) installiert. Ein Update:

1. Erstellt einen Snapshot des Systems in seinem aktuellen Zustand.
2. Installiert [die neueste Omarchy-Version](https://github.com/omacom/omarchy/releases) und aktualisiert alle Systempakete aus dem [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Führt alle ausstehenden Migrationen aus, die kleinen Skripte, die deine bestehende Einrichtung an die neue Version anpassen.
4. Aktualisiert Pakete aus dem [AUR](https://aur.archlinux.org/), falls du welche installiert hast.

### Aktualisiere nicht direkt mit pacman oder yay

Wenn du Arch bereits kennst, könntest du versucht sein, einfach selbst `pacman -Syu` oder `yay -Syu` auszuführen. Dann würdest du aber den Snapshot, die Migrationen und die Konfigurationsaktualisierungen verpassen, die Omarchy zusammen mit neuen Paketen ausführt. Deshalb stoppt Omarchy ein direktes System-Upgrade und verweist dich stattdessen auf `omarchy update`. (Wenn du wirklich weißt, was du tust, sagt dir die Schutzfunktion, wie du sie für eine einzelne Transaktion umgehen kannst.)

### Fehlerhafte Updates zurückrollen

Wenn du nach einem Update ein Problem hast, rolle das System auf den Snapshot zurück, der unmittelbar davor erstellt wurde. Wähle _System > Snapshots_ im Omarchy-Menü oder halte beim Start des Rechners `Space` gedrückt und wähle den Snapshot von vor dem Update. Bei älteren Installationen, die mit Limine starten, drücke beim Starten von Limine eine beliebige Taste und wähle den Snapshot dort aus. Siehe [System-Snapshots](48-system-snapshots.md) für das vollständige Verfahren, einschließlich dessen, was zu tun ist, wenn der Rechner gar nicht mehr startet.

Wenn nicht das Update, sondern deine Konfigurationsdateien defekt sind, siehe [Zurücksetzen auf die Standardwerte](44-dotfiles.md#resetting-to-the-defaults).

### Firmware-Updates

Nicht nur deine Pakete veralten. Viele Laptops und Peripheriegeräte liefern BIOS-, SSD- und Dock-Firmware über den Linux Vendor Firmware Service aus, und _Update > Firmware_ im Omarchy-Menü lädt herunter und installiert, was auch immer für deine Hardware bereitliegt. Beim ersten Ausführen wird `fwupd` installiert. Viele Firmware kann nur während eines Neustarts geschrieben werden, also wundere dich nicht, wenn du zu einem aufgefordert wirst.

Wenn du eine Einstellung im BIOS selbst ändern musst, halte `Alt` im Systemmenü (`Super + Escape`) gedrückt, und _Reboot_ wird zu _Reboot to BIOS_, was direkt in das Firmware-Setup neu startet, ohne beim Booten die richtige Taste erwischen zu müssen. Im Terminal lautet der Befehl `omarchy system firmware`.

### Vier Kanäle

Ein Kanal entscheidet, wie aktuell deine Updates sind. Die meisten Leute sollten bei stable bleiben.

| Kanal | Was du bekommst | Für wen es ist |
| --- | --- | --- |
| stable | Die [offiziellen Versionen](https://github.com/omacom/omarchy/releases/), plus der [stabile Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror), der einen Monat hinter den neuesten Arch-Paketen zurückliegt, sodass neue Inkompatibilitäten erkannt werden, bevor sie dir Probleme bereiten | Alle. Neue Installationen starten hier (edge auf Apple Silicon, wo du unter _Update > Channel_ stable auswählen kannst). |
| RC | Der Release Candidate der nächsten Hauptversion, zur finalen Validierung | Alle, die beim letzten Feinschliff helfen möchten. Komm in #omarchy-release-candidates auf dem Discord vorbei. |
| edge | Die neuesten Entwicklungs-Builds von Omarchy und die neuesten Arch-Pakete, sobald sie verfügbar sind | Leute mit Linux-Erfahrung, die wissen, wie sie ein System mit Problemen wiederherstellen, und die helfen möchten, Probleme früh zu erkennen. |
| dev | Omarchy, direkt mit einem git-Checkout des Quellcodes in `~/omarchy` verknüpft, kombiniert mit den edge-Paketen | Erfahrene Linux-Nutzer, die direkt an Omarchy arbeiten und bereit sind, Defekte in Kauf zu nehmen. |

Wechsle zwischen Kanälen über _Update > Channel_ aus dem Omarchy-Menü oder `omarchy channel set <stable|rc|edge|dev>` im Terminal, mit `omarchy channel current`, um zu sehen, wo du dich befindest.

### Kernel wechseln

Der Kernel ist der Kern von Linux, der Teil, der mit deiner Hardware kommuniziert. Omarchy startet mit seinem eigenen `linux-omarchy`-Kernel, aber du kannst andere daneben installiert lassen, wie den Standard-Arch-`linux`-Kernel oder einen experimentellen Build, den du testest.

Wenn mehr als einer vorhanden ist, listet _Update > Kernel_ im Omarchy-Menü sie mit einem Häkchen neben demjenigen auf, der standardmäßig startet. Wähle einen anderen aus, gib einmal dein Passwort ein, und er startet nach dem nächsten Neustart. Die anderen Kernel bleiben im Boot-Menü, sodass du immer noch von Hand einen auswählen kannst, falls der neue Standard dir Probleme bereitet.

Im Terminal:

- `omarchy kernel` zeigt den aktuellen Standard.
- `omarchy kernel list` zeigt, was installiert ist.
- `omarchy kernel set <kernel>` wechselt.
