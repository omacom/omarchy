# Sikkerhet

Omarchy tar sikkerhet ekstremt alvorlig. Dette skal være et operativsystem du kan bruke til å gjøre _virkelig arbeid_ i _den virkelige verden_. Der det å miste en bærbar datamaskin ikke kan føre til en sikkerhetskrise. Så her er hva vi gjør:

1. *Full diskkryptering er alltid på*: Dette er det viktigste steget for å sikre den fysiske beskyttelsen av dataene dine. Hvis datamaskinen går tapt eller blir stjålet, er dataene fullstendig kryptert med standard LUKS (Linux Unified Key Setup).
2. *Brannmuren er aktivert som standard*: All innkommende trafikk blokkeres som standard, med noen få unntak: port 53317 for [LocalSend](https://localsend.org/); DNS-forespørsler til datamaskinens egen resolver på Docker-bridgeadressen (172.17.0.1), godtatt fra de private adresseområdene Docker gir til containerne sine; og multicast-DNS (port 5353), som lar skrivere og andre enheter på nettverket ditt finne hverandre og også kunngjør datamaskinens navn der. I tillegg til disse beholder brannmuren UFWs standardtillatelser for ping, å få en adresse fra ruteren din (DHCP), og UPnP-oppdagelse. Selv ssh er av til du slår det på via _Setup > Security > SSHD_, som autoriserer SSH-nøkkelen din, slår av passordinnlogginger og først deretter åpner port 22 (med hastighetsbegrensning mot brute force). Vi låser til og med ned Docker-tilgangen ved hjelp av [ufw-docker](https://github.com/chaifeng/ufw-docker)-oppsettet for å hindre at containerne dine ved et uhell blir eksponert for verden.
3. *Arch har alltid de nyeste oppdateringene*: Arch, den underliggende distro-en Omarchy er bygget på, er en rullende distribusjon. Dette betyr at enhver sikkerhetssårbarhet som blir oppdaget og fikset i en pakke, raskt blir tilgjengelig for installasjon med `omarchy-update`. På den måten kjører du alltid de nyeste, sikreste versjonene av alt.
4. *Omarchy vedlikeholder sine egne pakker og sitt eget speil*: Omarchy er som standard kun avhengig av pakker fra Arch sine egne core/extra/multilib-repositorier (Arch Linux ARM sine på ARM-maskiner, pluss Asahi ALARM på Apple Silicon) og sitt eget Omarchy Package Repository. Du kan installere programvare direkte fra AUR, men basisinstallasjonen gjør det ikke — bare noen få valgfrie installasjoner, som tredjepartsnettleserne, henter fra AUR.
5. *Cloudflare beskytter oss mot DDoS*: Distribusjonsinfrastrukturen til Omarchy — ISO-ene, Omarchy-pakkene, Arch-speilet — er beskyttet bak Cloudflares formidable DDoS-skjold og ligger på CDN-en deres. Dette gir suveren tilgjengelighet.

## Endre passordene dine

Du har to passord på en kryptert installasjon: det som låser opp disken ved oppstart, og det du logger inn og bruker med `sudo`. Under oppsettet blir de gjort like. _Update > Password_ i Omarchy-menyen endrer begge samtidig, slik at de forblir like: den ber om det gjeldende diskpassordet, deretter det nye, endrer diskens og setter deretter innloggingspassordet ditt til å samsvare. Uten diskkryptering endrer den bare innloggingspassordet ditt. Hvis en endring blir avbrutt, kjører du _Update > Password_ igjen: den ber om passordet som låser opp disken nå, fullfører endringen og setter innloggingspassordet ditt til det. For å endre passordet til en annen kryptert disk kjører du `omarchy-drive-password` i en terminal.

## Gi videre en maskin du allerede har brukt

Hvis du skal overlevere maskinen din til noen andre, trenger du ikke å installere den på nytt. Kjør _Remove > Factory Reset_ i Omarchy-menyen, skriv `reset` for å bekrefte, skriv inn diskkrypteringspassordet ditt hvis du blir bedt om det, og start på nytt. Det sletter alle brukerkontoer og alt i `/home`, kaster alle pakker og systemendringer du har gjort siden installasjonen, og fjerner maskinens identitet — nettverksforbindelser, vertsnøkler og alt sammen. Det som kommer tilbake, er oppsettsveiviseren fra første oppstart, klar til at den nye eieren skriver inn sitt eget navn, passord og krypteringspassord.

Det fungerer ved å gjenopprette grunnlinjeøyeblikksbildet (baseline snapshot) installasjonsprogrammet tar, så det er kun tilgjengelig på maskiner installert fra Omarchy ISO-en. Og på en disk installert uten kryptering, slik eldre installasjonsprogrammer tillot, er en tilbakestilling sletting snarere enn en sikker sletting, så hvis dataene var sensitive, gjør du en nyinstallasjon i stedet.

## Passordløs sudo

Noen ganger vil du at `sudo` skal slutte å spørre, oftest når en AI-agent gjør en lang strekning med systemarbeid for deg. _Setup > Security > Passwordless Sudo_ spør hvor lenge du vil tillate tilgang: **15 minutter**, **1 time**, **1 dag** eller **permanent**. Et rødt advarselsikon vises ved siden av de andre indikatorene på menylinjen mens tilgangen er aktiv. Klikk på det eller kjør kommandoen igjen for å slå av tilgangen. Du kan også angi ditt eget antall minutter (fra 1 til 1440) med `omarchy-sudo-passwordless 30`, eller bruke `omarchy-sudo-passwordless permanent`.

Tidsbegrenset tilgang utløper automatisk, inkludert umiddelbart etter at du fortsetter fra en dvale som krysset tidsfristen. Å starte datamaskinen på nytt avslutter den tidlig. Permanent tilgang overlever omstarter og forblir aktivert til du deaktiverer den.

Oppdatering eller fjerning av Omarchys innstillingspakke avslutter enhver midlertidig tildeling før støtten for utløp endres. Hvis kommandoen rapporterer en autorisasjons- eller oppryddingsfeil, må du løse den før du prøver å aktivere en annen tildeling; en feil betyr ikke at passordløs tilgang er inaktiv.

Vær klarsynt om denne: så lenge den er på, kan alt som kjører som brukeren din, gjøre hva som helst som root uten å bli spurt. Det er hele poenget, og det er også hele risikoen.

## Passordløs pålogging

Noen maskiner må starte uten at noen er der til å skrive inn diskpassordet: en fjern maskin, en hjemmeserver eller en du har overlevert til en agent. _Setup > Security > Passwordless Login_ legger en nøkkel som låser opp disken inn i oppstartsbildet, slik at maskinen starter rett til skrivebordet ditt, for **neste oppstart**, de **neste 3 oppstartene** eller **alltid**. Å våkne fra dvale slutter også å be om passordet ditt. Kjør den igjen for å slå den av, noe som fjerner nøkkelen fra disken.

Så lenge den er på, beskytter krypteringen ikke lenger maskinen mot noen som tar den: nøkkelen følger med den. Slå den bare på så lenge du trenger den.

## Signeringsnøkler

Den offentlige nøkkelen for alle ISO-signaturer og Omarchy-repo-pakker er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiser på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` inneholder også denne og vil bli brukt til å rulle ut eventuelle oppdateringer sømløst.

Du kan finne signaturen for en hvilken som helst ISO-utgivelse ved å legge til `.sig` på URL-en dens, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
