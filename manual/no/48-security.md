# Sikkerhet

Omarchy tar sikkerhet ekstremt alvorlig. Dette skal være et operativsystem du kan bruke til å gjøre _Ekte Arbeid_ i _Den Ekte Verden_. Der det å miste en bærbar PC ikke kan føre til en sikkerhetskrise. Så her er hva vi gjør:

1. *Fulldiskkryptering er alltid på*: Dette er det viktigste steget for å sikre den fysiske beskyttelsen av dataene dine. Hvis datamaskinen din blir mistet eller stjålet, er dataene fullstendig kryptert med standard LUKS (Linux Unified Key Setup).
2. *Brannmuren er aktivert som standard*: All innkommende trafikk er blokkert som standard, med noen få unntak: port 53317 for [LocalSend](https://localsend.org/); DNS-forespørsler til datamaskinens egen resolver på Docker bridge-adressen (172.17.0.1), akseptert fra de private adresseområdene Docker gir containerne sine; og multicast DNS (port 5353), som lar skrivere og andre enheter på nettverket ditt finne hverandre og også annonserer navnet på datamaskinen din der. I tillegg til disse beholder brannmuren UFWs standardtillatelser for ping, det å få en adresse fra ruteren din (DHCP), og UPnP-oppdagelse. Selv ssh er av til du slår det på via _Oppsett > Sikkerhet > SSHD_, som autoriserer SSH-nøkkelen din, slår av passordinnlogginger og først deretter åpner port 22 (med hastighetsbegrensning mot brute force). Vi låser til og med Docker-tilgangen ved hjelp av oppsettet [ufw-docker](https://github.com/chaifeng/ufw-docker) for å hindre at containerne dine ved et uhell blir eksponert for verden.
3. *Arch har alltid de nyeste oppdateringene*: Arch, den underliggende distro-en som Omarchy er bygget på, er en rullende distribusjon. Det betyr at enhver sikkerhetssårbarhet som blir oppdaget og rettet i en pakke, raskt er tilgjengelig for installasjon med `omarchy-update`. På den måten kjører du alltid de nyeste, mest sikre versjonene av alt.
4. *Omarchy vedlikeholder sine egne pakker og speil*: Omarchy bruker som standard kun pakker fra Arch sine egne core/extra/multilib-repositorier (Arch Linux ARM sine på ARM-maskiner) og sitt eget Omarchy Package Repository. Du kan installere programvare direkte fra AUR, men basisinstallasjonen gjør det ikke — bare noen få valgfrie installasjoner, som tredjeparts nettlesere, henter fra AUR.
5. *Cloudflare beskytter oss mot DDoS*: Omarchy sin distribusjonsinfrastruktur — ISO-ene, Omarchy-pakkene, Arch-speilet — er beskyttet bak Cloudflare sitt formidable DDoS-skjold og hostet på deres CDN. Dette gir suveren tilgjengelighet.

## Endre passordene dine

Du har to passord på en kryptert installasjon: det ene som låser opp disken ved oppstart, og det du logger inn og bruker `sudo` med. Oppsettet gjør dem like. _Oppdater > Passord_ i Omarchy-menyen endrer begge samtidig, så de forblir like: det spør etter det gjeldende diskpassordet, deretter det nye, endrer diskens og setter deretter innloggingspassordet ditt så det samsvarer. Uten diskkryptering endrer det bare innloggingspassordet ditt. Hvis en endring blir avbrutt, kjører du _Oppdater > Passord_ igjen: det spør etter passordet som låser opp disken nå, fullfører endringen og setter innloggingspassordet ditt til det. For å endre passordet på en annen kryptert disk kjører du `omarchy-drive-password` i en terminal.

## Gi videre en maskin du allerede har brukt

Hvis du skal overlevere maskinen din til noen andre, trenger du ikke å installere den på nytt. Kjør _Fjern > Fabrikktilbakestilling_ i Omarchy-menyen, skriv `reset` for å bekrefte, skriv inn diskkrypteringspassordet ditt hvis du blir bedt om det, og start på nytt. Det sletter alle brukerkontoer og alt i `/home`, kaster alle pakker og systemendringer du har gjort siden installasjonen, og fjerner maskinens identitet — nettverksforbindelser, vertsnøkler og alt. Det som kommer opp igjen, er oppsettsveiviseren fra første oppstart, klar for at den nye eieren kan skrive inn sitt eget navn og et passord, som også låser opp disken hvis den er kryptert.

Det fungerer ved å gjenopprette basissnapshot-et installasjonsprogrammet tar, så det er bare tilgjengelig på maskiner installert fra Omarchy ISO-en. Og på en disk installert uten kryptering, slik eldre installasjonsprogrammer tillot, er en tilbakestilling sletting heller enn en sikker sletting, så hvis dataene var sensitive, gjør en fersk installasjon i stedet.

## Passordløs sudo

Noen ganger vil du at `sudo` skal slutte å spørre, oftest når en AI-agent gjør en lang strekning med systemarbeid for deg. _Oppsett > Sikkerhet > Passordløs sudo_ spør hvor lenge tilgangen skal tillates: **15 minutter**, **1 time**, **1 dag** eller **Permanent**. Et rødt advarselsikon vises ved siden av de andre indikatorene på menylinjen mens tilgangen er aktiv. Klikk på det eller kjør kommandoen igjen for å slå av tilgangen. Du kan også oppgi ditt eget antall minutter (fra 1 til 1440) med `omarchy-sudo-passwordless 30`, eller bruke `omarchy-sudo-passwordless permanent`.

Tidsbegrenset tilgang utløper automatisk, også umiddelbart etter gjenopptak fra en hvilemodus som krysset tidsfristen. Å starte datamaskinen på nytt avslutter den tidlig. Permanent tilgang overlever omstarter og forblir aktivert til du deaktiverer den.

Oppdatering eller fjerning av Omarchy sin innstillingspakke avslutter enhver midlertidig tildeling før støtten for utløp endres. Hvis kommandoen rapporterer en autorisasjons- eller oppryddingsfeil, må du løse den før du prøver å aktivere en annen tildeling; en feil betyr ikke at passordløs tilgang er inaktiv.

Vær klarøyd om dette: mens det er på, kan alt som kjører som brukeren din, gjøre alt som root uten å bli spurt. Det er hele poenget, og det er også hele risikoen.

## Passordløs innlogging

Noen maskiner må starte uten at noen er der til å skrive diskpassordet: en fjernmaskin, en hjemmeserver, eller en du har gitt til en agent. _Oppsett > Sikkerhet > Passordløs innlogging_ legger en nøkkel som låser opp disken, inn i oppstartsbildet, slik at maskinen starter rett til skrivebordet ditt, for **Neste oppstart**, de **Neste 3 oppstartene**, eller **Alltid**. Å våkne fra hvilemodus slutter også å spørre etter passordet ditt. Kjør det igjen for å slå det av, noe som fjerner nøkkelen fra disken.

Mens det er på, beskytter ikke krypteringen lenger maskinen mot noen som tar den: nøkkelen følger med den. Slå det bare på så lenge du trenger det.

## Secure Boot

Secure Boot får datamaskinen din til å sjekke at oppstartslasteren og kjernen er signert før den starter dem. Noen spill trenger det, som [Fortnite](26-gaming.md#fortnite). Det fungerer på de fleste Intel- og AMD-PC-er. Mac-er, Steam Deck og HP ZBook Ultra G3a 16 er utelukket. ZBook-en trenger en løsning for hvilemodus som er i konflikt med Secure Boot.

### Før du begynner

- Hvis du også bruker Windows med BitLocker, [suspender BitLocker](#windows-and-bitlocker) før du endrer noe i UEFI-innstillingene dine.
- Kjør `omarchy update` og start på nytt hvis det ber deg om det.
- I UEFI-innstillingene dine slår du på **TPM 2.0** (ofte kalt Intel PTT eller AMD fTPM) og **IOMMU** (Intel VT-d eller AMD-Vi).
- UEFI-innstillingene dine må la deg slette Secure Boot-nøklene. Noen bærbare PC-er, som mange Razer Blades, gjør ikke det, og kan ikke bruke Secure Boot ennå.
- Kjør `omarchy-boot-backend`. Hvis det sier `limine`, bruker du _Oppsett > Sikkerhet > Secure Boot_ i Omarchy-menyen (`Super + Space`) i stedet for trinnene nedenfor. Det flytter først datamaskinen din til systemd-boot, oppstartslasteren Secure Boot trenger, noe som tar to omstarter og ikke kan angres, og veileder deg deretter gjennom å slå på Secure Boot. Flyttingen sletter de eldre snapshot-ene dine, og Windows kan forsvinne fra oppstartsmenyen, så sørg for at datamaskinens egen oppstartsmeny kan starte Windows før du begynner. Hvis det menyelementet ikke er der, er ikke Secure Boot tilgjengelig på denne installasjonen.
- Dvalemodus fungerer ikke mens Secure Boot er på, og noen eldre snapshot-er kan ikke gjenopprettes.

### Slå på Secure Boot

1. Sjekk om datamaskinen din er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke skriver ut noe, er du klar. Hvis den rapporterer et problem, fikser du det (se [Feilsøking](#troubleshooting)) og kjører sjekken igjen.

2. Hvis du allerede har satt opp Omarchy Secure Boot og beholdt nøklene, eller du administrerer nøklene dine med `sbctl`, hopper du til trinn 3. Hvis du bruker andre tilpassede Secure Boot-nøkler, stopper du her og sjekker med den som administrerer de nøklene. Å slette dem kan hindre et annet operativsystem i å starte. Ellers starter du på nytt til UEFI-innstillingene dine med `systemctl reboot --firmware-setup`, sletter alle Secure Boot-nøkler som vist i tabellen nedenfor, og lagrer og avslutter deretter.

3. Tilbake i Omarchy slår du på Secure Boot og starter på nytt:

   ```bash
   sudo omarchy boot secure enable
   ```

4. De fleste datamaskiner slår på Secure Boot av seg selv etter dette. Hvis din ikke gjør det, slår du det på i UEFI-innstillingene dine. På ASUS-kort setter du også **OS Type** til **Windows UEFI Mode**.

5. Sjekk at det fungerer. Hver linje skal si `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du suspenderte BitLocker, starter du i Windows og [slår det på igjen](#windows-and-bitlocker).

### Slette Secure Boot-nøkler

Velg alternativet som sletter **alle** nøkler. Ikke velg **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menynavn varierer mellom modeller, så sjekk manualen til datamaskinen din hvis du ikke finner det.

| Merke | Hvor du finner det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktiver **Custom Mode**, deretter **Delete All Keys**. La Custom Mode stå på. Hvis skjermen forblir svart ved oppstart etterpå på en stasjonær PC med et grafikkort, plugger du skjermen inn i hovedkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På noen modeller sletter ikke **Reset to Setup Mode** alle. |
| **ASUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sett **Secure Boot Mode** til **Custom**, slå av **Provision Factory Default Keys**, deretter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Reset to Setup Mode_. Svar nei hvis den tilbyr å **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, og bekreft deretter når du starter på nytt. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. La **Enforce Secure Boot** stå på. |

### Windows og BitLocker

Hvis du også bruker Windows med BitLocker, lagrer du den 48-sifrede gjenopprettingsnøkkelen din et annet sted enn på denne datamaskinen. Før du endrer noen UEFI-innstillinger, åpner du en terminal som administrator i Windows og kjører:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til å slå på BitLocker igjen, starter du Windows fra datamaskinens egen oppstartsmeny og kjører dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå av Secure Boot

1. Hvis du bruker Windows med BitLocker, [suspender den](#windows-and-bitlocker) først.
2. Start på nytt til UEFI-innstillingene dine med `systemctl reboot --firmware-setup` og sett **Secure Boot** til **Disabled**.
3. Tilbake i Omarchy kjører du:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du suspenderte BitLocker, starter du i Windows og [slår den på igjen](#windows-and-bitlocker).

### Feilsøking

| Problem | Løsning |
|---|---|
| Problemet nevner DKMS-moduler | Secure Boot kan ikke laste inn drivere datamaskinen din bygde selv. Fjern `-dkms`-pakken den navngir og den gjenværende mappen i `/var/lib/dkms`, eller erstatt den med Omarchy sin signerte versjon, som `linux-omarchy-nvidia-open` for `nvidia-open-dkms`. For Xbox-kontrollere kjører du `omarchy install gaming xbox-controllers`. Signerte drivere krever at `linux-omarchy` er din eneste kjerne, og ikke holdt tilbake fra oppdateringer. |
| TPM 2.0 mangler | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i UEFI-innstillingene dine. Hvis det er en innstilling for PCR-bank, velger du **SHA-256**. |
| IOMMU er utilgjengelig | Slå på **Intel VT-d** eller **AMD-Vi** i UEFI-innstillingene dine. |
| `iommu.passthrough=0 missing or overridden` | Kjør `sudo omarchy-boot-rebuild` og start på nytt. |
| En `immutable`-nøkkelfeil under registrering | Fastvaren din kan ha slettet bare én nøkkel. Hvis du setter opp med nye nøkler, bruker du alternativet som sletter **alle** Secure Boot-nøkler. |
| `SecureBoot=0` etter omstart | Slå på **Secure Boot** i UEFI-innstillingene dine. På ASUS-kort setter du også **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-feil | Et annet verktøy, som `sbctl sign`, signerte Omarchy sine oppstartsfiler på nytt. Kjør `sudo omarchy boot secure status` og bruk `sudo sbctl remove-file <path>` for hver sti som er oppført på `sbctl tracking`-linjen. Hvis feilen navngir kjernen, installerer du den på nytt med `sudo pacman -S linux-omarchy`. Hvis den navngir lasteren, kjører du `sudo pacman -S systemd-boot-omarchy-signed`. Deretter kjører du `sudo omarchy-boot-rebuild`. Ikke bruk `sbctl sign` på Omarchy sine filer. |
| Fabrikktilbakestilling eller gjenoppretting av snapshot nekter å kjøre | [Slå av Secure Boot](#turn-off-secure-boot) først. |

## Signeringsnøkler

Den offentlige nøkkelen for alle ISO-signaturer og Omarchy repo-pakken er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiser på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` inneholder også denne og vil bli brukt til å rulle ut eventuelle potensielle oppdateringer sømløst.

Du finner signaturen for enhver ISO-utgivelse ved å legge til `.sig` til URL-en dens, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
