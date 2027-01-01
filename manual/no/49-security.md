# Sikkerhet

Omarchy tar sikkerhet ekstremt alvorlig. Dette skal være et operativsystem du kan bruke til å gjøre _Real Work_ i _Real World_, der det å miste en bærbar datamaskin ikke kan føre til en sikkerhetskrise. Rett ut av boksen, uten at du trenger å sette opp noe:

- **Den gjeldende Omarchy-ISO-en krypterer systemet og filene dine.** Den bruker LUKS, standarden for diskkryptering i Linux. Diskpassordet ditt beskytter filene dine hvis datamaskinen blir borte eller stjålet. Eldre installasjoner kan ha blitt satt opp uten kryptering.
- **Brannmuren er på.** All innkommende trafikk blokkeres, bortsett fra det lille et hjemmenettverk trenger. Se [brannmuren](#the-firewall).
- **Sikkerhetsfikser kommer raskt.** Arch, distribusjonen Omarchy er bygget på, er en rullende distribusjon, så en fiks for en sårbarhet er tilgjengelig så snart den er pakket. Kjør `omarchy update`, så har du den.
- **Programvaren din kommer fra en kort liste med kilder.** Se [hvor programvaren din kommer fra](#where-your-software-comes-from).

Resten av dette kapittelet handler om det du kan endre: passordene dine, når maskinen ber om dem, hvordan du gir en maskin videre, og Secure Boot. For pålogging med fingeravtrykk og FIDO2, se [maskinvareautentisering](38-hardware-authentication.md).

## Endre passordene dine

En kryptert installasjon har to passord: ett låser opp stasjonen ved oppstart, det andre er til pålogging og `sudo`. Oppsettet gjør dem like, og _Oppdater > Passord_ i Omarchy-menyen (`Super + Space`) endrer begge samtidig, så de forblir like. Den ber om det gjeldende diskpassordet, deretter det nye, endrer diskens passord, og setter deretter påloggingspassordet ditt til det samme.

- På en maskin uten diskkryptering endrer den bare påloggingspassordet ditt.
- Hvis en endring blir avbrutt, kjør _Oppdater > Passord_ igjen. Den ber om passordet som låser opp disken nå, fullfører endringen, og setter påloggingspassordet ditt til det.
- For å endre passordet på en annen kryptert stasjon, kjør `omarchy drive password` i en terminal.

## Dele en datamaskin

_Oppsett > Brukere > Legg til_ gir noen andre en konto på datamaskinen din. Alle velger sitt eget passord, og det passordet er alt som skal til for å si hvem du er: skriv inn ditt når datamaskinen starter, så åpnes skrivebordet ditt, skriv inn deres, så åpnes deres. Påloggingsskjermen fungerer på samme måte.

For å bytte person, lås skjermen og la dem skrive inn passordet sitt. Skrivebordet ditt forblir åpent bak deres, og kommer tilbake slik du forlot det når du låser deres og skriver inn ditt. Personikonet ytterst til høyre på topplinjen viser hvem som er logget inn og hvor mye plass filene til alle tar; velger du noen der, låses skjermen for deg. Avslutning eller omstart advarer deg når noen andre fortsatt er logget inn.

- **Administratorer** kan endre systemet og legge til eller slette personer. **Standard**-brukere kan ikke.
- Hvert passord må være forskjellig fra alle andres. En administrator kan sette et nytt for hvem som helst under _Oppsett > Brukere_. Standardbrukere endrer sitt eget under _Oppdater > Passord_, med mindre datamaskinen er kryptert, der en administrator gjør det.
- På en kryptert datamaskin åpner hver persons passord disken, så disken er bare så sikker som det svakeste av dem. Kontoer holder folk ute av hverandres filer i daglig bruk, men noen som kan åpne disken og vet hvordan, kan lese alt på den, så del en datamaskin med folk du stoler på.
- Disklås (nedenfor) fungerer for én person. Å legge til en til slår den av, sammen med gjenopprettingsnøkkelen dens.
- Når du sletter noen, slutter passordet deres å åpne disken. Du kan beholde filene deres, som da blir dine.

## Passordløs sudo

Noen ganger vil du at `sudo` skal slutte å spørre, oftest når en KI-agent gjør et langt stykke systemarbeid for deg. _Oppsett > Sikkerhet > Passordløs sudo_ slår det på, og det forblir på, også på tvers av omstarter, til du slår det av. Et advarselsikon, rødt i de fleste temaer, sitter ved siden av de andre indikatorene på topplinjen hele tiden. Klikk på det, eller kjør kommandoen igjen, for å slå passordløs sudo av. Fra en terminal er det `omarchy security passwordless sudo`.

Hvis kommandoen melder om en autorisasjons- eller oppryddingsfeil, løs den før du prøver igjen: en feil betyr ikke at passordløs sudo er av.

Vær klarøyd om dette: mens det er på, kan alt som kjører som brukeren din gjøre hva som helst som root uten å bli spurt. Det er hele poenget, og det er også hele risikoen.

## Disklås

På en datamaskin med en TPM 2.0-sikkerhetsbrikke binder _Oppsett > Sikkerhet > Disklås_ den krypterte disken din til denne datamaskinen. Du skriver fortsatt det samme diskpassordet ved oppstart, men det fungerer bare sammen med brikken, så noen som tar disken ut, eller kopierer den, kan ikke åpne den med passordet alene. En ny installasjon slår normalt dette på av seg selv når datamaskinen støtter det, men lar det være av på en kryptert disk du har forberedt selv.

Å slå det på gir deg en gjenopprettingsnøkkel, med mindre disken allerede har en. Lagre den i passordbehandleren din: den åpner disken hvis brikken noen gang tilbakestilles eller byttes ut. Velg Disklås igjen for å slå det av, noe du bør gjøre før du flytter disken til en annen datamaskin eller bytter hovedkortet. I en terminal gjør `omarchy security tpm` det samme.

## Passordløs pålogging

Noen maskiner må starte uten at noen er der til å skrive diskpassordet: en ekstern maskin, en hjemmeserver, eller en du har gitt til en agent. _Oppsett > Sikkerhet > Passordløs pålogging_ legger en nøkkel som låser opp disken i oppstartsbildet, så maskinen starter rett til skrivebordet ditt. Å våkne fra dvale eller fra en inaktiv skjerm slutter også å be om passordet ditt, så du blir bare spurt når du låste skjermen selv. Det forblir på, med et advarselsikon på topplinjen, til du klikker på det ikonet eller kjører det igjen for å slå det av, noe som fjerner nøkkelen fra disken.

Mens det er på, beskytter ikke krypteringen lenger maskinen mot noen som tar den: nøkkelen følger med den. Slå det bare på så lenge du trenger det. (For installasjoner av slike maskiner uten tilsyn, se [installasjoner uten tilsyn](06-unattended-installs.md).)

## SSH-nøkler

Hver datamaskin med en TPM, sikkerhetsbrikken som er bygget inn i de fleste bærbare datamaskiner siden 2016, kan ha sin egen SSH-nøkkel, bundet til den brikken. Ingenting hemmelig kopieres noen gang mellom datamaskinene dine, og å miste en bærbar datamaskin betyr å fjerne én nøkkel. Kjør `omarchy security ssh key` for å se denne datamaskinens offentlige nøkkel. Første gang oppretter den en.

Nøkkelen fungerer uten passfrase eller spørsmål, og filen dens er ubrukelig på enhver annen maskin, så den kan ikke kopieres bort og brukes et annet sted. Et program som kjører som deg på denne datamaskinen kan fortsatt bruke den mens det kjører. TPM-nøkler er ECDSA, ikke Ed25519, noe både GitHub og OpenSSH godtar.

En datamaskin uten en TPM, som en Apple Silicon Mac, får ingen nøkkel fra Omarchy. Ta med din egen, med en passfrase.

For å bruke nøkkelen mellom datamaskinene dine, logg inn med `gh auth login` for å vise Publish og Revoke i SSH-menyen.

1. Velg _Oppsett > Sikkerhet > SSH > Publiser nøkkel til GitHub_ på hver datamaskin, eller kjør `omarchy security ssh publish`. Den oppretter nøkkelen hvis det ikke finnes en ennå, kopierer den, og åpner GitHubs side for å legge den til. Gi den tittelen til datamaskinens navn, så du kan skille dem fra hverandre. Det er også det som lar deg `git push` over SSH.
2. På en datamaskin du vil logge inn på, velg _Oppsett > Sikkerhet > SSH > Tillat pålogginger_ og velg å hente nøklene dine fra GitHub.
3. Når du legger til eller pensjonerer en datamaskin, velg _Oppsett > Sikkerhet > SSH > Synkroniser nøkler fra GitHub_ (eller kjør `omarchy security ssh sync`) på dem du logger inn på. Den legger til nøklene som er publisert siden sist og fjerner dem du har slettet fra GitHub. Nøkler du la til for hånd blir latt i fred. Hver konto er festet til sin GitHub-konto-ID, så hvis noen andre noen gang tar over brukernavnet ditt, nekter synkroniseringen i stedet for å slippe nøklene deres inn. Etter at du har gitt nytt navn til din egen konto, synkroniser det nye navnet.

For å pensjonere en datamaskin, eller kutte tilgangen til en du har mistet, velg _Oppsett > Sikkerhet > SSH > Tilbakekall nøkkel på GitHub_ (eller kjør `omarchy security ssh revoke`). Den åpner GitHubs side med nøklene dine og viser denne datamaskinens fingeravtrykk, så du kan slette den rette, og synkroniser deretter som i trinn 3. Hvis du sletter den siste nøkkelen på GitHub-kontoen din, nekter synkroniseringen i stedet for å låse deg ute, så fjern `github:`-linjen dens fra `~/.ssh/authorized_keys` for hånd.

Hvis hver nøkkel på en synkronisert konto allerede har lokale SSH-begrensninger, registrerer synkroniseringen GitHub-konto-ID-en dens i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Fjern den kommentaren for å slutte å synkronisere mens du beholder de begrensede nøklene dine.

GitHub fjerner nøkler som ikke har vært brukt med den på et år. En datamaskin som bare noen gang logger inn på de andre datamaskinene dine vil falle bort på den måten, og neste synkronisering fjerner tilgangen dens.

## SSH-agent

På en datamaskin med en TPM kjører Omarchy en SSH-agent rett ut av boksen: TPM-agenten, som holder denne datamaskinens nøkkel. Andre nøkler du legger til med `ssh-add` går videre til OpenSSHs egen agent bak den, så én agent betjener begge, og du skriver en nøkkels passfrase én gang per pålogging.

Hvis du satte opp den eldre gcr-agenten før, lot Omarchy den i fred. Velg _Oppsett > Sikkerhet > SSH > Bytt til TPM_ for å flytte over, og logg deretter ut og inn igjen. Den oppretter denne datamaskinens nøkkel, og hvis `~/.ssh/config` sender ssh til gcr, peker den den linjen mot TPM-agenten og beholder den gamle filen som `~/.ssh/config.bak`. Kjør `ssh-add path/to/private-key` etter hver pålogging for å låse opp en nøkkel som gcr pleide å låse opp fra nøkkelringen din.

Hvis du bruker 1Password for SSH, sender `IdentityAgent`-linjen i `~/.ssh/config` ssh forbi denne datamaskinens nøkkel, og `omarchy security ssh key` sier det. Fjern den linjen for å bruke TPM-nøkkelen, eller behold begge: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` viser hvordan du lar TPM-agenten nå 1Passwords nøkler også.

## Brannmuren

Brannmuren er på som standard og blokkerer all innkommende trafikk, med noen få unntak:

| Tillatt inn | Hvorfor |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildeling |
| Multicast DNS (port 5353) | Lar skrivere og andre enheter på nettverket ditt finne hverandre. Den kunngjør også datamaskinens navn der. |
| Ping, DHCP og UPnP-oppdaging | UFWs standardtillatelser, inkludert å få en adresse fra ruteren din |
| DNS-forespørsler fra Docker-containere | Godtas bare på Docker-bro-adressen (172.17.0.1), datamaskinens egen resolver, fra de private adresseområdene Docker gir containerne sine |

To ting til er låst ned som du kanskje forventer å være åpne:

- **SSH er av** til du slår det på via _Oppsett > Sikkerhet > SSH > Tillat pålogginger_, som autoriserer SSH-nøkkelen din, slår av passordpålogginger, og først da åpner port 22 (ratebegrenset mot brute force). _Stopp pålogginger_ i samme meny slår det av igjen.
- **Docker kan ikke åpne porter mot verden ved et uhell.** Omarchy bruker [ufw-docker](https://github.com/chaifeng/ufw-docker)-oppsettet for å hindre at containerne dine blir eksponert.

## Hvor programvaren din kommer fra

Som standard stoler Omarchy bare på pakker fra Archs egne core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) og sitt eget Omarchy Package Repository. De innebygde installatørene for nettleser og redigeringsprogram bruker også disse repositoriene. Du kan fortsatt installere programvare fra AUR med _Installer > AUR_.

Omarchys distribusjonsinfrastruktur (ISO-ene, Omarchy-pakkene, Arch-speilet) ligger på Cloudflares CDN, bak DDoS-beskyttelsen dens, som holder den tilgjengelig. Alt er signert, se [signeringsnøkler](#signing-keys).

## Gi videre en maskin du allerede har brukt

Hvis du gir maskinen din videre til noen andre, trenger du ikke å installere den på nytt. Kjør _Fjern > Fabrikktilbakestilling_ i Omarchy-menyen, skriv `reset` for å bekrefte, skriv inn diskkrypteringspassordet ditt hvis du blir bedt om det, og start på nytt.

Det sletter hver brukerkonto og alt i `/home`, kaster alle pakker og systemendringer du har gjort siden installasjonen, og fjerner maskinens identitet: nettverkstilkoblinger, vertsnøkler og alt. Det som kommer opp igjen er oppsettsveiviseren fra første oppstart, klar for at den nye eieren kan skrive inn sitt eget navn og et passord, som også låser opp disken hvis den er kryptert.

Tre ting å vite først:

- Den fungerer ved å gjenopprette grunnlinje-[øyeblikksbildet](48-system-snapshots.md) installatøren tar, så den er bare tilgjengelig på maskiner installert fra Omarchy-ISO-en.
- Fabrikktilbakestilling er ikke en sikker sletting. På en ukryptert disk sletter den filene dine, og på en kryptert endrer den passordet uten å kryptere det som var der på nytt. Hvis dataene var sensitive, bruk stasjonsprodusentens prosedyre for sikker sletting før du installerer på nytt og gir maskinen videre.
- Hvis du slo på Secure Boot, [slå det av](#turn-off-secure-boot) før tilbakestillingen. En maskin som ble flyttet til systemd-boot for Secure Boot går tilbake til sin opprinnelige oppstartslaster, så den neste eieren setter Secure Boot opp fra starten.

## Signeringsnøkler

Hver Omarchy-ISO og -pakke er signert, så du kan sjekke at det du lastet ned er det Omarchy publiserte. Den offentlige nøkkelen for alle ISO-signaturer og pakker i Omarchy-repoet er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiser på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` inneholder den også, og er måten en eventuell fremtidig nøkkelendring når maskinen din på.

Du kan finne signaturen for enhver ISO-utgivelse ved å legge `.sig` til URL-en dens, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kina-utgavens ISO-er starter med `omarchy-cn` i stedet, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får datamaskinen til å sjekke at oppstartslasteren (det lille programmet som starter Omarchy) og kjernen er signert før den starter dem, så ingenting som er tuklet med kan lastes ved oppstart. Du trenger det ikke til daglig bruk, men noen spill gjør det, som [Fortnite](23-gaming.md#fortnite).

Det fungerer på de fleste Intel- og AMD-PC-er, og på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU, og den signerte ARM64-kjernen (`linux-omarchy-efi-signed`, som støttede Snapdragon-bærbare). Det er ikke tilgjengelig på Mac-er, Raspberry Pi, Steam Deck, eller ARM-maskiner uten TPM 2.0 eller UEFI-nøkkeladministrasjon for Secure Boot.

Den enkleste måten å sette det opp på er _Oppsett > Sikkerhet > Secure Boot_ i Omarchy-menyen (`Super + Space`), som veileder deg gjennom oppsettet og åpner igjen etter hver omstart. Hvis det menyvalget ikke er der, er ikke Secure Boot tilgjengelig på denne installasjonen. Trinnene nedenfor er det samme gjort for hånd. På MSI-kort, sjekk også fastvareforhåndsinnstillingen i trinn 4 av [Slå på Secure Boot](#turn-on-secure-boot).

Flere trinn skjer i UEFI-innstillingene dine, skjermen for fastvareoppsett som før ble kalt BIOS. `systemctl reboot --firmware-setup` starter rett inn i den.

### Før du begynner

Vet hva du gir opp:

- Dvalemodus fungerer ikke mens Secure Boot er på.
- Noen eldre øyeblikksbilder kan ikke gjenopprettes.

Sjekk deretter hver av disse:

- **Windows med BitLocker?** [Stans BitLocker midlertidig](#windows-and-bitlocker) før du endrer noe i UEFI-innstillingene dine.
- **Oppdatert?** Kjør `omarchy update` og start på nytt hvis den ber deg om det.
- **TPM 2.0 og IOMMU på?** I UEFI-innstillingene dine, slå på **TPM 2.0**, sikkerhetsbrikken i datamaskinen din (ofte kalt Intel PTT eller AMD fTPM), og **IOMMU**, som gjerder av hva enheter kan nå i minnet (Intel VT-d eller AMD-Vi).
- **Kan du fjerne Secure Boot-nøklene?** UEFI-innstillingene dine må la deg gjøre det. Noen bærbare datamaskiner, som mange Razer Blades, gjør ikke det, og kan ikke bruke Secure Boot ennå.
- **Fortsatt på Limine med en MBR-disk?** Før Omarchy kan bytte til systemd-boot for Secure Boot, må disken som holder EFI-systempartisjonen din bruke GPT. Byttet stopper før det gjør endringer hvis det finner MBR (`dos`).
- **Hvilken oppstartslaster?** Kjør `omarchy boot backend`. Hvis den sier `limine`, må du bruke menyen i stedet for trinnene nedenfor, fordi den først flytter datamaskinen din til systemd-boot, oppstartslasteren Secure Boot trenger. Det tar to omstarter og kan ikke angres. Flyttingen sletter de eldre øyeblikksbildene dine, og Windows kan falle ut av oppstartsmenyen, så sørg for at datamaskinens egen oppstartsmeny kan starte Windows før du begynner.

### Slå på Secure Boot

1. Sjekk om datamaskinen din er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke skriver ut noe, er du klar. Hvis den melder om et problem, fiks det (se [Feilsøking](#troubleshooting)) og kjør sjekken igjen.

2. Hvis du allerede har satt opp Omarchy Secure Boot og beholdt nøklene dens, eller du administrerer nøklene dine med `sbctl`, hopp til trinn 3. Hvis du stoler på andre tilpassede Secure Boot-nøkler, stopp her og sjekk med den som administrerer de nøklene. Å endre dem kan hindre et annet operativsystem i å starte. Ellers start på nytt inn i UEFI-innstillingene dine med `systemctl reboot --firmware-setup` og følg trinnene for fastvaren din nedenfor for å gå inn i Setup Mode. Lagre de endelige endringene dine og start Omarchy.

3. Tilbake i Omarchy, registrer Secure Boot-nøklene:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14, start rett inn i UEFI-innstillinger med `systemctl reboot --firmware-setup` og sett **Secure Boot** til **Enabled** før du starter Omarchy. Ved første oppstart rett etter **Clear All Secure Boot Keys** kan HP-fastvare slette nylig registrerte nøkler én gang (selv når du går rett inn i UEFI); hvis UEFI fortsatt viser **Platform Key: Not Enrolled**, gå ut uten å lagre, registrer én gang til, og slå deretter på **Secure Boot** i UEFI. På andre modeller, start på nytt som vanlig.

4. De fleste datamaskiner slår Secure Boot på av seg selv etter dette. Hvis din ikke gjør det, slå det på i UEFI-innstillingene dine. På ASUS-kort, sett også **OS Type** til **Windows UEFI Mode**.

   På MSI-kort, hvis UEFI-innstillingene dine har et valg for **Secure Boot Preset**, sørg for at det er satt til **Maximum Security**, selv om Secure Boot slo seg på automatisk. Gjør dette før du gjenopptar BitLocker hvis du satte den på pause. Forhåndsinnstillingen **Hardware/OS Compatibility** kan tillate oppstartskomponenter som ikke består signatursjekker.

5. Sjekk at det fungerer. Hver linje skal si `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du satte BitLocker på pause, start inn i Windows og [slå den på igjen](#windows-and-bitlocker).

### Fjerne Secure Boot-nøkler

Bruk trinnene for fastvaren din til å gå inn i Setup Mode. På andre merker, velg valget som fjerner **alle** Secure Boot-nøkler. Velg **Restore Factory Keys** bare når de trinnene ber om det. Unngå **Reset All Keys** og **Reset BIOS Defaults**. Menynamn varierer mellom modeller, så sjekk datamaskinens håndbok hvis du ikke finner valget.

| Merke | Hvor du finner det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: slå på **Custom Mode**, deretter **Delete All Keys**. La Custom Mode være på. På modeller med en InsydeH2O _Security_-meny (som XPS 13 DX13260), sett **Secure Boot** til **Enabled**, **Select Secure Mode** til **Audit Mode**, deretter under _Expert Key Management_ slå på **Custom Mode** og sett **Delete all Keys** til **YES**; godta eventuell bekreftelseskode som vises ved omstart. Se [Feilsøking](#troubleshooting). Hvis skjermen forblir svart ved oppstart etterpå på en stasjonær datamaskin med et grafikkort, koble skjermen til hovedkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På noen modeller fjerner ikke **Reset to Setup Mode** alle. |
| **ASUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sett **Secure Boot Mode** til **Custom**, slå av **Provision Factory Default Keys**, deretter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Reset to Setup Mode_. Svar nei hvis den tilbyr å **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, bekreft deretter når du starter på nytt. |
| **Framework** | _Security > Secure Boot > PK Options_: slett bare **Platform Key (PK)**. La **Enforce Secure Boot** være som den er mens du sletter PK-en. Unngå **Erase all Secure Boot Settings**, som kan skjule Secure Boot-tilstanden fra Linux på berørt fastvare. Hvis du allerede slettet nøklene, slå **Enforce Secure Boot** av, velg **Restore Secure Boot to Factory Settings**, lagre deretter og start Omarchy én gang. Gå tilbake til fastvaren for å slette PK-en og la **Enforce Secure Boot** være av til Omarchy registrerer nøklene sine. Etter registrering og omstart, slå **Enforce Secure Boot** på igjen i UEFI hvis Secure Boot forblir av. |

### Windows og BitLocker

BitLocker er Windows' diskkryptering, og den kan kreve gjenopprettingsnøkkelen sin når oppstartsoppsettet endres. Så hvis du også bruker Windows med BitLocker, sett den på pause mens du setter opp Secure Boot. (Å sette på pause er nok her. Å installere Omarchy ved siden av Windows er annerledes: for det må BitLocker være [slått helt av](04-dual-boot-install.md#bitlocker).)

Lagre først den 48-sifrede gjenopprettingsnøkkelen din et annet sted enn på denne datamaskinen. Deretter, før du endrer noen UEFI-innstillinger, åpne en terminal som administrator i Windows og kjør:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til å slå BitLocker på igjen, start Windows fra datamaskinens egen oppstartsmeny og kjør dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå av Secure Boot

1. Hvis du bruker Windows med BitLocker, [sett den på pause](#windows-and-bitlocker) først.
2. Start på nytt inn i UEFI-innstillingene dine med `systemctl reboot --firmware-setup` og sett **Secure Boot** til **Disabled**.
3. Tilbake i Omarchy, kjør:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du satte BitLocker på pause, start inn i Windows og [slå den på igjen](#windows-and-bitlocker).

### Feilsøking

| Problem | Løsning |
|---|---|
| Sjekken nevner DKMS-moduler | DKMS-moduler er drivere datamaskinen din bygde selv, og Secure Boot kan ikke laste dem. Fjern `-dkms`-pakken den nevner og den gjenværende mappen dens i `/var/lib/dkms`, eller bytt den ut med Omarchys signerte versjon, som `linux-omarchy-nvidia-open` for `nvidia-open-dkms`. For Xbox-kontrollere, kjør `omarchy install gaming xbox-controllers`. Signerte drivere krever at `linux-omarchy` er den eneste kjernen din, og ikke holdt tilbake fra oppdateringer. |
| TPM 2.0 mangler | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i UEFI-innstillingene dine. Hvis det finnes en innstilling for PCR-bank, velg **SHA-256**. |
| IOMMU er utilgjengelig | Slå på **Intel VT-d** eller **AMD-Vi** i UEFI-innstillingene dine. |
| `iommu.passthrough=0 missing or overridden` | Kjør `sudo omarchy boot rebuild` og start på nytt. |
| En `immutable`-nøkkel-feil under registrering | En eksisterende fastvarenøkkel kan blokkere registreringen. Hvis du setter opp med nye nøkler, følg [instruksjonene for fastvaren din](#clearing-secure-boot-keys) for å gå inn i Setup Mode. |
| Oppsettet ber deg stadig om å fjerne nøklene, eller UEFI tilbyr bare **Audit Mode** | På berørt Dell-fastvare, fjern alle Secure Boot-nøkler og velg **Audit Mode** i UEFI. På XPS 13 DX13260 InsydeH2O-fastvare (_Security_-fanen), sett **Secure Boot** til **Enabled**, **Select Secure Mode** til **Audit Mode**, deretter under _Expert Key Management_ sett **Custom Mode** til **Enabled** og **Delete all Keys** til **YES**, og godta bekreftelseskoden som vises ved omstart. Secure Boot-håndheving forblir av mens fastvaren er i Audit Mode. Start Omarchy og åpne _Oppsett > Sikkerhet > Secure Boot_. Velg **Re-enroll Secure Boot keys** hvis det tilbys, bekreft deretter **Enable Secure Boot now?** og følg veiviserens instruksjoner for omstart. |
| `SecureBoot=0` etter omstart | Slå på **Secure Boot** i UEFI-innstillingene dine. På ASUS-kort, sett også **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-feil | Et annet verktøy, som `sbctl sign`, signerte Omarchys oppstartsfiler på nytt. Kjør `sudo omarchy boot secure status` og bruk `sudo sbctl remove-file <path>` for hver sti som er oppført på `sbctl tracking`-linjen. Hvis feilen nevner kjernen, installer den på nytt med `sudo pacman -S linux-omarchy`. Hvis den nevner lasteren, kjør `sudo pacman -S systemd-boot-omarchy-signed`. Kjør deretter `sudo omarchy boot rebuild`. Ikke bruk `sbctl sign` på Omarchys filer. |
| Fabrikktilbakestilling eller gjenoppretting av øyeblikksbilde nekter å kjøre | [Slå av Secure Boot](#turn-off-secure-boot) først. |
