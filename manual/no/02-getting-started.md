# Installere Omarchy

På en Mac med Apple Silicon installerer du fra macOS i stedet, uten ISO eller minnepenn. Se [Omarchy for Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

På andre støttede maskiner installeres Omarchy fra en minnepenn på under ett minutt på de raskeste moderne maskinene og på maks 5 minutter selv på en eldre datamaskin. Installasjonen er alltid fullstendig kryptert, og en installasjon på hele disken sletter den valgte disken, så sørg for å ta en sikkerhetskopi før du bruker en eksisterende disk!

1. [Last ned Omarchy-ISO-en](https://omarchy.org/) for maskinen din (se [hvilken ISO](#which-iso) nedenfor).
2. Legg den på en minnepenn. Bruk [Rufus](https://rufus.ie/) på Windows, [balenaEtcher](https://etcher.balena.io/) på Mac, eller [caligula](https://github.com/ifd3f/caligula) på Linux.
3. Slå av **Secure Boot** i UEFI-innstillingene dine (fastvareskjermen eldre PC-er kaller BIOS), men la **TPM 2.0** stå på. Omarchy støtter Secure Boot, men selve minnepennen kan ikke starte med den på ennå, så du [setter den opp](49-security.md#secure-boot) når Omarchy er installert.
4. Start opp fra minnepennen.
5. Svar på konfigurasjonsspørsmålene, og bekreft dem slik:

![Installasjonsprogrammets oversiktstabell over svarene dine, med Yes og "No, change it" under](images/install-config.webp)

6. Velg en disk for installasjonen din, og len deg tilbake og se installasjonsshowet.

![Installasjonsprogrammet melder at Omarchy ble installert på 2.51 sekunder, med en Reboot Now-knapp](images/install-done.webp)

Nå er du klar for Omarchy!

Ikke klar til å installere? Trykk på `Space` på velkomstskjermen til installasjonsprogrammet for å prøve hele Omarchy-skrivebordet uten å røre diskene dine. Maskinvaren og driverne på maskinen din settes opp for økten, så du kan teste Wi-Fi, lyd, temaer og apper på ordentlig.

### Hvilken ISO

Det finnes tre ISO-er, så velg den som passer til maskinen din:

- **x86** for PC-er med en Intel- eller AMD-prosessor.
- **ARM** for NVIDIA DGX Spark, RTX Spark-bærbare fra ASUS og Dell, og Raspberry Pi 4.
- **Snapdragon** for bærbare datamaskiner med en Qualcomm Snapdragon-prosessor.

I Fastlands-Kina laster du i stedet ned ISO-ene til Kina-utgaven fra [omarchy.cn](https://omarchy.cn/).

### Installasjon på hele disken eller dual boot

Installasjonsprogrammet tilbyr to typer installasjon:

- En **installasjon på hele disken** tar over hele disken og sletter den.
- En **installasjon i ledig plass** legger Omarchy i den ikke-allokerte plassen på en disk. Det er slik du kjører dual boot ved siden av Windows eller et annet OS. Du må slå av BitLocker i Windows først. Se [installasjon med dual boot](04-dual-boot-install.md).

### Bruk et kablet tastatur eller et 2.4ghz-tastatur!

Krypteringen av hele disken lar deg ikke skrive inn passordet fra et Bluetooth-tastatur ved oppstart, akkurat som du ikke kan bruke et Bluetooth-tastatur til å gå inn i BIOS på en PC. Du trenger et tastatur som enten bruker en 2.4ghz-dongle eller en kabel (som uansett er mye bedre for forsinkelse!). Personlig elsker jeg [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installere for en annen eier

Hvis du setter opp en maskin for noen andre (et familiemedlem, en ny ansatt, en kjøper), bør du ikke svare på de personlige spørsmålene på deres vegne. Trykk `Ctrl + C` på den aller første skjermen i installasjonsprogrammet (tastaturvalget), så tilbyr Omarchy å klargjøre maskinen for en annen eier i stedet.

Systemet installeres med en gang, men alt det personlige oppsettet (tastaturoppsett, brukernavn, passord) utsettes til maskinen starter opp for første gang. Disken er fortsatt kryptert, og passordet den nye eieren velger ved den første oppstarten, blir også krypteringspassordet.

En maskin du allerede har brukt, kan også leveres videre uten å installere på nytt. Se [nullstille datamaskinen](49-security.md).

### Installasjoner uten tilsyn

ISO-en kan også installere helt på egen hånd, uten tastatur og uten veiviser, når den får konfigurasjonen sin på en annen disk. Det er måten å behandle Omarchy som et basisimage for VM-er og maskiner i en flåte på. Se [installasjoner uten tilsyn](06-unattended-installs.md).

### Kryptering

Det finnes ikke noe valg om å installere uten kryptering. Det er det trygge, ansvarlige valget for enhver datamaskin som kan mistes eller bli stjålet. Du vil ikke at noen med tilgang til maskinvaren din skal kunne få tak i dataene dine!

For en maskin som må starte opp uten noen der til å skrive inn diskpassordet, som en ekstern maskin eller en du har gitt til en agent, slår du i stedet på [Passordløs pålogging](49-security.md#passwordless-login).

### Språk

Omarchy snakker 50 språk, det samme utvalget som omarchy.org, og engelsk er standarden. For å bytte åpner du Omarchy-menyen og går til _Oppsett > Region > Språk_, eller kjører `omarchy language <code>` i en terminal (`omarchy language list` viser kodene). Menyen, skrivebordet og Omarchys egne varsler skifter språk umiddelbart, og alle apper du åpner etterpå, følger også etter. Apper som allerede var åpne, skifter når du starter dem på nytt.

![Omarchy-menyen som skifter mellom engelsk, katalansk, gresk, polsk og singalesisk](images/language-menu.webp)

For å beholde språket, men skrive datoer, klokkeslett, tall, penger, enheter og papirstørrelser slik en annen region gjør det (for eksempel engelsk med europeiske datoer og 24-timers klokke), velger du en region under _Oppsett > Region > Formater_, der hvert valg viser et eksempel, eller kjører `omarchy region formats <code>` (`omarchy region formats list` viser kodene). _Samme som språk_ går tilbake til språkets egne formater. Akkurat som et språkbytte gjelder det appene du åpner etterpå.

Omarchy finnes i to utgaver. Kina-utgaven har Omarchys Kina-speil (serverne oppdateringer lastes ned fra), og apper som fungerer i Fastlands-Kina i stedet for blokkerte apper, med hurtigtastene deres. Den globale utgaven er alt annet. Installasjonsprogrammet velger Kina-utgaven ut fra en tidssone i Fastlands-Kina.

For å bytte velger du _Kina_ eller _Global_ under _Oppsett > Region > Utgave_, eller kjører `omarchy region set cn` eller `omarchy region set global`. Det legger til utgavens apper og hurtigtaster og oppdaterer systemet fra speilene dens med en gang; utviklerverktøy som npm, pip og Go følger etter neste omstart.

### Hjelp hvis du står fast

Hvis du står fast, finner du vanligvis noen som vil hjelpe i kanalen _#omarchy-help_ på [Discord-fellesskapet](https://omarchy.org/discord).
