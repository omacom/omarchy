# Installation med dobbeltopstart

Du kan installere Omarchy på en enkelt partition ved siden af Windows eller andre installationer.

Denne installationsmetode kommer stadig med LUKS-kryptering af partitionen som standard, så den er reelt ikke anderledes end en installation på hele drevet og kræver blot ledig plads på disken.

## Sådan frigør du plads i Windows

For at installere ved siden af Windows skal du skrive `disk management` i startmenuen og vælge muligheden **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Find den relevante partition, højreklik, og vælg **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Indtast, hvor meget du vil formindske enheden med. Bemærk, at dette bliver størrelsen på din fremtidige Omarchy-installation inklusive boot-partitionen.

 ![dual-boot-3](images/dual-boot-3.webp)

Når du er færdig, bør du se noget i denne stil, hvor sektionen på 50GB er der, hvor vi installerer Omarchy i dette eksempel.

 ![dual-boot-4](images/dual-boot-4.webp)

## Installation af Omarchy

Installationsprocessen for Omarchy er reelt den samme som normalt. Når du har valgt din disk, får du muligheden **Free space install**. Vælg den mulighed for at undgå at slette hele disken.

 ![dual-boot-5](images/dual-boot-5.webp)

Bekræft, at alt ser godt ud, og vent på, at installationen bliver færdig som normalt.
 ![dual-boot-6](images/dual-boot-6.webp)

## Sådan tilføjer du andre installationer til bootloaderen

Når du er færdig med din Omarchy-installation, vil du bemærke, at Limine-bootloaderen nu er standard. Med den kan du også tilføje muligheder til Limine for dine andre installationer, f.eks. Windows.

For at tilføje andre operativsystemer skal du køre `limine-scan` og følge anvisningerne for at tilføje de poster, du ønsker, til din Limine-konfiguration. Boot-menuen forbliver skjult som standard og starter Omarchy efter ét sekund. For at vælge Windows eller en anden post skal du trykke på en vilkårlig tast, så snart Limine starter; når menuen vises, skal du bruge piletasterne til at vælge en post og trykke på Enter. Hvis Omarchy starter, før du når at trykke på en tast, skal du genstarte og prøve igen.

## Bitlocker

Det er vigtigt at bemærke, at denne installationsmetode ikke er kompatibel med Bitlocker, da den krypterer hele drevet, ikke kun partitionen. Hvis du støder på en fejl, der angiver, at Bitlocker er aktiveret, skal du starte Windows, gå til **Settings -> Privacy & Security -> Device encryption** og slå Bitlocker fra. Det kan tage noget tid at dekryptere drevet.

 ![dual-boot-7](images/dual-boot-7.webp)

## Geninstallation af Windows

Hvis denne computer blev leveret med Windows, er dens produktnøgle gemt i firmwaren. Kør `omarchy windows key` for at udskrive den, så du kan aktivere Windows igen, hvis du nogensinde geninstallerer det på denne maskine.
