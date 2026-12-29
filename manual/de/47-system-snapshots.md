# System-Snapshots

Wir erstellen bei jedem Omarchy-Update automatisch Snapshots, aber wenn du deinen eigenen erstellen willst, kannst du `omarchy-snapshot create` verwenden.

Wie du einen Snapshot bootest und wiederherstellst, hängt davon ab, mit welchem Bootloader dein Rechner startet. Neue UEFI-Installationen verwenden systemd-boot; ältere Installationen, BIOS-Rechner und Intel Macs verwenden Limine. `omarchy-boot-backend` verrät dir, welchen du hast. Eine ältere Installation wechselt zu systemd-boot, wenn du _Setup > Security > Secure Boot_ ausführst (siehe [Secure Boot](48-security.md#secure-boot)). Dieser Wechsel lässt sich nicht rückgängig machen und löscht die davor erstellten Snapshots, also stelle vorher sicher, dass du keinen davon mehr brauchst.

## Mit systemd-boot

Wähle im Omarchy-Menü _System > Snapshots_ und wähle den Snapshot aus, in den du booten möchtest. Der Rechner startet einmalig in ihn neu. Oder halte Space gedrückt, während der Rechner startet, um das Boot-Menü zu sehen, in dem jeder Snapshot, neueste zuerst, zusammen mit seiner Omarchy-Version und dem Datum aufgelistet ist.

Ein Snapshot bootet mit einer temporären Schicht darüber, sodass du ihn ganz normal verwenden kannst, aber alles, was du änderst, ist beim nächsten Neustart weg. Um ihn zu behalten, mach ihn zu deinem System: Klicke auf die Benachrichtigung, die erscheint, wenn du dich anmeldest, wähle _System > Snapshots > Restore This Snapshot_ oder führe `omarchy-snapshot restore` aus. Die Wiederherstellung erfolgt, während der Rechner neu startet. Das System, wie es vorher war, bleibt im Boot-Menü als _Before restore_, und `omarchy-snapshot restore backup` stellt es wieder her.

Vom Terminal aus:

- `omarchy-snapshot list` listet die Snapshots auf, die du booten kannst;
- `omarchy-snapshot boot 12` startet einmalig in Snapshot 12 neu;
- `omarchy-snapshot restore 12` macht Snapshot 12 beim nächsten Neustart zum System, und `omarchy-snapshot restore --cancel` ändert deine Entscheidung vor diesem Neustart.

## Mit Limine

Um einen Snapshot zu booten und wiederherzustellen, wählst du ihn im Limine-Bootloader aus. Das Boot-Menü bleibt standardmäßig verborgen, also drücke eine beliebige Taste, sobald Limine startet, um es aufzurufen.

Wähle auf diesem Bildschirm anhand von Datum und Version den Snapshot aus, in den du booten möchtest. Die Version von Omarchy zum Zeitpunkt des Snapshots siehst du in der unteren linken Ecke.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Wenn du darin angekommen bist, erscheint eine Benachrichtigung, die dich darüber informiert, dass du dich in einem bootfähigen Snapshot befindest, und wenn du sie anklickst, startet der Wiederherstellungsprozess. Alternativ kannst du `omarchy-snapshot restore` verwenden.

 ![snapshots-restore](images/snapshots-restore.webp)

## Was eine Wiederherstellung abdeckt

Eine Wiederherstellung stellt dein Root-Dateisystem wieder her, aber nicht dein `/home`. Sie eignet sich also, um ein kaputtes System-Update rückgängig zu machen, aber nicht, um verlorene persönliche Dateien wiederherzustellen.

Das bedeutet auch, dass dein `~/.config`-Verzeichnis so bleibt, wie es ist. Wenn du also auf eine frühere Version einer Bibliothek oder Anwendung zurückgehst, die Konfigurationsdateien in einem neuen Format speichert, musst du das manuell klären.

Dasselbe gilt für Omarchys eigene Aufzeichnung darüber, welche Migrationen bereits gelaufen sind: Sie liegt in deinem Home-Verzeichnis, überlebt also die Wiederherstellung. Migrationen, die nach der Erstellung des Snapshots gelaufen sind, bleiben als erledigt markiert, auch wenn die Änderungen, die sie am Root-Dateisystem vorgenommen haben, rückgängig gemacht wurden, und das nächste `omarchy update` wird sie nicht erneut ausführen. Wenn du also nach einer Wiederherstellung erneut aktualisierst und etwas, das ein früheres Update eingerichtet hatte, immer noch fehlt, ist das der wahrscheinliche Grund.
