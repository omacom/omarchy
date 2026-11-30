# Kom i gang

Omarchy installeres med en ISO. Du kan velge mellom en installasjon på hele disken, som tar over hele stasjonen, eller en installasjon i ledig plass, som legger Omarchy i den ikke-allokerte plassen på en stasjon — det er slik du dual-booter sammen med Windows eller et annet OS (se [installasjon med dual boot](50-dual-boot-install.md) — merk at du først må slå av BitLocker i Windows). Uansett er full kryptering standard ved installasjon, og alternativet for hele disken vil slette den valgte stasjonen, så sørg for å ta en sikkerhetskopi før du bruker en eksisterende!

På en Apple Silicon Mac installerer du fra macOS i stedet, uten ISO eller USB-minnepinne. Se [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Last ned Omarchy ISO-en](https://omarchy.org/) først, legg den på en USB-minnepinne (bruk [Rufus](https://rufus.ie/) på Windows, [balenaEtcher](https://etcher.balena.io/) på Mac, eller [caligula](https://github.com/ifd3f/caligula) på Linux), og start opp fra minnepinnen.

_Du må slå av Secure Boot og/eller TPM i BIOS. Du må slå disse av for å kunne installere Omarchy. De er sikkerhetsopplegg fra Microsoft ment for Windows og Microsoft-tilknyttede Linux-distribusjoner._

Svar deretter på konfigurasjonsspørsmålene, og bekreft dem slik:

 ![install-config](images/install-config.webp)

Velg deretter en stasjon for installasjonen, og len deg tilbake og se installasjonsshowet rulle. Det kan være ferdig på under ett minutt på de raskeste moderne maskinene, men det bør ikke ta mer enn 5 minutter selv på en eldre datamaskin.

 ![install-done](images/install-done.webp)

Nå er du klar for Omarchy!

### Bruk et kablet tastatur eller et med 2,4 GHz!

Krypteringen av hele disken lar deg ikke skrive inn passordet fra et Bluetooth-tastatur ved oppstart. Akkurat som du ikke kan bruke et Bluetooth-tastatur til å gå inn i BIOS på en PC. Du trenger et tastatur som enten bruker en 2,4 GHz-dongle eller en kabel (som uansett er mye bedre for forsinkelse!). Jeg elsker personlig [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installere for en annen eier

Hvis du setter opp en maskin for noen andre — et familiemedlem, en ny ansatt, en kjøper — bør du ikke svare på de personlige spørsmålene på deres vegne. Trykk `Ctrl + C` på det aller første skjermbildet i installasjonsprogrammet (tastaturvalget), så tilbyr Omarchy å klargjøre maskinen for en annen eier i stedet. Systemet installeres med en gang, men all personlig konfigurering — tastaturoppsett, brukernavn, passord — utsettes til maskinen starter for første gang. Stasjonen er fortsatt kryptert som standard, og passordet den nye eieren velger ved den første oppstarten, blir også krypteringspassordet. (En maskin du allerede har brukt, kan også overleveres uten ny installasjon — se [tilbakestilling av datamaskinen](48-security.md).)

### Installasjoner uten tilsyn

ISO-en kan også installere helt på egen hånd — uten tastatur, uten veiviser — når den får konfigurasjonen sin på en annen stasjon. Det er måten å behandle Omarchy som et grunnbilde for VM-er og maskinparker på. Se [installasjoner uten tilsyn](51-unattended-installs.md).

### Kryptering

Omarchy installeres alltid med kryptering. Det er det trygge, ansvarlige valget for enhver datamaskin som kan bli mistet eller stjålet. Du vil ikke at noen med tilgang til maskinvaren din skal kunne få tak i dataene dine!

For en maskin som må starte uten at noen er der for å skrive inn diskpassordet, som en fjernstyrt maskin eller en du har gitt til en agent, slår du på [Passordfri pålogging](48-security.md#passwordless-login) i stedet.

### Språk

Omarchy snakker 50 språk — det samme utvalget som omarchy.org — og engelsk er standard. For å bytte åpner du Omarchy-menyen og går til _Oppsett > Region > Språk_, eller kjører `omarchy language <code>` i en terminal (`omarchy language list` viser kodene). Menyen, skrivebordet og Omarchys egne varsler bytter språk umiddelbart, og alle programmer du åpner etterpå, følger også etter. Programmer som allerede var åpne, bytter når du starter dem på nytt.

For å beholde språket, men skrive datoer, klokkeslett, tall, penger, enheter og papirstørrelser slik en annen region gjør det (engelsk med europeiske datoer og 24-timers klokke, for eksempel), velger du en region under _Oppsett > Region > Formater_, der hvert valg viser et eksempel, eller kjører `omarchy region formats <code>` (`omarchy region formats list` viser kodene). _Samme som språk_ går tilbake til språkets egne formater. Som ved et språkbytte gjelder det programmene du åpner etterpå.

Omarchy finnes i to utgaver. Kina-utgaven har Omarchys speil i Kina, og apper som fungerer på fastlands-Kina i stedet for blokkerte apper, med hurtigtastene deres; den globale utgaven er alt annet. Installasjonsprogrammet velger Kina-utgaven ut fra en tidssone på fastlands-Kina. For å bytte velger du _Kina_ eller _Global_ under _Oppsett > Region > Utgave_, eller kjører `omarchy region set cn` eller `omarchy region set global`. Den legger til utgavens apper og hurtigtaster og oppdaterer systemet fra speilene dens med en gang; utviklerverktøy som npm, pip og Go følger etter ved neste omstart. På ARM-maskiner kommer systempakker fortsatt fra de globale speilene, siden speilene i Kina så langt bare har x86-pakker.

### Hjelp hvis du står fast

Hvis du står fast, finner du vanligvis noen som vil hjelpe i _#omarchy-help_-kanalen på [Discord-fellesskapet](https://omarchy.org/discord).
