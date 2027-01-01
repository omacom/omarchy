# Dual Boot med Windows

Du kan installere Omarchy ved siden af Windows (eller et andet OS) på samme drev og vælge mellem dem, når computeren starter. Omarchy har kun brug for ikke-allokeret plads, som du laver ved at formindske Windows. Omarchy-siden er krypteret præcis som ved en installation på hele drevet, med LUKS, standardkrypteringen til Linux-diske.

Det hele består af fire trin:

1. Slå [BitLocker](#bitlocker) fra i Windows, hvis det er slået til.
2. [Lav plads](#making-space-on-windows) ved at formindske Windows-partitionen.
3. [Installér Omarchy](#installing-omarchy) i den ledige plads.
4. [Vælg dit OS](#choosing-your-os-at-boot) ved opstart.

Tag backup af alt, du ikke har råd til at miste, før du går i gang. Det er rutine at ændre størrelsen på partitioner, men det er stadig kirurgi på dit drev.

## BitLocker

BitLocker er Windows' diskkryptering, og Omarchy-installationsprogrammet stopper, hvis disken stadig bruger det. Så slå det fra først:

1. Slå BitLocker fra i Windows for hvert drev på den disk i **Kontrolpanel > BitLocker-drevkryptering**, eller slå **Indstillinger > Beskyttelse af personlige oplysninger og sikkerhed > Enhedskryptering** fra.
2. Vent, indtil dekrypteringen er færdig, før du formindsker diskenheden.

Det er ikke nok her at suspendere BitLocker. (Suspendering er det, du gør før [opsætning af Secure Boot](49-security.md#windows-and-bitlocker), hvilket er en anden opgave.)

![Windows Indstillinger med Enhedskryptering slået fra](images/dual-boot-7.webp)

## Lav plads i Windows

1. Skriv `disk management` i Start-menuen, og vælg indstillingen **Opret og formatér harddiskpartitioner**.

   ![Søgning efter "disk management" i Windows' Start-menu](images/dual-boot-1.webp)

2. Højreklik på Windows-partitionen, og vælg **Formindsk diskenhed**.

   ![Højreklik på C:-partitionen i Diskhåndtering og valg af Formindsk diskenhed](images/dual-boot-2.webp)

3. Indtast den mængde, du vil formindske diskenheden med. Det bliver størrelsen på din fremtidige Omarchy-installation inklusive dens bootpartition.

   ![Dialogen Formindsk med 51200 MB indtastet som den mængde, der skal formindskes](images/dual-boot-3.webp)

Når du er færdig, bør du se noget i denne stil, hvor sektionen på 50 GB er det sted, hvor Omarchy bliver installeret i dette eksempel.

![Diskhåndtering, der viser 50 GB ikke-allokeret plads efter C:-partitionen](images/dual-boot-4.webp)

## Installation af Omarchy

Start fra Omarchy-USB-nøglen, og gå igennem installationsprogrammet som i [Installation af Omarchy](02-getting-started.md). Den eneste forskel kommer, efter at du har valgt din disk: du får mulighed for at vælge **Free space install**. Vælg den for at forhindre installationsprogrammet i at slette hele disken.

![Installationsprogrammet med "Free space install (alongside existing data)" valgt](images/dual-boot-5.webp)

Bekræft, at alt ser godt ud, og vent på, at installationen bliver færdig som normalt.

![Installationsprogrammet, der beder om bekræftelse på at installere Omarchy i de 50 GB ledig plads](images/dual-boot-6.webp)

## Sådan vælger du dit OS ved opstart

Hvordan du vælger mellem Omarchy og Windows afhænger af din bootloader, det lille program, der starter operativsystemet. Kør `omarchy boot backend` for at se, hvilken en du har:

| Den udskriver | Sådan kommer du til Windows |
| --- | --- |
| `systemd-boot` | Windows dukker op i bootmenuen af sig selv. Hvis menuen ikke vises, skal du holde `Space` nede, mens computeren starter. Hvis Windows ikke står på listen, skal du i stedet vælge Windows Boot Manager i computerens egen bootmenu. |
| `limine` | Kør `limine-scan` for at føje Windows til menuen. Tryk på en vilkårlig tast, så snart Limine starter, for at åbne menuen. |

## Sådan slår du BitLocker til igen

Hvis du slår BitLocker til igen senere, skal du starte Windows fra computerens egen bootmenu frem for Omarchys. Hvis Windows startes fra Omarchys menu, beder Windows om sin BitLocker-genoprettelsesnøgle.

Og hvis du sætter Secure Boot op bagefter, skal du [suspendere BitLocker](49-security.md#windows-and-bitlocker), før du gør det.

## Geninstallation af Windows

Hvis denne computer blev leveret med Windows, er dens produktnøgle gemt i firmwaren. Kør `omarchy windows key` for at udskrive den, så du kan aktivere Windows igen, hvis du nogensinde geninstallerer det på denne maskine.
