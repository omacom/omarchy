# Sikkerhet

Omarchy tar sikkerhet ekstremt alvorlig. Dette skal være et operativsystem som du kan bruke til å gjøre _virkelig arbeid_ i _den virkelige verden_, der det å miste en bærbar PC ikke kan føre til en sikkerhetskrise. Rett ut av boksen, uten at du trenger å sette opp noe:

- **Den gjeldende Omarchy-ISO-en krypterer systemet og filene dine.** Den bruker LUKS, standard diskkryptering på Linux. Diskpassordet ditt beskytter filene dine hvis datamaskinen din blir borte eller stjålet. Eldre installasjoner kan ha blitt satt opp uten kryptering.
- **Brannmuren er på.** All innkommende trafikk blokkeres unntatt det lille et hjemmenettverk trenger. Se [brannmuren](#the-firewall).
- **Sikkerhetsfikser kommer raskt.** Arch, distribusjonen Omarchy er bygd på, er en rullende distribusjon, så en fiks for enhver sårbarhet er tilgjengelig så snart den er pakket. Kjør `omarchy update`, så har du den.
- **Programvaren din kommer fra en kort liste med kilder.** Se [hvor programvaren din kommer fra](#where-your-software-comes-from).

Resten av dette kapittelet handler om hva du kan endre: passordene dine, når maskinen ber om dem, hvordan du gir en maskin videre, og Secure Boot. For pålogging med fingeravtrykk og FIDO2, se [maskinvareautentisering](38-hardware-authentication.md).

## Endre passordene dine

En kryptert installasjon har to passord: ett låser opp disken ved oppstart, det andre er for pålogging og `sudo`. Oppsettet gjør dem like, og _Update > Password_ i Omarchy-menyen (`Super + Space`) endrer begge sammen, så de forblir like. Den ber om det gjeldende diskpassordet, deretter det nye, endrer diskens, og setter deretter påloggingspassordet ditt så det samsvarer.

- På en maskin uten diskkryptering endrer den bare påloggingspassordet ditt.
- Hvis en endring blir avbrutt, kjør _Update > Password_ igjen. Den ber om passordet som låser opp disken nå, fullfører endringen og setter påloggingspassordet ditt til det.
- For å endre passordet til en annen kryptert disk, kjør `omarchy drive password` i en terminal.

## Passordløs sudo

Noen ganger vil du at `sudo` skal slutte å spørre, oftest når en AI-agent gjør en lang periode med systemarbeid for deg. _Setup > Security > Passwordless Sudo_ spør hvor lenge tilgangen skal tillates: **15 minutter**, **1 time**, **1 dag** eller **permanent**. Et rødt advarselsikon vises ved siden av de andre indikatorene i topplinjen mens tilgangen er aktiv. Klikk på det eller kjør kommandoen igjen for å slå tilgangen av. Du kan også oppgi ditt eget antall minutter (fra 1 til 1440) med `omarchy sudo passwordless 30`, eller bruke `omarchy sudo passwordless permanent`.

Tidsbegrenset tilgang utløper automatisk, også umiddelbart etter gjenopptak fra en hvilemodus som krysset tidsfristen. Å starte datamaskinen på nytt avslutter den tidlig. Permanent tilgang overlever omstarter og forblir aktivert til du deaktiverer den.

En Omarchy-oppdatering kan avslutte tidsbegrenset tilgang tidlig. Og hvis kommandoen rapporterer en autorisasjons- eller oppryddingsfeil, løs den før du prøver igjen: en feil betyr ikke at passordløs tilgang er av.

Vær klarøyd om denne: mens den er på, kan alt som kjører som brukeren din, gjøre hva som helst som root uten å bli spurt. Det er hele poenget, og det er også hele risikoen.

## Passordløs pålogging

Noen maskiner må starte uten at noen er der til å skrive diskpassordet: en fjernmaskin, en hjemmeserver eller en du har gitt til en agent. _Setup > Security > Passwordless Login_ legger en nøkkel som låser opp disken, inn i oppstartsbildet, så maskinen starter rett til skrivebordet ditt, for **neste oppstart**, de **neste 3 oppstartene** eller **alltid**. Å våkne fra hvilemodus slutter også å be om passordet ditt. Kjør den igjen for å slå den av, noe som fjerner nøkkelen fra disken.

Mens den er på, beskytter ikke krypteringen lenger maskinen mot noen som tar den: nøkkelen følger med den. Slå den på bare så lenge du trenger den. (For installasjoner av slike maskiner uten tilsyn, se [installasjoner uten tilsyn](06-unattended-installs.md).)

## SSH-agent

Hvis SSH-nøkkelen din har en passfrase, blir du bedt om den hver gang du kjører `ssh` eller `git push`. En SSH-agent holder den opplåste nøkkelen for deg, så du skriver passfrasen én gang. Omarchy kjører ikke en rett ut av boksen, men det er ett steg å slå den på:

1. Velg _Setup > Security > SSH Agent_ i Omarchy-menyen.
2. Logg ut og inn igjen, så alle apper vet om den.

Første gang du bruker en nøkkel med en passfrase, ber en dialog om den, med muligheten til å huske den i nøkkelringen din så du ikke blir spurt igjen.

For å slå den av, velg _Remove > Services > SSH Agent_, og logg ut og inn igjen.

Hvis du bruker 1Password for SSH-nøklene dine, trenger du ikke denne. 1Password har sin egen agent.

## Brannmuren

Brannmuren er på som standard og blokkerer all innkommende trafikk, med noen få unntak:

| Tillatt inn | Hvorfor |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildeling |
| Multicast DNS (port 5353) | Lar skrivere og andre enheter på nettverket ditt finne hverandre. Den kunngjør også datamaskinens navn der. |
| Ping, DHCP og UPnP-oppdagelse | UFWs standardtillatelser, inkludert å få en adresse fra ruteren din |
| DNS-spørringer fra Docker-containere | Aksepteres bare på Docker bridge-adressen (172.17.0.1), datamaskinens egen resolver, fra de private adresseområdene Docker gir containerne sine |

To ting til er låst som du kanskje forventer er åpne:

- **SSH er av** til du slår den på via _Setup > Security > SSHD_, som autoriserer SSH-nøkkelen din, slår av passordinnlogginger og først da åpner port 22 (hastighetsbegrenset mot brute force).
- **Docker kan ikke åpne porter til verden ved et uhell.** Omarchy bruker [ufw-docker](https://github.com/chaifeng/ufw-docker)-oppsettet for å hindre at containerne dine blir eksponert.

## Hvor programvaren din kommer fra

Som standard stoler Omarchy bare på pakker fra Archs egne core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) og sitt eget Omarchy Package Repository. Du kan installere programvare fra AUR, men basisinstallasjonen gjør det ikke. Bare noen få valgfrie installasjoner, som tredjeparts nettlesere, henter fra AUR.

Omarchys distribusjonsinfrastruktur (ISO-ene, Omarchy-pakkene, Arch-speilet) er hostet på Cloudflares CDN, bak dens DDoS-beskyttelse, som holder den tilgjengelig. Alt er signert, se [signeringsnøkler](#signing-keys).

## Gi videre en maskin du allerede har brukt

Hvis du gir maskinen din videre til noen andre, trenger du ikke å installere den på nytt. Kjør _Remove > Factory Reset_ i Omarchy-menyen, skriv `reset` for å bekrefte, skriv inn diskkrypteringspassordet ditt hvis du blir spurt, og start på nytt.

Det sletter alle brukerkontoer og alt i `/home`, kaster alle pakkene og systemendringene du gjorde siden installasjonen, og sletter maskinens identitet: nettverkstilkoblinger, vertsnøkler og alt. Det som kommer opp igjen, er oppsettveiviseren fra første oppstart, klar til at den nye eieren kan skrive inn sitt eget navn og et passord, som også låser opp disken hvis den er kryptert.

Tre ting å vite først:

- Den fungerer ved å gjenopprette basis-[øyeblikksbildet](48-system-snapshots.md) installasjonsprogrammet tar, så den er bare tilgjengelig på maskiner installert fra Omarchy-ISO-en.
- Fabrikktilbakestilling er ikke en sikker sletting. På en ukryptert disk sletter den filene dine, og på en kryptert disk endrer den passordet uten å kryptere det som var der, på nytt. Hvis dataene var sensitive, bruk diskprodusentens prosedyre for sikker sletting før du installerer på nytt og gir maskinen videre.
- Hvis du slo på Secure Boot, [slå den av](#turn-off-secure-boot) før tilbakestillingen. En maskin som ble flyttet til systemd-boot for Secure Boot, går tilbake til sin opprinnelige oppstartslaster, så den neste eieren setter Secure Boot opp fra start.

## Signeringsnøkler

Hver Omarchy-ISO og -pakke er signert, så du kan sjekke at det du lastet ned, er det Omarchy publiserte. Den offentlige nøkkelen for alle ISO-signaturer og pakker i Omarchy-repoet er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiser på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` inneholder den også, og er måten enhver fremtidig nøkkelendring når maskinen din på.

Du finner signaturen for enhver ISO-utgivelse ved å legge `.sig` til URL-en dens, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kina-utgavens ISO-er starter med `omarchy-cn` i stedet, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får datamaskinen din til å sjekke at oppstartslasteren (det lille programmet som starter Omarchy) og kjernen er signert før den starter dem, så ingenting som er tuklet med, kan lastes ved oppstart. Du trenger den ikke til daglig bruk, men noen spill gjør det, som [Fortnite](23-gaming.md#fortnite).

Den fungerer på de fleste Intel- og AMD-PC-er. Den er ikke tilgjengelig på ARM-maskiner (RTX Spark-laptops, DGX Spark, Snapdragon-laptops, Raspberry Pi), Mac-er, Steam Deck eller HP ZBook Ultra G3a 16. ZBook-en trenger en midlertidig løsning for hvilemodus som kommer i konflikt med Secure Boot.

Den enkleste måten å sette den opp på er _Setup > Security > Secure Boot_ i Omarchy-menyen (`Super + Space`), som veileder deg gjennom alt nedenfor og åpnes igjen etter hver omstart. Hvis det menyvalget ikke er der, er ikke Secure Boot tilgjengelig på denne installasjonen. Trinnene nedenfor er det samme gjort for hånd.

Flere trinn skjer i UEFI-innstillingene dine, skjermen for fastvareoppsett som før ble kalt BIOS. `systemctl reboot --firmware-setup` starter rett inn i den.

### Før du starter

Vit hva du gir opp:

- Dvalemodus fungerer ikke mens Secure Boot er på.
- Noen eldre øyeblikksbilder kan ikke gjenopprettes.

Sjekk deretter hver av disse:

- **Windows med BitLocker?** [Sett BitLocker på pause](#windows-and-bitlocker) før du endrer noe i UEFI-innstillingene dine.
- **Oppdatert?** Kjør `omarchy update` og start på nytt hvis den ber deg om det.
- **TPM 2.0 og IOMMU på?** I UEFI-innstillingene dine, slå på **TPM 2.0**, sikkerhetsbrikken i datamaskinen din (ofte kalt Intel PTT eller AMD fTPM), og **IOMMU**, som gjerder av hva enheter kan nå i minnet (Intel VT-d eller AMD-Vi).
- **Kan du slette Secure Boot-nøklene?** UEFI-innstillingene dine må la deg gjøre det. Noen bærbare PC-er, som mange Razer Blades, gjør ikke det, og kan ikke bruke Secure Boot ennå.
- **Hvilken oppstartslaster?** Kjør `omarchy boot backend`. Hvis den sier `limine`, må du bruke menyen i stedet for trinnene nedenfor, fordi den først flytter datamaskinen din til systemd-boot, oppstartslasteren Secure Boot trenger. Det tar to omstarter og kan ikke angres. Flyttingen sletter de eldre øyeblikksbildene dine, og Windows kan forsvinne fra oppstartsmenyen, så sørg for at datamaskinens egen oppstartsmeny kan starte Windows før du begynner.

### Slå på Secure Boot

1. Sjekk om datamaskinen din er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke skriver ut noe, er du klar. Hvis den rapporterer et problem, fiks det (se [Feilsøking](#troubleshooting)) og kjør sjekken igjen.

2. Hvis du allerede har satt opp Omarchy Secure Boot og beholdt nøklene dens, eller du administrerer nøklene dine med `sbctl`, hopp til trinn 3. Hvis du er avhengig av andre tilpassede Secure Boot-nøkler, stopp her og sjekk med den som administrerer de nøklene. Å slette dem kan hindre et annet operativsystem i å starte. Ellers start på nytt inn i UEFI-innstillingene dine med `systemctl reboot --firmware-setup`, slett alle Secure Boot-nøkler som vist i tabellen nedenfor, lagre og avslutt.

3. Tilbake i Omarchy, slå på Secure Boot og start på nytt:

   ```bash
   sudo omarchy boot secure enable
   ```

4. De fleste datamaskiner slår Secure Boot på av seg selv etter dette. Hvis din ikke gjør det, slå den på i UEFI-innstillingene dine. På ASUS-kort, sett også **OS Type** til **Windows UEFI Mode**.

5. Sjekk at den fungerer. Hver linje skal si `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du satte BitLocker på pause, start inn i Windows og [slå den på igjen](#windows-and-bitlocker).

### Slette Secure Boot-nøkler

Velg alternativet som sletter **alle** nøkler. Ikke velg **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menynamn varierer mellom modeller, så sjekk datamaskinens håndbok hvis du ikke finner det.

| Merke | Hvor du finner det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktiver **Custom Mode**, deretter **Delete All Keys**. La Custom Mode være på. Hvis skjermen forblir svart ved oppstart etterpå på en stasjonær PC med et grafikkort, koble skjermen til hovedkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På noen modeller sletter ikke **Reset to Setup Mode** alle. |
| **ASUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sett **Secure Boot Mode** til **Custom**, slå av **Provision Factory Default Keys**, deretter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Reset to Setup Mode_. Svar nei hvis den tilbyr **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, bekreft deretter når du starter på nytt. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. La **Enforce Secure Boot** være på. |

### Windows og BitLocker

BitLocker er Windows' diskkryptering, og den kan kreve gjenopprettingsnøkkelen sin når oppstartsoppsettet endres. Så hvis du også bruker Windows med BitLocker, sett den på pause mens du setter opp Secure Boot. (Å sette på pause er nok her. Å installere Omarchy ved siden av Windows er annerledes: for det må BitLocker være [slått helt av](04-dual-boot-install.md#bitlocker).)

Først, lagre den 48-sifrede gjenopprettingsnøkkelen din et annet sted enn på denne datamaskinen. Deretter, før du endrer noen UEFI-innstillinger, åpne en terminal som administrator i Windows og kjør:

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

| Problem | Fiks |
|---|---|
| Sjekken nevner DKMS-moduler | DKMS-moduler er drivere datamaskinen din bygde selv, og Secure Boot kan ikke laste dem. Fjern `-dkms`-pakken den nevner og den gjenværende mappen dens i `/var/lib/dkms`, eller erstatt den med Omarchys signerte versjon, som `linux-omarchy-nvidia-open` for `nvidia-open-dkms`. For Xbox-kontrollere, kjør `omarchy install gaming xbox-controllers`. Signerte drivere krever at `linux-omarchy` er din eneste kjerne, og ikke holdt tilbake fra oppdateringer. |
| TPM 2.0 mangler | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i UEFI-innstillingene dine. Hvis det finnes en PCR bank-innstilling, velg **SHA-256**. |
| IOMMU er utilgjengelig | Slå på **Intel VT-d** eller **AMD-Vi** i UEFI-innstillingene dine. |
| `iommu.passthrough=0 missing or overridden` | Kjør `sudo omarchy boot rebuild` og start på nytt. |
| En `immutable` nøkkelfeil under registrering | Fastvaren din kan ha slettet bare én nøkkel. Hvis du setter opp med nye nøkler, bruk alternativet som sletter **alle** Secure Boot-nøkler. |
| `SecureBoot=0` etter omstart | Slå på **Secure Boot** i UEFI-innstillingene dine. På ASUS-kort, sett også **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-feil | Et annet verktøy, som `sbctl sign`, signerte Omarchys oppstartsfiler på nytt. Kjør `sudo omarchy boot secure status` og bruk `sudo sbctl remove-file <path>` for hver sti som er oppført på `sbctl tracking`-linjen. Hvis feilen nevner kjernen, installer den på nytt med `sudo pacman -S linux-omarchy`. Hvis den nevner lasteren, kjør `sudo pacman -S systemd-boot-omarchy-signed`. Kjør deretter `sudo omarchy boot rebuild`. Ikke bruk `sbctl sign` på Omarchys filer. |
| Fabrikktilbakestilling eller gjenoppretting av øyeblikksbilde nekter å kjøre | [Slå av Secure Boot](#turn-off-secure-boot) først. |
