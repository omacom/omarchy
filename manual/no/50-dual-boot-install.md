# Installasjon med dobbel oppstart

Du kan installere Omarchy på én enkelt partisjon ved siden av Windows eller andre installasjoner.

Denne installasjonsmetoden krypterer fortsatt partisjonen med LUKS, så den er i praksis ikke annerledes enn en installasjon på hele disken og krever ganske enkelt ledig plass på disken.

## Frigjøre plass på Windows

For å installere ved siden av Windows, skriv `disk management` i Start-menyen og velg alternativet **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Hvis Windows bruker BitLocker, [slå det av](#bitlocker) først. Høyreklikk deretter på partisjonen og velg **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Angi hvor mye du vil krympe volumet med. Merk at dette blir størrelsen på den fremtidige Omarchy-installasjonen din, inkludert oppstartspartisjonen.

 ![dual-boot-3](images/dual-boot-3.webp)

Når du er ferdig, bør du se noe slikt som dette, der seksjonen på 50GB er der vi installerer Omarchy i dette eksemplet.

 ![dual-boot-4](images/dual-boot-4.webp)

## Installere Omarchy

Installasjonsprosessen for Omarchy er i praksis den samme som vanlig. Etter at du har valgt disken din, får du alternativet **Free space install**. Velg det alternativet for å unngå å slette hele disken.

 ![dual-boot-5](images/dual-boot-5.webp)

Bekreft at alt ser bra ut, og vent til installasjonen er ferdig som vanlig.
 ![dual-boot-6](images/dual-boot-6.webp)

## Velge operativsystem ved oppstart

Kjør `omarchy-boot-backend` for å se hvilken oppstartsmeny du har:

- **`systemd-boot`:** Windows vises i menyen av seg selv. Hvis menyen ikke vises, hold inne `Space` mens datamaskinen starter. Hvis Windows ikke er oppført, velg Windows Boot Manager fra datamaskinens egen oppstartsmeny i stedet.
- **`limine`:** Kjør `limine-scan` for å legge til Windows i menyen. Trykk på en hvilken som helst tast så snart Limine starter for å åpne menyen.

## BitLocker

Installasjonsprogrammet stopper hvis disken fortsatt bruker BitLocker. I Windows slår du av BitLocker for alle stasjoner på den disken i **Control Panel > BitLocker Drive Encryption**, eller slår av **Settings > Privacy & security > Device encryption**. Vent til den er ferdig med dekrypteringen før du krymper volumet. Å sette BitLocker på pause er ikke nok.

 ![dual-boot-7](images/dual-boot-7.webp)

Hvis du slår på BitLocker igjen senere, start Windows fra datamaskinens egen oppstartsmeny i stedet for Omarchys. Når Windows startes fra Omarchys meny, ber den om BitLocker-gjenopprettingsnøkkelen sin. Og [sett BitLocker på pause](48-security.md#windows-and-bitlocker) før du setter opp Secure Boot.

## Installere Windows på nytt

Hvis denne datamaskinen ble levert med Windows, er produktnøkkelen lagret i fastvaren. Kjør `omarchy windows key` for å skrive den ut, slik at du kan aktivere Windows igjen hvis du noen gang installerer det på nytt på denne maskinen.
