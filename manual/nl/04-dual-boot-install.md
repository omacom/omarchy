# Dual-boot met Windows

Je kunt Omarchy naast Windows (of een ander besturingssysteem) op dezelfde schijf installeren en bij het opstarten van de computer tussen beide kiezen. Omarchy heeft alleen niet-toegewezen ruimte nodig, en die maak je door Windows te verkleinen. De Omarchy-kant wordt precies zo versleuteld als bij een installatie op de volledige schijf, met LUKS, de standaard schijfversleuteling voor Linux.

Het hele proces bestaat uit vier stappen:

1. Schakel [BitLocker](#bitlocker) in Windows uit, als het aanstaat.
2. [Maak ruimte](#making-space-on-windows) door de Windows-partitie te verkleinen.
3. [Installeer Omarchy](#installing-omarchy) in de vrije ruimte.
4. [Kies je besturingssysteem](#choosing-your-os-at-boot) bij het opstarten.

Maak een back-up van alles wat je niet kwijt kunt raken voordat je begint. Partities verkleinen is routinewerk, maar het blijft een operatie op je schijf.

## BitLocker

BitLocker is de schijfversleuteling van Windows, en het installatieprogramma van Omarchy stopt als de schijf die nog gebruikt. Schakel het dus eerst uit:

1. Schakel in Windows BitLocker uit voor elk station op die schijf in **Control Panel > BitLocker Drive Encryption**, of schakel **Settings > Privacy & security > Device encryption** uit.
2. Wacht tot de ontsleuteling klaar is voordat je het volume verkleint.

BitLocker onderbreken is hier niet genoeg. (Onderbreken doe je voordat je [Secure Boot instelt](49-security.md#windows-and-bitlocker), en dat is een andere klus.)

![Instellingen van Windows met apparaatversleuteling uitgeschakeld](images/dual-boot-7.webp)

## Ruimte maken in Windows

1. Typ `disk management` in het Startmenu en selecteer de optie **Create and format hard disk partitions**.

   ![Het Windows-startmenu doorzoeken op "disk management"](images/dual-boot-1.webp)

2. Klik met de rechtermuisknop op de Windows-partitie en kies **Shrink Volume**.

   ![Met de rechtermuisknop klikken op de C:-partitie in Schijfbeheer en Shrink Volume kiezen](images/dual-boot-2.webp)

3. Voer in met hoeveel je het volume wilt verkleinen. Dit wordt de grootte van je toekomstige Omarchy-installatie, inclusief de opstartpartitie.

   ![Het dialoogvenster Shrink met 51200 MB ingevoerd als de hoeveelheid om te verkleinen](images/dual-boot-3.webp)

Als je klaar bent, zou je zoiets als dit moeten zien, waarbij het gedeelte van 50GB in dit voorbeeld de plek is waar Omarchy wordt geïnstalleerd.

![Schijfbeheer met 50 GB niet-toegewezen ruimte na de C:-partitie](images/dual-boot-4.webp)

## Omarchy installeren

Start op vanaf de Omarchy-usb-stick en doorloop het installatieprogramma zoals beschreven in [Omarchy installeren](02-getting-started.md). Het enige verschil komt nadat je je schijf hebt geselecteerd: je krijgt de optie **Free space install**. Selecteer die om te voorkomen dat het installatieprogramma de volledige schijf wist.

![Het installatieprogramma met "Free space install (alongside existing data)" geselecteerd](images/dual-boot-5.webp)

Controleer of alles er goed uitziet en wacht tot de installatie zoals normaal is voltooid.

![Het installatieprogramma dat vraagt om te bevestigen dat Omarchy in de 50 GB vrije ruimte wordt geïnstalleerd](images/dual-boot-6.webp)

## Je besturingssysteem kiezen bij het opstarten

Hoe je tussen Omarchy en Windows kiest, hangt af van je bootloader, het kleine programma dat het besturingssysteem start. Voer `omarchy boot backend` uit om te zien welke je hebt:

| Dit wordt weergegeven | Zo kom je bij Windows |
| --- | --- |
| `systemd-boot` | Windows verschijnt vanzelf in het opstartmenu. Als het menu niet verschijnt, houd je `Space` ingedrukt terwijl de computer opstart. Als Windows niet in de lijst staat, kies je in plaats daarvan Windows Boot Manager in het eigen opstartmenu van je computer. |
| `limine` | Voer `limine-scan` uit om Windows aan het menu toe te voegen. Druk op een willekeurige toets zodra Limine start om het menu te openen. |

## BitLocker weer inschakelen

Als je BitLocker later weer inschakelt, start Windows dan vanuit het eigen opstartmenu van je computer in plaats van dat van Omarchy. Als je Windows vanuit het menu van Omarchy start, vraagt Windows om de herstelsleutel van BitLocker.

En als je daarna Secure Boot instelt, [onderbreek BitLocker](49-security.md#windows-and-bitlocker) dan voordat je dat doet.

## Windows opnieuw installeren

Als deze computer met Windows is geleverd, is de productsleutel ervan opgeslagen in de firmware. Voer `omarchy windows key` uit om die weer te geven, zodat je Windows opnieuw kunt activeren als je het ooit opnieuw op deze machine installeert.
