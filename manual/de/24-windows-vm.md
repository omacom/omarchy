# Windows VM

Wenn es ein Windows-Programm gibt, das du unbedingt brauchst, wie Microsoft Office, kannst du Windows 11 in einer virtuellen Maschine (VM) direkt auf deinem Omarchy-Desktop ausführen. Sie ist für normale Anwendungen gedacht: Es gibt kein GPU-Passthrough, also eignet sie sich nicht für Gaming oder Videobearbeitung. Sie ist nur auf x86_64-Rechnern verfügbar.

## Installation

Bevor du loslegst, prüfe zwei Dinge:

- **Virtualisierung.** Dein Rechner braucht KVM, die in Linux eingebaute Virtualisierung, die die meisten Rechner unterstützen. Sie ist manchmal im BIOS ausgeschaltet, und das Installationsprogramm sagt dir, wenn das der Fall ist.
- **Speicherplatz.** Du brauchst so viel, wie du Windows gibst, plus etwa 10GB für das Image selbst.

Dann:

1. Wähle _Install > Windows_ aus dem Omarchy-Menü (`Super + Space`).
2. Beantworte, wie viel RAM, wie viele CPU-Kerne und wie viel Speicherplatz du abgeben willst (64GB oder mehr ist die vernünftige Untergrenze).
3. Wähle einen Windows-Benutzernamen und ein Passwort. Lässt du diese leer, bekommst du `docker` / `admin`.
4. Warte auf den Download. 10-15 Minuten sind normal, und du kannst den Fortschritt im Browser unter `http://127.0.0.1:8006` verfolgen. Der Browser fragt vor dem Öffnen der Konsole denselben Benutzernamen und dasselbe Passwort ab.

![Ein Windows-Desktop mit geöffnetem Outlook, der in einem Fenster auf Omarchy läuft](images/windows-vm.webp)

## Verwendung

Sobald sie installiert ist, starte _Windows_ aus dem Omarchy-Menü (`Super + Space`). Das startet die VM, falls sie nicht schon läuft, und verbindet dich im Vollbild über RDP, Windows' eigenes Remote-Desktop-Protokoll, mit ihr. Gib ihr bei einem Kaltstart 15-30 Sekunden.

Die Sitzung überträgt Ton, dein Mikrofon und eine gemeinsame Zwischenablage, sodass das Kopieren von Text zwischen Linux und Windows einfach funktioniert. Die Auflösung folgt deinem Fenster, und Omarchy reicht deine Anzeige-Skalierung durch, sodass es auf einem HiDPI-Bildschirm kein verschwommenes Durcheinander ist.

Wenn du das Fenster schließt, fährt die VM automatisch herunter. Wenn du sie lieber weiterlaufen lassen willst, sagen wir, da drin arbeitet gerade etwas vor sich hin, starte sie stattdessen mit `omarchy windows vm launch --keep-alive`.

Die restlichen Steuerungen laufen über denselben Befehl:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Dateien teilen

Das Verzeichnis `~/Windows` in deinem Home-Verzeichnis wird automatisch mit der VM geteilt. Lege dort Dateien ab, wenn du willst, dass Windows darauf zugreifen kann. Die eigene virtuelle Festplatte der VM liegt in `~/.windows`.

Windows kann auf nichts anderes in deinem Dateisystem zugreifen, also bist du vor allem Fiesen auf der Windows-Seite sicher. Auch nichts in deinem Netzwerk kann Windows erreichen: Seine Ports antworten nur auf localhost, und die Web-Konsole auf Port 8006 fragt den Windows-Benutzernamen und das Passwort ab, sodass kein anderes lokales Konto die VM steuern kann.

Beide Ordner können Symlinks auf Verzeichnisse sein, die dir gehören, was praktisch ist, wenn du die virtuelle Festplatte auf einem größeren Laufwerk haben willst. Das Installationsprogramm misst den freien Speicherplatz auf dem Dateisystem, das `~/.windows` tatsächlich enthält. Halte die beiden als getrennte Verzeichnisse und lege keines in das andere: Beim Entfernen wird das Festplattenverzeichnis geleert und das geteilte behalten, und Omarchy weigert sich, irgendetwas zu entfernen, wenn es die beiden nicht auseinanderhalten kann.

## Lizenzierung

Die installierte Version ist Windows 11 Pro, nicht aktiviert. Du brauchst deinen eigenen Lizenzschlüssel, um die gesperrten Funktionen zu nutzen.

Wenn dieser Computer mit Windows ausgeliefert wurde, befindet sich der OEM-Schlüssel auch nach der Installation von Omarchy noch in der Firmware. Gib ihn mit `omarchy windows key` aus. Dieser Schlüssel ist an diesen Rechner gebunden. Er aktiviert ein auf dieser Hardware neu installiertes Windows, aber in der Regel nicht die VM.

## Ändern oder entfernen

Um die Ressourcenzuteilung später zu ändern, führe `omarchy windows vm install` in einem Terminal aus, das die Konfiguration der VM anhand deiner Antworten neu schreibt.

Die Docker Compose-Datei der VM liegt unter `/var/lib/omarchy/windows/docker-compose.yml` und gehört root, sodass ein Prozess, der unter deinem Konto läuft, sie nicht umschreiben kann. Wenn du sie von Hand bearbeiten musst (zum Beispiel, um ein USB-Gerät einzubinden), bearbeite sie mit `sudo` und sieh dir alle Optionen im [Dockur Windows-Projekt](https://github.com/dockur/windows) an.

Um das Ganze loszuwerden, verwende _Remove > Windows_ aus dem Omarchy-Menü. Das löscht die Festplatte der VM in `~/.windows` und alles, was in Windows installiert ist, also kopiere vorher alles, was du brauchst, aus der VM heraus. Dein geteilter Ordner `~/Windows` bleibt unangetastet.
