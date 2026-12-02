# Sikkerhet

Omarchy tar sikkerhet ekstremt alvorlig. Dette skal være et operativsystem du kan bruke til å gjøre _Real Work_ i _Real World_. Der det å miste en bærbar PC ikke kan føre til en sikkerhetskrise. Så her er hva vi gjør:

1. *Full diskkryptering er alltid på*: Dette er det viktigste steget for å sikre den fysiske beskyttelsen av dataene dine. Hvis datamaskinen din blir mistet eller stjålet, er dataene fullstendig kryptert med standard LUKS (Linux Unified Key Setup).
2. *Brannmuren er aktivert som standard*: All innkommende trafikk blokkeres som standard, med noen få unntak: port 53317 for [LocalSend](https://localsend.org/); DNS-spørringer til datamaskinens egen resolver på Docker-bridge-adressen (172.17.0.1), godtatt fra de private adresseområdene Docker gir til containerne sine; og multicast DNS (port 5353), som lar skrivere og andre enheter på nettverket ditt finne hverandre og også kunngjør navnet på datamaskinen din der. I tillegg til disse beholder brannmuren UFWs standardtillatelser for ping, å hente en adresse fra ruteren din (DHCP) og UPnP-oppdagelse. Selv ssh er av til du slår det på via _Setup > Security > SSHD_, som autoriserer SSH-nøkkelen din, slår av passordinnlogginger og først deretter åpner port 22 (hastighetsbegrenset mot brute force). Vi låser til og med ned Docker-tilgang ved hjelp av [ufw-docker](https://github.com/chaifeng/ufw-docker)-oppsettet for å hindre at containerne dine utilsiktet blir eksponert for verden.
3. *Arch har alltid de nyeste oppdateringene*: Arch, den underliggende distro-en som Omarchy er bygget på, er en rullende distribusjon. Det betyr at enhver sikkerhetssårbarhet som oppdages og rettes i en pakke, raskt blir tilgjengelig for installasjon med `omarchy-update`. På den måten kjører du alltid de nyeste, sikreste versjonene av alt.
4. *Omarchy vedlikeholder sine egne pakker og speil*: Omarchy er som standard kun avhengig av pakker fra Arch sine egne core/extra/multilib-repositorier (Arch Linux ARM sine på ARM-maskiner) og sitt eget Omarchy Package Repository. Du kan installere programvare direkte fra AUR, men baseinstallasjonen gjør det ikke — bare noen få valgfrie installasjoner, som tredjepartsnettleserne, henter fra AUR.
5. *Cloudflare beskytter oss mot DDoS*: Omarchys distribusjonsinfrastruktur — ISO-ene, Omarchy-pakkene, Arch-speilet — er beskyttet bak Cloudflares formidable DDoS-skjold og hostet på deres CDN. Dette gir suveren tilgjengelighet.

## Endre passordene dine

Du har to passord på en kryptert installasjon: det som låser opp disken ved oppstart, og det du logger inn og bruker `sudo` med. Oppsettet gjør dem like. _Update > Password_ i Omarchy-menyen endrer begge samtidig, så de forblir like: det spør etter det gjeldende diskpassordet, deretter det nye, endrer diskens og setter deretter innloggingspassordet ditt så det matcher. Uten diskkryptering endrer det bare innloggingspassordet ditt. Hvis en endring blir avbrutt, kjører du _Update > Password_ igjen: det spør etter passordet som låser opp disken nå, fullfører endringen og setter innloggingspassordet ditt til det. For å endre passordet på en annen kryptert disk kjører du `omarchy-drive-password` i en terminal.

## Gi videre en maskin du allerede har brukt

Hvis du skal overlevere maskinen din til noen andre, trenger du ikke å installere den på nytt. Kjør _Remove > Factory Reset_ i Omarchy-menyen, skriv `reset` for å bekrefte, skriv inn diskkrypteringspassordet ditt hvis du blir bedt om det, og start på nytt. Det sletter hver eneste brukerkonto og alt i `/home`, kaster alle pakkene og systemendringene du har gjort siden installasjonen, og fjerner maskinens identitet — nettverksforbindelser, vertsnøkler og alt. Det som kommer tilbake, er oppsettsveiviseren fra første oppstart, klar for at den nye eieren kan skrive inn sitt eget navn og et passord, som også låser opp disken hvis den er kryptert.

Det fungerer ved å gjenopprette basissnapshotet som installasjonsprogrammet tar, så det er kun tilgjengelig på maskiner installert fra Omarchy-ISO-en. Og på en disk installert uten kryptering, slik eldre installasjonsprogrammer tillot, er en tilbakestilling sletting snarere enn en sikker sletting, så hvis dataene var sensitive, gjør du en fersk installasjon i stedet.

## Sudo uten passord

Noen ganger vil du at `sudo` skal slutte å spørre, oftest når en AI-agent gjør en lang økt med systemarbeid for deg. _Setup > Security > Passwordless Sudo_ spør hvor lenge du vil tillate tilgang: **15 minutter**, **1 time**, **1 dag** eller **permanent**. Et rødt advarselsikon vises ved siden av de andre indikatorene på menylinjen mens tilgangen er aktiv. Klikk på det eller kjør kommandoen igjen for å slå av tilgangen. Du kan også angi ditt eget antall minutter (fra 1 til 1440) med `omarchy-sudo-passwordless 30`, eller bruke `omarchy-sudo-passwordless permanent`.

Tidsbegrenset tilgang utløper automatisk, også umiddelbart etter at du fortsetter fra en hvilemodus som krysset tidsfristen. Å starte datamaskinen på nytt avslutter den tidlig. Permanent tilgang overlever omstarter og forblir aktivert til du deaktiverer den.

Å oppdatere eller fjerne Omarchys innstillingspakke avslutter enhver midlertidig tilgang før støtten for utløp endres. Hvis kommandoen rapporterer en autorisasjons- eller oppryddingsfeil, må du løse den før du prøver å aktivere en annen tilgang; en feil betyr ikke at tilgang uten passord er inaktiv.

Vær klarøyd på denne: mens den er på, kan alt som kjører som brukeren din, gjøre hva som helst som root uten å bli spurt. Det er hele poenget, og det er også hele risikoen.

## Innlogging uten passord

Noen maskiner må starte uten at noen er der til å skrive inn diskpassordet: en ekstern maskin, en hjemmeserver eller en du har overlatt til en agent. _Setup > Security > Passwordless Login_ legger en nøkkel som låser opp disken, inn i oppstartsbildet, så maskinen starter rett til skrivebordet ditt, for **neste oppstart**, **neste 3 oppstarter** eller **alltid**. Å våkne fra hvilemodus slutter også å spørre etter passordet ditt. Kjør den igjen for å slå den av, noe som fjerner nøkkelen fra disken.

Mens den er på, beskytter krypteringen ikke lenger maskinen mot noen som tar den: nøkkelen følger med den. Slå den bare på så lenge du trenger den.

## Secure Boot

Omarchy tilbyr valgfri UEFI Secure Boot på x86_64 med oppstartslastere og kjerner signert av Omarchy. Du genererer, lagrer eller roterer ikke kjernesigneringsnøkler på maskinen din: Omarchy signerer oppstartslasteren og kjernen sentralt, og `omarchy-boot-secure` registrerer Omarchys offentlige Root CA ved siden av Microsofts nøkler.

Før du aktiverer Secure Boot, må du bekrefte at maskinen din oppfyller disse kravene:

- **x86_64 UEFI-firmware** med **TPM 2.0** og **maskinvare-IOMMU** (Intel VT-d eller AMD-Vi) aktivert i UEFI-innstillingene. BIOS/legacy-oppstart, Intel- og T2-Macer, Steam Deck, HP ZBook Ultra G3a 16 og ARM (`aarch64`) støttes ikke i dag.
- **`systemd-boot` aktiv:** sjekk med `omarchy-boot-backend`. Hvis maskinen din bruker Limine, bytter du først med _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), som krever to vellykkede oppstarter for å fullføres, og bekrefter `Switch: active` med `omarchy-boot-switch status`. Å bytte fjerner Limine-snapshots og kan fjerne andre OS-oppføringer fra oppstartsmenyen.
- **Ingen aktive DKMS-moduler:** under kjernelåsing (lockdown) kan ikke lokalt bygde usignerte DKMS-moduler lastes inn. Fjern alle `*-dkms`-pakker og gjenværende trær under `/var/lib/dkms`, eller bytt til forhåndsbygde Omarchy-driverpakker (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (eller eksisterende `sbctl`-nøkler):** firmwaren din må la deg fjerne Secure Boot-nøkler til Setup Mode, slik at `omarchy-boot-secure` kan registrere Omarchys Root CA. Bærbare PC-er der firmwaren skjuler håndtering av Secure Boot-nøkler (som mange Razer Blade-modeller), kan ikke registrere egendefinerte CA-er før Omarchy leverer en Microsoft-signert shim.
- **Avveining med dvalemodus:** kjernelåsing blokkerer gjenopptakelse av ubekreftede dvalebilder, så dvalemodus er utilgjengelig mens Secure Boot er aktivert.

### Aktivere Secure Boot

1. Kjør `omarchy update` og start på nytt hvis en ny kjerne ble installert.

2. Installer oppsettsverktøyet og sjekk maskinen din før du rører UEFI-innstillingene:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Hvis du dualbooter Windows med **BitLocker**, suspenderer du BitLocker i en forhøyet Windows PowerShell **før** du endrer noen Secure Boot-nøkler eller -innstillinger (inkludert nøkkeloppdateringer i User Mode), og har den 48-sifrede BitLocker-gjenopprettingsnøkkelen din for hånden:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Gå inn i UEFI Setup Mode (ett engangstrinn i BIOS).** Hopp over dette steget hvis du allerede håndterer nøkler med `sbctl` i User Mode, eller hvis Omarchys Root CA allerede er registrert. Sikkerhetskopier eventuelle egendefinerte nøkler du vil beholde, start på nytt til UEFI-innstillingene med `systemctl reboot --firmware-setup`, og fjern **alle** Secure Boot-nøkler (ikke velg _Restore Factory Keys_, Dells _Reset All Keys_ eller _Reset BIOS Defaults_):

   | Firmware / leverandør | Hvor du går inn i Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (la _Enforce Secure Boot_ være aktivert). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. La _Custom Mode_ være aktivert og unngå _Reset All Keys_. På Dell XPS-stasjonære med diskrete GPU-er (som XPS 8950/8960) bytter du skjermen til den integrerte skjermutgangen hvis POST blir blank etter at du har slettet nøkler. |
   | **ThinkPad / Lenovo** | Bruk det modellspesifikke alternativet under _Security > Secure Boot_ som fjerner **alle** Secure Boot-nøkler. Å bare fjerne `PK` kan gjøre `KEK` og `db` uforanderlige. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, stasjonære)** | _Security_ eller _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (eller _Delete all Secure Boot variables_). |

5. Start tilbake til Omarchy og aktiver Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Start på nytt. Mange hovedkort slår på Secure Boot automatisk etter registrering; hvis ditt lar den være av, åpner du UEFI-innstillingene og setter **Secure Boot** til **Enabled**. Etter at du har startet tilbake til Omarchy, bekrefter du at alle 14 sjekkene består:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Hvis du dualbooter Windows, starter du Windows via firmware-oppstartsmenyen for å bekrefte at den starter rent. Hvis BitLocker ble suspendert i steg 3, bekrefter du at `Confirm-SecureBootUEFI` returnerer `True` i en forhøyet PowerShell, og gjenopptar BitLocker slik at den forsegles på nytt mot den oppdaterte Secure Boot-databasen:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Aldri kjør `sbctl sign` på Omarchys kjerne eller `systemd-boot` — begge kommer forhåndssignert av Omarchy, og `omarchy-boot-secure` avviser lokalt resignerte kopier.

### Deaktivere Secure Boot

1. Hvis du dualbooter Windows med BitLocker, suspenderer du BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) før du endrer UEFI Secure Boot-innstillinger eller gjenoppretter fabrikknøkler.
2. Start på nytt til UEFI-firmwareinnstillingene og sett **Secure Boot** til **Disabled**.
3. Start tilbake til Omarchy og kjør:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` nekter mens firmwaren fortsatt rapporterer at Secure Boot er aktivert, slik at du ikke ved et uhell kan la maskinen din bli ustartbar. Når den er deaktivert, kan du valgfritt gjenopprette fabrikknøkler i BIOS og deretter starte Windows for å gjenoppta BitLocker.

### Feilsøking

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Fjern den oppførte `*-dkms`-pakken og den gjenværende katalogen under `/var/lib/dkms`, eller bytt til en forhåndsbygd signert pakke som `linux-omarchy-nvidia-open` eller `linux-omarchy-nvidia-580xx`, og kjør deretter `sudo omarchy-boot-secure --check` på nytt.
- **`File is immutable: .../KEK-...` eller `db-...`:** Bare `PK` ble fjernet. Bruk firmwarealternativet som fjerner **alle** Secure Boot-nøkler, start på nytt og prøv `sudo omarchy-boot-secure enable` igjen.
- **`Stored kernel image has an extra signature` eller `Signed systemd-boot loader has an extra signature`:** Avregistrer den rapporterte banen med `sudo sbctl remove-file <path>`, installer `linux-omarchy` eller `systemd-boot-omarchy-signed` på nytt, kjør `sudo omarchy-boot-rebuild` og prøv igjen.
- **`Omarchy Secure Boot is enabled` under fabrikktilbakestilling eller gjenoppretting av gammelt snapshot:** Slå av Secure Boot i firmwaren og kjør `sudo omarchy-boot-secure disable` først.

## Signeringsnøkler

Den offentlige nøkkelen for alle ISO-signaturer og Omarchy-repo-pakken er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bekreft på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` inneholder også denne og vil bli brukt til å rulle ut eventuelle oppdateringer sømløst.

Du kan finne signaturen for enhver ISO-utgivelse ved å legge til `.sig` til URL-en dens, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
