# Sikkerhed

Omarchy tager sikkerhed ekstremt alvorligt. Det er meningen, at dette skal være et operativsystem, som du kan bruge til at udføre _Rigtigt Arbejde_ i den _Virkelige Verden_. Hvor det at miste en bærbar computer ikke kan føre til en sikkerhedsnødsituation. Så her er, hvad vi gør:

1. *Fulddiskkryptering er altid slået til*: Dette er det vigtigste skridt til at sikre den fysiske beskyttelse af dine data. Hvis din computer bliver væk eller stjålet, er dataene fuldt krypterede ved hjælp af standard LUKS (Linux Unified Key Setup).
2. *Firewall er som standard aktiveret*: Al indgående trafik blokeres som standard, med nogle få undtagelser: port 53317 til [LocalSend](https://localsend.org/); DNS-forespørgsler til computerens egen resolver på Docker bridge-adressen (172.17.0.1), accepteret fra de private adresseområder, Docker giver sine containere; og multicast DNS (port 5353), som lader printere og andre enheder på dit netværk finde hinanden og også annoncerer din computers navn der. Oven i dem beholder firewallen UFW's standardtilladelser til ping, til at få en adresse fra din router (DHCP) og til UPnP-registrering. Selv ssh er slået fra, indtil du slår det til via _Opsætning > Sikkerhed > SSHD_, hvilket autoriserer din SSH-nøgle, slår adgangskodelogins fra og først derefter åbner port 22 (hastighedsbegrænset mod brute force). Vi låser endda Docker-adgang ved hjælp af [ufw-docker](https://github.com/chaifeng/ufw-docker)-opsætningen for at forhindre, at dine containere ved et uheld bliver eksponeret for verden.
3. *Arch har altid de nyeste opdateringer*: Arch, den underliggende distro, som Omarchy er bygget på, er en rolling distribution. Dette betyder, at enhver sikkerhedssårbarhed, der bliver opdaget og rettet i enhver pakke, hurtigt er tilgængelig til installation ved hjælp af `omarchy-update`. På den måde kører du altid de nyeste, mest sikre versioner af alting.
4. *Omarchy vedligeholder sine egne pakker og sit eget spejl*: Omarchy er som standard kun afhængig af pakker fra Arch's egne core/extra/multilib-repositories (Arch Linux ARM's på ARM-maskiner, plus Asahi ALARM på Apple Silicon) og sit eget Omarchy Package Repository. Du kan installere software direkte fra AUR, men basisinstallationen gør det ikke — kun nogle få valgfrie installationer, som tredjepartsbrowserne, henter fra AUR.
5. *Cloudflare beskytter os mod DDoS*: Omarchys distributionsinfrastruktur — ISO'erne, Omarchy-pakkerne, Arch-spejlet — er beskyttet bag Cloudflares formidable DDoS-skjold og hostet på deres CDN. Dette giver fremragende tilgængelighed.

## Ændring af dine adgangskoder

Du har to adgangskoder på en krypteret installation: den, der låser drevet op ved opstart, og den, du logger ind og bruger `sudo` med. Opsætningen gør dem til den samme. _Opdater > Adgangskode_ i Omarchy-menuen ændrer begge på én gang, så de forbliver den samme: den beder om den nuværende drevadgangskode, derefter den nye, ændrer drevets og indstiller derefter din loginadgangskode, så den matcher. Uden drevkryptering ændrer den kun din loginadgangskode. Hvis en ændring bliver afbrudt, så kør _Opdater > Adgangskode_ igen: den beder om den adgangskode, der låser drevet op nu, fuldfører ændringen og indstiller din loginadgangskode til den. For at ændre adgangskoden på et andet krypteret drev skal du køre `omarchy-drive-password` i en terminal.

## Overdragelse af en maskine, du allerede har brugt

Hvis du overdrager din maskine til en anden, behøver du ikke at geninstallere den. Kør _Fjern > Nulstilling til fabriksindstillinger_ i Omarchy-menuen, skriv `reset` for at bekræfte, indtast din drevkrypteringsadgangskode, hvis du bliver bedt om det, og genstart. Det sletter hver eneste brugerkonto og alt i `/home`, smider alle de pakker og systemændringer væk, som du har foretaget siden installationen, og rydder maskinens identitet — netværksforbindelser, værtsnøgler og det hele. Det, der starter op igen, er opsætningsguiden fra den første opstart, klar til, at dens nye ejer kan indtaste sit eget navn, adgangskode og krypteringsadgangskode.

Det fungerer ved at gendanne det baseline-snapshot, som installeren tager, så det er kun tilgængeligt på maskiner, der er installeret fra Omarchy ISO'en. Og på et drev, der er installeret uden kryptering, som ældre installere tillod, er en nulstilling sletning snarere end en sikker sletning, så hvis dataene var følsomme, skal du i stedet foretage en frisk installation.

## Adgangskodefri sudo

Nogle gange vil du have `sudo` til at holde op med at spørge, oftest når en AI-agent udfører et langt stykke systemarbejde for dig. _Opsætning > Sikkerhed > Adgangskodefri sudo_ spørger, hvor længe adgangen skal tillades: **15 minutter**, **1 time**, **1 dag** eller **Permanent**. Et rødt advarselsikon vises ved siden af de andre indikatorer på menulinjen, mens adgangen er aktiv. Klik på det, eller kør kommandoen igen for at slå adgangen fra. Du kan også angive dit eget antal minutter (fra 1 til 1440) med `omarchy-sudo-passwordless 30`, eller bruge `omarchy-sudo-passwordless permanent`.

Tidsbegrænset adgang udløber automatisk, herunder umiddelbart efter genoptagelse fra en suspendering, der krydsede tidsfristen. Genstart af computeren afslutter den tidligt. Permanent adgang overlever genstarter og forbliver aktiveret, indtil du deaktiverer den.

Opdatering eller fjernelse af Omarchys indstillingspakke afslutter enhver midlertidig tildeling, før dens udløbsunderstøttelse ændres. Hvis kommandoen rapporterer en autorisations- eller oprydningsfejl, så løs den, før du prøver at aktivere en anden tildeling; en fejl betyder ikke, at adgangskodefri adgang er inaktiv.

Vær klarøjet omkring denne her: Mens den er slået til, kan alt, der kører som din bruger, gøre alt som root uden at blive spurgt. Det er hele pointen, og det er også hele risikoen.

## Adgangskodefrit login

Nogle maskiner skal starte, uden at nogen er der til at indtaste diskadgangskoden: en fjernmaskine, en hjemmeserver eller en, du har overdraget til en agent. _Opsætning > Sikkerhed > Adgangskodefrit login_ lægger en nøgle, der låser disken op, ind i opstartsbilledet, så maskinen starter direkte til dit skrivebord, for **Næste opstart**, de **Næste 3 opstarter** eller **Altid**. Opvågning fra dvale holder også op med at bede om din adgangskode. Kør den igen for at slå det fra, hvilket fjerner nøglen fra disken.

Mens den er slået til, beskytter krypteringen ikke længere maskinen mod en person, der tager den: nøglen rejser med den. Slå den kun til, så længe du har brug for den.

## Signeringsnøgler

Den offentlige nøgle til alle ISO-signaturer og Omarchy repo-pakken er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bekræft på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` indeholder også denne og vil blive brugt til problemfrit at rulle eventuelle potentielle opdateringer ud.

Du kan finde signaturen til enhver ISO-udgivelse ved at tilføje `.sig` til dens URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
