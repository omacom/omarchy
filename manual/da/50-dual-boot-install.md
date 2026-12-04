# Installation med dobbeltopstart

Du kan installere Omarchy på en enkelt partition ved siden af Windows eller andre installationer.

Denne installationsmetode leveres stadig med LUKS-kryptering til partitionen som standard, så den er i praksis ikke anderledes end en installation på hele drevet og kræver blot, at der er ledig plads på disken.

## Gør plads på Windows

For at installere ved siden af Windows skal du skrive `disk management` i startmenuen og vælge muligheden **Opret og formatér harddiskpartitioner**.

 ![dual-boot-1](images/dual-boot-1.webp)

Hvis Windows bruger BitLocker, skal du [slå det fra](#bitlocker) først. Højreklik derefter på partitionen, og vælg **Formindsk diskenhed**.

![dual-boot-2](images/dual-boot-2.webp)

 Indtast det antal, du vil formindske diskenheden med. Bemærk, at dette bliver størrelsen på din fremtidige Omarchy-installation inklusive bootpartitionen.

 ![dual-boot-3](images/dual-boot-3.webp)

Når du er færdig, bør du se noget i denne stil, hvor sektionen på 50GB er der, hvor vi installerer Omarchy i dette eksempel.

 ![dual-boot-4](images/dual-boot-4.webp)

## Installation af Omarchy

Installationsprocessen for Omarchy er i praksis den samme som normalt. Når du har valgt din disk, får du muligheden **Installation på ledig plads**. Vælg den mulighed for at undgå at slette hele disken.

 ![dual-boot-5](images/dual-boot-5.webp)

Bekræft, at alt ser godt ud, og vent på, at installationen bliver færdig som normalt.
 ![dual-boot-6](images/dual-boot-6.webp)

## Valg af dit OS ved opstart

Kør `omarchy-boot-backend` for at se, hvilken bootmenu du har:

- **`systemd-boot`:** Windows dukker op i menuen af sig selv. Hvis menuen ikke vises, skal du holde `Space` nede, mens computeren starter. Hvis Windows ikke er på listen, skal du i stedet vælge Windows Boot Manager fra computerens egen bootmenu.
- **`limine`:** Kør `limine-scan` for at føje Windows til menuen. Tryk på en vilkårlig tast, så snart Limine starter, for at åbne menuen.

## BitLocker

Installationsprogrammet stopper, hvis disken stadig bruger BitLocker. I Windows skal du slå BitLocker fra for hvert drev på den disk i **Kontrolpanel > BitLocker-drevkryptering**, eller slå **Indstillinger > Beskyttelse af personlige oplysninger og sikkerhed > Enhedskryptering** fra. Vent, indtil dekrypteringen er færdig, før du formindsker diskenheden. Det er ikke nok at sætte BitLocker på pause.

 ![dual-boot-7](images/dual-boot-7.webp)

Hvis du slår BitLocker til igen senere, skal du [sætte den på pause](48-security.md#windows-and-bitlocker), før du sætter Secure Boot op.

## Geninstallation af Windows

Hvis denne computer blev leveret med Windows, er dens produktnøgle gemt i firmwaren. Kør `omarchy windows key` for at udskrive den, så du kan aktivere Windows igen, hvis du nogensinde geninstallerer det på denne maskine.
