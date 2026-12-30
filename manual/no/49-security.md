# Sikkerhet

Omarchy tar sikkerhet ekstremt alvorlig. Dette skal være et operativsystem du kan bruke til å gjøre _Real Work_ i _Real World_, der det å miste en bærbar PC ikke kan føre til en sikkerhetskrise. Rett ut av boksen, uten at du trenger å sette opp noe:

- **Den gjeldende ISO-en for Omarchy krypterer systemet og filene dine.** Den bruker LUKS, standarden for diskkryptering på Linux. Diskpassordet ditt beskytter filene dine hvis datamaskinen blir borte eller stjålet. Eldre installasjoner kan ha blitt satt opp uten kryptering.
- **Brannmuren er på.** All innkommende trafikk blokkeres, bortsett fra det lille et hjemmenettverk trenger. Se [brannmuren](#the-firewall).
- **Sikkerhetsfikser kommer raskt.** Arch, distribusjonen Omarchy er bygget på, er en rullende distribusjon, så en fiks for enhver sårbarhet er tilgjengelig så snart den er pakket. Kjør `omarchy update`, så har du den.
- **Programvaren din kommer fra en kort liste med kilder.** Se [hvor programvaren din kommer fra](#where-your-software-comes-from).

Resten av dette kapittelet handler om hva du kan endre: passordene dine, når maskinen ber om dem, hvordan du gir en maskin videre, og Secure Boot. For pålogging med fingeravtrykk og FIDO2, se [maskinvareautentisering](38-hardware-authentication.md).

## Endre passordene dine

En kryptert installasjon har to passord: ett låser opp disken ved oppstart, det andre er for innlogging og `sudo`. Oppsettet gjør dem like, og _Update > Password_ i Omarchy-menyen (`Super + Space`) endrer begge samtidig, så de forblir like. Den ber om det gjeldende diskpassordet, deretter det nye, endrer diskens passord, og setter deretter innloggingspassordet ditt slik at det stemmer overens.

- På en maskin uten diskkryptering endrer den bare innloggingspassordet ditt.
- Hvis en endring blir avbrutt, kjører du _Update > Password_ igjen. Den ber om passordet som låser opp disken nå, fullfører endringen og setter innloggingspassordet ditt til det.
- For å endre passordet på en annen kryptert disk kjører du `omarchy drive password` i en terminal.

## Passordløs sudo

Noen ganger vil du at `sudo` skal slutte å spørre, oftest når en AI-agent gjør en lang strekning med systemarbeid for deg. _Setup > Security > Passwordless Sudo_ slår det på, og det forblir på, også på tvers av omstarter, til du slår det av. Et advarselsikon, rødt i de fleste temaer, står ved siden av de andre indikatorene i topplinjen hele tiden. Klikk på det, eller kjør kommandoen igjen, for å slå passordløs sudo av. Fra en terminal er det `omarchy security passwordless sudo`.

Hvis kommandoen rapporterer en autorisasjons- eller oppryddingsfeil, må du løse den før du prøver igjen: en feil betyr ikke at passordløs sudo er av.

Vær klarsynt om dette: mens det er på, kan alt som kjører som brukeren din, gjøre alt som root uten å bli spurt. Det er hele poenget, og det er også hele risikoen.

## Disklås

På en datamaskin med en TPM 2.0-sikkerhetsbrikke knytter _Setup > Security > Disk Lock_ den krypterte disken din til denne datamaskinen. Du skriver fortsatt det samme diskpassordet ved oppstart, men det fungerer bare sammen med brikken, så noen som tar ut disken, eller kopierer den, kan ikke åpne den med passordet alene. En ny installasjon slår normalt dette på av seg selv når datamaskinen støtter det, men lar det være av på en kryptert disk du har forberedt selv.

Når du slår det på, får du en gjenopprettingsnøkkel, med mindre disken allerede har en. Lagre den i passordbehandleren din: den åpner disken hvis brikken noen gang tilbakestilles eller byttes ut. Velg Disk Lock igjen for å slå det av, noe du bør gjøre før du flytter disken til en annen datamaskin eller bytter hovedkort. I en terminal gjør `omarchy security tpm` det samme.

## Passordløs innlogging

Noen maskiner må starte uten at noen er der til å skrive diskpassordet: en ekstern maskin, en hjemmeserver, eller en du har gitt til en agent. _Setup > Security > Passwordless Login_ legger en nøkkel som låser opp disken, inn i oppstartsbildet, så maskinen starter rett til skrivebordet ditt. Å våkne fra hvilemodus slutter også å be om passordet ditt. Det forblir på, med et advarselsikon i topplinjen, til du klikker på det ikonet eller kjører det igjen for å slå det av, noe som fjerner nøkkelen fra disken.

Mens det er på, beskytter krypteringen ikke lenger maskinen mot noen som tar den: nøkkelen følger med den. Slå det bare på så lenge du trenger det. (For installasjoner av slike maskiner uten tilsyn, se [installasjoner uten tilsyn](06-unattended-installs.md).)

## SSH-nøkler

Hver datamaskin med en TPM, sikkerhetsbrikken som har vært innebygd i de fleste bærbare PC-er siden 2016, kan ha en egen SSH-nøkkel, bundet til den brikken. Ingenting hemmelig kopieres noen gang mellom datamaskinene dine, og å miste en bærbar PC betyr å fjerne én nøkkel. Kjør `omarchy security ssh key` for å se denne datamaskinens offentlige nøkkel. Første gang oppretter den en.

Nøkkelen fungerer uten passfrase eller spørsmål, og filen dens er ubrukelig på enhver annen maskin, så den kan ikke kopieres bort og brukes et annet sted. Et program som kjører som deg på denne datamaskinen, kan fortsatt bruke den mens det kjører. TPM-nøkler er ECDSA, ikke Ed25519, noe både GitHub og OpenSSH godtar.

En datamaskin uten TPM, for eksempel en Mac med Apple Silicon, får ingen nøkkel fra Omarchy. Ta med din egen, med en passfrase.

For å bruke nøkkelen mellom datamaskinene dine logger du inn med `gh auth login` for å vise Publish og Revoke i SSH-menyen.

1. Velg _Setup > Security > SSH > Publish Key to GitHub_ på hver datamaskin, eller kjør `omarchy security ssh publish`. Den oppretter nøkkelen hvis det ikke finnes en ennå, kopierer den og åpner GitHubs side for å legge den til. Gi den tittel med datamaskinens navn, så du kan skille dem fra hverandre. Det er også det som lar deg `git push` over SSH.
2. På en datamaskin du vil logge inn på, velger du _Setup > Security > SSH > Allow Logins_ og velger å hente nøklene dine fra GitHub.
3. Når du legger til eller pensjonerer en datamaskin, velger du _Setup > Security > SSH > Sync Keys from GitHub_ (eller kjører `omarchy security ssh sync`) på dem du logger inn på. Den legger til nøklene som er publisert siden, og fjerner dem du har slettet fra GitHub. Nøkler du har lagt til for hånd, blir latt i fred. Hver konto er festet til GitHub-konto-ID-en sin, så hvis noen andre noen gang tar over brukernavnet ditt, nekter synkroniseringen i stedet for å slippe inn nøklene deres. Etter at du har gitt din egen konto nytt navn, synkroniserer du det nye navnet.

For å pensjonere en datamaskin, eller stenge ute en du har mistet, velger du _Setup > Security > SSH > Revoke Key on GitHub_ (eller kjører `omarchy security ssh revoke`). Den åpner GitHubs side med nøklene dine og viser denne datamaskinens fingeravtrykk, så du kan slette den rette, og deretter synkroniserer du som i trinn 3. Hvis du sletter den siste nøkkelen på GitHub-kontoen din, nekter synkroniseringen i stedet for å låse deg ute, så fjern `github:`-linjen dens fra `~/.ssh/authorized_keys` for hånd.

Hvis hver nøkkel på en synkronisert konto allerede har lokale SSH-begrensninger, registrerer synkroniseringen GitHub-konto-ID-en i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Fjern den kommentaren for å slutte å synkronisere mens du beholder de begrensede nøklene dine.

GitHub fjerner nøkler som ikke har vært brukt med den på et år. En datamaskin som bare noen gang logger inn på de andre datamaskinene dine, vil falle bort på den måten, og neste synkronisering fjerner tilgangen dens.

## SSH-agent

På en datamaskin med TPM kjører Omarchy en SSH-agent rett ut av boksen: TPM-agenten, som holder denne datamaskinens nøkkel. Andre nøkler du legger til med `ssh-add`, går videre til OpenSSHs egen agent bak den, så én agent betjener begge, og du skriver en nøkkels passfrase én gang per innlogging.

Hvis du satte opp den eldre gcr-agenten før, lot Omarchy den være i fred. Velg _Setup > Security > SSH > Switch to TPM_ for å flytte over, og logg deretter ut og inn igjen. Den oppretter denne datamaskinens nøkkel, og hvis `~/.ssh/config` sender ssh til gcr, peker den linjen mot TPM-agenten og beholder den gamle filen som `~/.ssh/config.bak`. Kjør `ssh-add path/to/private-key` etter hver innlogging for å låse opp en nøkkel som gcr pleide å låse opp fra nøkkelringen din.

Hvis du bruker 1Password for SSH, sender `IdentityAgent`-linjen dens i `~/.ssh/config` ssh forbi denne datamaskinens nøkkel, og `omarchy security ssh key` sier det. Fjern den linjen for å bruke TPM-nøkkelen, eller behold begge: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` viser hvordan du lar TPM-agenten nå 1Passwords nøkler også.

## Brannmuren

Brannmuren er på som standard og blokkerer all innkommende trafikk, med noen få unntak:

| Tillatt inn | Hvorfor |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildeling |
| Multicast DNS (port 5353) | Lar skrivere og andre enheter på nettverket ditt finne hverandre. Den kunngjør også datamaskinens navn ditt der. |
| Ping, DHCP og UPnP-oppdagelse | UFWs standardtillatelser, inkludert å få en adresse fra ruteren din |
| DNS-spørringer fra Docker-containere | Godtas bare på Docker-broadressen (172.17.0.1), datamaskinens egen resolver, fra de private adresseområdene Docker gir containerne sine |

To ting til er låst ned som du kanskje forventer er åpne:

- **SSH er av** til du slår det på via _Setup > Security > SSH > Allow Logins_, som autoriserer SSH-nøkkelen din, slår av passordinnlogginger og først deretter åpner port 22 (hastighetsbegrenset mot brute force). _Stop Logins_ i den samme menyen slår det av igjen.
- **Docker kan ikke åpne porter mot verden ved et uhell.** Omarchy bruker [ufw-docker](https://github.com/chaifeng/ufw-docker)-oppsettet for å hindre at containerne dine blir eksponert.

## Hvor programvaren din kommer fra

Som standard stoler Omarchy bare på pakker fra Archs egne core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) og sitt eget Omarchy Package Repository. Du kan installere programvare fra AUR, men baseinstallasjonen gjør det ikke. Bare noen få valgfrie installasjoner, som tredjeparts nettlesere, henter fra AUR.

Omarchys distribusjonsinfrastruktur (ISO-ene, Omarchy-pakkene, Arch-speilet) er vertet på Cloudflares CDN, bak DDoS-beskyttelsen dens, som holder den tilgjengelig. Alt er signert, se [signeringsnøkler](#signing-keys).

## Gi videre en maskin du allerede har brukt

Hvis du gir maskinen din videre til noen andre, trenger du ikke installere den på nytt. Kjør _Remove > Factory Reset_ i Omarchy-menyen, skriv `reset` for å bekrefte, skriv inn diskkrypteringspassordet ditt hvis du blir bedt om det, og start på nytt.

Det sletter hver brukerkonto og alt i `/home`, kaster alle pakkene og systemendringene du har gjort siden installasjonen, og sletter maskinens identitet: nettverkstilkoblinger, vertsnøkler og alt. Det som kommer opp igjen, er oppsettsveiviseren fra første oppstart, klar for at den nye eieren kan skrive inn sitt eget navn og et passord, som også låser opp disken hvis den er kryptert.

Tre ting du bør vite først:

- Den fungerer ved å gjenopprette basis-[øyeblikksbildet](48-system-snapshots.md) installasjonsprogrammet tar, så den er bare tilgjengelig på maskiner installert fra Omarchy ISO-en.
- Fabrikktilbakestilling er ikke sikker sletting. På en ukryptert disk sletter den filene dine, og på en kryptert disk endrer den passordet uten å kryptere det som var der, på nytt. Hvis dataene var sensitive, bruker du diskprodusentens prosedyre for sikker sletting før du installerer på nytt og gir maskinen videre.
- Hvis du slo på Secure Boot, [slår du det av](#turn-off-secure-boot) før tilbakestillingen. En maskin som ble flyttet til systemd-boot for Secure Boot, går tilbake til sin opprinnelige oppstartslaster, så den neste eieren setter Secure Boot opp fra start.

## Signeringsnøkler

Hver Omarchy ISO og pakke er signert, så du kan sjekke at det du lastet ned, er det Omarchy publiserte. Den offentlige nøkkelen for alle ISO-signaturer og pakker i Omarchy-repoet er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiser på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` inneholder den også, og er hvordan en eventuell fremtidig nøkkelendring når maskinen din.

Du finner signaturen for enhver ISO-utgivelse ved å legge til `.sig` på URL-en dens, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-ene for Kina-utgaven starter i stedet med `omarchy-cn`, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får datamaskinen din til å sjekke at oppstartslasteren (det lille programmet som starter Omarchy) og kjernen er signert før den starter dem, så ingenting som er tuklet med, kan lastes ved oppstart. Du trenger det ikke til daglig bruk, men noen spill gjør det, som [Fortnite](23-gaming.md#fortnite).

Det fungerer på de fleste Intel- og AMD-PC-er, og på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU og den signerte ARM64-kjernen (`linux-omarchy-efi-signed`, for eksempel støttede Snapdragon-bærbare). Det er ikke tilgjengelig på Mac-er, Raspberry Pi, Steam Deck eller ARM-maskiner uten TPM 2.0 eller håndtering av UEFI Secure Boot-nøkler.

Den enkleste måten å sette det opp på er _Setup > Security > Secure Boot_ i Omarchy-menyen (`Super + Space`), som veileder deg gjennom oppsettet og åpner igjen etter hver omstart. Hvis det menyvalget ikke er der, er ikke Secure Boot tilgjengelig på denne installasjonen. Trinnene nedenfor er det samme gjort for hånd. På MSI-kort må du også sjekke fastvareforhåndsinnstillingen i trinn 4 av [Slå på Secure Boot](#turn-on-secure-boot).

Flere trinn skjer i UEFI-innstillingene dine, fastvareoppsettsskjermen som før ble kalt BIOS. `systemctl reboot --firmware-setup` starter rett inn i den.

### Før du begynner

Vit hva du gir opp:

- Dvale fungerer ikke mens Secure Boot er på.
- Noen eldre øyeblikksbilder kan ikke gjenopprettes.

Sjekk deretter hver av disse:

- **Windows med BitLocker?** [Sett BitLocker på pause](#windows-and-bitlocker) før du endrer noe i UEFI-innstillingene dine.
- **Oppdatert?** Kjør `omarchy update` og start på nytt hvis den ber deg om det.
- **TPM 2.0 og IOMMU på?** I UEFI-innstillingene dine slår du på **TPM 2.0**, sikkerhetsbrikken i datamaskinen din (ofte kalt Intel PTT eller AMD fTPM), og **IOMMU**, som gjerder inn hva enheter kan nå i minnet (Intel VT-d eller AMD-Vi).
- **Kan du slette Secure Boot-nøklene?** UEFI-innstillingene dine må la deg gjøre det. Noen bærbare PC-er, som mange Razer Blade-er, gjør det ikke, og kan ikke bruke Secure Boot ennå.
- **Fortsatt på Limine med en MBR-disk?** Før Omarchy kan bytte til systemd-boot for Secure Boot, må disken som holder EFI-systempartisjonen din, bruke GPT. Byttet stopper før det gjør endringer hvis det finner MBR (`dos`).
- **Hvilken oppstartslaster?** Kjør `omarchy boot backend`. Hvis den sier `limine`, må du bruke menyen i stedet for trinnene nedenfor, fordi den først flytter datamaskinen din til systemd-boot, oppstartslasteren Secure Boot trenger. Det tar to omstarter og kan ikke angres. Flyttingen sletter de eldre øyeblikksbildene dine, og Windows kan falle ut av oppstartsmenyen, så sørg for at datamaskinens egen oppstartsmeny kan starte Windows før du begynner.

### Slå på Secure Boot

1. Sjekk om datamaskinen din er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke skriver ut noe, er du klar. Hvis den rapporterer et problem, fikser du det (se [Feilsøking](#troubleshooting)) og kjører sjekken igjen.

2. Hvis du allerede har satt opp Omarchy Secure Boot og beholdt nøklene dens, eller du håndterer nøklene dine med `sbctl`, hopper du til trinn 3. Hvis du er avhengig av andre tilpassede Secure Boot-nøkler, stopper du her og sjekker med den som håndterer de nøklene. Å endre dem kan hindre et annet operativsystem i å starte. Ellers starter du på nytt inn i UEFI-innstillingene dine med `systemctl reboot --firmware-setup` og følger trinnene for fastvaren din nedenfor for å gå inn i Setup Mode. Lagre de endelige endringene dine og start Omarchy.

3. Tilbake i Omarchy registrerer du Secure Boot-nøklene:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14 starter du rett inn i UEFI-innstillingene med `systemctl reboot --firmware-setup` og setter **Secure Boot** til **Enabled** før du starter Omarchy. Ved første oppstart umiddelbart etter **Clear All Secure Boot Keys** kan HP-fastvare slette nylig registrerte nøkler én gang (selv når du går direkte inn i UEFI); hvis UEFI fortsatt viser **Platform Key: Not Enrolled**, går du ut uten å lagre, registrerer én gang til, og aktiverer deretter **Secure Boot** i UEFI. På andre modeller starter du på nytt som vanlig.

4. De fleste datamaskiner slår på Secure Boot av seg selv etter dette. Hvis din ikke gjør det, slår du det på i UEFI-innstillingene dine. På ASUS-kort setter du også **OS Type** til **Windows UEFI Mode**.

   På MSI-kort, hvis UEFI-innstillingene dine har et alternativ for **Secure Boot Preset**, må du sørge for at det er satt til **Maximum Security**, selv om Secure Boot slo seg på automatisk. Gjør dette før du gjenopptar BitLocker hvis du satte den på pause. Forhåndsinnstillingen **Hardware/OS Compatibility** kan tillate oppstartskomponenter som feiler signatursjekker.

5. Sjekk at det fungerer. Hver linje skal si `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du satte BitLocker på pause, starter du inn i Windows og [slår den på igjen](#windows-and-bitlocker).

### Slette Secure Boot-nøkler

Bruk trinnene for fastvaren din til å gå inn i Setup Mode. På andre merker velger du alternativet som sletter **alle** Secure Boot-nøkler. Velg **Restore Factory Keys** bare når de trinnene ber om det. Unngå **Reset All Keys** og **Reset BIOS Defaults**. Menynamn varierer mellom modeller, så sjekk håndboken for datamaskinen din hvis du ikke finner alternativet.

| Merke | Hvor du finner det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktiver **Custom Mode**, deretter **Delete All Keys**. La Custom Mode være på. På modeller med en InsydeH2O _Security_-meny (for eksempel XPS 13 DX13260) setter du **Secure Boot** til **Enabled**, **Select Secure Mode** til **Audit Mode**, og under _Expert Key Management_ aktiverer du **Custom Mode** og setter **Delete all Keys** til **YES**; godta eventuell bekreftelseskode som vises ved omstart. Se [Feilsøking](#troubleshooting). Hvis skjermen forblir svart ved oppstart etterpå på en stasjonær PC med et grafikkort, plugger du skjermen inn i hovedkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På noen modeller sletter ikke **Reset to Setup Mode** dem alle. |
| **ASUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sett **Secure Boot Mode** til **Custom**, slå av **Provision Factory Default Keys**, deretter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Reset to Setup Mode_. Svar nei hvis den tilbyr **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, og bekreft deretter når du starter på nytt. |
| **Framework** | _Security > Secure Boot > PK Options_: slett bare **Platform Key (PK)**. La **Enforce Secure Boot** være som den er mens du sletter PK-en. Unngå **Erase all Secure Boot Settings**, som kan skjule Secure Boot-tilstanden fra Linux på berørt fastvare. Hvis du allerede slettet nøklene, slår du **Enforce Secure Boot** av, velger **Restore Secure Boot to Factory Settings**, og lagrer deretter og starter Omarchy én gang. Gå tilbake til fastvaren for å slette PK-en og la **Enforce Secure Boot** være av til Omarchy registrerer nøklene sine. Etter registrering og omstart slår du **Enforce Secure Boot** på igjen i UEFI hvis Secure Boot forblir av. |

### Windows og BitLocker

BitLocker er Windows' diskkryptering, og den kan kreve gjenopprettingsnøkkelen sin når oppstartsoppsettet endres. Så hvis du også bruker Windows med BitLocker, setter du den på pause mens du setter opp Secure Boot. (Å sette på pause er nok her. Å installere Omarchy ved siden av Windows er annerledes: for det må BitLocker være [slått helt av](04-dual-boot-install.md#bitlocker).)

Først lagrer du den 48-sifrede gjenopprettingsnøkkelen din et annet sted enn på denne datamaskinen. Deretter, før du endrer noen UEFI-innstillinger, åpner du en terminal som administrator i Windows og kjører:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til å slå BitLocker på igjen, starter du Windows fra datamaskinens egen oppstartsmeny og kjører dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå av Secure Boot

1. Hvis du bruker Windows med BitLocker, [setter du den på pause](#windows-and-bitlocker) først.
2. Start på nytt inn i UEFI-innstillingene dine med `systemctl reboot --firmware-setup` og sett **Secure Boot** til **Disabled**.
3. Tilbake i Omarchy kjører du:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du satte BitLocker på pause, starter du inn i Windows og [slår den på igjen](#windows-and-bitlocker).

### Feilsøking

| Problem | Fiks |
|---|---|
| Sjekken nevner DKMS-moduler | DKMS-moduler er drivere datamaskinen din bygde selv, og Secure Boot kan ikke laste dem. Fjern `-dkms`-pakken den navngir og den gjenværende mappen dens i `/var/lib/dkms`, eller bytt den ut med Omarchys signerte versjon, for eksempel `linux-omarchy-nvidia-open` for `nvidia-open-dkms`. For Xbox-kontrollere kjører du `omarchy install gaming xbox-controllers`. Signerte drivere krever at `linux-omarchy` er din eneste kjerne, og at den ikke holdes tilbake fra oppdateringer. |
| TPM 2.0 mangler | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i UEFI-innstillingene dine. Hvis det finnes en innstilling for PCR-bank, velger du **SHA-256**. |
| IOMMU er utilgjengelig | Slå på **Intel VT-d** eller **AMD-Vi** i UEFI-innstillingene dine. |
| `iommu.passthrough=0 missing or overridden` | Kjør `sudo omarchy boot rebuild` og start på nytt. |
| En `immutable`-nøkkelfeil under registrering | En eksisterende fastvarenøkkel kan blokkere registreringen. Hvis du setter opp med nye nøkler, følger du [instruksjonene for fastvaren din](#clearing-secure-boot-keys) for å gå inn i Setup Mode. |
| Oppsettet ber deg stadig om å slette nøklene, eller UEFI tilbyr bare **Audit Mode** | På berørt Dell-fastvare sletter du alle Secure Boot-nøkler og velger **Audit Mode** i UEFI. På XPS 13 DX13260 InsydeH2O-fastvare (fanen _Security_) setter du **Secure Boot** til **Enabled**, **Select Secure Mode** til **Audit Mode**, og under _Expert Key Management_ setter du **Custom Mode** til **Enabled** og **Delete all Keys** til **YES**, og godtar bekreftelseskoden som vises ved omstart. Håndheving av Secure Boot forblir av mens fastvaren er i Audit Mode. Start Omarchy og åpne _Setup > Security > Secure Boot_. Velg **Re-enroll Secure Boot keys** hvis det tilbys, bekreft deretter **Enable Secure Boot now?** og følg veiviserens instruksjoner for omstart. |
| `SecureBoot=0` etter omstart | Slå på **Secure Boot** i UEFI-innstillingene dine. På ASUS-kort setter du også **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-feil | Et annet verktøy, for eksempel `sbctl sign`, signerte Omarchys oppstartsfiler på nytt. Kjør `sudo omarchy boot secure status` og bruk `sudo sbctl remove-file <path>` for hver sti som er oppført på `sbctl tracking`-linjen. Hvis feilen navngir kjernen, installerer du den på nytt med `sudo pacman -S linux-omarchy`. Hvis den navngir lasteren, kjører du `sudo pacman -S systemd-boot-omarchy-signed`. Kjør deretter `sudo omarchy boot rebuild`. Ikke bruk `sbctl sign` på Omarchys filer. |
| Fabrikktilbakestilling eller gjenoppretting av øyeblikksbilde nekter å kjøre | [Slå av Secure Boot](#turn-off-secure-boot) først. |
