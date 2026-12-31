# System-Snapshots

Ein Snapshot ist eine gespeicherte Kopie deines Systems, in die du wieder booten kannst, wenn etwas kaputtgeht. Omarchy erstellt automatisch einen vor jedem Update, sodass ein fehlerhaftes Update nie mehr als einen Neustart davon entfernt ist, rückgängig gemacht zu werden. Du kannst jederzeit mit `omarchy snapshot create` selbst einen erstellen.

Ein Snapshot umfasst das System, nicht deine eigenen Dateien. Er stellt das Root-Dateisystem wieder her, in dem das Betriebssystem und seine Pakete liegen, aber nicht `/home`. Er ist also die Lösung für ein kaputtes System-Update und keine Möglichkeit, verlorene persönliche Dateien wiederherzustellen. Dafür brauchst du dein eigenes Backup: siehe [Snapshots sind keine Backups](#snapshots-are-not-backups).

## Welchen Bootloader hast du?

Der Bootloader ist das kleine Programm, das Omarchy startet, wenn der Rechner eingeschaltet wird, und dort werden auch die Snapshots beim Booten aufgelistet. Omarchy verwendet einen von zweien, und die Schritte unterscheiden sich. Führe `omarchy boot backend` aus, um zu sehen, welchen du hast:

| Es gibt aus | Du hast | Zu finden auf |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Neue UEFI-Installationen |
| `limine` | Limine | Ältere Installationen, BIOS-Rechner und Intel-Macs |

## Mit systemd-boot

1. **Boote den Snapshot.** Wähle im Omarchy-Menü (`Super + Space`) _System > Snapshots_ und wähle den Snapshot aus, in den du booten möchtest. Der Rechner startet einmalig in ihn neu. Wenn das System dafür nicht weit genug startet, halte `Space` gedrückt, während der Rechner startet, um das Bootmenü zu sehen, in dem alle Snapshots, der neueste zuerst, mit ihrer Omarchy-Version und ihrem Datum aufgelistet sind.
2. **Probiere ihn aus.** Ein Snapshot bootet mit einer temporären Schicht obendrauf, sodass du ihn ganz normal verwenden kannst, aber alles, was du änderst, ist beim nächsten Neustart weg.
3. **Mache ihn zu deinem System.** Klicke auf die Benachrichtigung, die erscheint, wenn du dich anmeldest, wähle _System > Snapshots > Diesen Snapshot wiederherstellen_ oder führe `omarchy snapshot restore` aus. Die Wiederherstellung erfolgt, während der Rechner neu startet.

Das System, wie es vor der Wiederherstellung war, bleibt im Bootmenü als _Before restore_, und `omarchy snapshot restore backup` stellt es wieder her.

Vom Terminal aus:

| Befehl | Was er tut |
| --- | --- |
| `omarchy snapshot list` | Listet die Snapshots auf, in die du booten kannst |
| `omarchy snapshot boot 12` | Startet einmalig in Snapshot 12 neu |
| `omarchy snapshot restore 12` | Macht Snapshot 12 beim nächsten Neustart zum System |
| `omarchy snapshot restore --cancel` | Ändert deine Entscheidung vor diesem Neustart |

## Mit Limine

1. **Öffne das Bootmenü.** Es bleibt standardmäßig verborgen, drücke also eine beliebige Taste, sobald Limine startet, um es aufzurufen.
2. **Boote den Snapshot.** Wähle den Snapshot, in den du booten möchtest, anhand von Datum und Version aus. Die Omarchy-Version zum Zeitpunkt des Snapshots wird in der unteren linken Ecke angezeigt.

![Das Limine-Bootmenü mit einer Liste datierter Snapshots unter Omarchy](images/snapshots-bootloader.webp)

3. **Mache ihn zu deinem System.** Sobald du angemeldet bist, erscheint eine Benachrichtigung, die dir sagt, dass du dich in einem bootfähigen Snapshot befindest. Klicke darauf, um die Wiederherstellung zu starten, oder führe `omarchy snapshot restore` aus.

![Eine Benachrichtigung, die sagt, dass du dich in einem Snapshot befindest und ihn vor dem Neustart wiederherstellen solltest](images/snapshots-restore.webp)

Eine Limine-Installation wechselt zu systemd-boot, wenn du _Setup > Sicherheit > Secure Boot_ ausführst (siehe [Secure Boot](49-security.md#secure-boot)). Dieser Wechsel kann nicht rückgängig gemacht werden und löscht die Snapshots, die davor erstellt wurden, stelle also vorher sicher, dass du keinen von ihnen mehr brauchst.

## Was eine Wiederherstellung nicht anrührt

Da `/home` nicht zurückgesetzt wird, können dich nach einer Wiederherstellung zwei Dinge überraschen:

- **Dein Verzeichnis `~/.config` bleibt unverändert.** Wenn du auf eine frühere Version einer Bibliothek oder Anwendung zurückgehst, die ihre Konfigurationsdateien in einem neueren Format speichert, musst du das manuell in Ordnung bringen.
- **Omarchys Aufzeichnung darüber, welche Migrationen bereits gelaufen sind, bleibt ebenfalls erhalten.** Sie liegt in deinem Home-Verzeichnis, sodass Migrationen, die nach der Erstellung des Snapshots gelaufen sind, weiterhin als erledigt markiert bleiben, obwohl die Änderungen, die sie am Root-Dateisystem vorgenommen haben, zurückgesetzt wurden, und das nächste `omarchy update` sie nicht erneut ausführen wird. Wenn du nach einer Wiederherstellung erneut aktualisierst und etwas, das ein früheres Update eingerichtet hatte, immer noch fehlt, ist das der wahrscheinliche Grund.

## Snapshots sind keine Backups

Snapshots schützen das System, nicht deine Arbeit. Sie enthalten nicht dein Home-Verzeichnis und liegen auf demselben Laufwerk wie alles andere, sodass sie eine gelöschte Datei nicht zurückbringen können und weg sind, wenn das Laufwerk stirbt oder der Laptop gestohlen wird. Omarchy sichert deine Dateien nicht für dich. Du musst eine Methode auswählen und sie einrichten.

Die Dinge, die es wert sind, aufbewahrt zu werden, liegen alle in deinem Home-Verzeichnis: deine Dokumente, Bilder und Projekte, deine Einstellungen in `~/.config` und deine Schlüssel in `~/.ssh`. Drei einfache Möglichkeiten, eine zweite Kopie aufzubewahren:

- **Synchronisiere in die Cloud.** Installiere Dropbox über _Install > Service > Dropbox_ und bewahre deine Dokumente in dessen Ordner auf. Siehe [kommerzielle Apps und Dienste](22-commercial-apps-services.md).
- **Kopiere auf ein externes Laufwerk.** Schließe es an und prüfe, wo es in Files erscheint. Wenn es unter `/run/media/$USER/Backup` eingehängt wird, führe `rsync -a ~/ "/run/media/$USER/Backup/home/"` aus. Spätere Durchläufe kopieren geänderte Dateien und behalten Dateien, die du vom Laptop gelöscht hast. Verwende ein verschlüsseltes Laufwerk, wenn du sensible Dateien wie SSH-Schlüssel kopierst.
- **Kopiere auf einen anderen Rechner.** Dasselbe `rsync` funktioniert über SSH: `rsync -a ~/Work/ nas:Work/`. Für einen Ordner, den du während deiner Arbeit kontinuierlich gespiegelt haben möchtest, siehe `rsw` in [Shell-Funktionen](28-shell-functions.md).

Code ist am sichersten, wenn er auf ein Git-Remote gepusht wurde. Welche Einstellungsdateien du aufbewahren solltest, erfährst du unter [dotfiles](44-dotfiles.md).

Egal, wofür du dich entscheidest: Ein Backup, das in derselben Tasche wie der Laptop liegt, deckt nur die Hälfte dessen ab, was schiefgehen kann.
