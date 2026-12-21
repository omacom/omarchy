# Dual Boot met Windows

Je kunt Omarchy naast Windows (of een ander OS) op dezelfde schijf installeren en bij het opstarten van de computer tussen beide kiezen. Omarchy heeft alleen niet-toegewezen ruimte nodig, die je maakt door Windows te verkleinen. De kant van Omarchy is precies zo versleuteld als bij een installatie op de volledige schijf, met LUKS, de standaard schijfversleuteling van Linux.

Het geheel bestaat uit vier stappen:

1. Schakel [BitLocker](#bitlocker) in Windows uit, als het aanstaat.
2. [Maak ruimte](#making-space-on-windows) door de Windows-partitie te verkleinen.
3. [Installeer Omarchy](#installing-omarchy) in de vrije ruimte.
4. [Kies je OS](#choosing-your-os-at-boot) bij het opstarten.

Maak een back-up van alles waarvan je het je niet kunt veroorloven het te verliezen voordat je begint. De grootte van partities aanpassen is routine, maar het blijft een operatie aan je schijf.

## BitLocker

BitLocker is de schijfversleuteling van Windows, en het installatieprogramma van Omarchy stopt als de schijf die nog gebruikt. Schakel het dus eerst uit:

1. Schakel in Windows BitLocker uit voor elk station op die schijf in **Control Panel > BitLocker Drive Encryption**, of schakel **Settings > Privacy & security > Device encryption** uit.
2. Wacht tot de ontsleuteling klaar is voordat je het volume verkleint.

BitLocker onderbreken is hier niet genoeg. (Onderbreken is wat je doet voordat je [Secure Boot instelt](49-security.md#windows-and-bitlocker), wat een andere klus is.)

![Windows-instellingen met Device encryption uitgeschakeld](images/dual-boot-7.webp)

## Ruimte maken op Windows

1. Typ `disk management` in het Startmenu en selecteer de optie voor **Create and format hard disk partitions**.

![Het Windows-Startmenu doorzoeken op "disk management"](images/dual-boot-1.webp)

2. Klik met de rechtermuisknop op de Windows-partitie en kies **Shrink Volume**.

![Met de rechtermuisknop klikken op de C:-partitie in Disk Management en Shrink Volume kiezen](images/dual-boot-2.webp)

3. Voer de hoeveelheid in waarmee je het volume wilt verkleinen. Dit wordt de grootte van je toekomstige Omarchy-installatie, inclusief de bootpartitie ervan.

![Het dialoogvenster Shrink met 51200 MB ingevoerd als de hoeveelheid om te verkleinen](images/dual-boot-3.webp)

Wanneer je klaar bent, zou je iets als dit moeten zien, waarbij de sectie van 50GB in dit voorbeeld de plek is waar Omarchy wordt geïnstalleerd.

![Disk Management met 50 GB aan niet-toegewezen ruimte na de C:-partitie](images/dual-boot-4.webp)

## Omarchy installeren

Start op vanaf de Omarchy-USB-stick en doorloop het installatieprogramma zoals in [Omarchy installeren](02-getting-started.md). Het enige verschil komt nadat je je schijf selecteert: je krijgt de optie **Free space install**. Selecteer die om te voorkomen dat het installatieprogramma de volledige schijf wist.

![Het installatieprogramma met "Free space install (alongside existing data)" geselecteerd](images/dual-boot-5.webp)

Bevestig dat alles er goed uitziet en wacht tot de installatie zoals normaal is afgerond.

![Het installatieprogramma dat vraagt om te bevestigen dat Omarchy in de 50 GB aan vrije ruimte wordt geïnstalleerd](images/dual-boot-6.webp)

## Je OS kiezen bij het opstarten

Hoe je tussen Omarchy en Windows kiest, hangt af van je bootloader, het kleine programma dat het besturingssysteem start. Voer `omarchy boot backend` uit om te zien welke je hebt:

| Het toont | Hoe je bij Windows komt |
| --- | --- |
| `systemd-boot` | Windows verschijnt vanzelf in het bootmenu. Als het menu niet verschijnt, houd dan `Space` ingedrukt terwijl de computer start. Als Windows niet wordt vermeld, kies dan in plaats daarvan Windows Boot Manager in het eigen bootmenu van je computer. |
| `limine` | Voer `limine-scan` uit om Windows aan het menu toe te voegen. Druk op een willekeurige toets zodra Limine start om het menu te openen. |

## BitLocker weer inschakelen

Als je BitLocker later weer inschakelt, start Windows dan vanuit het eigen bootmenu van je computer in plaats van dat van Omarchy. Als Windows vanuit het menu van Omarchy wordt gestart, vraagt het om zijn BitLocker-herstelsleutel.

En als je daarna Secure Boot instelt, [onderbreek BitLocker](49-security.md#windows-and-bitlocker) dan voordat je dat doet.

## Windows opnieuw installeren

Als deze computer met Windows werd geleverd, is de productcode ervan opgeslagen in de firmware. Voer `omarchy windows key` uit om die weer te geven, zodat je Windows opnieuw kunt activeren als je het ooit opnieuw op deze machine installeert.
