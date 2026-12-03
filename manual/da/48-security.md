# Sikkerhed

Omarchy tager sikkerhed ekstremt alvorligt. Det her er ment som et operativsystem, du kan bruge til at lave _Rigtigt Arbejde_ i den _Virkelige Verden_. Hvor det at miste en bærbar computer ikke kan føre til en sikkerhedskrise. Så her er, hvad vi gør:

1. *Fuld diskkryptering er altid slået til*: Dette er det vigtigste skridt til at sikre den fysiske beskyttelse af dine data. Hvis din computer bliver væk eller stjålet, er dataene fuldt krypterede med standard LUKS (Linux Unified Key Setup).
2. *Firewall er aktiveret som standard*: Al indgående trafik blokeres som standard, med nogle få undtagelser: port 53317 til [LocalSend](https://localsend.org/); DNS-forespørgsler til computerens egen resolver på Docker bridge-adressen (172.17.0.1), accepteret fra de private adresseområder, Docker giver sine containere; og multicast DNS (port 5353), som lader printere og andre enheder på dit netværk finde hinanden og også annoncerer din computers navn der. Ud over dem beholder firewallen UFW's standardtilladelser til ping, til at få en adresse fra din router (DHCP) og til UPnP-opdagelse. Selv ssh er slået fra, indtil du slår det til via _Opsætning > Sikkerhed > SSHD_, som godkender din SSH-nøgle, slår login med adgangskode fra og først derefter åbner port 22 (med hastighedsbegrænsning mod brute force). Vi låser endda Docker-adgangen ned ved hjælp af [ufw-docker](https://github.com/chaifeng/ufw-docker)-opsætningen for at forhindre, at dine containere ved et uheld bliver eksponeret for verden.
3. *Arch har altid de nyeste opdateringer*: Arch, den underliggende distro, som Omarchy er bygget på, er en rolling distribution. Det betyder, at enhver sikkerhedssårbarhed, der bliver opdaget og rettet i en pakke, hurtigt er tilgængelig til installation med `omarchy-update`. På den måde kører du altid de nyeste og mest sikre versioner af alting.
4. *Omarchy vedligeholder sine egne pakker og sit eget mirror*: Omarchy er som standard kun afhængig af pakker fra Archs egne core/extra/multilib repositories (Arch Linux ARMs på ARM-maskiner) og sit eget Omarchy Package Repository. Du kan installere software direkte fra AUR, men basisinstallationen gør det ikke — kun nogle få valgfrie installationer, som tredjepartsbrowserne, henter fra AUR.
5. *Cloudflare beskytter os mod DDoS*: Omarchys distributionsinfrastruktur — ISO'erne, Omarchy-pakkerne, Arch-mirroret — er beskyttet bag Cloudflares formidable DDoS-skjold og hostet på deres CDN. Det giver fremragende tilgængelighed.

## Ændring af dine adgangskoder

Du har to adgangskoder på en krypteret installation: den, der låser drevet op ved opstart, og den, du logger ind og bruger `sudo` med. Opsætningen gør dem til den samme. _Opdatering > Adgangskode_ i Omarchy-menuen ændrer begge på én gang, så de bliver ved med at være den samme: den beder om den nuværende drevadgangskode, derefter den nye, ændrer drevets og indstiller derefter din loginadgangskode, så den matcher. Uden drevkryptering ændrer den kun din loginadgangskode. Hvis en ændring bliver afbrudt, så kør _Opdatering > Adgangskode_ igen: den beder om den adgangskode, der låser drevet op nu, fuldfører ændringen og indstiller din loginadgangskode til den. For at ændre adgangskoden på et andet krypteret drev skal du køre `omarchy-drive-password` i en terminal.

## Videregivelse af en maskine, du allerede har brugt

Hvis du giver din maskine videre til en anden, behøver du ikke geninstallere den. Kør _Fjern > Fabriksnulstilling_ i Omarchy-menuen, skriv `reset` for at bekræfte, indtast din drevkrypteringsadgangskode, hvis du bliver bedt om det, og genstart. Det sletter hver eneste brugerkonto og alt i `/home`, smider alle de pakker og systemændringer væk, du har lavet siden installationen, og rydder maskinens identitet — netværksforbindelser, host keys og det hele. Det, der starter op igen, er opsætningsguiden fra første opstart, klar til, at dens nye ejer kan indtaste sit eget navn og en adgangskode, som også låser drevet op, hvis det er krypteret.

Det fungerer ved at gendanne det baseline-snapshot, som installationsprogrammet tager, så det er kun tilgængeligt på maskiner, der er installeret fra Omarchy ISO'en. Og på et drev, der er installeret uden kryptering, som ældre installationsprogrammer tillod, er en nulstilling sletning snarere end en sikker sletning, så hvis dataene var følsomme, skal du i stedet lave en frisk installation.

## sudo uden adgangskode

Nogle gange vil du have `sudo` til at holde op med at spørge, oftest når en AI-agent laver et langt stykke systemarbejde for dig. _Opsætning > Sikkerhed > Sudo uden adgangskode_ spørger, hvor længe adgangen skal tillades: **15 minutter**, **1 time**, **1 dag** eller **Permanent**. Et rødt advarselsikon vises ved siden af de andre indikatorer i menulinjen, mens adgangen er aktiv. Klik på det, eller kør kommandoen igen for at slå adgangen fra. Du kan også angive dit eget antal minutter (fra 1 til 1440) med `omarchy-sudo-passwordless 30` eller bruge `omarchy-sudo-passwordless permanent`.

Tidsbegrænset adgang udløber automatisk, også umiddelbart efter genoptagelse fra en dvale, der passerede fristen. Genstart af computeren afslutter den før tid. Permanent adgang overlever genstarter og forbliver aktiveret, indtil du deaktiverer den.

Opdatering eller fjernelse af Omarchys indstillingspakke afslutter enhver midlertidig tilladelse, før dens understøttelse af udløb ændres. Hvis kommandoen rapporterer en godkendelses- eller oprydningsfejl, skal du løse den, før du prøver at aktivere en anden tilladelse; en fejl betyder ikke, at adgang uden adgangskode er inaktiv.

Vær helt klar over det her: mens det er slået til, kan alt, der kører som din bruger, gøre hvad som helst som root uden at blive spurgt. Det er hele pointen, og det er også hele risikoen.

## Login uden adgangskode

Nogle maskiner skal starte, uden at der er nogen til at indtaste diskadgangskoden: en fjernmaskine, en hjemmeserver eller en, du har givet til en agent. _Opsætning > Sikkerhed > Login uden adgangskode_ lægger en nøgle, der låser disken op, ind i boot image'et, så maskinen starter direkte til dit skrivebord, for **Næste opstart**, **Næste 3 opstarter** eller **Altid**. Opvågning fra slumring holder også op med at bede om din adgangskode. Kør den igen for at slå det fra, hvilket fjerner nøglen fra disken.

Mens det er slået til, beskytter krypteringen ikke længere maskinen mod nogen, der tager den: nøglen rejser med den. Slå det kun til, så længe du har brug for det.

## Secure Boot

Omarchy tilbyder tilvalgsbaseret UEFI Secure Boot på x86_64 med Omarchy-signerede bootloadere og kerner. Du genererer, gemmer eller roterer ikke kernel signing keys på din maskine: Omarchy signerer bootloaderen og kernen centralt, og `omarchy-boot-secure` tilmelder Omarchys offentlige Root CA sammen med Microsofts nøgler.

Før du aktiverer Secure Boot, skal du bekræfte, at din maskine opfylder disse krav:

- **x86_64 UEFI-firmware** med **TPM 2.0** og **hardware IOMMU** (Intel VT-d eller AMD-Vi) aktiveret i UEFI-indstillingerne. BIOS/legacy boot, Intel- og T2-Macs, Steam Deck, HP ZBook Ultra G3a 16 og ARM (`aarch64`) understøttes ikke i dag.
- **`systemd-boot` aktiv:** tjek med `omarchy-boot-backend`. Hvis din maskine bruger Limine, skal du først skifte med _Opdatering > Secure Bootloader_ (`omarchy-update-secure-bootloader`), som kræver to vellykkede opstarter for at fuldføre, og bekræfte `Switch: active` med `omarchy-boot-switch status`. Skiftet fjerner Limine-snapshots og kan fjerne andre OS-poster fra bootmenuen.
- **Ingen aktive DKMS-moduler:** under kernel lockdown kan lokalt byggede, usignerede DKMS-moduler ikke indlæses. Fjern alle `*-dkms`-pakker og efterladte træer under `/var/lib/dkms`, eller skift til forudbyggede Omarchy-driverpakker (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (eller eksisterende `sbctl`-nøgler):** din firmware skal lade dig rydde Secure Boot-nøgler til Setup Mode, så `omarchy-boot-secure` kan tilmelde Omarchys Root CA. Bærbare computere, hvis firmware skjuler administration af Secure Boot-nøgler (såsom mange Razer Blade-modeller), kan ikke tilmelde brugerdefinerede CA'er, før Omarchy leverer en Microsoft-signeret shim.
- **Kompromis med dvale:** kernel lockdown blokerer genoptagelse af ubekræftede dvale-images, så dvale er ikke tilgængelig, mens Secure Boot er aktiveret.

### Aktivering af Secure Boot

1. Kør `omarchy update`, og genstart, hvis der blev installeret en ny kerne.

2. Installer opsætningsværktøjet, og tjek din maskine, før du rører ved UEFI-indstillingerne:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Hvis du dual-booter Windows med **BitLocker**, skal du suspendere BitLocker i en Windows PowerShell med forhøjede rettigheder, **før** du ændrer nogen Secure Boot-nøgler eller -indstillinger (inklusive opdateringer af User Mode-nøgler), og holde din 48-cifrede BitLocker-gendannelsesnøgle klar:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Gå til UEFI Setup Mode (et engangstrin i BIOS).** Spring dette trin over, hvis du allerede administrerer nøgler med `sbctl` i User Mode, eller hvis Omarchys Root CA allerede er tilmeldt. Sikkerhedskopiér eventuelle brugerdefinerede nøgler, du vil beholde, genstart til UEFI-indstillingerne med `systemctl reboot --firmware-setup`, og ryd **alle** Secure Boot-nøgler (vælg ikke _Restore Factory Keys_, Dells _Reset All Keys_ eller _Reset BIOS Defaults_):

   | Firmware / Leverandør | Hvor du går til Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (hold _Enforce Secure Boot_ aktiveret). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Lad _Custom Mode_ være aktiveret, og undgå _Reset All Keys_. På Dell XPS-desktops med diskrete GPU'er (såsom XPS 8950/8960) skal du skifte monitoren til det integrerede skærmoutput, hvis POST går blank efter sletning af nøgler. |
   | **ThinkPad / Lenovo** | Brug den modelspecifikke mulighed under _Security > Secure Boot_, som rydder **alle** Secure Boot-nøgler. Rydning af kun `PK` kan efterlade `KEK` og `db` uforanderlige. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ eller _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (eller _Delete all Secure Boot variables_). |

5. Start tilbage i Omarchy, og aktiver Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Genstart. Mange bundkort slår automatisk Secure Boot til efter tilmelding; hvis dit lader det være slået fra, skal du åbne UEFI-indstillingerne og indstille **Secure Boot** til **Enabled**. Når du er startet tilbage i Omarchy, skal du kontrollere, at alle 14 tjek består:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Hvis du dual-booter Windows, skal du starte Windows via din firmwares bootmenu for at bekræfte, at det starter rent. Hvis BitLocker blev suspenderet i trin 3, skal du kontrollere, at `Confirm-SecureBootUEFI` returnerer `True` i en PowerShell med forhøjede rettigheder, og genoptage BitLocker, så det forsegles igen op mod den opdaterede Secure Boot-database:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Kør aldrig `sbctl sign` på Omarchys kerne eller `systemd-boot` — begge ankommer forhåndssigneret af Omarchy, og `omarchy-boot-secure` afviser lokalt gensignerede kopier.

### Deaktivering af Secure Boot

1. Hvis du dual-booter Windows med BitLocker, skal du suspendere BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`), før du ændrer UEFI Secure Boot-indstillinger eller gendanner fabriksnøgler.
2. Genstart til UEFI-firmwareindstillingerne, og indstil **Secure Boot** til **Disabled**.
3. Start tilbage i Omarchy, og kør:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` nægter, mens firmwaren stadig rapporterer Secure Boot som aktiveret, så du ikke ved et uheld kan efterlade din maskine uden at kunne starte. Når det er deaktiveret, kan du eventuelt gendanne fabriksnøgler i BIOS og derefter starte Windows for at genoptage BitLocker.

### Fejlfinding

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Fjern den angivne `*-dkms`-pakke og den efterladte mappe under `/var/lib/dkms`, eller skift til en forudbygget signeret pakke såsom `linux-omarchy-nvidia-open` eller `linux-omarchy-nvidia-580xx`, og kør derefter `sudo omarchy-boot-secure --check` igen.
- **`File is immutable: .../KEK-...` eller `db-...`:** Kun `PK` blev ryddet. Brug firmwaremuligheden, der rydder **alle** Secure Boot-nøgler, genstart, og prøv `sudo omarchy-boot-secure enable` igen.
- **`Stored kernel image has an extra signature` eller `Signed systemd-boot loader has an extra signature`:** Fjern den rapporterede sti fra sporing med `sudo sbctl remove-file <path>`, geninstaller `linux-omarchy` eller `systemd-boot-omarchy-signed`, kør `sudo omarchy-boot-rebuild`, og prøv igen.
- **`Omarchy Secure Boot is enabled` under fabriksnulstilling eller gendannelse af gammelt snapshot:** Slå Secure Boot fra i firmwaren, og kør `sudo omarchy-boot-secure disable` først.

## Signeringsnøgler

Den offentlige nøgle til alle ISO-signaturer og Omarchy repo-pakken er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bekræft på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` indeholder også denne og vil blive brugt til problemfrit at udrulle eventuelle potentielle opdateringer.

Du kan finde signaturen for enhver ISO-udgivelse ved at tilføje `.sig` til dens URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
