# Sikkerhed

Omarchy tager sikkerhed ekstremt alvorligt. Dette skal være et operativsystem, som du kan bruge til at udføre _rigtigt arbejde_ i _den virkelige verden_, hvor en mistet bærbar computer ikke kan føre til en sikkerhedskrise. Lige fra start, uden at du skal sætte noget op:

- **Den aktuelle Omarchy ISO krypterer dit system og dine filer.** Den bruger LUKS, standarden for diskkryptering på Linux. Din diskadgangskode beskytter dine filer, hvis din computer bliver væk eller stjålet. Ældre installationer kan være sat op uden kryptering.
- **Firewallen er slået til.** Al indgående trafik er blokeret undtagen det lille, et hjemmenetværk har brug for. Se [firewallen](#the-firewall).
- **Sikkerhedsrettelser ankommer hurtigt.** Arch, distributionen som Omarchy er bygget på, er en rolling distribution, så en rettelse til enhver sårbarhed er tilgængelig, så snart den er pakket. Kør `omarchy update`, og så har du den.
- **Din software kommer fra en kort liste af kilder.** Se [hvor din software kommer fra](#where-your-software-comes-from).

Resten af dette kapitel handler om det, du kan ændre: dine adgangskoder, hvornår maskinen beder om dem, hvordan du videregiver en maskine, og Secure Boot. For fingeraftryks- og FIDO2-login, se [hardwaregodkendelse](38-hardware-authentication.md).

## Ændring af dine adgangskoder

En krypteret installation har to adgangskoder: én låser drevet op ved opstart, den anden er til login og `sudo`. Opsætningen gør dem til den samme, og _Update > Password_ i Omarchy-menuen (`Super + Space`) ændrer begge sammen, så de forbliver den samme. Den beder om den aktuelle drevadgangskode, derefter den nye, ændrer drevets og indstiller derefter din loginadgangskode, så den matcher.

- På en maskine uden drevkryptering ændrer den kun din loginadgangskode.
- Hvis en ændring afbrydes, skal du køre _Update > Password_ igen. Den beder om den adgangskode, der låser drevet op nu, fuldfører ændringen og indstiller din loginadgangskode til den.
- For at ændre adgangskoden til et andet krypteret drev skal du køre `omarchy drive password` i en terminal.

## Sudo uden adgangskode

Nogle gange vil du have `sudo` til at holde op med at spørge, oftest når en AI-agent laver et langt stykke systemarbejde for dig. _Setup > Security > Passwordless Sudo_ spørger, hvor længe adgang skal tillades: **15 minutter**, **1 time**, **1 dag** eller **Permanent**. Et rødt advarselsikon vises ved siden af de andre indikatorer i den øverste bjælke, mens adgangen er aktiv. Klik på det, eller kør kommandoen igen for at slå adgangen fra. Du kan også angive dit eget antal minutter (fra 1 til 1440) med `omarchy security passwordless sudo 30` eller bruge `omarchy security passwordless sudo permanent`.

Tidsbegrænset adgang udløber automatisk, også umiddelbart efter genoptagelse fra en dvale, der passerede fristen. Genstart af computeren afslutter den før tid. Permanent adgang overlever genstarter og forbliver aktiveret, indtil du deaktiverer den.

En Omarchy-opdatering kan afslutte tidsbegrænset adgang før tid. Og hvis kommandoen rapporterer en autorisations- eller oprydningsfejl, skal du løse den, før du prøver igen: en fejl betyder ikke, at adgang uden adgangskode er slået fra.

Vær helt klar over dette: mens den er slået til, kan alt, der kører som din bruger, gøre alt som root uden at blive spurgt. Det er hele pointen, og det er også hele risikoen.

## Login uden adgangskode

Nogle maskiner skal starte, uden at nogen er til stede til at indtaste diskadgangskoden: en fjernmaskine, en hjemmeserver eller en, du har overdraget til en agent. _Setup > Security > Passwordless Login_ lægger en nøgle, der låser disken op, ind i opstartsbilledet, så maskinen starter direkte til dit skrivebord, ved **Næste opstart**, de **Næste 3 opstarter** eller **Altid**. Vågning fra dvale holder også op med at bede om din adgangskode. Kør den igen for at slå den fra, hvilket fjerner nøglen fra disken.

Mens den er slået til, beskytter krypteringen ikke længere maskinen mod en person, der tager den: nøglen rejser med den. Slå den kun til, så længe du har brug for den. (For håndfri installationer af sådanne maskiner, se [uovervågede installationer](06-unattended-installs.md).)

## SSH agent

Hvis din SSH-nøgle har en adgangsfrase, bliver du bedt om den, hver gang du bruger `ssh` eller `git push`. En SSH agent opbevarer den ulåste nøgle for dig, så du indtaster adgangsfrasen én gang. Omarchy kører ikke en fra start, men det kræver ét trin at slå den til:

1. Vælg _Setup > Security > SSH Agent_ i Omarchy-menuen.
2. Log ud og ind igen, så alle apps ved besked om den.

Første gang du bruger en nøgle med en adgangsfrase, beder en dialog om den med mulighed for at huske den i din nøglering, så du ikke bliver bedt igen.

For at slå den fra skal du vælge _Remove > Services > SSH Agent_ og logge ud og ind igen.

Hvis du bruger 1Password til dine SSH-nøgler, har du ikke brug for dette. 1Password har sin egen agent.

## Firewallen

Firewallen er slået til som standard og blokerer al indgående trafik med nogle få undtagelser:

| Tilladt ind | Hvorfor |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildeling |
| Multicast DNS (port 5353) | Lader printere og andre enheder på dit netværk finde hinanden. Den annoncerer også din computers navn der. |
| Ping, DHCP og UPnP-discovery | UFW's standardtilladelser, herunder at få en adresse fra din router |
| DNS-forespørgsler fra Docker containers | Accepteres kun på Docker bridge-adressen (172.17.0.1), computerens egen resolver, fra de private adresseområder, som Docker giver til sine containers |

To ting mere er låst ned, som du måske ville forvente var åbne:

- **SSH er slået fra**, indtil du slår det til via _Setup > Security > SSHD_, som autoriserer din SSH-nøgle, slår adgangskodelogin fra og først derefter åbner port 22 (begrænset i hastighed mod brute force).
- **Docker kan ikke ved et uheld åbne porte mod verden.** Omarchy bruger [ufw-docker](https://github.com/chaifeng/ufw-docker)-opsætningen til at forhindre, at dine containers bliver eksponeret.

## Hvor din software kommer fra

Som standard stoler Omarchy kun på pakker fra Archs egne core/extra/multilib-pakkearkiver (Arch Linux ARMs på ARM-maskiner) og sit eget Omarchy Package Repository. Du kan installere software fra AUR, men basisinstallationen gør det ikke. Kun nogle få valgfrie installationer, som tredjepartsbrowserne, henter fra AUR.

Omarchys distributionsinfrastruktur (ISO'erne, Omarchy-pakkerne, Arch-spejlet) hostes på Cloudflares CDN bag dens DDoS-beskyttelse, hvilket holder den tilgængelig. Alt er signeret, se [signeringsnøgler](#signing-keys).

## Videregivelse af en maskine, du allerede har brugt

Hvis du overdrager din maskine til en anden, behøver du ikke geninstallere den. Kør _Remove > Factory Reset_ i Omarchy-menuen, skriv `reset` for at bekræfte, indtast din drevkrypteringsadgangskode, hvis du bliver bedt om det, og genstart.

Det sletter alle brugerkonti og alt i `/home`, smider alle de pakker og systemændringer væk, som du har foretaget siden installationen, og rydder maskinens identitet: netværksforbindelser, host keys og det hele. Det, der starter op igen, er opsætningsguiden fra første opstart, klar til, at dens nye ejer kan indtaste sit eget navn og en adgangskode, som også låser drevet op, hvis det er krypteret.

Tre ting, du skal vide først:

- Den fungerer ved at gendanne basis-[snapshot](48-system-snapshots.md), som installationsprogrammet tager, så den er kun tilgængelig på maskiner, der er installeret fra Omarchy ISO'en.
- Factory reset er ikke en sikker sletning. På et ukrypteret drev sletter den dine filer, og på et krypteret drev ændrer den adgangskoden uden at kryptere det, der var der, igen. Hvis dataene var følsomme, skal du bruge drevproducentens procedure for sikker sletning, før du geninstallerer og overdrager maskinen.
- Hvis du har slået Secure Boot til, skal du [slå det fra](#turn-off-secure-boot) før nulstillingen. En maskine, der blev flyttet til systemd-boot for Secure Boot, vender tilbage til sin oprindelige bootloader, så dens næste ejer sætter Secure Boot op fra begyndelsen.

## Signeringsnøgler

Hver Omarchy ISO og pakke er signeret, så du kan kontrollere, at det, du downloadede, er det, Omarchy udgav. Den offentlige nøgle til alle ISO-signaturer og Omarchy repo-pakker er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificer på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` indeholder den også, og det er sådan, enhver fremtidig nøgleændring når frem til din maskine.

Du kan finde signaturen til enhver ISO-udgivelse ved at tilføje `.sig` til dens URL, såsom `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China-udgavens ISO'er starter i stedet med `omarchy-cn`, såsom `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din computer til at kontrollere, at bootloaderen (det lille program, der starter Omarchy) og kernen er signeret, før den starter dem, så intet, der er manipuleret med, kan indlæses ved opstart. Du har ikke brug for det til daglig brug, men nogle spil gør, såsom [Fortnite](23-gaming.md#fortnite).

Det fungerer på de fleste Intel- og AMD-pc'er og på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU og den signerede ARM64-kerne (`linux-omarchy-efi-signed`, såsom understøttede Snapdragon-bærbare). Det er ikke tilgængeligt på Macs, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eller ARM-maskiner uden TPM 2.0 eller UEFI Secure Boot-nøglestyring. ZBook har brug for en løsning til dvale, der konflikter med Secure Boot.

Den nemmeste måde at sætte det op på er _Setup > Security > Secure Boot_ i Omarchy-menuen (`Super + Space`), som fører dig gennem alt nedenfor og genåbner efter hver genstart. Hvis det menupunkt ikke er der, er Secure Boot ikke tilgængelig på denne installation. Trinene nedenfor er det samme gjort manuelt.

Flere trin sker i dine UEFI-indstillinger, firmwareopsætningsskærmen, der tidligere blev kaldt BIOS. `systemctl reboot --firmware-setup` genstarter direkte ind i den.

### Før du går i gang

Vid, hvad du opgiver:

- Dvale fungerer ikke, mens Secure Boot er slået til.
- Nogle ældre snapshots kan ikke gendannes.

Kontrollér derefter hvert af disse punkter:

- **Windows med BitLocker?** [Suspender BitLocker](#windows-and-bitlocker), før du ændrer noget i dine UEFI-indstillinger.
- **Opdateret?** Kør `omarchy update`, og genstart, hvis den beder dig om det.
- **TPM 2.0 og IOMMU slået til?** Slå **TPM 2.0**, sikkerhedschippen i din computer (ofte kaldet Intel PTT eller AMD fTPM), til i dine UEFI-indstillinger, og **IOMMU**, som afgrænser, hvad enheder kan nå i hukommelsen (Intel VT-d eller AMD-Vi).
- **Kan du rydde Secure Boot-nøglerne?** Dine UEFI-indstillinger skal tillade dig det. Nogle bærbare, såsom mange Razer Blades, gør det ikke og kan endnu ikke bruge Secure Boot.
- **Hvilken bootloader?** Kør `omarchy boot backend`. Hvis den siger `limine`, skal du bruge menuen i stedet for trinene nedenfor, fordi den først flytter din computer til systemd-boot, den bootloader, som Secure Boot har brug for. Det tager to genstarter og kan ikke fortrydes. Flytningen sletter dine ældre snapshots, og Windows kan falde ud af opstartsmenuen, så sørg for, at din computers egen opstartsmenu kan starte Windows, før du går i gang.

### Aktivér Secure Boot

1. Kontrollér, om din computer er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke udskriver noget, er du klar. Hvis den rapporterer et problem, skal du løse det (se [Fejlfinding](#troubleshooting)) og køre kontrollen igen.

2. Hvis du allerede har sat Omarchy Secure Boot op og beholdt dens nøgler, eller du administrerer dine nøgler med `sbctl`, kan du springe til trin 3. Hvis du stoler på andre tilpassede Secure Boot-nøgler, skal du stoppe her og tale med den, der administrerer de nøgler. Rydning af dem kan forhindre et andet operativsystem i at starte. Ellers skal du genstarte ind i dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, rydde alle Secure Boot-nøgler som vist i tabellen nedenfor og derefter gemme og afslutte.

3. Tilbage i Omarchy skal du registrere Secure Boot-nøglerne:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14 skal du genstarte direkte ind i UEFI-indstillinger med `systemctl reboot --firmware-setup` og indstille **Secure Boot** til **Enabled**, før du starter Omarchy. Ved første opstart umiddelbart efter **Clear All Secure Boot Keys** kan HP-firmware én gang slette nyregistrerede nøgler (også når du går direkte ind i UEFI); hvis UEFI stadig viser **Platform Key: Not Enrolled**, skal du afslutte uden at gemme, registrere én gang til og derefter aktivere **Secure Boot** i UEFI. På andre modeller skal du genstarte normalt.

4. De fleste computere slår selv Secure Boot til efter dette. Hvis din ikke gør det, skal du slå det til i dine UEFI-indstillinger. På ASUS-kort skal du også indstille **OS Type** til **Windows UEFI Mode**.

5. Kontrollér, at det fungerer. Hver linje skal sige `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du suspenderede BitLocker, skal du starte ind i Windows og [slå det til igen](#windows-and-bitlocker).

### Rydning af Secure Boot-nøgler

Vælg den indstilling, der rydder **alle** nøgler. Vælg ikke **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menunavne varierer mellem modeller, så tjek din computers manual, hvis du ikke kan finde det.

| Mærke | Hvor du finder det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivér **Custom Mode**, derefter **Delete All Keys**. Lad Custom Mode være slået til. Hvis skærmen bagefter forbliver sort ved opstart på en stationær computer med et grafikkort, skal du sætte skærmen i bundkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På nogle modeller rydder **Reset to Setup Mode** ikke dem alle. |
| **ASUS** | _Boot > Secure Boot_: indstil **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: indstil **Secure Boot Mode** til **Custom**, slå **Provision Factory Default Keys** fra, derefter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: indstil **Secure Boot Mode** til **Custom**, derefter _Key Management > Reset to Setup Mode_. Svar nej, hvis den tilbyder **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: indstil **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, og bekræft derefter, når du genstarter. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lad **Enforce Secure Boot** være slået til. |

### Windows og BitLocker

BitLocker er Windows' diskkryptering, og den kan forlange sin genoprettelsesnøgle, når opstartsopsætningen ændres. Så hvis du også bruger Windows med BitLocker, skal du suspendere den, mens du sætter Secure Boot op. (Suspendering er nok her. Installation af Omarchy ved siden af Windows er anderledes: til det skal BitLocker være [slået helt fra](04-dual-boot-install.md#bitlocker).)

Gem først din genoprettelsesnøgle på 48 cifre et andet sted end på denne computer. Åbn derefter, før du ændrer nogen UEFI-indstillinger, en terminal som administrator i Windows og kør:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til at slå BitLocker til igen, skal du starte Windows fra din computers egen opstartsmenu og køre dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Deaktivér Secure Boot

1. Hvis du bruger Windows med BitLocker, skal du [suspendere den](#windows-and-bitlocker) først.
2. Genstart ind i dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, og indstil **Secure Boot** til **Disabled**.
3. Tilbage i Omarchy skal du køre:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du suspenderede BitLocker, skal du starte ind i Windows og [slå den til igen](#windows-and-bitlocker).

### Fejlfinding

| Problem | Løsning |
|---|---|
| Kontrollen nævner DKMS modules | DKMS modules er drivere, som din computer selv har bygget, og Secure Boot kan ikke indlæse dem. Fjern den `-dkms`-pakke, den navngiver, og dens overskydende mappe i `/var/lib/dkms`, eller erstat den med Omarchys signerede version, såsom `linux-omarchy-nvidia-open` til `nvidia-open-dkms`. For Xbox-controllers skal du køre `omarchy install gaming xbox-controllers`. Signerede drivere kræver, at `linux-omarchy` er din eneste kerne og ikke holdes tilbage fra opdateringer. |
| TPM 2.0 mangler | Slå **TPM 2.0** (Intel PTT eller AMD fTPM) til i dine UEFI-indstillinger. Hvis der er en PCR bank-indstilling, skal du vælge **SHA-256**. |
| IOMMU er ikke tilgængelig | Slå **Intel VT-d** eller **AMD-Vi** til i dine UEFI-indstillinger. |
| `iommu.passthrough=0 missing or overridden` | Kør `sudo omarchy boot rebuild`, og genstart. |
| En `immutable`-nøglefejl under registrering | Din firmware kan kun have ryddet én nøgle. Hvis du sætter op med nye nøgler, skal du bruge den indstilling, der rydder **alle** Secure Boot-nøgler. |
| `SecureBoot=0` efter genstart | Slå **Secure Boot** til i dine UEFI-indstillinger. På ASUS-kort skal du også indstille **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-fejl | Et andet værktøj, såsom `sbctl sign`, har signeret Omarchys opstartsfiler igen. Kør `sudo omarchy boot secure status`, og brug `sudo sbctl remove-file <path>` for hver sti, der er angivet på linjen `sbctl tracking`. Hvis fejlen navngiver kernen, skal du geninstallere den med `sudo pacman -S linux-omarchy`. Hvis den navngiver indlæseren, skal du køre `sudo pacman -S systemd-boot-omarchy-signed`. Kør derefter `sudo omarchy boot rebuild`. Brug ikke `sbctl sign` på Omarchys filer. |
| Factory reset eller gendannelse af snapshot nægter at køre | [Deaktivér Secure Boot](#turn-off-secure-boot) først. |
