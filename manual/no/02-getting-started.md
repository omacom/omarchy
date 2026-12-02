# Kom i gang

Omarchy installeres ved hjelp av en ISO. Du kan velge mellom en installasjon på hele disken, som tar over hele disken, eller en installasjon i ledig plass, som plasserer Omarchy på den ikke-allokerte plassen på en disk — det er slik du dual-booter ved siden av Windows eller et annet OS (se [installasjon med dual boot](50-dual-boot-install.md) — merk at du må slå av BitLocker i Windows først). Uansett bruker installasjonen full kryptering som standard, og alternativet for hele disken vil slette den valgte disken, så sørg for å ta en sikkerhetskopi før du bruker en eksisterende disk!

På en Apple Silicon Mac installerer du i stedet fra macOS, uten ISO eller USB-pinne. Se [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Last ned Omarchy ISO-en](https://omarchy.org/) først, legg den på en USB-pinne (bruk [Rufus](https://rufus.ie/) på Windows, [balenaEtcher](https://etcher.balena.io/) på Mac eller [caligula](https://github.com/ifd3f/caligula) på Linux), og start opp fra pinnen.

_Du må slå av Secure Boot og/eller TPM i BIOS. Du må slå av disse for å kunne installere Omarchy. De er Microsofts sikkerhetsordninger ment for Windows og Microsoft-tilknyttede Linux-distribusjoner._

Svar deretter på konfigurasjonsspørsmålene, og bekreft dem slik:

 ![install-config](images/install-config.webp)

Velg deretter en disk for installasjonen, og len deg tilbake og se installasjonsshowet. Det kan være gjort på under ett minutt på de raskeste moderne maskinene, men det bør ikke ta mer enn 5 minutter selv på en eldre datamaskin.

 ![install-done](images/install-done.webp)

Nå er du klar til å Omarchy!

### Bruk et kablet tastatur eller et tastatur med 2.4ghz!

Fullkrypteringen av disken lar deg ikke skrive inn passordet fra et Bluetooth-tastatur ved oppstart. Akkurat som du ikke kan bruke et Bluetooth-tastatur til å gå inn i BIOS på en PC. Du trenger et tastatur som enten bruker en 2.4ghz-dongle eller en kabel (som uansett er mye bedre med tanke på latens!). Jeg elsker personlig [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installere for en annen eier

Hvis du setter opp en maskin for noen andre — et familiemedlem, en ny ansatt, en kjøper — bør du ikke svare på de personlige spørsmålene på deres vegne. Trykk `Ctrl + C` på det aller første skjermbildet i installasjonsprogrammet (tastaturvalget), så vil Omarchy tilby å klargjøre maskinen for en annen eier i stedet. Systemet installeres med en gang, men all den personlige konfigurasjonen — tastaturoppsett, brukernavn, passord — utsettes til maskinen starter opp for første gang. Disken er fortsatt kryptert, og passordet den nye eieren velger ved den første oppstarten, blir også krypteringspassordet. (En maskin du allerede har brukt, kan også overleveres uten en ny installasjon — se [tilbakestille datamaskinen](48-security.md).)

### Installasjoner uten tilsyn

ISO-en kan også installere helt på egen hånd — uten tastatur, uten veiviser — når den får konfigurasjonen sin på en ekstra disk. Det er slik du behandler Omarchy som et grunnbilde for VMs og maskiner i en maskinpark. Se [installasjoner uten tilsyn](51-unattended-installs.md).

### Kryptering

Omarchy installeres alltid med kryptering. Det er det trygge, ansvarlige valget for enhver datamaskin som overhodet kan bli mistet eller stjålet. Du vil ikke at noen med tilgang til maskinvaren din skal kunne få tak i dataene dine!

For en maskin som må starte opp uten at noen er der for å skrive inn diskpassordet, for eksempel en ekstern maskin eller en du har overlevert til en agent, kan du i stedet slå på [Passordløs innlogging](48-security.md#passwordless-login).

### Språk

Omarchy snakker 50 språk — det samme utvalget som omarchy.org — og engelsk er standarden. For å bytte åpner du Omarchy-menyen og går til _Setup > Region > Language_, eller kjører `omarchy language <code>` i en terminal (`omarchy language list` viser kodene). Menyen, skrivebordet og Omarchys egne varsler skifter språk umiddelbart, og alle applikasjoner du åpner etterpå, følger også etter. Apper som allerede var åpne, skifter når du starter dem på nytt.

Hvis du vil beholde språket, men skrive datoer, klokkeslett, tall, penger, enheter og papirstørrelser slik en annen region gjør det (for eksempel engelsk med europeiske datoer og 24-timersklokke), velger du en region under _Setup > Region > Formats_, der hvert valg viser et eksempel, eller kjører `omarchy region formats <code>` (`omarchy region formats list` viser kodene). _Same as language_ går tilbake til språkets egne formater. Akkurat som et språkbytte gjelder det appene du åpner etterpå.

Omarchy finnes i to utgaver. Kina-utgaven har Omarchys Kina-speil, og apper som fungerer på det kinesiske fastlandet i stedet for blokkerte apper, med hurtigtastene deres; den globale utgaven er alt annet. Installasjonsprogrammet velger Kina-utgaven ut fra en tidssone på det kinesiske fastlandet. For å bytte velger du _China_ eller _Global_ under _Setup > Region > Edition_, eller kjører `omarchy region set cn` eller `omarchy region set global`. Da legges utgavens apper og hurtigtaster til, og systemet oppdateres fra speilene dens med en gang; utviklerverktøy som npm, pip og Go følger etter ved neste omstart.

### Hjelp hvis du står fast

Hvis du står fast, kan du vanligvis finne noen som er villig til å hjelpe, i kanalen _#omarchy-help_ på [fellesskapets Discord](https://omarchy.org/discord).
