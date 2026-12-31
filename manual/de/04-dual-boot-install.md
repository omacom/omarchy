# Dual-Boot mit Windows

Du kannst Omarchy neben Windows (oder einem anderen OS) auf demselben Laufwerk installieren und beim Start des Computers zwischen ihnen wählen. Omarchy braucht nur nicht zugeordneten Speicherplatz, den du schaffst, indem du Windows verkleinerst. Die Omarchy-Seite ist genau wie bei einer Installation auf dem gesamten Laufwerk verschlüsselt, mit LUKS, der standardmäßigen Linux-Festplattenverschlüsselung.

Das Ganze besteht aus vier Schritten:

1. Schalte [BitLocker](#bitlocker) in Windows aus, falls es eingeschaltet ist.
2. [Schaffe Platz](#making-space-on-windows), indem du die Windows-Partition verkleinerst.
3. [Installiere Omarchy](#installing-omarchy) in den freien Speicherplatz.
4. [Wähle dein OS](#choosing-your-os-at-boot) beim Booten.

Sichere alles, dessen Verlust du dir nicht leisten kannst, bevor du anfängst. Die Größe von Partitionen zu ändern ist Routine, aber es ist trotzdem eine Operation an deinem Laufwerk.

## BitLocker

BitLocker ist die Festplattenverschlüsselung von Windows, und das Omarchy-Installationsprogramm hält an, wenn die Festplatte sie noch verwendet. Schalte sie also zuerst aus:

1. Schalte in Windows BitLocker für jedes Laufwerk auf dieser Festplatte in **Control Panel > BitLocker Drive Encryption** aus, oder schalte **Settings > Privacy & security > Device encryption** aus.
2. Warte, bis die Entschlüsselung abgeschlossen ist, bevor du das Volume verkleinerst.

BitLocker nur auszusetzen reicht hier nicht aus. (Aussetzen ist das, was du tust, bevor du [Secure Boot einrichtest](49-security.md#windows-and-bitlocker), was eine andere Aufgabe ist.)

![Windows-Einstellungen mit ausgeschalteter Geräteverschlüsselung](images/dual-boot-7.webp)

## Platz unter Windows schaffen

1. Tippe `disk management` im Startmenü ein und wähle die Option **Create and format hard disk partitions** aus.

![Durchsuchen des Windows-Startmenüs nach "disk management"](images/dual-boot-1.webp)

2. Klicke mit der rechten Maustaste auf die Windows-Partition und wähle **Shrink Volume**.

![Rechtsklick auf die C:-Partition in der Datenträgerverwaltung und Auswahl von Shrink Volume](images/dual-boot-2.webp)

3. Gib den Betrag ein, um den du das Volume verkleinern möchtest. Das wird die Größe deiner zukünftigen Omarchy-Installation sein, einschließlich ihrer Boot-Partition.

![Der Verkleinern-Dialog mit 51200 MB als eingegebenem Betrag für die Verkleinerung](images/dual-boot-3.webp)

Wenn du fertig bist, solltest du so etwas wie das hier sehen, wobei der 50GB-Abschnitt in diesem Beispiel der Ort ist, an dem Omarchy installiert wird.

![Datenträgerverwaltung, die 50 GB nicht zugeordneten Speicherplatz nach der C:-Partition zeigt](images/dual-boot-4.webp)

## Omarchy installieren

Boote den Omarchy-USB-Stick und durchlaufe das Installationsprogramm wie in [Omarchy installieren](02-getting-started.md). Der einzige Unterschied kommt, nachdem du deine Festplatte ausgewählt hast: Du erhältst die Option **Free space install**. Wähle sie aus, damit das Installationsprogramm nicht die gesamte Festplatte löscht.

![Das Installationsprogramm mit ausgewählter Option "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Bestätige, dass alles gut aussieht, und warte wie normal, bis die Installation abgeschlossen ist.

![Das Installationsprogramm, das um Bestätigung bittet, Omarchy in die 50 GB freien Speicherplatz zu installieren](images/dual-boot-6.webp)

## Dein OS beim Booten wählen

Wie du zwischen Omarchy und Windows wählst, hängt von deinem Bootloader ab, dem kleinen Programm, das das Betriebssystem startet. Führe `omarchy boot backend` aus, um zu sehen, welchen du hast:

| Es gibt aus | So gelangst du zu Windows |
| --- | --- |
| `systemd-boot` | Windows taucht von selbst im Boot-Menü auf. Wenn das Menü nicht erscheint, halte `Space` gedrückt, während der Computer startet. Wenn Windows nicht aufgeführt ist, wähle stattdessen Windows Boot Manager aus dem eigenen Boot-Menü deines Computers. |
| `limine` | Führe `limine-scan` aus, um Windows zum Menü hinzuzufügen. Drücke eine beliebige Taste, sobald Limine startet, um das Menü zu öffnen. |

## BitLocker wieder einschalten

Wenn du BitLocker später wieder einschaltest, starte Windows über das eigene Boot-Menü deines Computers statt über das von Omarchy. Wenn Windows aus Omarchys Menü gestartet wird, fragt es nach seinem BitLocker-Wiederherstellungsschlüssel.

Und wenn du danach Secure Boot einrichtest, [setze BitLocker aus](49-security.md#windows-and-bitlocker), bevor du es tust.

## Windows neu installieren

Wenn dieser Computer mit Windows ausgeliefert wurde, ist sein Produktschlüssel in der Firmware gespeichert. Führe `omarchy windows key` aus, um ihn auszugeben, damit du Windows wieder aktivieren kannst, falls du es jemals auf diesem Rechner neu installierst.
