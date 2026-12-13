# Dobbeltoppstart med Windows

Du kan installere Omarchy ved siden av Windows (eller et annet OS) på samme disk, og velge mellom dem når datamaskinen starter. Omarchy trenger bare ikke-allokert plass, som du lager ved å krympe Windows. Omarchy-siden er kryptert akkurat som en installasjon på hele disken, med LUKS, standarden for diskkryptering på Linux.

Hele greia er fire trinn:

1. Slå av [BitLocker](#bitlocker) i Windows, hvis den er på.
2. [Lag plass](#making-space-on-windows) ved å krympe Windows-partisjonen.
3. [Installer Omarchy](#installing-omarchy) i den ledige plassen.
4. [Velg OS-et ditt](#choosing-your-os-at-boot) ved oppstart.

Ta sikkerhetskopi av alt du ikke har råd til å miste, før du begynner. Å endre størrelse på partisjoner er rutine, men det er fortsatt kirurgi på disken din.

## BitLocker

BitLocker er Windows sin diskkryptering, og Omarchy-installasjonsprogrammet stopper hvis disken fortsatt bruker den. Så slå den av først:

1. I Windows slår du av BitLocker for alle stasjoner på den disken i **Control Panel > BitLocker Drive Encryption**, eller slår av **Settings > Privacy & security > Device encryption**.
2. Vent til dekrypteringen er ferdig før du krymper volumet.

Å sette BitLocker på pause er ikke nok her. (Å sette den på pause er det du gjør før du [setter opp Secure Boot](49-security.md#windows-and-bitlocker), som er en annen jobb.)

![Windows Settings med Device encryption slått av](images/dual-boot-7.webp)

## Making Space on Windows

1. Skriv `disk management` i Start-menyen og velg alternativet for **Create and format hard disk partitions**.

![Søker etter «disk management» i startmenyen i Windows](images/dual-boot-1.webp)

2. Høyreklikk på Windows-partisjonen og velg **Shrink Volume**.

![Høyreklikker på C:-partisjonen i Disk Management og velger Shrink Volume](images/dual-boot-2.webp)

3. Skriv inn hvor mye du vil krympe volumet med. Dette blir størrelsen på den fremtidige Omarchy-installasjonen din, inkludert oppstartspartisjonen.

![Shrink-dialogen med 51200 MB skrevet inn som mengden som skal krympes](images/dual-boot-3.webp)

Når du er ferdig, bør du se noe slikt, der 50GB-delen er der Omarchy blir installert i dette eksempelet.

![Disk Management som viser 50 GB med ikke-allokert plass etter C:-partisjonen](images/dual-boot-4.webp)

## Installing Omarchy

Start opp fra Omarchy-USB-pinnen og gå gjennom installasjonsprogrammet som i [Installing Omarchy](02-getting-started.md). Den eneste forskjellen kommer etter at du har valgt disken din: du får alternativet **Free space install**. Velg det for å hindre installasjonsprogrammet i å slette hele disken.

![Installasjonsprogrammet med «Free space install (alongside existing data)» valgt](images/dual-boot-5.webp)

Bekreft at alt ser bra ut, og vent til installasjonen er ferdig som normalt.

![Installasjonsprogrammet som ber om bekreftelse på å installere Omarchy i de 50 GB med ledig plass](images/dual-boot-6.webp)

## Choosing your OS at boot

Hvordan du velger mellom Omarchy og Windows, avhenger av oppstartslasteren din, det lille programmet som starter operativsystemet. Kjør `omarchy boot backend` for å se hvilken du har:

| Den skriver ut | Slik kommer du til Windows |
| --- | --- |
| `systemd-boot` | Windows dukker opp i oppstartsmenyen av seg selv. Hvis menyen ikke vises, holder du inne `Space` mens datamaskinen starter. Hvis Windows ikke står på listen, velger du Windows Boot Manager fra datamaskinens egen oppstartsmeny i stedet. |
| `limine` | Kjør `limine-scan` for å legge Windows til i menyen. Trykk på en hvilken som helst tast med en gang Limine starter for å åpne menyen. |

## Turning BitLocker back on

Hvis du slår BitLocker på igjen senere, starter du Windows fra datamaskinens egen oppstartsmeny i stedet for Omarchy sin. Startet fra Omarchy sin meny ber Windows om BitLocker-gjenopprettingsnøkkelen sin.

Og hvis du setter opp Secure Boot etterpå, [setter du BitLocker på pause](49-security.md#windows-and-bitlocker) før du gjør det.

## Reinstalling Windows

Hvis denne datamaskinen ble levert med Windows, er produktnøkkelen lagret i fastvaren. Kjør `omarchy windows key` for å skrive den ut, slik at du kan aktivere Windows igjen hvis du noen gang installerer det på nytt på denne maskinen.
