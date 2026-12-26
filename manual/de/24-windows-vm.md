# Windows VM

Wenn es ein Windows-Programm gibt, auf das du absolut nicht verzichten kannst, wie Microsoft Office, kannst du Windows 11 in einer virtuellen Maschine (VM) direkt auf deinem Omarchy-Desktop ausführen. Sie ist für normale Anwendungen gedacht: Es gibt kein GPU-Passthrough, also eignet sie sich nicht für Gaming oder Videoschnitt. Sie ist auf x86_64- und aarch64-Maschinen verfügbar (Installation von Windows 11 on Arm auf aarch64, einschließlich Apple Silicon Macs mit Omarchy).

## Installation

Prüfe vor dem Start zwei Dinge:

- **Virtualisierung.** Deine Maschine braucht KVM, die in Linux eingebaute Virtualisierung, die die meisten Maschinen unterstützen. Auf x86_64 ist sie manchmal im BIOS ausgeschaltet; auf aarch64 muss Linux mit Zugriff auf den Hypervisor-Modus (EL2) booten. Das Installationsprogramm sagt dir, wenn KVM nicht verfügbar ist.
- **Speicherplatz.** Du brauchst so viel, wie du Windows gibst, plus etwa 10GB für das Image selbst.

Dann:

1. Wähle _Install > Windows_ aus dem Omarchy-Menü (`Super + Space`).
2. Gib an, wie viel RAM, wie viele CPU-Kerne und wie viel Speicherplatz du abgeben willst (64GB oder mehr ist die sinnvolle Untergrenze).
3. Wähle einen Windows-Benutzernamen und ein Passwort. Lässt du sie leer, bekommst du `docker` / `admin`.
4. Warte den Download ab. 10-15 Minuten sind normal, und du kannst den Fortschritt im Browser unter `http://127.0.0.1:8006` verfolgen. Der Browser fragt denselben Benutzernamen und dasselbe Passwort ab, bevor er die Konsole öffnet.

![Ein Windows-Desktop mit geöffnetem Outlook, ausgeführt in einem Fenster auf Omarchy](images/windows-vm.webp)

## Verwendung

Sobald sie installiert ist, starte _Windows_ aus dem Omarchy-Menü (`Super + Space`). Das startet die VM, falls sie nicht bereits läuft, und verbindet dich im Vollbildmodus über RDP, Windows' eigenes Remote-Desktop-Protokoll, mit ihr. Gib ihr bei einem Kaltstart 15-30 Sekunden.

Die Sitzung überträgt Ton, dein Mikrofon und eine gemeinsame Zwischenablage, sodass das Kopieren von Text zwischen Linux und Windows einfach funktioniert. Die Auflösung folgt deinem Fenster, und Omarchy reicht deine Anzeige-Skalierung durch, sodass es auf einem HiDPI-Bildschirm kein verschwommener Matsch ist.

Wenn du das Fenster schließt, fährt die VM automatisch herunter. Wenn du sie lieber weiterlaufen lassen willst, sagen wir, da arbeitet etwas darin vor sich hin, starte sie stattdessen mit `omarchy windows vm launch --keep-alive`.

Die übrigen Steuerbefehle laufen über denselben Befehl:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Dateien teilen

Das Verzeichnis `~/Windows` in deinem Home-Verzeichnis wird automatisch mit der VM geteilt. Lege dort Dateien ab, wenn du willst, dass Windows darauf zugreifen kann. Die eigene virtuelle Festplatte der VM liegt in `~/.windows`.

Windows kann auf nichts anderes in deinem Dateisystem zugreifen, sodass du vor allem Fiesen auf der Windows-Seite sicher bist. Auch aus deinem Netzwerk kann nichts Windows erreichen: Seine Ports antworten nur auf localhost, und die Webkonsole auf Port 8006 fragt den Windows-Benutzernamen und das Passwort ab, sodass kein anderes lokales Konto die VM steuern kann.

Beide Ordner können Symlinks auf Verzeichnisse sein, die dir gehören, was praktisch ist, wenn du die virtuelle Festplatte auf einem größeren Laufwerk haben willst. Das Installationsprogramm misst den freien Platz auf dem Dateisystem, das tatsächlich `~/.windows` enthält. Halte die beiden als getrennte Verzeichnisse und lege nicht einen in den anderen: Beim Entfernen wird das Festplattenverzeichnis geleert und das geteilte behalten, und Omarchy weigert sich, irgendetwas zu entfernen, wenn es die beiden nicht auseinanderhalten kann.

## Lizenzierung

Installiert wird Windows 11 Pro, nicht aktiviert. Du brauchst einen eigenen Lizenzschlüssel, um die davon abhängigen Funktionen zu nutzen.

Wenn dieser Computer mit Windows ausgeliefert wurde, steckt der OEM-Schlüssel auch nach der Installation von Omarchy noch in der Firmware. Gib ihn mit `omarchy windows key` aus. Dieser Schlüssel ist an diese Maschine gebunden. Er aktiviert ein auf dieser Hardware neu installiertes Windows, aber in der Regel nicht die VM.

## Ändern oder entfernen

Um die Ressourcenzuteilung später zu ändern, führe `omarchy windows vm install` in einem Terminal aus; das schreibt die Konfiguration der VM anhand deiner Antworten neu.

Die Docker Compose-Datei der VM liegt unter `/var/lib/omarchy/windows/docker-compose.yml` und gehört root, sodass ein Prozess, der als du läuft, sie nicht umschreiben kann. Wenn du sie von Hand bearbeiten musst (zum Beispiel, um ein USB-Gerät einzubinden), bearbeite sie mit `sudo` und sieh dir alle Optionen auf [dem Dockur Windows-Projekt](https://github.com/dockur/windows) an.

Um das Ganze loszuwerden, nutze _Remove > Windows_ aus dem Omarchy-Menü. Das löscht die Festplatte der VM in `~/.windows` und alles, was innerhalb von Windows installiert ist, also kopiere vorher alles, was du brauchst, aus der VM heraus. Dein geteilter Ordner `~/Windows` bleibt unangetastet.
