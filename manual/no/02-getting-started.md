# Komme i gang

Omarchy installeres med en ISO. Du kan velge mellom en installasjon på hele disken, som tar over hele disken, eller en installasjon i ledig plass, som legger Omarchy i den ikke-allokerte plassen på en disk — det er slik du dual-booter sammen med Windows eller et annet OS (se [installasjon med dual boot](50-dual-boot-install.md) — merk at du først må slå av BitLocker i Windows). Uansett er installasjonen alltid fullt kryptert, og alternativet for hele disken vil slette den valgte disken, så sørg for å ta en sikkerhetskopi før du bruker en eksisterende disk!

På en Apple Silicon Mac installerer du fra macOS i stedet, uten ISO eller USB-pinne. Se [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Last ned Omarchy-ISO-en](https://omarchy.org/) først, legg den på en USB-pinne (bruk [Rufus](https://rufus.ie/) på Windows, [balenaEtcher](https://etcher.balena.io/) på Mac, eller [caligula](https://github.com/ifd3f/caligula) på Linux), og start opp fra pinnen.

Det finnes tre ISO-er, så velg den for maskinen din:

- **x86** for PC-er med en Intel- eller AMD-prosessor.
- **ARM** for NVIDIA DGX Spark, RTX Spark-laptoper fra ASUS og Dell, og Raspberry Pi 4.
- **Snapdragon** for laptoper med en Qualcomm Snapdragon-prosessor.

I Fastlands-Kina laster du i stedet ned ISO-ene til Kina-utgaven fra [omarchy.cn](https://omarchy.cn/).

Omarchy støtter Secure Boot, og du [setter det opp](48-security.md#secure-boot) når Omarchy er installert. Selve USB-pinnen kan ikke starte med det på ennå, så slå av **Secure Boot** i UEFI-innstillingene dine før du starter opp fra pinnen, men la **TPM 2.0** stå på.

Ikke klar til å installere? Trykk `Space` på velkomstskjermen til installasjonsprogrammet for å prøve hele Omarchy-skrivebordet uten å røre diskene dine. Maskinvaren og driverne på maskinen din settes opp for økten, så du kan teste Wi-Fi, lyd, temaer og apper på ordentlig.

Svar deretter på konfigurasjonsspørsmålene, og bekreft dem slik:

 ![install-config](images/install-config.webp)

Velg deretter en disk for installasjonen din, og len deg tilbake og se installasjonsshowet rulle. Det kan være ferdig på under ett minutt på de raskeste moderne maskinene, men det bør ikke ta mer enn 5 minutter selv på en eldre datamaskin.

 ![install-done](images/install-done.webp)

Nå er du klar for Omarchy!

### Bruk et kablet tastatur eller et 2.4ghz-tastatur!

Krypteringen av hele disken lar deg ikke skrive inn passordet fra et Bluetooth-tastatur ved oppstart. Akkurat som du ikke kan bruke et Bluetooth-tastatur til å gå inn i BIOS på en PC. Du trenger et tastatur som enten bruker en 2.4ghz-dongle eller en kabel (noe som uansett er mye bedre for forsinkelse!). Jeg elsker personlig [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installere for en annen eier

Hvis du setter opp en maskin for noen andre — et familiemedlem, en ny ansatt, en kjøper — bør du ikke svare på de personlige spørsmålene på deres vegne. Trykk `Ctrl + C` på den aller første skjermen i installasjonsprogrammet (tastaturvalget), så vil Omarchy tilby å klargjøre maskinen for en annen eier i stedet. Systemet installeres med en gang, men all personlig konfigurasjon — tastaturoppsett, brukernavn, passord — utsettes til maskinen starter opp for første gang. Disken er fortsatt kryptert, og passordet den nye eieren velger ved den første oppstarten, blir også krypteringspassordet. (En maskin du allerede har brukt, kan også overleveres uten ny installasjon — se [tilbakestille datamaskinen](48-security.md).)

### Installasjoner uten tilsyn

ISO-en kan også installere helt på egen hånd — uten tastatur, uten veiviser — når den får konfigurasjonen sin på en annen disk. Det er måten å behandle Omarchy som et basisimage for VM-er og maskinparker på. Se [installasjoner uten tilsyn](51-unattended-installs.md).

### Kryptering

Omarchy installeres alltid med kryptering. Det er det trygge, ansvarlige valget for enhver datamaskin som kan mistes eller bli stjålet. Du vil ikke at noen med tilgang til maskinvaren din skal kunne få tak i dataene dine!

For en maskin som må starte opp uten at noen er der til å skrive inn diskpassordet, som en ekstern maskin eller en du har gitt til en agent, slår du på [Passordløs pålogging](48-security.md#passwordless-login) i stedet.

### Språk

Omarchy snakker 50 språk — det samme utvalget som omarchy.org — og engelsk er standard. For å bytte åpner du Omarchy-menyen og går til _Oppsett > Region > Språk_, eller kjører `omarchy language <code>` i en terminal (`omarchy language list` viser kodene). Menyen, skrivebordet og Omarchys egne varsler skifter språk umiddelbart, og alle programmer du åpner etterpå, følger også etter. Programmer som allerede var åpne, skifter når du starter dem på nytt.

For å beholde språket, men skrive datoer, klokkeslett, tall, penger, enheter og papirstørrelser slik en annen region gjør det (for eksempel engelsk med europeiske datoer og 24-timers klokke), velger du en region under _Oppsett > Region > Formater_, der hvert valg viser et eksempel, eller kjører `omarchy region formats <code>` (`omarchy region formats list` viser kodene). _Samme som språk_ går tilbake til språkets egne formater. Som ved et språkbytte gjelder det programmene du åpner etterpå.

Omarchy kommer i to utgaver. Kina-utgaven har Omarchys Kina-speil, og apper som fungerer i Fastlands-Kina i stedet for blokkerte apper, med hurtigtastene deres; den globale utgaven er alt annet. Installasjonsprogrammet velger Kina-utgaven ut fra en tidssone i Fastlands-Kina. For å bytte velger du _Kina_ eller _Global_ under _Oppsett > Region > Utgave_, eller kjører `omarchy region set cn` eller `omarchy region set global`. Det legger til utgavens apper og hurtigtaster og oppdaterer systemet fra speilene dens med en gang; utviklerverktøy som npm, pip og Go følger etter ved neste omstart.

### Hjelp hvis du står fast

Hvis du står fast, finner du vanligvis noen som vil hjelpe i _#omarchy-help_-kanalen på [fellesskapets Discord](https://omarchy.org/discord).
