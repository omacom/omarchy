# Dual-Boot mit Windows

Du kannst Omarchy neben Windows (oder einem anderen OS) auf demselben Laufwerk installieren und beim Start des Computers zwischen ihnen wählen. Omarchy braucht nur nicht zugeordneten Speicherplatz, den du schaffst, indem du Windows verkleinerst. Die Omarchy-Seite ist genau wie bei einer Installation auf dem gesamten Laufwerk verschlüsselt, mit LUKS, der standardmäßigen Linux-Festplattenverschlüsselung.

Das Ganze läuft in vier Schritten:

1. Schalte [BitLocker](#bitlocker) in Windows aus, falls es eingeschaltet ist.
2. [Schaffe Platz](#making-space-on-windows), indem du die Windows-Partition verkleinerst.
3. [Installiere Omarchy](#installing-omarchy) in den freien Speicherplatz.
4. [Wähle dein OS](#choosing-your-os-at-boot) beim Booten.

Sichere alles, dessen Verlust du dir nicht leisten kannst, bevor du anfängst. Die Größe von Partitionen zu ändern ist Routine, aber es ist trotzdem eine Operation an deinem Laufwerk.

## BitLocker

BitLocker ist die Festplattenverschlüsselung von Windows, und der Omarchy-Installer stoppt, wenn die Festplatte sie noch verwendet. Also schalte sie zuerst aus:

1. Schalte in Windows BitLocker für jedes Laufwerk auf dieser Festplatte in **Systemsteuerung > BitLocker-Laufwerkverschlüsselung** aus, oder schalte **Einstellungen > Datenschutz & Sicherheit > Geräteverschlüsselung** aus.
2. Warte, bis die Entschlüsselung abgeschlossen ist, bevor du das Volume verkleinerst.

BitLocker nur auszusetzen reicht hier nicht. (Aussetzen ist das, was du tust, bevor du [Secure Boot einrichtest](49-security.md#windows-and-bitlocker), was eine andere Aufgabe ist.)

![Windows-Einstellungen mit ausgeschalteter Geräteverschlüsselung](images/dual-boot-7.webp)

## Platz auf Windows schaffen

1. Tippe `disk management` in das Startmenü und wähle die Option **Festplattenpartitionen erstellen und formatieren**.

   ![Das Windows-Startmenü wird nach "disk management" durchsucht](images/dual-boot-1.webp)

2. Klicke mit der rechten Maustaste auf die Windows-Partition und wähle **Volume verkleinern**.

   ![In der Datenträgerverwaltung wird mit der rechten Maustaste auf die Partition C: geklickt und Volume verkleinern gewählt](images/dual-boot-2.webp)

3. Gib ein, um wie viel du das Volume verkleinern möchtest. Das wird die Größe deiner zukünftigen Omarchy-Installation, einschließlich ihrer Boot-Partition.

   ![Der Dialog zum Verkleinern mit 51200 MB als eingegebener Betrag für die Verkleinerung](images/dual-boot-3.webp)

Wenn du fertig bist, solltest du etwa das hier sehen, wobei der 50GB-Abschnitt in diesem Beispiel der Bereich ist, in dem Omarchy installiert wird.

![Die Datenträgerverwaltung zeigt 50 GB nicht zugeordneten Speicherplatz nach der Partition C:](images/dual-boot-4.webp)

## Omarchy installieren

Starte vom Omarchy-USB-Stick und durchlaufe den Installer wie in [Omarchy installieren](02-getting-started.md). Der einzige Unterschied kommt, nachdem du deine Festplatte ausgewählt hast: Du bekommst die Option **Installation in freiem Speicherplatz**. Wähle sie, damit der Installer nicht die gesamte Festplatte löscht.

![Der Installer mit ausgewählter Option "Installation in freiem Speicherplatz (neben vorhandenen Daten)"](images/dual-boot-5.webp)

Bestätige, dass alles gut aussieht, und warte wie gewohnt, bis die Installation abgeschlossen ist.

![Der Installer fragt nach einer Bestätigung, Omarchy in den 50 GB freien Speicherplatz zu installieren](images/dual-boot-6.webp)

## Dein OS beim Booten wählen

Wie du zwischen Omarchy und Windows wählst, hängt von deinem Bootloader ab, dem kleinen Programm, das das Betriebssystem startet. Führe `omarchy boot backend` aus, um zu sehen, welchen du hast:

| Es gibt aus | So gelangst du zu Windows |
| --- | --- |
| `systemd-boot` | Windows erscheint von selbst im Boot-Menü. Falls das Menü nicht erscheint, halte `Space` gedrückt, während der Computer startet. Falls Windows nicht aufgeführt ist, wähle stattdessen Windows Boot Manager aus dem eigenen Boot-Menü deines Computers. |
| `limine` | Führe `limine-scan` aus, um Windows zum Menü hinzuzufügen. Drücke eine beliebige Taste, sobald Limine startet, um das Menü zu öffnen. |

## BitLocker wieder einschalten

Wenn du BitLocker später wieder einschaltest, starte Windows aus dem eigenen Boot-Menü deines Computers statt aus dem von Omarchy. Aus Omarchys Menü gestartet, fragt Windows nach seinem BitLocker-Wiederherstellungsschlüssel.

Und wenn du danach Secure Boot einrichtest, [setze BitLocker aus](49-security.md#windows-and-bitlocker), bevor du es tust.

## Windows neu installieren

Wenn dieser Computer mit Windows ausgeliefert wurde, ist sein Produktschlüssel in der Firmware gespeichert. Führe `omarchy windows key` aus, um ihn auszugeben, damit du Windows wieder aktivieren kannst, falls du es auf diesem Rechner jemals neu installierst.
