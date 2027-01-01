# Installere Omarchy

På en Mac med Apple Silicon installerer du fra macOS i stedet, uten ISO eller USB-pinne. Se [Omarchy for Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

På andre maskiner som støttes, installeres Omarchy fra en USB-pinne på bare noen få sekunder på de raskeste moderne maskinene og ikke mer enn 30 sekunder selv på en eldre datamaskin. Installasjonen er alltid fullstendig kryptert, og en full-disk-installasjon sletter den valgte disken fullstendig, så husk å ta en sikkerhetskopi før du bruker en eksisterende disk!

1. [Last ned Omarchy-ISO-en](https://omarchy.org/) for maskinen din (se [hvilken ISO](#which-iso) nedenfor).
2. Legg den på en USB-pinne. Bruk [Rufus](https://rufus.ie/) på Windows, [balenaEtcher](https://etcher.balena.io/) på Mac eller [caligula](https://github.com/ifd3f/caligula) på Linux.
3. Slå av **Secure Boot** i UEFI-innstillingene (fastvareskjermen eldre PC-er kaller BIOS), men la **TPM 2.0** stå på. Omarchy støtter Secure Boot, men selve USB-pinnen kan ikke starte med det på ennå, så du [setter det opp](49-security.md#secure-boot) når Omarchy er installert.
4. Start opp fra pinnen.
5. Svar på konfigurasjonsspørsmålene, og bekreft dem slik:

   ![Installasjonsprogrammets oversiktstabell over svarene dine, med Ja og «Nei, endre det» nedenfor](images/install-config.webp)

6. Velg en disk til installasjonen, og len deg tilbake og se installasjonsshowet.

   ![Installasjonsprogrammet som viser at Omarchy ble installert på 2.51 sekunder, med en Reboot Now-knapp](images/install-done.webp)

Nå er du klar for Omarchy!

Ikke klar til å installere? Trykk på `Space` på velkomstskjermen til installasjonsprogrammet for å prøve hele Omarchy-skrivebordet uten å røre diskene dine. Maskinens maskinvare og drivere blir satt opp for økten, så du kan teste Wi-Fi, lyd, temaer og apper på ordentlig.

### Hvilken ISO

Det finnes tre ISO-er, så velg den som passer for maskinen din:

- **x86** for PC-er med en Intel- eller AMD-prosessor.
- **ARM** for NVIDIA DGX Spark, RTX Spark-laptoper fra ASUS og Dell og Raspberry Pi 4.
- **Snapdragon** for laptoper med en Qualcomm Snapdragon-prosessor.

På det kinesiske fastlandet laster du i stedet ned ISO-ene til Kina-utgaven fra [omarchy.cn](https://omarchy.cn/).

### Full disk eller dobbeltoppstart

Installasjonsprogrammet tilbyr to typer installasjon:

- En **full-disk-installasjon** tar over hele disken og sletter den.
- En **installasjon i ledig plass** legger Omarchy i den ikke-allokerte plassen på en disk. Slik dobbeltstarter du ved siden av Windows eller et annet OS. Du må slå av BitLocker i Windows først. Se [installasjon med dobbeltoppstart](04-dual-boot-install.md).

### Bruk et tastatur med kabel eller 2.4ghz!

Krypteringen av hele disken lar deg ikke skrive inn passordet fra et Bluetooth-tastatur ved oppstart, akkurat som du ikke kan bruke et Bluetooth-tastatur til å gå inn i BIOS på en PC. Du trenger et tastatur som enten bruker en 2.4ghz-dongel eller en kabel (som uansett er mye bedre for forsinkelse!). Jeg elsker personlig [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installere for en annen eier

Hvis du setter opp en maskin for noen andre (et familiemedlem, en ny ansatt, en kjøper), bør du ikke svare på de personlige spørsmålene på deres vegne. Trykk `Ctrl + C` på den aller første skjermen i installasjonsprogrammet (tastaturvalget), og Omarchy vil i stedet tilby å klargjøre maskinen for en annen eier.

Systemet installeres med en gang, men all personlig konfigurasjon (tastaturoppsett, brukernavn, passord) utsettes til maskinen starter for første gang. Disken er fortsatt kryptert, og passordet den nye eieren velger ved den første oppstarten, blir også krypteringspassordet.

En maskin du allerede har brukt, kan også overleveres uten ny installasjon. Se [tilbakestilling av datamaskinen](49-security.md).

### Ubetjente installasjoner

ISO-en kan også installere helt på egen hånd, uten tastatur og uten veiviser, når den får konfigurasjonen sin på en ekstra disk. Slik kan du behandle Omarchy som et grunnbilde for VM-er og maskinparker. Se [ubetjente installasjoner](06-unattended-installs.md).

### Kryptering

Det finnes ikke noe alternativ for å installere uten kryptering. Det er det trygge, ansvarlige valget for enhver datamaskin som kan mistes eller bli stjålet. Du vil ikke at noen med tilgang til maskinvaren din skal kunne få tak i dataene dine!

For en maskin som må starte uten at noen er der til å skrive inn diskpassordet, for eksempel en ekstern maskin eller en du har gitt til en agent, slår du på [Innlogging uten passord](49-security.md#passwordless-login) i stedet.

### Hjelp hvis du står fast

Hvis du står fast, finner du vanligvis noen som vil hjelpe i kanalen _#omarchy-help_ på [Discord-serveren til fellesskapet](https://omarchy.org/discord).
