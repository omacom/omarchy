# Dual-Boot-Installation

Du kannst Omarchy auf einer einzelnen Partition neben Windows oder anderen Installationen installieren.

Diese Installationsmethode wird für die Partition standardmäßig trotzdem mit LUKS verschlüsselt, sodass sie sich praktisch nicht von einer Installation auf der gesamten Festplatte unterscheidet und einfach nur freien Speicherplatz auf der Festplatte erfordert.

## Platz unter Windows schaffen

Um Omarchy neben Windows zu installieren, gib `disk management` im Startmenü ein und wähle die Option **Festplattenpartitionen erstellen und formatieren** aus.

 ![dual-boot-1](images/dual-boot-1.webp)

Wenn Windows BitLocker verwendet, [schalte es zuerst aus](#bitlocker). Klicke dann mit der rechten Maustaste auf die Partition und wähle **Volume verkleinern**.

![dual-boot-2](images/dual-boot-2.webp)

 Gib den Betrag ein, um den du das Volume verkleinern möchtest. Beachte, dass dies die Größe deiner zukünftigen Omarchy-Installation einschließlich der Boot-Partition sein wird.

 ![dual-boot-3](images/dual-boot-3.webp)

Wenn du fertig bist, solltest du etwas wie dies sehen, wobei der 50GB-Bereich in diesem Beispiel der Bereich ist, in dem wir Omarchy installieren werden.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy installieren

Der Installationsprozess für Omarchy ist praktisch derselbe wie normal. Nachdem du deine Festplatte ausgewählt hast, erhältst du die Option **Installation auf freiem Speicherplatz**. Wähle diese Option, um zu verhindern, dass die gesamte Festplatte gelöscht wird.

 ![dual-boot-5](images/dual-boot-5.webp)

Bestätige, dass alles gut aussieht, und warte wie normal, bis die Installation abgeschlossen ist.
 ![dual-boot-6](images/dual-boot-6.webp)

## Dein Betriebssystem beim Start auswählen

Führe `omarchy-boot-backend` aus, um zu sehen, welches Boot-Menü du hast:

- **`systemd-boot`:** Windows erscheint von selbst im Menü. Wenn das Menü nicht erscheint, halte `Space` gedrückt, während der Computer startet. Wenn Windows nicht aufgeführt ist, wähle stattdessen Windows Boot Manager aus dem eigenen Boot-Menü deines Computers.
- **`limine`:** Führe `limine-scan` aus, um Windows zum Menü hinzuzufügen. Drücke eine beliebige Taste, sobald Limine startet, um das Menü zu öffnen.

## BitLocker

Das Installationsprogramm stoppt, wenn die Festplatte noch BitLocker verwendet. Schalte in Windows BitLocker für jedes Laufwerk auf dieser Festplatte in **Systemsteuerung > BitLocker-Laufwerkverschlüsselung** aus, oder schalte **Einstellungen > Datenschutz & Sicherheit > Geräteverschlüsselung** aus. Warte, bis die Entschlüsselung abgeschlossen ist, bevor du das Volume verkleinerst. BitLocker nur auszusetzen reicht nicht aus.

 ![dual-boot-7](images/dual-boot-7.webp)

Wenn du BitLocker später wieder einschaltest, [setze es aus](48-security.md#windows-and-bitlocker), bevor du Secure Boot einrichtest.

## Windows neu installieren

Wenn dieser Computer mit Windows ausgeliefert wurde, ist sein Produktschlüssel in der Firmware gespeichert. Führe `omarchy windows key` aus, um ihn anzuzeigen, damit du Windows wieder aktivieren kannst, falls du es jemals auf diesem Rechner neu installierst.
