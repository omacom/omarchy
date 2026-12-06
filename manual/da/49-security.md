# Sikkerhed

Omarchy tager sikkerhed ekstremt alvorligt. Dette skal være et operativsystem, du kan bruge til at udføre _Real Work_ i _Real World_, hvor det at miste en bærbar computer ikke kan føre til en sikkerhedsnødsituation. Lige ud af æsken, uden noget du skal sætte op:

- **Den aktuelle Omarchy ISO krypterer dit system og dine filer.** Den bruger LUKS, standarden for Linux-diskkryptering. Din diskadgangskode beskytter dine filer, hvis din computer bliver væk eller stjålet. Ældre installationer kan være sat op uden kryptering.
- **Firewallen er slået til.** Al indgående trafik er blokeret undtagen det lille, et hjemmenetværk har brug for. Se [firewallen](#the-firewall).
- **Sikkerhedsrettelser ankommer hurtigt.** Arch, distributionen Omarchy er bygget på, er en rullende distribution, så en rettelse til enhver sårbarhed er tilgængelig, så snart den er pakket. Kør `omarchy update`, og du har den.
- **Din software kommer fra en kort liste af kilder.** Se [hvor din software kommer fra](#where-your-software-comes-from).

Resten af dette kapitel handler om, hvad du kan ændre: dine adgangskoder, hvornår maskinen beder om dem, hvordan du giver en maskine videre, og Secure Boot. For fingeraftryk og FIDO2-login, se [hardwaregodkendelse](38-hardware-authentication.md).

## Ændring af dine adgangskoder

En krypteret installation har to adgangskoder: den ene låser drevet op ved opstart, den anden er til login og `sudo`. Opsætningen gør dem ens, og _Opdatering > Adgangskode_ i Omarchy-menuen (`Super + Space`) ændrer begge sammen, så de forbliver ens. Den beder om den aktuelle drevadgangskode, derefter den nye, ændrer drevets og sætter derefter din loginadgangskode, så den matcher.

- På en maskine uden drevkryptering ændrer den kun din loginadgangskode.
- Hvis en ændring bliver afbrudt, så kør _Opdatering > Adgangskode_ igen. Den beder om den adgangskode, der låser drevet op nu, fuldfører ændringen og sætter din loginadgangskode til den.
- For at ændre adgangskoden til et andet krypteret drev skal du køre `omarchy drive password` i en terminal.

## Adgangskodeløs sudo

Nogle gange vil du have `sudo` til at holde op med at spørge, oftest når en AI-agent udfører en lang strækning af systemarbejde for dig. _Opsætning > Sikkerhed > Adgangskodeløs Sudo_ spørger, hvor længe adgangen skal tillades: **15 minutter**, **1 Time**, **1 Dag** eller **Permanent**. Et rødt advarselsikon vises ved siden af de andre indikatorer i den øverste bjælke, mens adgangen er aktiv. Klik på det, eller kør kommandoen igen for at slå adgangen fra. Du kan også angive dit eget antal minutter (fra 1 til 1440) med `omarchy sudo passwordless 30` eller bruge `omarchy sudo passwordless permanent`.

Tidsbegrænset adgang udløber automatisk, også umiddelbart efter genoptagelse fra en dvale, der krydsede fristen. Genstart af computeren afslutter den tidligt. Permanent adgang overlever genstarter og forbliver aktiveret, indtil du deaktiverer den.

En Omarchy-opdatering kan afslutte tidsbegrænset adgang tidligt. Og hvis kommandoen rapporterer en fejl vedrørende autorisation eller oprydning, skal du løse den, før du prøver igen: en fejl betyder ikke, at adgangskodeløs adgang er slået fra.

Vær helt klar over dette: mens den er slået til, kan alt, der kører som din bruger, gøre alt som root uden at blive spurgt. Det er hele pointen, og det er også hele risikoen.

## Adgangskodeløs login

Nogle maskiner skal starte, uden at nogen er der til at indtaste diskadgangskoden: en fjernmaskine, en hjemmeserver eller en, du har givet til en agent. _Opsætning > Sikkerhed > Adgangskodeløst Login_ lægger en nøgle, der låser disken op, i opstartsbilledet, så maskinen starter direkte til dit skrivebord, for **Næste opstart**, **Næste 3 opstarter** eller **Altid**. Opvågning fra søvn holder også op med at bede om din adgangskode. Kør den igen for at slå den fra, hvilket fjerner nøglen fra disken.

Mens den er slået til, beskytter krypteringen ikke længere maskinen mod nogen, der tager den: nøglen rejser med den. Slå den kun til, så længe du har brug for den. (For installationer af sådanne maskiner uden tilstedeværelse, se [uovervågede installationer](06-unattended-installs.md).)

## SSH-agent

Hvis din SSH-nøgle har en adgangssætning, bliver du bedt om den, hver gang du bruger `ssh` eller `git push`. En SSH-agent holder den oplåste nøgle for dig, så du indtaster adgangssætningen én gang. Omarchy kører ikke en som standard, men det er ét skridt at slå den til:

1. Vælg _Opsætning > Sikkerhed > SSH Agent_ i Omarchy-menuen.
2. Log ud og ind igen, så hver app ved besked om den.

Første gang du bruger en nøgle med en adgangssætning, beder en dialog om den, med mulighed for at huske den i din nøglering, så du ikke bliver spurgt igen.

For at slå den fra skal du vælge _Fjern > Tjenester > SSH Agent_ og logge ud og ind igen.

Hvis du bruger 1Password til dine SSH-nøgler, har du ikke brug for dette. 1Password har sin egen agent.

## Firewallen

Firewallen er slået til som standard og blokerer al indgående trafik, med nogle få undtagelser:

| Tilladt ind | Hvorfor |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildeling |
| Multicast DNS (port 5353) | Lader printere og andre enheder på dit netværk finde hinanden. Den annoncerer også din computers navn der. |
| Ping, DHCP og UPnP-discovery | UFW's standardtilladelser, herunder at få en adresse fra din router |
| DNS-forespørgsler fra Docker-containere | Accepteres kun på Docker-bridgeadressen (172.17.0.1), computerens egen resolver, fra de private adresseområder Docker giver sine containere |

To ting mere er låst ned, som du måske ville forvente var åbne:

- **SSH er slået fra**, indtil du slår den til via _Opsætning > Sikkerhed > SSHD_, som autoriserer din SSH-nøgle, slår adgangskodelogin fra og først derefter åbner port 22 (hastighedsbegrænset mod brute force).
- **Docker kan ikke ved et uheld åbne porte mod verden.** Omarchy bruger [ufw-docker](https://github.com/chaifeng/ufw-docker)-opsætningen til at forhindre, at dine containere bliver eksponeret.

## Hvor din software kommer fra

Som standard stoler Omarchy kun på pakker fra Archs egne core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) og sit eget Omarchy Package Repository. Du kan installere software fra AUR, men basisinstallationen gør det ikke. Kun nogle få valgfri installationer, som tredjepartsbrowserne, henter fra AUR.

Omarchys distributionsinfrastruktur (ISO'erne, Omarchy-pakkerne, Arch-spejlet) hostes på Cloudflares CDN, bag dens DDoS-beskyttelse, hvilket holder den tilgængelig. Alt er signeret, se [signeringsnøgler](#signing-keys).

## At give en maskine videre, som du allerede har brugt

Hvis du giver din maskine videre til en anden, behøver du ikke at geninstallere den. Kør _Fjern > Fabriksnulstilling_ i Omarchy-menuen, skriv `reset` for at bekræfte, indtast din drevkrypteringsadgangskode, hvis du bliver bedt om det, og genstart.

Det sletter hver brugerkonto og alt i `/home`, smider alle pakker og systemændringer væk, du har foretaget siden installationen, og rydder maskinens identitet: netværksforbindelser, host keys og det hele. Det, der kommer op igen, er opsætningsguiden fra første opstart, klar til, at dens nye ejer kan indtaste sit eget navn og en adgangskode, som også låser drevet op, hvis det er krypteret.

Tre ting, du skal vide først:

- Det virker ved at gendanne basislinje-[snapshottet](48-system-snapshots.md), installationsprogrammet tager, så det er kun tilgængeligt på maskiner installeret fra Omarchy ISO'en.
- Fabriksnulstilling er ikke en sikker sletning. På et ukrypteret drev sletter den dine filer, og på et krypteret drev ændrer den adgangskoden uden at genkryptere det, der var der. Hvis dataene var følsomme, så brug drevproducentens procedure for sikker sletning, før du geninstallerer og giver maskinen videre.
- Hvis du slog Secure Boot til, så [slå det fra](#turn-off-secure-boot) før nulstillingen. En maskine, der blev flyttet til systemd-boot for Secure Boot, går tilbage til sin oprindelige bootloader, så dens næste ejer sætter Secure Boot op fra starten.

## Signeringsnøgler

Hver Omarchy ISO og pakke er signeret, så du kan kontrollere, at det, du downloadede, er det, Omarchy udgav. Den offentlige nøgle til alle ISO-signaturer og Omarchy-repo-pakker er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bekræft på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` indeholder den også og er den måde, enhver fremtidig nøgleændring når din maskine på.

Du kan finde signaturen for enhver ISO-udgivelse ved at tilføje `.sig` til dens URL, såsom `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kina-udgavens ISO'er starter i stedet med `omarchy-cn`, såsom `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din computer til at kontrollere, at bootloaderen (det lille program, der starter Omarchy) og kernen er signeret, før den starter dem, så intet, der er pillet ved, kan indlæses ved opstart. Du har ikke brug for det til daglig brug, men nogle spil gør, såsom [Fortnite](23-gaming.md#fortnite).

Det virker på de fleste Intel- og AMD-pc'er og på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU og den signerede ARM64-kerne (`linux-omarchy-efi-signed`, såsom understøttede Snapdragon-bærbare). Det er ikke tilgængeligt på Macs, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eller ARM-maskiner uden TPM 2.0 eller UEFI Secure Boot-nøglehåndtering. ZBook'en har brug for en søvn-workaround, der konflikter med Secure Boot.

Den nemmeste måde at sætte det op på er _Opsætning > Sikkerhed > Secure Boot_ i Omarchy-menuen (`Super + Space`), som guider dig gennem alt herunder og genåbner efter hver genstart. Hvis det menupunkt ikke er der, er Secure Boot ikke tilgængelig på denne installation. Trinene herunder er det samme gjort i hånden.

Flere trin foregår i dine UEFI-indstillinger, firmwareopsætningsskærmen, der plejede at blive kaldt BIOS. `systemctl reboot --firmware-setup` genstarter direkte til den.

### Inden du starter

Vid, hvad du opgiver:

- Dvale virker ikke, mens Secure Boot er slået til.
- Nogle ældre snapshots kan ikke gendannes.

Kontrollér derefter hver af disse:

- **Windows med BitLocker?** [Sæt BitLocker på pause](#windows-and-bitlocker), før du ændrer noget i dine UEFI-indstillinger.
- **Opdateret?** Kør `omarchy update`, og genstart, hvis den beder dig om det.
- **TPM 2.0 og IOMMU slået til?** Slå **TPM 2.0**, sikkerhedschippen i din computer (ofte kaldet Intel PTT eller AMD fTPM), og **IOMMU**, som afskærmer, hvad enheder kan nå i hukommelsen (Intel VT-d eller AMD-Vi), til i dine UEFI-indstillinger.
- **Kan du rydde Secure Boot-nøglerne?** Dine UEFI-indstillinger skal lade dig gøre det. Nogle bærbare, såsom mange Razer Blades, gør ikke, og kan endnu ikke bruge Secure Boot.
- **Hvilken bootloader?** Kør `omarchy boot backend`. Hvis den siger `limine`, skal du bruge menuen frem for trinene herunder, fordi den først flytter din computer til systemd-boot, den bootloader Secure Boot har brug for. Det tager to genstarter og kan ikke fortrydes. Flytningen sletter dine ældre snapshots, og Windows kan falde af opstartsmenuen, så sørg for, at din computers egen opstartsmenu kan starte Windows, før du begynder.

### Slå Secure Boot til

1. Kontrollér, om din computer er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke skriver noget, er du klar. Hvis den rapporterer et problem, så løs det (se [Fejlfinding](#troubleshooting)), og kør kontrollen igen.

2. Hvis du allerede har sat Omarchy Secure Boot op og beholdt dens nøgler, eller du håndterer dine nøgler med `sbctl`, så spring til trin 3. Hvis du stoler på andre tilpassede Secure Boot-nøgler, så stop her, og tjek med den, der håndterer de nøgler. At rydde dem kan forhindre et andet operativsystem i at starte. Ellers skal du genstarte til dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, rydde alle Secure Boot-nøgler som vist i tabellen herunder og derefter gemme og afslutte.

3. Tilbage i Omarchy skal du registrere Secure Boot-nøglerne:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14 skal du genstarte direkte til UEFI-indstillingerne med `systemctl reboot --firmware-setup` og sætte **Secure Boot** til **Enabled**, før du starter Omarchy. Ved den første opstart umiddelbart efter **Clear All Secure Boot Keys** kan HP-firmware slette nyregistrerede nøgler én gang (selv når du går direkte ind i UEFI); hvis UEFI stadig viser **Platform Key: Not Enrolled**, så afslut uden at gemme, registrer én gang mere og aktivér derefter **Secure Boot** i UEFI. På andre modeller skal du genstarte normalt.

4. De fleste computere slår selv Secure Boot til efter dette. Hvis din ikke gør, så slå det til i dine UEFI-indstillinger. På ASUS-kort skal du også sætte **OS Type** til **Windows UEFI Mode**.

5. Kontrollér, at det virker. Hver linje skal sige `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du satte BitLocker på pause, så start til Windows, og [slå det til igen](#windows-and-bitlocker).

### Rydning af Secure Boot-nøgler

Vælg valgmuligheden, der rydder **alle** nøgler. Vælg ikke **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menunavne varierer mellem modeller, så tjek din computers manual, hvis du ikke kan finde det.

| Mærke | Hvor du finder det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: slå **Custom Mode** til, derefter **Delete All Keys**. Lad Custom Mode være slået til. Hvis skærmen bagefter forbliver sort ved opstart på en stationær med et grafikkort, så sæt skærmen i bundkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På nogle modeller rydder **Reset to Setup Mode** dem ikke alle. |
| **ASUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, slå **Provision Factory Default Keys** fra, derefter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Reset to Setup Mode_. Svar nej, hvis den tilbyder at **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, og bekræft derefter, når du genstarter. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lad **Enforce Secure Boot** være slået til. |

### Windows og BitLocker

BitLocker er Windows' diskkryptering, og den kan kræve sin genoprettelsesnøgle, når opstartsopsætningen ændres. Så hvis du også bruger Windows med BitLocker, så sæt den på pause, mens du sætter Secure Boot op. (At sætte på pause er nok her. At installere Omarchy ved siden af Windows er anderledes: til det skal BitLocker [slås helt fra](04-dual-boot-install.md#bitlocker).)

Gem først din 48-cifrede genoprettelsesnøgle et andet sted end denne computer. Før du ændrer nogen UEFI-indstillinger, skal du derefter åbne en terminal som administrator i Windows og køre:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til at slå BitLocker til igen, så start Windows fra din computers egen opstartsmenu, og kør dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå Secure Boot fra

1. Hvis du bruger Windows med BitLocker, så [sæt det på pause](#windows-and-bitlocker) først.
2. Genstart til dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, og sæt **Secure Boot** til **Disabled**.
3. Tilbage i Omarchy skal du køre:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du satte BitLocker på pause, så start til Windows, og [slå det til igen](#windows-and-bitlocker).

### Fejlfinding

| Problem | Løsning |
|---|---|
| Kontrollen nævner DKMS-moduler | DKMS-moduler er drivere, din computer selv har bygget, og Secure Boot kan ikke indlæse dem. Fjern `-dkms`-pakken, den nævner, og dens efterladte mappe i `/var/lib/dkms`, eller udskift den med Omarchys signerede version, såsom `linux-omarchy-nvidia-open` til `nvidia-open-dkms`. Til Xbox-controllere skal du køre `omarchy install gaming xbox-controllers`. Signerede drivere kræver, at `linux-omarchy` er din eneste kerne og ikke holdes tilbage fra opdateringer. |
| TPM 2.0 mangler | Slå **TPM 2.0** (Intel PTT eller AMD fTPM) til i dine UEFI-indstillinger. Hvis der er en PCR bank-indstilling, så vælg **SHA-256**. |
| IOMMU er ikke tilgængelig | Slå **Intel VT-d** eller **AMD-Vi** til i dine UEFI-indstillinger. |
| `iommu.passthrough=0 missing or overridden` | Kør `sudo omarchy boot rebuild`, og genstart. |
| En `immutable`-nøglefejl under registrering | Din firmware har muligvis kun ryddet én nøgle. Hvis du sætter op med nye nøgler, så brug valgmuligheden, der rydder **alle** Secure Boot-nøgler. |
| `SecureBoot=0` efter genstart | Slå **Secure Boot** til i dine UEFI-indstillinger. På ASUS-kort skal du også sætte **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-fejl | Et andet værktøj, såsom `sbctl sign`, har signeret Omarchys opstartsfiler igen. Kør `sudo omarchy boot secure status`, og brug `sudo sbctl remove-file <path>` til hver sti, der er opført på `sbctl tracking`-linjen. Hvis fejlen nævner kernen, så geninstallér den med `sudo pacman -S linux-omarchy`. Hvis den nævner loaderen, så kør `sudo pacman -S systemd-boot-omarchy-signed`. Kør derefter `sudo omarchy boot rebuild`. Brug ikke `sbctl sign` på Omarchys filer. |
| Fabriksnulstilling eller gendannelse af snapshot nægter at køre | [Slå Secure Boot fra](#turn-off-secure-boot) først. |
