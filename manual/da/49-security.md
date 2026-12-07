# Sikkerhed

Omarchy tager sikkerhed ekstremt alvorligt. Det her er ment som et operativsystem, du kan bruge til at udføre _Rigtigt Arbejde_ i den _Virkelige Verden_, hvor det at miste en bærbar ikke kan føre til en sikkerhedskrise. Lige fra start, uden at du skal sætte noget op:

- **Den nuværende Omarchy ISO krypterer dit system og dine filer.** Den bruger LUKS, standarden for diskkryptering på Linux. Din diskadgangskode beskytter dine filer, hvis din computer bliver væk eller stjålet. Ældre installationer kan være sat op uden kryptering.
- **Firewallen er slået til.** Al indgående trafik blokeres, undtagen det lille, en hjemmenetværk har brug for. Se [firewallen](#the-firewall).
- **Sikkerhedsrettelser kommer hurtigt.** Arch, distributionen Omarchy er bygget på, er en rullende distribution, så en rettelse til enhver sårbarhed er tilgængelig, så snart den er pakket. Kør `omarchy update`, så har du den.
- **Din software kommer fra en kort liste af kilder.** Se [hvor din software kommer fra](#where-your-software-comes-from).

Resten af dette kapitel handler om, hvad du kan ændre: dine adgangskoder, hvornår maskinen beder om dem, hvordan du giver en maskine videre, og Secure Boot. For fingeraftryk og FIDO2-login, se [hardwaregodkendelse](38-hardware-authentication.md).

## Sådan ændrer du dine adgangskoder

En krypteret installation har to adgangskoder: den ene låser drevet op ved opstart, den anden er til login og `sudo`. Opsætningen gør dem ens, og _Update > Password_ i Omarchy-menuen (`Super + Space`) ændrer begge sammen, så de forbliver ens. Den beder om den nuværende diskadgangskode, derefter den nye, ændrer drevets, og sætter derefter din loginadgangskode til at matche.

- På en maskine uden drevkryptering ændrer den kun din loginadgangskode.
- Hvis en ændring bliver afbrudt, så kør _Update > Password_ igen. Den beder om den adgangskode, der låser drevet op nu, fuldfører ændringen og sætter din loginadgangskode til den.
- For at ændre adgangskoden på et andet krypteret drev, kør `omarchy drive password` i en terminal.

## Sudo uden adgangskode

Nogle gange vil du have `sudo` til at holde op med at spørge, oftest når en AI-agent udfører et langt stykke systemarbejde for dig. _Setup > Security > Passwordless Sudo_ spørger, hvor længe adgangen skal tillades: **15 minutter**, **1 time**, **1 dag** eller **Permanent**. Et rødt advarselsikon vises ved siden af de andre indikatorer i toplinjen, mens adgangen er aktiv. Klik på det eller kør kommandoen igen for at slå adgangen fra. Du kan også angive dit eget antal minutter (fra 1 til 1440) med `omarchy security passwordless sudo 30`, eller bruge `omarchy security passwordless sudo permanent`.

Tidsbegrænset adgang udløber automatisk, også umiddelbart efter genoptagelse fra en dvale, der passerede fristen. Genstart af computeren afslutter den før tid. Permanent adgang overlever genstarter og forbliver aktiveret, indtil du deaktiverer den.

En Omarchy-opdatering kan afslutte tidsbegrænset adgang før tid. Og hvis kommandoen rapporterer en godkendelses- eller oprydningsfejl, så løs den, før du prøver igen: en fejl betyder ikke, at adgang uden adgangskode er slået fra.

Vær klarøjet omkring det her: mens den er slået til, kan alt, der kører som din bruger, gøre alt som root uden at blive spurgt. Det er hele pointen, og det er også hele risikoen.

## Login uden adgangskode

Nogle maskiner skal starte, uden at nogen er der til at indtaste diskadgangskoden: en fjernmaskine, en hjemmeserver eller en, du har overladt til en agent. _Setup > Security > Passwordless Login_ lægger en nøgle, der låser disken op, ind i bootbilledet, så maskinen starter direkte til dit skrivebord, for **Næste opstart**, de **Næste 3 opstarter** eller **Altid**. Opvågning fra dvale holder også op med at bede om din adgangskode. Kør den igen for at slå den fra, hvilket fjerner nøglen fra disken.

Mens den er slået til, beskytter krypteringen ikke længere maskinen mod nogen, der tager den: nøglen rejser med den. Slå den kun til, så længe du har brug for den. (For installation uden opsyn af sådanne maskiner, se [installation uden opsyn](06-unattended-installs.md).)

## SSH-agent

Hvis din SSH-nøgle har en adgangsfrase, bliver du bedt om den, hver gang du bruger `ssh` eller `git push`. En SSH-agent holder den ulåste nøgle for dig, så du kun indtaster adgangsfrasen én gang. Omarchy kører ikke en fra start, men det tager ét trin at slå den til:

1. Vælg _Setup > Security > SSH Agent_ i Omarchy-menuen.
2. Log ud og ind igen, så alle apps ved besked om den.

Første gang du bruger en nøgle med en adgangsfrase, beder en dialog om den, med mulighed for at huske den i din nøglering, så du ikke bliver spurgt igen.

For at slå den fra, vælg _Remove > Services > SSH Agent_, og log ud og ind igen.

Hvis du bruger 1Password til dine SSH-nøgler, har du ikke brug for den her. 1Password har sin egen agent.

## Firewallen

Firewallen er slået til som standard og blokerer al indgående trafik, med få undtagelser:

| Tilladt ind | Hvorfor |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildeling |
| Multicast DNS (port 5353) | Lader printere og andre enheder på dit netværk finde hinanden. Den annoncerer også din computers navn der. |
| Ping, DHCP, and UPnP discovery | UFW's standardtilladelser, herunder at få en adresse fra din router |
| DNS queries from Docker containers | Accepteres kun på Docker-broadressen (172.17.0.1), computerens egen resolver, fra de private adresseområder, Docker giver sine containere |

To ting mere er låst, som du måske forventede var åbne:

- **SSH er slået fra**, indtil du slår det til via _Setup > Security > SSHD_, som godkender din SSH-nøgle, slår adgangskodelogin fra, og først derefter åbner port 22 (hastighedsbegrænset mod brute force).
- **Docker kan ikke åbne porte til verden ved et uheld.** Omarchy bruger [ufw-docker](https://github.com/chaifeng/ufw-docker)-opsætningen til at forhindre, at dine containere bliver eksponeret.

## Hvor din software kommer fra

Som standard er Omarchy kun afhængig af pakker fra Archs egne core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) og sit eget Omarchy Package Repository. Du kan installere software fra AUR, men basisinstallationen gør ikke. Kun få valgfrie installationer, som tredjepartsbrowserne, henter fra AUR.

Omarchys distributionsinfrastruktur (ISO'erne, Omarchy-pakkerne, Arch-spejlet) hostes på Cloudflares CDN, bag dets DDoS-beskyttelse, som holder det tilgængeligt. Alt er signeret, se [signeringsnøgler](#signing-keys).

## Sådan giver du en maskine videre, som du allerede har brugt

Hvis du giver din maskine videre til en anden, behøver du ikke geninstallere den. Kør _Remove > Factory Reset_ i Omarchy-menuen, skriv `reset` for at bekræfte, indtast din drevkrypteringsadgangskode, hvis du bliver bedt om det, og genstart.

Det sletter hver brugerkonto og alt i `/home`, smider alle pakker og systemændringer væk, som du har lavet siden installationen, og rydder maskinens identitet: netværksforbindelser, hostnøgler og det hele. Det, der starter op igen, er opsætningsguiden fra første opstart, klar til, at dens nye ejer indtaster sit eget navn og en adgangskode, som også låser drevet op, hvis det er krypteret.

Tre ting, du skal vide først:

- Den virker ved at gendanne det basis-[snapshot](48-system-snapshots.md), installationsprogrammet tager, så den kun er tilgængelig på maskiner installeret fra Omarchy ISO'en.
- Fabriksnulstilling er ikke en sikker sletning. På et ukrypteret drev sletter den dine filer, og på et krypteret ændrer den adgangskoden uden at genkryptere det, der var der. Hvis dataene var følsomme, så brug drevproducentens procedure til sikker sletning, før du geninstallerer og giver maskinen videre.
- Hvis du har slået Secure Boot til, så [slå det fra](#turn-off-secure-boot) før nulstillingen. En maskine, der blev flyttet til systemd-boot for Secure Boot, går tilbage til sin oprindelige bootloader, så dens næste ejer sætter Secure Boot op fra begyndelsen.

## Signeringsnøgler

Hver Omarchy ISO og pakke er signeret, så du kan kontrollere, at det, du downloadede, er det, Omarchy udgav. Den offentlige nøgle til alle ISO-signaturer og Omarchy-repo-pakker er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bekræft på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` indeholder den også, og det er sådan, enhver fremtidig nøgleændring når din maskine.

Du kan finde signaturen for enhver ISO-udgivelse ved at tilføje `.sig` til dens URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kina-udgavens ISO'er starter med `omarchy-cn` i stedet, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din computer til at kontrollere, at bootloaderen (det lille program, der starter Omarchy) og kernen er signerede, før den starter dem, så intet, der er pillet ved, kan indlæses ved opstart. Du har ikke brug for det til hverdagsbrug, men nogle spil gør, som [Fortnite](23-gaming.md#fortnite).

Det virker på de fleste Intel- og AMD-PC'er og på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU og den signerede ARM64-kerne (`linux-omarchy-efi-signed`, såsom understøttede Snapdragon-bærbare). Det er ikke tilgængeligt på Macs, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eller ARM-maskiner uden TPM 2.0 eller UEFI Secure Boot-nøglehåndtering. ZBook'en har brug for en dvale-workaround, der konflikter med Secure Boot.

Den nemmeste måde at sætte det op på er _Setup > Security > Secure Boot_ i Omarchy-menuen (`Super + Space`), som guider dig gennem alt herunder og genåbner efter hver genstart. Hvis det menupunkt ikke er der, er Secure Boot ikke tilgængelig på denne installation. Trinene herunder er det samme gjort manuelt.

Flere trin foregår i dine UEFI-indstillinger, firmwareopsætningsskærmen, der plejede at hedde BIOS. `systemctl reboot --firmware-setup` genstarter direkte ind i den.

### Før du starter

Vid, hvad du opgiver:

- Dvale virker ikke, mens Secure Boot er slået til.
- Nogle ældre snapshots kan ikke gendannes.

Kontrollér derefter hvert af disse:

- **Windows med BitLocker?** [Suspender BitLocker](#windows-and-bitlocker), før du ændrer noget i dine UEFI-indstillinger.
- **Opdateret?** Kør `omarchy update` og genstart, hvis den beder dig om det.
- **TPM 2.0 og IOMMU slået til?** I dine UEFI-indstillinger, slå **TPM 2.0** til, sikkerhedschippen i din computer (ofte kaldet Intel PTT eller AMD fTPM), og **IOMMU**, som afgrænser, hvad enheder kan nå i hukommelsen (Intel VT-d eller AMD-Vi).
- **Kan du rydde Secure Boot-nøglerne?** Dine UEFI-indstillinger skal lade dig gøre det. Nogle bærbare, som mange Razer Blades, gør ikke, og kan endnu ikke bruge Secure Boot.
- **Stadig på Limine med en MBR-disk?** Før Omarchy kan skifte til systemd-boot for Secure Boot, skal disken, der holder din EFI-systempartition, bruge GPT. Skiftet stopper, før det laver ændringer, hvis det finder MBR (`dos`).
- **Hvilken bootloader?** Kør `omarchy boot backend`. Hvis den siger `limine`, skal du bruge menuen frem for trinene herunder, fordi den først flytter din computer til systemd-boot, bootloaderen Secure Boot har brug for. Det tager to genstarter og kan ikke fortrydes. Flytningen sletter dine ældre snapshots, og Windows kan falde ud af bootmenuen, så sørg for, at din computers egen bootmenu kan starte Windows, før du begynder.

### Slå Secure Boot til

1. Kontrollér, om din computer er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke udskriver noget, er du klar. Hvis den rapporterer et problem, så løs det (se [Fejlfinding](#troubleshooting)) og kør kontrollen igen.

2. Hvis du allerede har sat Omarchy Secure Boot op og beholdt dens nøgler, eller du håndterer dine nøgler med `sbctl`, så spring til trin 3. Hvis du er afhængig af andre brugerdefinerede Secure Boot-nøgler, så stop her og tjek med den, der håndterer de nøgler. Rydning af dem kan forhindre et andet operativsystem i at starte. Ellers genstart ind i dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, ryd alle Secure Boot-nøgler som vist i tabellen herunder, gem derefter og afslut.

3. Tilbage i Omarchy, tilmeld Secure Boot-nøglerne:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14, genstart direkte ind i UEFI-indstillinger med `systemctl reboot --firmware-setup` og sæt **Secure Boot** til **Enabled**, før du starter Omarchy. Ved første opstart umiddelbart efter **Clear All Secure Boot Keys** kan HP-firmware slette nytilmeldte nøgler én gang (selv når du går direkte ind i UEFI); hvis UEFI stadig viser **Platform Key: Not Enrolled**, så afslut uden at gemme, tilmeld én gang til, og aktivér derefter **Secure Boot** i UEFI. På andre modeller, genstart normalt.

4. De fleste computere slår selv Secure Boot til efter dette. Hvis din ikke gør, så slå det til i dine UEFI-indstillinger. På ASUS-kort, sæt også **OS Type** til **Windows UEFI Mode**.

5. Kontrollér, at det virker. Hver linje skal sige `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du suspenderede BitLocker, så start Windows og [slå det til igen](#windows-and-bitlocker).

### Rydning af Secure Boot-nøgler

Vælg den mulighed, der rydder **alle** nøgler. Vælg ikke **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menunavne varierer mellem modeller, så tjek din computers manual, hvis du ikke kan finde den.

| Mærke | Hvor du finder den |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivér **Custom Mode**, derefter **Delete All Keys**. Lad Custom Mode være slået til. Hvis skærmen forbliver sort ved opstart bagefter på en stationær med et grafikkort, så sæt skærmen i bundkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På nogle modeller rydder **Reset to Setup Mode** ikke dem alle. |
| **ASUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, slå **Provision Factory Default Keys** fra, derefter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Reset to Setup Mode_. Svar nej, hvis den tilbyder at **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, bekræft derefter, når du genstarter. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lad **Enforce Secure Boot** være slået til. |

### Windows og BitLocker

BitLocker er Windows' diskkryptering, og den kan kræve sin genoprettelsesnøgle, når bootopsætningen ændrer sig. Så hvis du også bruger Windows med BitLocker, så suspender den, mens du sætter Secure Boot op. (Suspendering er nok her. Installation af Omarchy ved siden af Windows er anderledes: til det skal BitLocker være [slået helt fra](04-dual-boot-install.md#bitlocker).)

Først, gem din 48-cifrede genoprettelsesnøgle et andet sted end på denne computer. Derefter, før du ændrer nogen UEFI-indstillinger, åbn en terminal som administrator i Windows og kør:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til at slå BitLocker til igen, start Windows fra din computers egen bootmenu og kør dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå Secure Boot fra

1. Hvis du bruger Windows med BitLocker, så [suspender den](#windows-and-bitlocker) først.
2. Genstart ind i dine UEFI-indstillinger med `systemctl reboot --firmware-setup` og sæt **Secure Boot** til **Disabled**.
3. Tilbage i Omarchy, kør:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du suspenderede BitLocker, så start Windows og [slå det til igen](#windows-and-bitlocker).

### Fejlfinding

| Problem | Løsning |
|---|---|
| Kontrollen nævner DKMS-moduler | DKMS-moduler er drivere, din computer selv har bygget, og Secure Boot kan ikke indlæse dem. Fjern `-dkms`-pakken, den nævner, og dens efterladte mappe i `/var/lib/dkms`, eller erstat den med Omarchys signerede version, såsom `linux-omarchy-nvidia-open` til `nvidia-open-dkms`. Til Xbox-controllere, kør `omarchy install gaming xbox-controllers`. Signerede drivere kræver, at `linux-omarchy` er din eneste kerne, og at den ikke holdes tilbage fra opdateringer. |
| TPM 2.0 mangler | Slå **TPM 2.0** (Intel PTT eller AMD fTPM) til i dine UEFI-indstillinger. Hvis der er en PCR-bankindstilling, så vælg **SHA-256**. |
| IOMMU er utilgængelig | Slå **Intel VT-d** eller **AMD-Vi** til i dine UEFI-indstillinger. |
| `iommu.passthrough=0 missing or overridden` | Kør `sudo omarchy boot rebuild` og genstart. |
| En `immutable`-nøglefejl under tilmelding | Din firmware har måske kun ryddet én nøgle. Hvis du sætter op med nye nøgler, så brug muligheden, der rydder **alle** Secure Boot-nøgler. |
| `SecureBoot=0` efter genstart | Slå **Secure Boot** til i dine UEFI-indstillinger. På ASUS-kort, sæt også **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-fejl | Et andet værktøj, såsom `sbctl sign`, har gensigneret Omarchys bootfiler. Kør `sudo omarchy boot secure status` og brug `sudo sbctl remove-file <path>` for hver sti, der er angivet på `sbctl tracking`-linjen. Hvis fejlen nævner kernen, så geninstaller den med `sudo pacman -S linux-omarchy`. Hvis den nævner loaderen, så kør `sudo pacman -S systemd-boot-omarchy-signed`. Kør derefter `sudo omarchy boot rebuild`. Brug ikke `sbctl sign` på Omarchys filer. |
| Fabriksnulstilling eller snapshotgendannelse nægter at køre | [Slå Secure Boot fra](#turn-off-secure-boot) først. |
