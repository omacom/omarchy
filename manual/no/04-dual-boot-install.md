# Dobbel oppstart med Windows

Du kan installere Omarchy ved siden av Windows (eller et annet OS) på samme disk, og velge mellom dem når datamaskinen starter. Omarchy trenger bare ikke-allokert plass, som du lager ved å krympe Windows. Omarchy-siden er kryptert akkurat som en installasjon på hele disken, med LUKS, standard diskkryptering for Linux.

Det hele består av fire trinn:

1. Slå av [BitLocker](#bitlocker) i Windows, hvis den er på.
2. [Lag plass](#making-space-on-windows) ved å krympe Windows-partisjonen.
3. [Installer Omarchy](#installing-omarchy) i den ledige plassen.
4. [Velg OS-et ditt](#choosing-your-os-at-boot) ved oppstart.

Sikkerhetskopier alt du ikke har råd til å miste før du begynner. Å endre størrelse på partisjoner er rutine, men det er fortsatt kirurgi på disken din.

## BitLocker

BitLocker er diskkrypteringen i Windows, og installasjonsprogrammet for Omarchy stopper hvis disken fortsatt bruker den. Så slå den av først:

1. Slå av BitLocker i Windows for hver stasjon på den disken i **Kontrollpanel > BitLocker-stasjonskryptering**, eller slå av **Innstillinger > Personvern og sikkerhet > Enhetskryptering**.
2. Vent til dekrypteringen er ferdig før du krymper volumet.

Å sette BitLocker på pause er ikke nok her. (Å sette den på pause er det du gjør før du [setter opp Secure Boot](49-security.md#windows-and-bitlocker), som er en annen jobb.)

![Innstillinger i Windows med Enhetskryptering slått av](images/dual-boot-7.webp)

## Lage plass i Windows

1. Skriv `disk management` i Start-menyen og velg alternativet **Opprett og formater harddiskpartisjoner**.

   ![Søker etter "disk management" i Start-menyen i Windows](images/dual-boot-1.webp)

2. Høyreklikk på Windows-partisjonen og velg **Krymp volum**.

   ![Høyreklikker på C:-partisjonen i Diskbehandling og velger Krymp volum](images/dual-boot-2.webp)

3. Skriv inn mengden du vil krympe volumet med. Dette blir størrelsen på den fremtidige Omarchy-installasjonen din, inkludert oppstartspartisjonen.

   ![Krymp-dialogen med 51200 MB skrevet inn som mengden som skal krympes](images/dual-boot-3.webp)

Når du er ferdig, bør du se noe som ligner på dette, der 50GB-delen er der Omarchy blir installert i dette eksemplet.

![Diskbehandling som viser 50 GB med ikke-allokert plass etter C:-partisjonen](images/dual-boot-4.webp)

## Installere Omarchy

Start fra Omarchy USB-pinnen og gå gjennom installasjonsprogrammet som i [Installere Omarchy](02-getting-started.md). Den eneste forskjellen kommer etter at du velger disken din: du får alternativet **Free space install**. Velg det for å hindre installasjonsprogrammet i å slette hele disken.

![Installasjonsprogrammet med "Free space install (alongside existing data)" valgt](images/dual-boot-5.webp)

Bekreft at alt ser bra ut og vent til installasjonen er ferdig som normalt.

![Installasjonsprogrammet som ber om bekreftelse på å installere Omarchy i de 50 GB med ledig plass](images/dual-boot-6.webp)

## Velge OS-et ditt ved oppstart

Hvordan du velger mellom Omarchy og Windows avhenger av oppstartslasteren din, det lille programmet som starter operativsystemet. Kjør `omarchy boot backend` for å se hvilken du har:

| Den skriver ut | Slik kommer du til Windows |
| --- | --- |
| `systemd-boot` | Windows dukker opp i oppstartsmenyen av seg selv. Hvis menyen ikke vises, hold `Space` mens datamaskinen starter. Hvis Windows ikke er oppført, velg Windows Boot Manager fra datamaskinens egen oppstartsmeny i stedet. |
| `limine` | Kjør `limine-scan` for å legge Windows til i menyen. Trykk på en hvilken som helst tast så snart Limine starter for å åpne menyen. |

## Slå BitLocker på igjen

Hvis du slår BitLocker på igjen senere, start Windows fra datamaskinens egen oppstartsmeny i stedet for Omarchys. Hvis den startes fra Omarchys meny, ber Windows om gjenopprettingsnøkkelen for BitLocker.

Og hvis du setter opp Secure Boot etterpå, [sett BitLocker på pause](49-security.md#windows-and-bitlocker) før du gjør det.

## Installere Windows på nytt

Hvis denne datamaskinen ble levert med Windows, er produktnøkkelen lagret i fastvaren. Kjør `omarchy windows key` for å skrive den ut, slik at du kan aktivere Windows igjen hvis du noen gang installerer det på nytt på denne maskinen.
