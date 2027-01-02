# System-Snapshots

Ein Snapshot ist eine gespeicherte Kopie deines Systems, in die du zurück booten kannst, wenn etwas kaputtgeht. Omarchy erstellt vor jedem Update automatisch einen, sodass ein fehlerhaftes Update nie mehr als einen Neustart davon entfernt ist, wieder rückgängig gemacht zu werden. Du kannst jederzeit mit `omarchy snapshot create` einen eigenen erstellen.

Ein Snapshot umfasst das System, nicht deine eigenen Dateien. Er stellt das Root-Dateisystem wieder her, in dem das Betriebssystem und seine Pakete liegen, aber nicht `/home`. Er ist also die Lösung für ein kaputtes System-Update und keine Möglichkeit, verlorene persönliche Dateien wiederherzustellen. Dafür brauchst du ein eigenes Backup: Siehe [Snapshots sind keine Backups](#snapshots-are-not-backups).

## Welchen Bootloader hast du?

Der Bootloader ist das kleine Programm, das Omarchy startet, wenn der Rechner eingeschaltet wird, und dort werden auch die Snapshots beim Booten aufgelistet. Omarchy verwendet einen von zwei Bootloadern, und die Schritte unterscheiden sich. Führe `omarchy boot backend` aus, um zu sehen, welchen du hast:

| Was ausgegeben wird | Du hast | Zu finden auf |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Neuen UEFI-Installationen |
| `limine` | Limine | Älteren Installationen, BIOS-Rechnern und Intel-Macs |

## Mit systemd-boot

1. **Boote den Snapshot.** Wähle im Omarchy-Menü (`Super + Space`) _System > Snapshots_ und wähle den Snapshot aus, in den du booten möchtest. Der Rechner startet einmalig in diesen Snapshot neu. Wenn das System dafür nicht weit genug startet, halte beim Start des Rechners `Space` gedrückt, um das Boot-Menü zu sehen, in dem jeder Snapshot mit dem neuesten zuerst sowie seiner Omarchy-Version und seinem Datum aufgelistet ist.
2. **Probiere ihn aus.** Ein Snapshot bootet mit einer temporären Schicht darüber, sodass du ihn ganz normal verwenden kannst, aber alles, was du änderst, ist beim nächsten Neustart weg.
3. **Mache ihn zu deinem System.** Klicke auf die Benachrichtigung, die erscheint, wenn du dich anmeldest, wähle _System > Snapshots > Restore This Snapshot_ oder führe `omarchy snapshot restore` aus. Die Wiederherstellung erfolgt, während der Rechner neu startet.

Das System, wie es vor der Wiederherstellung war, bleibt als _Before restore_ im Boot-Menü, und `omarchy snapshot restore backup` stellt es wieder her.

Im Terminal:

| Befehl | Was er macht |
| --- | --- |
| `omarchy snapshot list` | Listet die Snapshots auf, die du booten kannst |
| `omarchy snapshot boot 12` | Startet einmalig in Snapshot 12 neu |
| `omarchy snapshot restore 12` | Macht Snapshot 12 beim nächsten Neustart zum System |
| `omarchy snapshot restore --cancel` | Ändert deine Entscheidung vor diesem Neustart |

## Mit Limine

1. **Öffne das Boot-Menü.** Es bleibt standardmäßig verborgen, also drücke eine beliebige Taste, sobald Limine startet, um es anzuzeigen.
2. **Boote den Snapshot.** Wähle den Snapshot aus, in den du booten möchtest, anhand von Datum und Version. Die Version von Omarchy zum Zeitpunkt des Snapshots wird in der unteren linken Ecke angezeigt.

   ![Das Limine-Boot-Menü mit einer Liste datierter Snapshots unter Omarchy](images/snapshots-bootloader.webp)

3. **Mache ihn zu deinem System.** Sobald du angemeldet bist, erscheint eine Benachrichtigung, die dir mitteilt, dass du dich in einem bootfähigen Snapshot befindest. Klicke darauf, um die Wiederherstellung zu starten, oder führe `omarchy snapshot restore` aus.

   ![Eine Benachrichtigung, die besagt, dass du dich in einem Snapshot befindest und ihn vor einem Neustart wiederherstellen solltest](images/snapshots-restore.webp)

Eine Limine-Installation wechselt zu systemd-boot, wenn du _Setup > Security > Secure Boot_ ausführst (siehe [Secure Boot](49-security.md#secure-boot)). Dieser Wechsel kann nicht rückgängig gemacht werden und löscht die davor erstellten Snapshots, also stelle vorher sicher, dass du keinen davon mehr brauchst.

## Was eine Wiederherstellung nicht berührt

Da `/home` nicht zurückgesetzt wird, können dich nach einer Wiederherstellung zwei Dinge überraschen:

- **Dein Verzeichnis `~/.config` bleibt unverändert erhalten.** Wenn du auf eine frühere Version einer Bibliothek oder Anwendung zurückgehst, die ihre Konfigurationsdateien in einem neueren Format speichert, musst du das manuell in Ordnung bringen.
- **Auch Omarchys Aufzeichnung darüber, welche Migrationen bereits ausgeführt wurden, bleibt erhalten.** Sie liegt in deinem Home-Verzeichnis, sodass Migrationen, die nach der Erstellung des Snapshots ausgeführt wurden, weiterhin als erledigt markiert bleiben, obwohl die Änderungen, die sie am Root-Dateisystem vorgenommen haben, zurückgesetzt wurden, und das nächste `omarchy update` wird sie nicht erneut ausführen. Wenn du nach einer Wiederherstellung erneut aktualisierst und etwas, das ein früheres Update eingerichtet hatte, immer noch fehlt, ist das der wahrscheinliche Grund.

## Snapshots sind keine Backups

Snapshots schützen das System, nicht deine Arbeit. Sie umfassen dein Home-Verzeichnis nicht, und sie liegen auf demselben Laufwerk wie alles andere, sodass sie eine gelöschte Datei nicht zurückbringen können und weg sind, wenn das Laufwerk stirbt oder der Laptop gestohlen wird. Omarchy sichert deine Dateien nicht für dich. Du musst eine Methode auswählen und sie einrichten.

Die Dinge, die es wert sind, aufbewahrt zu werden, liegen alle in deinem Home-Verzeichnis: deine Dokumente, Bilder und Projekte, deine Einstellungen in `~/.config` und deine Schlüssel in `~/.ssh`. Drei einfache Wege, um eine zweite Kopie aufzubewahren:

- **Synchronisiere in die Cloud.** Installiere Dropbox mit _Install > Service > Dropbox_ und bewahre deine Dokumente in seinem Ordner auf. Siehe [kommerzielle Apps und Dienste](22-commercial-apps-services.md).
- **Kopiere auf ein externes Laufwerk.** Schließe es an und prüfe, wo es in Files erscheint. Wenn es unter `/run/media/$USER/Backup` eingehängt wird, führe `rsync -a ~/ "/run/media/$USER/Backup/home/"` aus. Spätere Durchläufe kopieren geänderte Dateien und bewahren Dateien auf, die du vom Laptop gelöscht hast. Verwende ein verschlüsseltes Laufwerk, wenn du sensible Dateien wie SSH-Schlüssel kopierst.
- **Kopiere auf einen anderen Rechner.** Dasselbe `rsync` funktioniert über SSH: `rsync -a ~/Work/ nas:Work/`. Für einen Ordner, den du während deiner Arbeit kontinuierlich gespiegelt haben möchtest, siehe `rsw` in [Shell-Funktionen](28-shell-functions.md).

Code ist am sichersten, wenn er auf ein Git-Remote gepusht wird. Welche Einstellungsdateien du aufbewahren solltest, erfährst du unter [dotfiles](44-dotfiles.md).

Für welche Methode du dich auch entscheidest, ein Backup, das in derselben Tasche wie der Laptop liegt, deckt nur die Hälfte dessen ab, was schiefgehen kann.
