# Dual-Boot-Installation

Du kannst Omarchy auf einer einzelnen Partition neben Windows oder anderen Installationen installieren.

Diese Installationsmethode verschlüsselt die Partition trotzdem mit LUKS, sie ist also effektiv nicht anders als eine Installation auf der gesamten Festplatte und erfordert einfach freien Speicherplatz auf der Festplatte.

## Speicherplatz unter Windows schaffen

Um Omarchy neben Windows zu installieren, gib `disk management` im Startmenü ein und wähle die Option **Create and format hard disk partitions** aus.

 ![dual-boot-1](images/dual-boot-1.webp)

Wenn Windows BitLocker verwendet, [schalte es zuerst aus](#bitlocker). Klicke dann mit der rechten Maustaste auf die Partition und wähle **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Gib den Betrag ein, um den du das Volume verkleinern möchtest. Beachte, dass dies, einschließlich der Boot-Partition, die Größe deiner zukünftigen Omarchy-Installation sein wird.

 ![dual-boot-3](images/dual-boot-3.webp)

Wenn du fertig bist, solltest du etwas wie dies sehen, wobei der 50GB-Abschnitt in diesem Beispiel der Bereich ist, in dem wir Omarchy installieren werden.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy installieren

Der Installationsprozess für Omarchy ist effektiv derselbe wie normal. Nachdem du deine Festplatte ausgewählt hast, bekommst du die Option **Free space install** angeboten. Wähle diese Option, um zu verhindern, dass die gesamte Festplatte gelöscht wird.

 ![dual-boot-5](images/dual-boot-5.webp)

Bestätige, dass alles gut aussieht, und warte wie normal, bis die Installation abgeschlossen ist.
 ![dual-boot-6](images/dual-boot-6.webp)

## Beim Booten dein OS wählen

Führe `omarchy-boot-backend` aus, um zu sehen, welches Boot-Menü du hast:

- **`systemd-boot`:** Windows erscheint von selbst im Menü. Wenn das Menü nicht erscheint, halte `Space` gedrückt, während der Computer startet. Wenn Windows nicht aufgeführt ist, wähle stattdessen Windows Boot Manager aus dem eigenen Boot-Menü deines Computers.
- **`limine`:** Führe `limine-scan` aus, um Windows zum Menü hinzuzufügen. Drücke eine beliebige Taste, sobald Limine startet, um das Menü zu öffnen.

## BitLocker

Der Installer stoppt, wenn die Festplatte noch BitLocker verwendet. Schalte in Windows BitLocker für jedes Laufwerk auf dieser Festplatte in **Control Panel > BitLocker Drive Encryption** aus, oder schalte **Settings > Privacy & security > Device encryption** aus. Warte, bis die Entschlüsselung abgeschlossen ist, bevor du das Volume verkleinerst. BitLocker nur auszusetzen reicht nicht aus.

 ![dual-boot-7](images/dual-boot-7.webp)

Wenn du BitLocker später wieder einschaltest, starte Windows über das eigene Boot-Menü deines Computers statt über das von Omarchy. Über das Menü von Omarchy gestartet, fragt Windows nach seinem BitLocker-Wiederherstellungsschlüssel. Und [setze BitLocker aus](48-security.md#windows-and-bitlocker), bevor du Secure Boot einrichtest.

## Windows neu installieren

Wenn dieser Computer mit Windows ausgeliefert wurde, ist sein Produktschlüssel in der Firmware gespeichert. Führe `omarchy windows key` aus, um ihn auszugeben, damit du Windows wieder aktivieren kannst, falls du es jemals auf diesem Rechner neu installierst.
