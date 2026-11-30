# Dual-Boot-Installation

Du kannst Omarchy auf einer einzelnen Partition neben Windows oder anderen Installationen installieren.

Diese Installationsmethode kommt standardmäßig trotzdem mit LUKS-Verschlüsselung für die Partition, sodass sie sich effektiv nicht von einer Installation auf der gesamten Festplatte unterscheidet und einfach nur freien Speicherplatz auf der Festplatte erfordert.

## Platz unter Windows schaffen

Um Omarchy neben Windows zu installieren, tippe `disk management` im Startmenü ein und wähle die Option für **Festplattenpartitionen erstellen und formatieren** aus.

 ![dual-boot-1](images/dual-boot-1.webp)

Finde die entsprechende Partition, klicke mit der rechten Maustaste darauf und wähle **Volume verkleinern**.

![dual-boot-2](images/dual-boot-2.webp)

 Gib den Betrag ein, um den du das Volume verkleinern möchtest. Beachte, dass dies die Größe deiner zukünftigen Omarchy-Installation inklusive der Boot-Partition sein wird.

 ![dual-boot-3](images/dual-boot-3.webp)

Wenn du fertig bist, solltest du etwas wie dies sehen, wobei der 50GB-Bereich in diesem Beispiel der Bereich ist, in dem wir Omarchy installieren werden.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy installieren

Der Installationsprozess für Omarchy ist effektiv derselbe wie normal. Nachdem du deine Festplatte ausgewählt hast, erhältst du die Option **Installation auf freiem Speicherplatz**. Wähle diese Option aus, um zu verhindern, dass die gesamte Festplatte gelöscht wird.

 ![dual-boot-5](images/dual-boot-5.webp)

Bestätige, dass alles gut aussieht, und warte wie normal, bis die Installation fertig ist.
 ![dual-boot-6](images/dual-boot-6.webp)

## Andere Installationen zum Bootloader hinzufügen

Wenn du deine Omarchy-Installation abgeschlossen hast, wirst du feststellen, dass jetzt der Limine-Bootloader der Standard ist. Damit kannst du Limine auch Optionen für deine anderen Installationen wie Windows hinzufügen.

Um andere Betriebssysteme hinzuzufügen, führe `limine-scan` aus und folge den Anweisungen, um die gewünschten Einträge zu deiner Limine-Konfiguration hinzuzufügen. Das Boot-Menü bleibt standardmäßig verborgen und startet Omarchy nach einer Sekunde. Um Windows oder einen anderen Eintrag auszuwählen, drücke eine beliebige Taste, sobald Limine startet; wenn das Menü erscheint, verwende die Pfeiltasten, um einen Eintrag auszuwählen, und drücke Enter. Falls Omarchy startet, bevor du eine Taste drückst, starte neu und versuche es erneut.

## Bitlocker

Es ist wichtig zu beachten, dass diese Installationsmethode nicht mit Bitlocker kompatibel ist, da Bitlocker die gesamte Festplatte verschlüsselt, nicht nur die Partition. Wenn du einen Fehler erhältst, der besagt, dass Bitlocker aktiviert ist, boote in Windows, gehe zu **Einstellungen -> Datenschutz & Sicherheit -> Geräteverschlüsselung** und schalte Bitlocker aus. Es kann einige Zeit dauern, die Festplatte zu entschlüsseln.

 ![dual-boot-7](images/dual-boot-7.webp)

## Windows neu installieren

Wenn dieser Computer mit Windows ausgeliefert wurde, ist sein Produktschlüssel in der Firmware gespeichert. Führe `omarchy windows key` aus, um ihn auszugeben, damit du Windows wieder aktivieren kannst, falls du es jemals auf diesem Rechner neu installierst.
