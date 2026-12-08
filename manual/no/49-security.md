# Sikkerhet

Omarchy tar sikkerhet ekstremt alvorlig. Dette skal være et operativsystem du kan bruke til å gjøre _virkelig arbeid_ i _den virkelige verden_, der å miste en bærbar PC ikke kan føre til en sikkerhetskrise. Rett ut av boksen, uten at du trenger å sette opp noe:

- **Den nåværende Omarchy ISO-en krypterer systemet og filene dine.** Den bruker LUKS, standarden for diskkryptering på Linux. Diskpassordet ditt beskytter filene dine hvis datamaskinen blir mistet eller stjålet. Eldre installasjoner kan ha blitt satt opp uten kryptering.
- **Brannmuren er på.** All innkommende trafikk er blokkert, unntatt det lille et hjemmenettverk trenger. Se [brannmuren](#the-firewall).
- **Sikkerhetsrettelser kommer raskt.** Arch, distribusjonen Omarchy er bygget på, er en rullende distribusjon, så en rettelse for en sårbarhet er tilgjengelig så snart den er pakket. Kjør `omarchy update`, så har du den.
- **Programvaren din kommer fra en kort liste med kilder.** Se [hvor programvaren din kommer fra](#where-your-software-comes-from).

Resten av dette kapittelet handler om hva du kan endre: passordene dine, når maskinen ber om dem, hvordan du gir en maskin videre, og Secure Boot. For pålogging med fingeravtrykk og FIDO2, se [maskinvareautentisering](38-hardware-authentication.md).

## Endre passordene dine

En kryptert installasjon har to passord: ett låser opp disken ved oppstart, det andre er for pålogging og `sudo`. Oppsettet gjør dem like, og _Update > Password_ i Omarchy-menyen (`Super + Space`) endrer begge samtidig, så de forblir like. Den ber om det nåværende diskpassordet, deretter det nye, endrer diskens passord, og setter deretter påloggingspassordet ditt til det samme.

- På en maskin uten diskkryptering endrer den bare påloggingspassordet ditt.
- Hvis en endring blir avbrutt, kjør _Update > Password_ igjen. Den ber om passordet som låser opp disken nå, fullfører endringen og setter påloggingspassordet ditt til det.
- For å endre passordet på en annen kryptert disk, kjør `omarchy drive password` i en terminal.

## Sudo uten passord

Noen ganger vil du at `sudo` skal slutte å spørre, oftest når en AI-agent gjør en lang periode med systemarbeid for deg. _Setup > Security > Passwordless Sudo_ spør hvor lenge du vil tillate tilgang: **15 minutter**, **1 time**, **1 dag** eller **permanent**. Et rødt advarselsikon vises ved siden av de andre indikatorene i topplinjen mens tilgangen er aktiv. Klikk på det eller kjør kommandoen igjen for å slå av tilgangen. Du kan også angi ditt eget antall minutter (fra 1 til 1440) med `omarchy security passwordless sudo 30`, eller bruke `omarchy security passwordless sudo permanent`.

Tidsbegrenset tilgang utløper automatisk, også umiddelbart etter gjenopptakelse fra en hvilemodus som krysset tidsfristen. Å starte datamaskinen på nytt avslutter den tidlig. Permanent tilgang overlever omstarter og forblir aktivert til du deaktiverer den.

En Omarchy-oppdatering kan avslutte tidsbegrenset tilgang tidlig. Og hvis kommandoen rapporterer en autorisasjons- eller oppryddingsfeil, må du løse den før du prøver igjen: en feil betyr ikke at tilgang uten passord er av.

Vær klarøyd om denne: mens den er på, kan alt som kjører som brukeren din, gjøre hva som helst som root uten å bli spurt. Det er hele poenget, og det er også hele risikoen.

## Pålogging uten passord

Noen maskiner må starte uten at noen er der til å skrive inn diskpassordet: en ekstern maskin, en hjemmeserver eller en du har gitt til en agent. _Setup > Security > Passwordless Login_ legger en nøkkel som låser opp disken, inn i oppstartsbildet, så maskinen starter rett til skrivebordet ditt, for **neste oppstart**, **neste 3 oppstarter** eller **alltid**. Å våkne fra hvilemodus slutter også å be om passordet ditt. Kjør den igjen for å slå den av, noe som fjerner nøkkelen fra disken.

Mens den er på, beskytter ikke krypteringen lenger maskinen mot noen som tar den: nøkkelen følger med den. Slå den bare på så lenge du trenger den. (For håndfrie installasjoner av slike maskiner, se [uovervåkede installasjoner](06-unattended-installs.md).)

## SSH-agent

Hvis SSH-nøkkelen din har en passfrase, blir du bedt om den hver gang du bruker `ssh` eller `git push`. En SSH-agent holder den opplåste nøkkelen for deg, så du skriver passfrasen én gang. Omarchy kjører ikke en som standard, men det er ett trinn å slå den på:

1. Velg _Setup > Security > SSH Agent_ i Omarchy-menyen.
2. Logg ut og inn igjen, så alle apper vet om den.

Første gang du bruker en nøkkel med en passfrase, ber en dialogboks om den, med mulighet til å huske den i nøkkelringen din så du ikke blir spurt igjen.

For å slå den av, velg _Remove > Services > SSH Agent_, og logg ut og inn igjen.

Hvis du bruker 1Password for SSH-nøklene dine, trenger du ikke dette. 1Password har sin egen agent.

## Brannmuren

Brannmuren er på som standard og blokkerer all innkommende trafikk, med noen få unntak:

| Tillatt inn | Hvorfor |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildeling |
| Multicast DNS (port 5353) | Lar skrivere og andre enheter på nettverket ditt finne hverandre. Den kunngjør også datamaskinens navn der. |
| Ping, DHCP og UPnP-oppdagelse | UFWs standardtillatelser, inkludert å få en adresse fra ruteren din |
| DNS-spørringer fra Docker-containere | Aksepteres bare på Docker bridge-adressen (172.17.0.1), datamaskinens egen resolver, fra de private adresseområdene Docker gir containerne sine |

To ting til er låst som du kanskje forventer er åpne:

- **SSH er av** til du slår den på via _Setup > Security > SSHD_, som autoriserer SSH-nøkkelen din, slår av passordpålogginger og først deretter åpner port 22 (hastighetsbegrenset mot brute force).
- **Docker kan ikke åpne porter mot verden ved et uhell.** Omarchy bruker [ufw-docker](https://github.com/chaifeng/ufw-docker)-oppsettet for å hindre at containerne dine blir eksponert.

## Hvor programvaren din kommer fra

Som standard stoler Omarchy bare på pakker fra Archs egne core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) og sitt eget Omarchy Package Repository. Du kan installere programvare fra AUR, men baseinstallasjonen gjør det ikke. Bare noen få valgfrie installasjoner, som tredjeparts nettlesere, henter fra AUR.

Omarchys distribusjonsinfrastruktur (ISO-ene, Omarchy-pakkene, Arch-speilet) er hostet på Cloudflares CDN, bak deres DDoS-beskyttelse, som holder den tilgjengelig. Alt er signert, se [signeringsnøkler](#signing-keys).

## Gi videre en maskin du allerede har brukt

Hvis du gir maskinen din videre til noen andre, trenger du ikke å installere den på nytt. Kjør _Remove > Factory Reset_ i Omarchy-menyen, skriv `reset` for å bekrefte, skriv inn passordet for diskkryptering hvis du blir bedt om det, og start på nytt.

Det sletter alle brukerkontoer og alt i `/home`, kaster alle pakker og systemendringer du har gjort siden installasjonen, og fjerner maskinens identitet: nettverkstilkoblinger, vertsnøkler og alt. Det som kommer opp igjen, er oppsettsveiviseren fra første oppstart, klar for at den nye eieren kan skrive inn sitt eget navn og et passord, som også låser opp disken hvis den er kryptert.

Tre ting du bør vite først:

- Det fungerer ved å gjenopprette grunnlinje-[øyeblikksbildet](48-system-snapshots.md) installasjonsprogrammet tar, så det er bare tilgjengelig på maskiner installert fra Omarchy ISO-en.
- Fabrikktilbakestilling er ikke en sikker sletting. På en ukryptert disk sletter den filene dine, og på en kryptert disk endrer den passordet uten å kryptere det som var der på nytt. Hvis dataene var sensitive, bruk diskprodusentens prosedyre for sikker sletting før du installerer på nytt og gir maskinen videre.
- Hvis du slo på Secure Boot, [slå den av](#turn-off-secure-boot) før tilbakestillingen. En maskin som ble flyttet til systemd-boot for Secure Boot, går tilbake til sin opprinnelige oppstartslaster, så den neste eieren setter opp Secure Boot fra starten av.

## Signeringsnøkler

Hver Omarchy ISO og pakke er signert, så du kan sjekke at det du lastet ned, er det Omarchy publiserte. Den offentlige nøkkelen for alle ISO-signaturer og pakker i Omarchy-repoet er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiser på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` inneholder den også, og er måten en fremtidig nøkkelendring når maskinen din på.

Du finner signaturen for en ISO-utgivelse ved å legge til `.sig` i URL-en dens, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kina-utgavens ISO-er starter med `omarchy-cn` i stedet, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får datamaskinen din til å sjekke at oppstartslasteren (det lille programmet som starter Omarchy) og kjernen er signert før den starter dem, så ingenting som er tuklet med, kan lastes ved oppstart. Du trenger det ikke til daglig bruk, men noen spill gjør det, som [Fortnite](23-gaming.md#fortnite).

Det fungerer på de fleste Intel- og AMD-PC-er, og på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU og den signerte ARM64-kjernen (`linux-omarchy-efi-signed`, som støttede Snapdragon-bærbare). Det er ikke tilgjengelig på Mac-er, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eller ARM-maskiner uten TPM 2.0 eller UEFI Secure Boot-nøkkeladministrasjon. ZBook-en trenger en omvei for hvilemodus som er i konflikt med Secure Boot.

Den enkleste måten å sette det opp på er _Setup > Security > Secure Boot_ i Omarchy-menyen (`Super + Space`), som veileder deg gjennom alt nedenfor og åpnes igjen etter hver omstart. Hvis det menyelementet ikke er der, er ikke Secure Boot tilgjengelig på denne installasjonen. Trinnene nedenfor er det samme gjort for hånd.

Flere trinn skjer i UEFI-innstillingene dine, fastvareoppsettskjermen som før ble kalt BIOS. `systemctl reboot --firmware-setup` starter rett inn i den.

### Før du begynner

Vit hva du gir opp:

- Dvalemodus fungerer ikke mens Secure Boot er på.
- Noen eldre øyeblikksbilder kan ikke gjenopprettes.

Sjekk deretter hver av disse:

- **Windows med BitLocker?** [Suspender BitLocker](#windows-and-bitlocker) før du endrer noe i UEFI-innstillingene dine.
- **Oppdatert?** Kjør `omarchy update` og start på nytt hvis den ber deg om det.
- **TPM 2.0 og IOMMU på?** I UEFI-innstillingene dine, slå på **TPM 2.0**, sikkerhetsbrikken i datamaskinen din (ofte kalt Intel PTT eller AMD fTPM), og **IOMMU**, som gjerder av hva enheter kan nå i minnet (Intel VT-d eller AMD-Vi).
- **Kan du slette Secure Boot-nøklene?** UEFI-innstillingene dine må la deg gjøre det. Noen bærbare PC-er, som mange Razer Blades, gjør det ikke, og kan ikke bruke Secure Boot ennå.
- **Fortsatt på Limine med en MBR-disk?** Før Omarchy kan bytte til systemd-boot for Secure Boot, må disken som holder EFI-systempartisjonen din bruke GPT. Byttet stopper før det gjør endringer hvis det finner MBR (`dos`).
- **Hvilken oppstartslaster?** Kjør `omarchy boot backend`. Hvis den sier `limine`, må du bruke menyen i stedet for trinnene nedenfor, fordi den først flytter datamaskinen din til systemd-boot, oppstartslasteren Secure Boot trenger. Det tar to omstarter og kan ikke angres. Flyttingen sletter de eldre øyeblikksbildene dine, og Windows kan falle ut av oppstartsmenyen, så sørg for at datamaskinens egen oppstartsmeny kan starte Windows før du begynner.

### Slå på Secure Boot

1. Sjekk om datamaskinen din er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke skriver ut noe, er du klar. Hvis den rapporterer et problem, fiks det (se [Feilsøking](#troubleshooting)) og kjør sjekken igjen.

2. Hvis du allerede har satt opp Omarchy Secure Boot og beholdt nøklene dens, eller du administrerer nøklene dine med `sbctl`, hopp til trinn 3. Hvis du stoler på andre tilpassede Secure Boot-nøkler, stopp her og sjekk med den som administrerer de nøklene. Å slette dem kan hindre et annet operativsystem i å starte. Ellers start på nytt inn i UEFI-innstillingene dine med `systemctl reboot --firmware-setup`, slett alle Secure Boot-nøkler som vist i tabellen nedenfor, og lagre og avslutt.

3. Tilbake i Omarchy, registrer Secure Boot-nøklene:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14, start rett inn i UEFI-innstillinger med `systemctl reboot --firmware-setup` og sett **Secure Boot** til **Enabled** før du starter Omarchy. Ved første oppstart umiddelbart etter **Clear All Secure Boot Keys** kan HP-fastvare slette nylig registrerte nøkler én gang (også når du går direkte inn i UEFI); hvis UEFI fortsatt viser **Platform Key: Not Enrolled**, avslutt uten å lagre, registrer én gang til, og aktiver deretter **Secure Boot** i UEFI. På andre modeller, start på nytt som normalt.

4. De fleste datamaskiner slår på Secure Boot av seg selv etter dette. Hvis din ikke gjør det, slå den på i UEFI-innstillingene dine. På ASUS-kort, sett også **OS Type** til **Windows UEFI Mode**.

5. Sjekk at det fungerer. Hver linje skal si `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du suspenderte BitLocker, start inn i Windows og [slå den på igjen](#windows-and-bitlocker).

### Slette Secure Boot-nøkler

Velg alternativet som sletter **alle** nøkler. Ikke velg **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menynavn varierer mellom modeller, så sjekk manualen til datamaskinen din hvis du ikke finner det.

| Merke | Hvor du finner det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktiver **Custom Mode**, deretter **Delete All Keys**. La Custom Mode være på. Hvis skjermen forblir svart ved oppstart etterpå på en stasjonær PC med grafikkort, koble skjermen til hovedkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På noen modeller sletter ikke **Reset to Setup Mode** alle. |
| **ASUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sett **Secure Boot Mode** til **Custom**, slå av **Provision Factory Default Keys**, deretter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Reset to Setup Mode_. Svar nei hvis den tilbyr **Reset without saving**. |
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
| Sjekken nevner DKMS-moduler | DKMS-moduler er drivere datamaskinen din bygde selv, og Secure Boot kan ikke laste dem. Fjern `-dkms`-pakken den nevner og den gjenværende mappen dens i `/var/lib/dkms`, eller erstatt den med Omarchys signerte versjon, som `linux-omarchy-nvidia-open` for `nvidia-open-dkms`. For Xbox-kontrollere, kjør `omarchy install gaming xbox-controllers`. Signerte drivere trenger at `linux-omarchy` er den eneste kjernen din, og ikke holdt tilbake fra oppdateringer. |
| TPM 2.0 mangler | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i UEFI-innstillingene dine. Hvis det finnes en innstilling for PCR-bank, velg **SHA-256**. |
| IOMMU er utilgjengelig | Slå på **Intel VT-d** eller **AMD-Vi** i UEFI-innstillingene dine. |
| `iommu.passthrough=0 missing or overridden` | Kjør `sudo omarchy boot rebuild` og start på nytt. |
| En `immutable` nøkkelfeil under registrering | Fastvaren din kan ha slettet bare én nøkkel. Hvis du setter opp med nye nøkler, bruk alternativet som sletter **alle** Secure Boot-nøkler. |
| `SecureBoot=0` etter omstart | Slå på **Secure Boot** i UEFI-innstillingene dine. På ASUS-kort, sett også **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-feil | Et annet verktøy, som `sbctl sign`, signerte Omarchys oppstartsfiler på nytt. Kjør `sudo omarchy boot secure status` og bruk `sudo sbctl remove-file <path>` for hver sti som er listet på `sbctl tracking`-linjen. Hvis feilen nevner kjernen, installer den på nytt med `sudo pacman -S linux-omarchy`. Hvis den nevner lasteren, kjør `sudo pacman -S systemd-boot-omarchy-signed`. Kjør deretter `sudo omarchy boot rebuild`. Ikke bruk `sbctl sign` på Omarchys filer. |
| Fabrikktilbakestilling eller gjenoppretting av øyeblikksbilde nekter å kjøre | [Slå av Secure Boot](#turn-off-secure-boot) først. |
