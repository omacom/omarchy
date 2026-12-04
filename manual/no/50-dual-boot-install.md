# Installasjon med dobbeltoppstart

Du kan installere Omarchy på én enkelt partisjon ved siden av Windows eller andre installasjoner.

Denne installasjonsmetoden har fortsatt LUKS-kryptering for partisjonen som standard, så den er i praksis ikke forskjellig fra full disk og krever bare at det er ledig plass tilgjengelig på disken.

## Lage plass i Windows

For å installere ved siden av Windows skriver du `disk management` i startmenyen og velger alternativet **Opprett og formater harddiskpartisjoner**.

 ![dual-boot-1](images/dual-boot-1.webp)

Hvis Windows bruker BitLocker, [slå den av](#bitlocker) først. Høyreklikk deretter på partisjonen og velg **Krymp volum**.

![dual-boot-2](images/dual-boot-2.webp)

 Skriv inn hvor mye du vil krympe volumet med. Merk at dette blir størrelsen på den fremtidige Omarchy-installasjonen din, inkludert oppstartspartisjonen.

 ![dual-boot-3](images/dual-boot-3.webp)

Når du er ferdig, bør du se noe slikt, der delen på 50GB er der vi installerer Omarchy i dette eksempelet.

 ![dual-boot-4](images/dual-boot-4.webp)

## Installere Omarchy

Installasjonsprosessen for Omarchy er i praksis den samme som normalt. Etter at du har valgt disken, får du alternativet **Installasjon på ledig plass**. Velg det alternativet for å unngå å slette hele disken.

 ![dual-boot-5](images/dual-boot-5.webp)

Bekreft at alt ser bra ut, og vent til installasjonen er ferdig som normalt.
 ![dual-boot-6](images/dual-boot-6.webp)

## Velge operativsystem ved oppstart

Kjør `omarchy-boot-backend` for å se hvilken oppstartsmeny du har:

- **`systemd-boot`:** Windows dukker opp i menyen av seg selv. Hvis menyen ikke vises, holder du `Space` mens datamaskinen starter. Hvis Windows ikke er oppført, velger du i stedet Windows Boot Manager fra datamaskinens egen oppstartsmeny.
- **`limine`:** Kjør `limine-scan` for å legge Windows til i menyen. Trykk på en hvilken som helst tast så snart Limine starter for å åpne menyen.

## BitLocker

Installasjonsprogrammet stopper hvis disken fortsatt bruker BitLocker. I Windows slår du av BitLocker for hver stasjon på den disken i **Kontrollpanel > BitLocker-stasjonskryptering**, eller slår av **Innstillinger > Personvern og sikkerhet > Enhetskryptering**. Vent til dekrypteringen er ferdig før du krymper volumet. Å midlertidig deaktivere BitLocker er ikke nok.

 ![dual-boot-7](images/dual-boot-7.webp)

Hvis du slår BitLocker på igjen senere, [deaktiver den midlertidig](48-security.md#windows-and-bitlocker) før du setter opp Secure Boot.

## Installere Windows på nytt

Hvis denne datamaskinen ble levert med Windows, er produktnøkkelen lagret i fastvaren. Kjør `omarchy windows key` for å skrive den ut, slik at du kan aktivere Windows igjen hvis du noen gang installerer det på nytt på denne maskinen.
