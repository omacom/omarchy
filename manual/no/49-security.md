# Sikkerhet

Omarchy tar sikkerhet ekstremt alvorlig. Dette skal være et operativsystem du kan bruke til å gjøre _Real Work_ i den _virkelige verden_, der det å miste en bærbar datamaskin ikke kan føre til en sikkerhetskrise. Rett ut av boksen, uten at du trenger å sette opp noe:

- **Den nåværende Omarchy-ISO-en krypterer systemet og filene dine.** Den bruker LUKS, standard diskkryptering på Linux. Diskpassordet ditt beskytter filene dine hvis datamaskinen blir borte eller stjålet. Eldre installasjoner kan ha blitt satt opp uten kryptering.
- **Brannmuren er på.** All innkommende trafikk er blokkert, unntatt det lille et hjemmenettverk trenger. Se [brannmuren](#the-firewall).
- **Sikkerhetsfikser kommer raskt.** Arch, distribusjonen Omarchy er bygget på, er en rullende distribusjon, så en fiks for en sårbarhet er tilgjengelig så snart den er pakket. Kjør `omarchy update`, så har du den.
- **Programvaren din kommer fra en kort liste med kilder.** Se [hvor programvaren din kommer fra](#where-your-software-comes-from).

Resten av dette kapittelet handler om hva du kan endre: passordene dine, når maskinen ber om dem, hvordan du gir en maskin videre, og Secure Boot. For pålogging med fingeravtrykk og FIDO2, se [maskinvareautentisering](38-hardware-authentication.md).

## Endre passordene dine

En kryptert installasjon har to passord: ett låser opp disken ved oppstart, det andre er til pålogging og `sudo`. Oppsettet gjør dem like, og _Update > Password_ i Omarchy-menyen (`Super + Space`) endrer begge samtidig, så de forblir like. Den ber om det nåværende diskpassordet, deretter det nye, endrer diskens passord, og setter deretter påloggingspassordet ditt til det samme.

- På en maskin uten diskkryptering endrer den bare påloggingspassordet ditt.
- Hvis en endring blir avbrutt, kjør _Update > Password_ igjen. Den ber om passordet som låser opp disken nå, fullfører endringen, og setter påloggingspassordet ditt til det.
- For å endre passordet på en annen kryptert disk, kjør `omarchy drive password` i en terminal.

## Passordløs sudo

Noen ganger vil du at `sudo` skal slutte å spørre, oftest når en AI-agent gjør en lang etappe med systemarbeid for deg. _Setup > Security > Passwordless Sudo_ slår det på, og det forblir på, også på tvers av omstarter, til du slår det av. Et rødt advarselsikon står ved siden av de andre indikatorene i topplinjen hele tiden. Klikk på det, eller kjør kommandoen igjen, for å slå passordløs sudo av. Fra en terminal er det `omarchy security passwordless sudo`.

Hvis kommandoen rapporterer en autorisasjons- eller oppryddingsfeil, løs den før du prøver igjen: en feil betyr ikke at passordløs sudo er av.

Vær klarsynt om denne: mens den er på, kan alt som kjører som brukeren din gjøre hva som helst som root uten å bli spurt. Det er hele poenget, og det er også hele risikoen.

## Disklås

På en datamaskin med en TPM 2.0-sikkerhetsbrikke binder _Setup > Security > Disk Lock_ den krypterte disken din til denne datamaskinen. Du skriver fortsatt det samme diskpassordet ved oppstart, men det fungerer bare sammen med brikken, så noen som tar disken ut, eller kopierer den, kan ikke åpne den med passordet alene. En ny installasjon slår normalt dette på av seg selv når datamaskinen støtter det, men lar det være av på en kryptert disk du har forberedt selv.

Når du slår det på, får du en gjenopprettingsnøkkel, med mindre disken allerede har en. Lagre den i passordbehandleren din: den åpner disken hvis brikken noen gang nullstilles eller byttes ut. Velg Disk Lock igjen for å slå det av, noe du bør gjøre før du flytter disken til en annen datamaskin eller bytter hovedkortet. I en terminal gjør `omarchy security tpm` det samme.

## Passordløs pålogging

Noen maskiner må starte uten at noen er der til å skrive diskpassordet: en fjernmaskin, en hjemmeserver, eller en du har overlatt til en agent. _Setup > Security > Passwordless Login_ legger en nøkkel som låser opp disken inn i oppstartsbildet, så maskinen starter rett til skrivebordet ditt. Å våkne fra hvilemodus slutter også å be om passordet ditt. Den forblir på, med et rødt advarselsikon i topplinjen, til du klikker på det ikonet eller kjører den igjen for å slå den av, noe som fjerner nøkkelen fra disken.

Mens den er på, beskytter krypteringen ikke lenger maskinen mot noen som tar den: nøkkelen reiser med den. Slå den bare på så lenge du trenger den. (For håndfrie installasjoner av slike maskiner, se [uovervåkede installasjoner](06-unattended-installs.md).)

## SSH-nøkler

Hver datamaskin med en TPM, sikkerhetsbrikken bygget inn i de fleste bærbare datamaskiner siden 2016, kan ha en egen SSH-nøkkel, bundet til den brikken. Ingenting hemmelig kopieres noen gang mellom datamaskinene dine, og å miste en bærbar datamaskin betyr å fjerne én nøkkel. Kjør `omarchy security ssh key` for å se denne datamaskinens offentlige nøkkel. Første gang oppretter den en.

Nøkkelen fungerer uten passfrase eller spørsmål, og filen dens er ubrukelig på enhver annen maskin, så den kan ikke kopieres bort og brukes et annet sted. Et program som kjører som deg på denne datamaskinen kan fortsatt bruke den mens det kjører. TPM-nøkler er ECDSA, ikke Ed25519, noe både GitHub og OpenSSH godtar.

En datamaskin uten TPM, for eksempel en Apple Silicon Mac, får ingen nøkkel fra Omarchy. Ta med din egen, med en passfrase.

For å bruke nøkkelen mellom datamaskinene dine, logg inn med `gh auth login` for å vise Publish og Revoke i SSH-menyen.

1. Velg _Setup > Security > SSH > Publish Key to GitHub_ på hver datamaskin, eller kjør `omarchy security ssh publish`. Den oppretter nøkkelen hvis det ikke finnes en ennå, kopierer den, og åpner GitHubs side for å legge den til. Gi den datamaskinens navn som tittel, så du kan skille dem fra hverandre. Det er også det som lar deg gjøre `git push` over SSH.
2. På en datamaskin du vil logge inn på, velg _Setup > Security > SSH > Allow Logins_ og velg å hente nøklene dine fra GitHub.
3. Når du legger til eller pensjonerer en datamaskin, velg _Setup > Security > SSH > Sync Keys from GitHub_ (eller kjør `omarchy security ssh sync`) på dem du logger inn på. Den legger til nøklene publisert siden sist og fjerner dem du har slettet fra GitHub. Nøkler du har lagt til for hånd, blir latt i fred. Hver konto er knyttet til sin GitHub-konto-ID, så hvis noen andre noen gang tar over brukernavnet ditt, nekter synkronisering i stedet for å la nøklene deres komme inn. Etter at du har gitt din egen konto et nytt navn, synkroniser det nye navnet.

For å pensjonere en datamaskin, eller stenge ute en du har mistet, velg _Setup > Security > SSH > Revoke Key on GitHub_ (eller kjør `omarchy security ssh revoke`). Den åpner GitHubs side med nøklene dine og viser denne datamaskinens fingeravtrykk, så du kan slette den riktige, og deretter synkronisere som i trinn 3. Hvis du sletter den siste nøkkelen på GitHub-kontoen din, nekter synkronisering i stedet for å låse deg ute, så fjern `github:`-linjen dens fra `~/.ssh/authorized_keys` for hånd.

Hvis hver nøkkel på en synkronisert konto allerede har lokale SSH-begrensninger, registrerer synkronisering GitHub-konto-ID-en dens i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Fjern den kommentaren for å slutte å synkronisere mens du beholder de begrensede nøklene dine.

GitHub fjerner nøkler som ikke har blitt brukt med den på et år. En datamaskin som bare noen gang logger inn på de andre datamaskinene dine, vil falle bort på den måten, og neste synkronisering fjerner tilgangen dens.

## SSH-agent

På en datamaskin med en TPM kjører Omarchy en SSH-agent rett ut av boksen: TPM-agenten, som holder denne datamaskinens nøkkel. Andre nøkler du legger til med `ssh-add` går videre til OpenSSHs egen agent bak den, så én agent betjener begge, og du skriver passfrasen til en nøkkel én gang per pålogging.

Hvis du satte opp den eldre gcr-agenten før, lot Omarchy den være i fred. Velg _Setup > Security > SSH > Switch to TPM_ for å flytte over, og logg deretter ut og inn igjen. Den oppretter denne datamaskinens nøkkel, og hvis `~/.ssh/config` sender ssh til gcr, retter den den linjen mot TPM-agenten og beholder den gamle filen som `~/.ssh/config.bak`. Kjør `ssh-add path/to/private-key` etter hver pålogging for å låse opp en nøkkel som gcr pleide å låse opp fra nøkkelringen din.

Hvis du bruker 1Password for SSH, sender `IdentityAgent`-linjen dens i `~/.ssh/config` ssh forbi denne datamaskinens nøkkel, og `omarchy security ssh key` sier det. Fjern den linjen for å bruke TPM-nøkkelen, eller behold begge: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` viser hvordan du lar TPM-agenten nå 1Passwords nøkler også.

## Brannmuren

Brannmuren er på som standard og blokkerer all innkommende trafikk, med noen få unntak:

| Tillatt inn | Hvorfor |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildeling |
| Multicast DNS (port 5353) | Lar skrivere og andre enheter på nettverket ditt finne hverandre. Den kunngjør også datamaskinens navn ditt der. |
| Ping, DHCP og UPnP-oppdagelse | UFWs standardtillatelser, inkludert å få en adresse fra ruteren din |
| DNS-spørringer fra Docker-containere | Aksepteres bare på Docker-broens adresse (172.17.0.1), datamaskinens egen resolver, fra de private adresseområdene Docker gir til containerne sine |

To ting til er låst ned som du kanskje forventer å være åpne:

- **SSH er av** til du slår den på via _Setup > Security > SSH > Allow Logins_, som autoriserer SSH-nøkkelen din, slår av passordpålogginger, og først da åpner port 22 (hastighetsbegrenset mot brute force). _Stop Logins_ i den samme menyen slår den av igjen.
- **Docker kan ikke åpne porter mot verden ved et uhell.** Omarchy bruker [ufw-docker](https://github.com/chaifeng/ufw-docker)-oppsettet for å hindre at containerne dine blir eksponert.

## Hvor programvaren din kommer fra

Som standard stoler Omarchy bare på pakker fra Archs egne core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) og sitt eget Omarchy Package Repository. Du kan installere programvare fra AUR, men baseinstallasjonen gjør det ikke. Bare noen få valgfrie installasjoner, som tredjepartsnettleserne, henter fra AUR.

Omarchys distribusjonsinfrastruktur (ISO-ene, Omarchy-pakkene, Arch-speilet) er vertet på Cloudflares CDN, bak DDoS-beskyttelsen dens, noe som holder den tilgjengelig. Alt er signert, se [signeringsnøkler](#signing-keys).

## Gi videre en maskin du allerede har brukt

Hvis du gir maskinen din videre til noen andre, trenger du ikke å installere den på nytt. Kjør _Remove > Factory Reset_ i Omarchy-menyen, skriv `reset` for å bekrefte, skriv inn diskkrypteringspassordet ditt hvis du blir bedt om det, og start på nytt.

Det sletter hver brukerkonto og alt i `/home`, kaster alle pakkene og systemendringene du har gjort siden installasjonen, og rydder bort maskinens identitet: nettverkstilkoblinger, verts nøkler og alt. Det som kommer opp igjen er oppsettsveiviseren fra første oppstart, klar for at den nye eieren kan skrive inn sitt eget navn og et passord, som også låser opp disken hvis den er kryptert.

Tre ting å vite først:

- Den fungerer ved å gjenopprette basis-[snapshot](48-system-snapshots.md) som installasjonsprogrammet tar, så den er bare tilgjengelig på maskiner installert fra Omarchy-ISO-en.
- Fabrikknullstilling er ikke en sikker sletting. På en ukryptert disk sletter den filene dine, og på en kryptert disk endrer den passordet uten å kryptere det som var der på nytt. Hvis dataene var sensitive, bruk diskprodusentens prosedyre for sikker sletting før du installerer på nytt og gir maskinen videre.
- Hvis du slo på Secure Boot, [slå den av](#turn-off-secure-boot) før nullstillingen. En maskin som ble flyttet til systemd-boot for Secure Boot går tilbake til sin opprinnelige oppstartslaster, så den neste eieren setter Secure Boot opp fra starten av.

## Signeringsnøkler

Hver Omarchy-ISO og -pakke er signert, så du kan sjekke at det du lastet ned er det Omarchy publiserte. Den offentlige nøkkelen for alle ISO-signaturer og Omarchy-repo-pakker er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiser på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` inneholder den også, og er måten enhver fremtidig nøkkelendring når maskinen din på.

Du finner signaturen for enhver ISO-utgivelse ved å legge til `.sig` til URL-en dens, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kina-utgavens ISO-er starter med `omarchy-cn` i stedet, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får datamaskinen din til å sjekke at oppstartslasteren (det lille programmet som starter Omarchy) og kjernen er signert før den starter dem, så ingenting som er tuklet med kan lastes ved oppstart. Du trenger den ikke til daglig bruk, men noen spill gjør det, som [Fortnite](23-gaming.md#fortnite).

Den fungerer på de fleste Intel- og AMD-PC-er, og på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU og den signerte ARM64-kjernen (`linux-omarchy-efi-signed`, for eksempel støttede Snapdragon-bærbare). Den er ikke tilgjengelig på Mac-er, Raspberry Pi, Steam Deck, eller ARM-maskiner uten TPM 2.0 eller UEFI Secure Boot-nøkkelhåndtering.

Den enkleste måten å sette den opp på er _Setup > Security > Secure Boot_ i Omarchy-menyen (`Super + Space`), som veileder deg gjennom oppsettet og åpner igjen etter hver omstart. Hvis det menyelementet ikke er der, er ikke Secure Boot tilgjengelig på denne installasjonen. Trinnene nedenfor er det samme gjort for hånd. På MSI-kort, sjekk også fastvareforhåndsinnstillingen i trinn 4 av [Slå på Secure Boot](#turn-on-secure-boot).

Flere trinn skjer i UEFI-innstillingene dine, fastvareoppsettsskjermen som før ble kalt BIOS. `systemctl reboot --firmware-setup` starter rett inn i den.

### Før du begynner

Vit hva du gir opp:

- Dvale fungerer ikke mens Secure Boot er på.
- Noen eldre snapshot-er kan ikke gjenopprettes.

Sjekk deretter hver av disse:

- **Windows med BitLocker?** [Suspender BitLocker](#windows-and-bitlocker) før du endrer noe i UEFI-innstillingene dine.
- **Oppdatert?** Kjør `omarchy update` og start på nytt hvis den ber deg om det.
- **TPM 2.0 og IOMMU på?** I UEFI-innstillingene dine, slå på **TPM 2.0**, sikkerhetsbrikken i datamaskinen din (ofte kalt Intel PTT eller AMD fTPM), og **IOMMU**, som gjerder av hva enheter kan nå i minnet (Intel VT-d eller AMD-Vi).
- **Kan du slette Secure Boot-nøklene?** UEFI-innstillingene dine må la deg gjøre det. Noen bærbare, som mange Razer Blades, gjør det ikke, og kan ikke bruke Secure Boot ennå.
- **Fortsatt på Limine med en MBR-disk?** Før Omarchy kan bytte til systemd-boot for Secure Boot, må disken som holder EFI-systempartisjonen din bruke GPT. Byttet stopper før det gjør endringer hvis den finner MBR (`dos`).
- **Hvilken oppstartslaster?** Kjør `omarchy boot backend`. Hvis den sier `limine`, må du bruke menyen i stedet for trinnene nedenfor, fordi den først flytter datamaskinen din til systemd-boot, oppstartslasteren Secure Boot trenger. Det tar to omstarter og kan ikke angres. Flyttingen sletter de eldre snapshot-ene dine, og Windows kan falle ut av oppstartsmenyen, så sørg for at datamaskinens egen oppstartsmeny kan starte Windows før du begynner.

### Slå på Secure Boot

1. Sjekk om datamaskinen din er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke skriver ut noe, er du klar. Hvis den rapporterer et problem, fiks det (se [Feilsøking](#troubleshooting)) og kjør sjekken igjen.

2. Hvis du allerede har satt opp Omarchy Secure Boot og beholdt nøklene dens, eller du håndterer nøklene dine med `sbctl`, hopp til trinn 3. Hvis du stoler på andre tilpassede Secure Boot-nøkler, stopp her og sjekk med den som håndterer de nøklene. Å slette dem kan hindre et annet operativsystem i å starte. Ellers start på nytt inn i UEFI-innstillingene dine med `systemctl reboot --firmware-setup`, slett alle Secure Boot-nøkler som vist i tabellen nedenfor, og lagre og avslutt deretter.

3. Tilbake i Omarchy, registrer Secure Boot-nøklene:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14, start rett inn i UEFI-innstillinger med `systemctl reboot --firmware-setup` og sett **Secure Boot** til **Enabled** før du starter Omarchy. Ved første oppstart umiddelbart etter **Clear All Secure Boot Keys** kan HP-fastvare slette nyregistrerte nøkler én gang (selv når du går rett inn i UEFI); hvis UEFI fortsatt viser **Platform Key: Not Enrolled**, avslutt uten å lagre, registrer én gang til, og aktiver deretter **Secure Boot** i UEFI. På andre modeller, start på nytt som normalt.

4. De fleste datamaskiner slår på Secure Boot av seg selv etter dette. Hvis din ikke gjør det, slå den på i UEFI-innstillingene dine. På ASUS-kort, sett også **OS Type** til **Windows UEFI Mode**.

   På MSI-kort, hvis UEFI-innstillingene dine har et **Secure Boot Preset**-alternativ, sørg for at det er satt til **Maximum Security**, selv om Secure Boot slo seg på automatisk. Gjør dette før du gjenopptar BitLocker hvis du suspenderte den. Forhåndsinnstillingen **Hardware/OS Compatibility** kan tillate oppstartskomponenter som ikke består signatursjekker.

5. Sjekk at det fungerer. Hver linje bør si `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du suspenderte BitLocker, start inn i Windows og [slå den på igjen](#windows-and-bitlocker).

### Slette Secure Boot-nøkler

Velg alternativet som sletter **alle** nøkler. Ikke velg **Restore Factory Keys**, **Reset All Keys**, eller **Reset BIOS Defaults**. Menynavn varierer mellom modeller, så sjekk datamaskinens håndbok hvis du ikke finner det.

| Merke | Hvor du finner det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktiver **Custom Mode**, deretter **Delete All Keys**. La Custom Mode være på. På modeller med en InsydeH2O _Security_-meny (for eksempel XPS 13 DX13260), sett **Secure Boot** til **Enabled**, **Select Secure Mode** til **Audit Mode**, deretter under _Expert Key Management_ aktiver **Custom Mode** og sett **Delete all Keys** til **YES**; godta enhver bekreftelseskode som vises ved omstart. Se [Feilsøking](#troubleshooting). Hvis skjermen forblir svart ved oppstart etterpå på en stasjonær datamaskin med et grafikkort, koble skjermen til hovedkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På noen modeller sletter ikke **Reset to Setup Mode** dem alle. |
| **ASUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sett **Secure Boot Mode** til **Custom**, slå av **Provision Factory Default Keys**, deretter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Reset to Setup Mode_. Svar nei hvis den tilbyr å **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, og bekreft deretter når du starter på nytt. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. La **Enforce Secure Boot** være på. |

### Windows og BitLocker

BitLocker er Windows' diskkryptering, og den kan kreve gjenopprettingsnøkkelen sin når oppstartsoppsettet endres. Så hvis du også bruker Windows med BitLocker, suspender den mens du setter opp Secure Boot. (Å suspendere er nok her. Å installere Omarchy ved siden av Windows er annerledes: for det må BitLocker være [slått helt av](04-dual-boot-install.md#bitlocker).)

Først, lagre den 48-sifrede gjenopprettingsnøkkelen din et annet sted enn på denne datamaskinen. Deretter, før du endrer noen UEFI-innstillinger, åpne en terminal som administrator i Windows og kjør:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til å slå BitLocker på igjen, start Windows fra datamaskinens egen oppstartsmeny og kjør dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå av Secure Boot

1. Hvis du bruker Windows med BitLocker, [suspender den](#windows-and-bitlocker) først.
2. Start på nytt inn i UEFI-innstillingene dine med `systemctl reboot --firmware-setup` og sett **Secure Boot** til **Disabled**.
3. Tilbake i Omarchy, kjør:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du suspenderte BitLocker, start inn i Windows og [slå den på igjen](#windows-and-bitlocker).

### Feilsøking

| Problem | Løsning |
|---|---|
| Sjekken nevner DKMS-moduler | DKMS-moduler er drivere datamaskinen din bygde selv, og Secure Boot kan ikke laste dem. Fjern `-dkms`-pakken den nevner og den gjenværende mappen dens i `/var/lib/dkms`, eller bytt den ut med Omarchys signerte versjon, for eksempel `linux-omarchy-nvidia-open` for `nvidia-open-dkms`. For Xbox-kontrollere, kjør `omarchy install gaming xbox-controllers`. Signerte drivere krever at `linux-omarchy` er din eneste kjerne, og ikke holdt tilbake fra oppdateringer. |
| TPM 2.0 mangler | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i UEFI-innstillingene dine. Hvis det finnes en innstilling for PCR-bank, velg **SHA-256**. |
| IOMMU er utilgjengelig | Slå på **Intel VT-d** eller **AMD-Vi** i UEFI-innstillingene dine. |
| `iommu.passthrough=0 missing or overridden` | Kjør `sudo omarchy boot rebuild` og start på nytt. |
| En `immutable` nøkkelfeil under registrering | Fastvaren din kan ha slettet bare én nøkkel. Hvis du setter opp med nye nøkler, bruk alternativet som sletter **alle** Secure Boot-nøkler. |
| Oppsettet fortsetter å be deg om å slette nøklene, eller UEFI tilbyr bare **Audit Mode** | På berørt Dell-fastvare, slett alle Secure Boot-nøkler og velg **Audit Mode** i UEFI. På XPS 13 DX13260 InsydeH2O-fastvare (_Security_-fanen), sett **Secure Boot** til **Enabled**, **Select Secure Mode** til **Audit Mode**, deretter under _Expert Key Management_ sett **Custom Mode** til **Enabled** og **Delete all Keys** til **YES**, og godta bekreftelseskoden som vises ved omstart. Secure Boot-håndheving forblir av mens fastvaren er i Audit Mode. Start Omarchy og åpne _Setup > Security > Secure Boot_. Velg **Re-enroll Secure Boot keys** hvis det tilbys, deretter bekreft **Enable Secure Boot now?** og følg veiviserens instruksjoner for omstart. |
| `SecureBoot=0` etter omstart | Slå på **Secure Boot** i UEFI-innstillingene dine. På ASUS-kort, sett også **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-feil | Et annet verktøy, for eksempel `sbctl sign`, signerte Omarchys oppstartsfiler på nytt. Kjør `sudo omarchy boot secure status` og bruk `sudo sbctl remove-file <path>` for hver sti listet på `sbctl tracking`-linjen. Hvis feilen nevner kjernen, installer den på nytt med `sudo pacman -S linux-omarchy`. Hvis den nevner oppstartslasteren, kjør `sudo pacman -S systemd-boot-omarchy-signed`. Kjør deretter `sudo omarchy boot rebuild`. Ikke bruk `sbctl sign` på Omarchys filer. |
| Fabrikknullstilling eller gjenoppretting av snapshot nekter å kjøre | [Slå av Secure Boot](#turn-off-secure-boot) først. |
