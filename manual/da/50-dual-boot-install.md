# Installation med dual boot

Du kan installere Omarchy på en enkelt partition ved siden af Windows eller andre installationer.

Denne installationsmetode krypterer stadig partitionen med LUKS, så den reelt ikke adskiller sig fra en installation på hele drevet og blot kræver, at der er ledig plads på disken.

## Frigør plads i Windows

For at installere ved siden af Windows skal du skrive `disk management` i startmenuen og vælge muligheden **Opret og formatér harddiskpartitioner**.

 ![dual-boot-1](images/dual-boot-1.webp)

Hvis Windows bruger BitLocker, skal du [slå det fra](#bitlocker) først. Højreklik derefter på partitionen, og vælg **Formindsk diskenhed**.

![dual-boot-2](images/dual-boot-2.webp)

 Indtast det antal, du vil formindske diskenheden med. Bemærk, at dette bliver størrelsen på din fremtidige Omarchy-installation inklusive bootpartitionen.

 ![dual-boot-3](images/dual-boot-3.webp)

Når du er færdig, bør du se noget i denne stil, hvor sektionen på 50GB i dette eksempel er der, hvor vi installerer Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Installation af Omarchy

Installationsprocessen for Omarchy er reelt den samme som normalt. Når du har valgt din disk, får du muligheden **Installation på ledig plads**. Vælg den mulighed for at undgå at slette hele disken.

 ![dual-boot-5](images/dual-boot-5.webp)

Bekræft, at alt ser godt ud, og vent på, at installationen bliver færdig som normalt.
 ![dual-boot-6](images/dual-boot-6.webp)

## Valg af dit OS ved opstart

Kør `omarchy-boot-backend` for at se, hvilken opstartsmenu du har:

- **`systemd-boot`:** Windows vises af sig selv i menuen. Hvis menuen ikke vises, skal du holde `Space` nede, mens computeren starter. Hvis Windows ikke er på listen, skal du i stedet vælge Windows Boot Manager i computerens egen opstartsmenu.
- **`limine`:** Kør `limine-scan` for at tilføje Windows til menuen. Tryk på en vilkårlig tast, så snart Limine starter, for at åbne menuen.

## BitLocker

Installationsprogrammet stopper, hvis disken stadig bruger BitLocker. I Windows skal du slå BitLocker fra for hvert drev på den disk i **Kontrolpanel > BitLocker-drevkryptering** eller slå **Indstillinger > Beskyttelse af personlige oplysninger og sikkerhed > Enhedskryptering** fra. Vent, indtil dekrypteringen er færdig, før du formindsker diskenheden. Det er ikke nok at suspendere BitLocker.

 ![dual-boot-7](images/dual-boot-7.webp)

Hvis du slår BitLocker til igen senere, skal du starte Windows fra computerens egen opstartsmenu i stedet for Omarchys. Startet fra Omarchys menu beder Windows om sin BitLocker-genoprettelsesnøgle. Og [suspender BitLocker](48-security.md#windows-and-bitlocker), før du opsætter Secure Boot.

## Geninstallation af Windows

Hvis denne computer blev leveret med Windows, er dens produktnøgle gemt i firmwaren. Kør `omarchy windows key` for at udskrive den, så du kan aktivere Windows igen, hvis du nogensinde geninstallerer det på denne maskine.
