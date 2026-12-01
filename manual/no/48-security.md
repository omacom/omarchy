# Sikkerhet

Omarchy tar sikkerhet ekstremt alvorlig. Dette er ment å være et operativsystem du kan bruke til å gjøre _virkelig arbeid_ i _den virkelige verden_. Der det å miste en bærbar datamaskin ikke kan føre til en sikkerhetskrise. Så her er hva vi gjør:

1. *Full diskkryptering er alltid på*: Dette er det viktigste steget for å sikre den fysiske beskyttelsen av dataene dine. Hvis datamaskinen din blir mistet eller stjålet, er dataene fullstendig kryptert med standard LUKS (Linux Unified Key Setup).
2. *Brannmuren er aktivert som standard*: All innkommende trafikk blokkeres som standard, med noen få unntak: port 53317 for [LocalSend](https://localsend.org/); DNS-forespørsler til datamaskinens egen resolver på Docker-bridgeadressen (172.17.0.1), akseptert fra de private adresseområdene Docker gir containerne sine; og multicast DNS (port 5353), som lar skrivere og andre enheter på nettverket ditt finne hverandre og også kunngjør datamaskinens navn der. I tillegg til dem beholder brannmuren UFWs standardtillatelser for ping, å få en adresse fra ruteren din (DHCP) og UPnP-oppdagelse. Selv ssh er av inntil du slår den på via _Oppsett > Sikkerhet > SSHD_, som autoriserer SSH-nøkkelen din, slår av passordinnlogginger og først da åpner port 22 (med hastighetsbegrensning mot brute force). Vi låser til og med ned Docker-tilgang med [ufw-docker](https://github.com/chaifeng/ufw-docker)-oppsettet for å hindre at containerne dine ved et uhell blir eksponert for verden.
3. *Arch har alltid de nyeste oppdateringene*: Arch, den underliggende distroen Omarchy er bygget på, er en rullende distribusjon. Det betyr at enhver sikkerhetssårbarhet som oppdages og fikses i en pakke, raskt blir tilgjengelig for installasjon med `omarchy-update`. På den måten kjører du alltid de nyeste og sikreste versjonene av alt.
4. *Omarchy vedlikeholder sine egne pakker og sitt eget speil*: Omarchy er som standard kun avhengig av pakker fra Archs egne core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) og sitt eget Omarchy Package Repository. Du kan installere programvare direkte fra AUR, men grunninstallasjonen gjør det ikke — bare noen få valgfrie installasjoner, som tredjeparts nettlesere, henter fra AUR.
5. *Cloudflare beskytter oss mot DDoS*: Omarchys distribusjonsinfrastruktur — ISO-ene, Omarchy-pakkene, Arch-speilet — er beskyttet bak Cloudflares formidable DDoS-skjold og ligger på deres CDN. Dette gir suveren tilgjengelighet.

## Endre passordene dine

Du har to passord på en kryptert installasjon: det som låser opp disken ved oppstart, og det du logger inn og bruker `sudo` med. Oppsettet gjør dem like. _Oppdater > Passord_ i Omarchy-menyen endrer begge samtidig, så de forblir like: den ber om det nåværende diskpassordet, deretter det nye, endrer diskens og setter deretter innloggingspassordet ditt så det samsvarer. Uten diskkryptering endrer den bare innloggingspassordet ditt. Hvis en endring blir avbrutt, kjører du _Oppdater > Passord_ igjen: den ber om passordet som låser opp disken nå, fullfører endringen og setter innloggingspassordet ditt til det. For å endre passordet på en annen kryptert disk kjører du `omarchy-drive-password` i en terminal.

## Gi videre en maskin du allerede har brukt

Hvis du gir maskinen din videre til noen andre, trenger du ikke å installere den på nytt. Kjør _Fjern > Fabrikktilbakestilling_ i Omarchy-menyen, skriv `reset` for å bekrefte, skriv inn diskkrypteringspassordet ditt hvis du blir bedt om det, og start på nytt. Det sletter hver eneste brukerkonto og alt i `/home`, kaster alle pakkene og systemendringene du har gjort siden installasjonen, og fjerner maskinens identitet — nettverksforbindelser, vertsnøkler og alt. Det som kommer opp igjen, er oppsettsveiviseren fra første oppstart, klar for at den nye eieren kan skrive inn sitt eget navn, passord og krypteringspassord.

Det fungerer ved å gjenopprette grunnlinje-øyeblikksbildet installasjonsprogrammet tar, så det er bare tilgjengelig på maskiner installert fra Omarchy ISO-en. Og på en disk installert uten kryptering, slik eldre installasjonsprogrammer tillot, er en tilbakestilling sletting snarere enn en sikker sletting, så hvis dataene var sensitive, gjør du en ny installasjon i stedet.

## Passordløs sudo

Noen ganger vil du at `sudo` skal slutte å spørre, oftest når en AI-agent gjør en lang strekning med systemarbeid for deg. _Oppsett > Sikkerhet > Passordløs Sudo_ spør hvor lenge tilgang skal tillates: **15 minutter**, **1 time**, **1 dag** eller **Permanent**. Et rødt advarselsikon vises ved siden av de andre indikatorene på menylinjen mens tilgangen er aktiv. Klikk på det eller kjør kommandoen igjen for å slå av tilgangen. Du kan også oppgi ditt eget antall minutter (fra 1 til 1440) med `omarchy-sudo-passwordless 30`, eller bruke `omarchy-sudo-passwordless permanent`.

Tidsbegrenset tilgang utløper automatisk, inkludert umiddelbart etter gjenopptak fra en hvilemodus som krysset tidsfristen. Å starte datamaskinen på nytt avslutter den tidlig. Permanent tilgang overlever omstarter og forblir aktivert inntil du deaktiverer den.

Oppdatering eller fjerning av Omarchys innstillingspakke avslutter enhver midlertidig tildeling før støtten for utløp endres. Hvis kommandoen rapporterer en autorisasjons- eller oppryddingsfeil, løser du den før du prøver å aktivere en annen tildeling; en feil betyr ikke at passordløs tilgang er inaktiv.

Vær klarsynt om dette: Mens den er på, kan alt som kjører som brukeren din, gjøre alt som root uten å bli spurt. Det er hele poenget, og det er også hele risikoen.

## Passordløs innlogging

Noen maskiner må starte uten at noen er der til å skrive diskpassordet: en ekstern maskin, en hjemmeserver eller en du har gitt til en agent. _Oppsett > Sikkerhet > Passordløs innlogging_ legger en nøkkel som låser opp disken, inn i oppstartsbildet, så maskinen starter rett til skrivebordet ditt, for **Neste oppstart**, de **Neste 3 oppstartene** eller **Alltid**. Å våkne fra hvilemodus slutter også å be om passordet ditt. Kjør den igjen for å slå den av, noe som fjerner nøkkelen fra disken.

Mens den er på, beskytter krypteringen ikke lenger maskinen mot noen som tar den: Nøkkelen følger med den. Slå den bare på så lenge du trenger den.

## Signeringsnøkler

Den offentlige nøkkelen for alle ISO-signaturer og Omarchy-repo-pakker er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiser på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` inneholder også denne og vil bli brukt til å rulle ut eventuelle oppdateringer sømløst.

Du finner signaturen for enhver ISO-utgivelse ved å legge til `.sig` i URL-en, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
