# Sikkerhet

Omarchy tar sikkerhet ekstremt alvorlig. Dette skal være et operativsystem du kan bruke til å gjøre _virkelig arbeid_ i _den virkelige verden_. Der det å miste en bærbar PC ikke kan føre til en sikkerhetskrise. Så her er hva vi gjør:

1. *Fulldiskkryptering er alltid på*: Dette er det viktigste steget for å sikre den fysiske beskyttelsen av dataene dine. Hvis datamaskinen din blir mistet eller stjålet, er dataene fullstendig kryptert med standard LUKS (Linux Unified Key Setup).
2. *Brannmuren er aktivert som standard*: All innkommende trafikk blokkeres som standard, med noen få unntak: port 53317 for [LocalSend](https://localsend.org/); DNS-forespørsler til datamaskinens egen resolver på Docker-broadressen (172.17.0.1), akseptert fra de private adresseområdene Docker gir til containerne sine; og multicast DNS (port 5353), som lar skrivere og andre enheter på nettverket ditt finne hverandre og også kunngjør datamaskinens navn der. I tillegg til disse beholder brannmuren UFWs standardtillatelser for ping, det å få en adresse fra ruteren din (DHCP), og UPnP-oppdagelse. Selv ssh er av til du slår den på via _Setup > Security > SSHD_, som autoriserer SSH-nøkkelen din, slår av passordinnlogginger og først deretter åpner port 22 (hastighetsbegrenset mot brute force). Vi låser til og med ned Docker-tilgangen ved hjelp av [ufw-docker](https://github.com/chaifeng/ufw-docker)-oppsettet for å hindre at containerne dine ved et uhell blir eksponert for verden.
3. *Arch har alltid de nyeste oppdateringene*: Arch, den underliggende distroen som Omarchy er bygget på, er en rullende distribusjon. Det betyr at enhver sikkerhetssårbarhet som oppdages og fikses i en pakke, raskt blir tilgjengelig for installasjon med `omarchy-update`. Slik kjører du alltid de nyeste og sikreste versjonene av alt.
4. *Omarchy vedlikeholder sine egne pakker og speil*: Som standard baserer Omarchy seg kun på pakker fra Arch sine egne core/extra/multilib-pakkelagre (Arch Linux ARM sine på ARM-maskiner) og sitt eget Omarchy Package Repository. Du kan installere programvare direkte fra AUR, men grunninstallasjonen gjør det ikke — bare noen få valgfrie installasjoner, som tredjepartsnettleserne, henter fra AUR.
5. *Cloudflare beskytter oss mot DDoS*: Omarchys distribusjonsinfrastruktur — ISO-ene, Omarchy-pakkene, Arch-speilet — er beskyttet bak Cloudflares formidable DDoS-skjold og ligger på deres CDN. Dette gir suveren tilgjengelighet.

## Endre passordene dine

Du har to passord på en kryptert installasjon: det som låser opp disken ved oppstart, og det du logger inn og bruker `sudo` med. Oppsettet gjør dem like. _Update > Password_ i Omarchy-menyen endrer begge samtidig, slik at de forblir like: den ber om det nåværende diskpassordet, deretter det nye, endrer diskens passord og setter deretter innloggingspassordet ditt til å matche. Uten diskkryptering endrer den bare innloggingspassordet ditt. Hvis en endring blir avbrutt, kjører du _Update > Password_ igjen: den ber om passordet som låser opp disken nå, fullfører endringen og setter innloggingspassordet ditt til det. For å endre passordet på en annen kryptert disk kjører du `omarchy-drive-password` i en terminal.

## Gi videre en maskin du allerede har brukt

Hvis du gir maskinen din videre til noen andre, trenger du ikke å installere den på nytt. Kjør _Remove > Factory Reset_ i Omarchy-menyen, skriv `reset` for å bekrefte, skriv inn diskens krypteringspassord hvis du blir bedt om det, og start på nytt. Det sletter hver eneste brukerkonto og alt i `/home`, kaster alle pakker og systemendringer du har gjort siden installasjonen, og fjerner maskinens identitet — nettverksforbindelser, vertsnøkler og alt. Det som kommer opp igjen, er oppsettsveiviseren fra første oppstart, klar til at den nye eieren kan skrive inn sitt eget navn og et passord, som også låser opp disken hvis den er kryptert.

Den fungerer ved å gjenopprette grunnlinje-øyeblikksbildet installasjonsprogrammet tar, så den er bare tilgjengelig på maskiner installert fra Omarchy ISO-en. Og på en disk installert uten kryptering, slik eldre installasjonsprogrammer tillot, er en tilbakestilling sletting snarere enn en sikker sletting, så hvis dataene var sensitive, bør du i stedet gjøre en ny installasjon.

## Passordløs sudo

Noen ganger vil du at `sudo` skal slutte å spørre, oftest når en AI-agent gjør en lang økt med systemarbeid for deg. _Setup > Security > Passwordless Sudo_ spør hvor lenge tilgangen skal tillates: **15 minutter**, **1 time**, **1 dag** eller **Permanent**. Et rødt advarselsikon vises ved siden av de andre indikatorene på menylinjen mens tilgangen er aktiv. Klikk på det eller kjør kommandoen igjen for å slå tilgangen av. Du kan også angi ditt eget antall minutter (fra 1 til 1440) med `omarchy-sudo-passwordless 30`, eller bruke `omarchy-sudo-passwordless permanent`.

Tidsbegrenset tilgang utløper automatisk, inkludert umiddelbart etter at du våkner fra en dvale som passerte fristen. Å starte datamaskinen på nytt avslutter den tidlig. Permanent tilgang overlever omstarter og forblir aktivert til du deaktiverer den.

Å oppdatere eller fjerne Omarchys innstillingspakke avslutter enhver midlertidig tildeling før støtten for utløp endres. Hvis kommandoen rapporterer en autorisasjons- eller oppryddingsfeil, må du løse den før du prøver å aktivere en ny tildeling; en feil betyr ikke at passordløs tilgang er inaktiv.

Vær klarøyd om denne: mens den er på, kan alt som kjører som brukeren din, gjøre hva som helst som root uten å bli spurt. Det er hele poenget, og det er også hele risikoen.

## Passordløs innlogging

Noen maskiner må starte uten at noen er der for å skrive inn diskpassordet: en ekstern maskin, en hjemmeserver eller en du har gitt til en agent. _Setup > Security > Passwordless Login_ legger en nøkkel som låser opp disken, inn i oppstartsbildet, slik at maskinen starter rett til skrivebordet ditt, for **Neste oppstart**, **Neste 3 oppstarter** eller **Alltid**. Å våkne fra hvilemodus slutter også å spørre om passordet ditt. Kjør den igjen for å slå den av, noe som fjerner nøkkelen fra disken.

Mens den er på, beskytter krypteringen ikke lenger maskinen mot noen som tar den: nøkkelen reiser med den. Slå den bare på så lenge du trenger den.

## Secure Boot

Secure Boot får datamaskinen din til å sjekke at oppstartslasteren og kjernen er signert før den starter dem. Noen spill trenger det, som [Fortnite](26-gaming.md#fortnite). Det fungerer på de fleste Intel- og AMD-PC-er. Mac-er, Steam Deck og HP ZBook Ultra G3a 16 er utelukket. ZBook-en trenger en omvei for hvilemodus som er i konflikt med Secure Boot.

### Før du begynner

- Hvis du også bruker Windows med BitLocker, [suspender BitLocker](#windows-and-bitlocker) før du endrer noe i UEFI-innstillingene dine.
- Kjør `omarchy update` og start på nytt hvis du blir bedt om det.
- I UEFI-innstillingene dine slår du på **TPM 2.0** (ofte kalt Intel PTT eller AMD fTPM) og **IOMMU** (Intel VT-d eller AMD-Vi).
- Kjør `omarchy-boot-backend`. Hvis den sier `limine`, bytt til systemd-boot først med _Update > Secure Bootloader_ i Omarchy-menyen (`Super + Space`), og start på nytt to ganger når du blir bedt om det. Å bytte sletter de eldre øyeblikksbildene dine, og Windows kan forsvinne fra oppstartsmenyen (du kan fortsatt starte det fra datamaskinens egen oppstartsmeny). Hvis det menyelementet ikke er der, er ikke Secure Boot tilgjengelig på denne installasjonen.
- UEFI-innstillingene dine må la deg slette Secure Boot-nøklene. Noen bærbare PC-er, som mange Razer Blades, gjør ikke det, og kan ikke bruke Secure Boot ennå.
- Dvalemodus fungerer ikke mens Secure Boot er på, og noen eldre øyeblikksbilder kan ikke gjenopprettes.

### Slå på Secure Boot

1. Sjekk om datamaskinen din er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke skriver ut noe, er du klar. Hvis den rapporterer et problem, fiks det (se [Feilsøking](#troubleshooting)) og kjør sjekken igjen.

2. Hvis du allerede har satt opp Omarchy Secure Boot og beholdt nøklene, eller du administrerer nøklene dine med `sbctl`, hopp til trinn 3. Hvis du er avhengig av andre tilpassede Secure Boot-nøkler, stopp her og sjekk med den som administrerer disse nøklene. Å slette dem kan hindre et annet operativsystem i å starte. Ellers starter du på nytt inn i UEFI-innstillingene dine med `systemctl reboot --firmware-setup`, sletter alle Secure Boot-nøkler som vist i tabellen nedenfor, og deretter lagrer og avslutter.

3. Tilbake i Omarchy slår du på Secure Boot og starter på nytt:

   ```bash
   sudo omarchy boot secure enable
   ```

4. De fleste datamaskiner slår på Secure Boot av seg selv etter dette. Hvis din ikke gjør det, slår du den på i UEFI-innstillingene dine. På ASUS-kort setter du også **OS Type** til **Windows UEFI Mode**.

5. Sjekk at det fungerer. Hver linje skal si `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du suspenderte BitLocker, start Windows og [slå den på igjen](#windows-and-bitlocker).

### Slette Secure Boot-nøkler

Velg alternativet som sletter **alle** nøkler. Ikke velg **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menynavn varierer mellom modeller, så sjekk datamaskinens håndbok hvis du ikke finner det.

| Merke | Hvor du finner det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktiver **Custom Mode**, deretter **Delete All Keys**. La Custom Mode være på. Hvis skjermen forblir svart ved oppstart etterpå på en stasjonær PC med et grafikkort, koble skjermen til hovedkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På noen modeller sletter ikke **Reset to Setup Mode** alle. |
| **ASUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sett **Secure Boot Mode** til **Custom**, slå av **Provision Factory Default Keys**, deretter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Reset to Setup Mode_. Svar nei hvis den tilbyr å **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sett **Secure Boot Mode** til **Custom**, deretter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, og bekreft deretter når du starter på nytt. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. La **Enforce Secure Boot** være på. |

### Windows and BitLocker

Hvis du også bruker Windows med BitLocker, lagrer du den 48-sifrede gjenopprettingsnøkkelen et annet sted enn på denne datamaskinen. Før du endrer noen UEFI-innstillinger, åpner du en terminal som administrator i Windows og kjører:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til å slå BitLocker på igjen, starter du Windows fra datamaskinens egen oppstartsmeny og kjører dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå av Secure Boot

1. Hvis du bruker Windows med BitLocker, [suspender den](#windows-and-bitlocker) først.
2. Start på nytt inn i UEFI-innstillingene dine med `systemctl reboot --firmware-setup` og sett **Secure Boot** til **Disabled**.
3. Tilbake i Omarchy kjører du:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du suspenderte BitLocker, start Windows og [slå den på igjen](#windows-and-bitlocker).

### Feilsøking

| Problem | Løsning |
|---|---|
| Sjekken nevner DKMS-moduler | Secure Boot kan ikke laste drivere datamaskinen din bygde selv. Fjern `-dkms`-pakken den navngir og den gjenværende mappen i `/var/lib/dkms`, eller erstatt den med Omarchys signerte versjon, for eksempel `linux-omarchy-nvidia-open` for `nvidia-open-dkms`. For Xbox-kontrollere kjører du `omarchy install gaming xbox-controllers`. Signerte drivere krever at `linux-omarchy` er den eneste kjernen din, og at den ikke holdes tilbake fra oppdateringer. |
| TPM 2.0 mangler | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i UEFI-innstillingene dine. Hvis det finnes en innstilling for PCR-bank, velg **SHA-256**. |
| IOMMU er utilgjengelig | Slå på **Intel VT-d** eller **AMD-Vi** i UEFI-innstillingene dine. |
| `iommu.passthrough=0 missing or overridden` | Kjør `sudo omarchy-boot-rebuild` og start på nytt. |
| En `immutable`-nøkkelfeil under registrering | Fastvaren din kan ha slettet bare én nøkkel. Hvis du setter opp med nye nøkler, bruk alternativet som sletter **alle** Secure Boot-nøkler. |
| `SecureBoot=0` etter omstart | Slå på **Secure Boot** i UEFI-innstillingene dine. På ASUS-kort setter du også **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-feil | Et annet verktøy, for eksempel `sbctl sign`, signerte Omarchys oppstartsfiler på nytt. Kjør `sudo omarchy boot secure status` og bruk `sudo sbctl remove-file <path>` for hver sti som er oppført på `sbctl tracking`-linjen. Hvis feilen navngir kjernen, installer den på nytt med `sudo pacman -S linux-omarchy`. Hvis den navngir lasteren, kjør `sudo pacman -S systemd-boot-omarchy-signed`. Kjør deretter `sudo omarchy-boot-rebuild`. Ikke bruk `sbctl sign` på Omarchys filer. |
| Fabrikktilbakestilling eller gjenoppretting av øyeblikksbilde nekter å kjøre | [Slå av Secure Boot](#turn-off-secure-boot) først. |

## Signeringsnøkler

Den offentlige nøkkelen for alle ISO-signaturer og Omarchy repo-pakken er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiser på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` inneholder også denne og vil bli brukt til å rulle ut eventuelle oppdateringer sømløst.

Du finner signaturen for enhver ISO-utgivelse ved å legge til `.sig` i URL-en, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
