# Sikkerhed

Omarchy tager sikkerhed ekstremt alvorligt. Det her skal være et styresystem, du kan bruge til at udføre _Rigtigt Arbejde_ i den _Virkelige Verden_, hvor en mistet bærbar ikke kan føre til en sikkerhedsnødsituation. Lige fra start, uden at du skal sætte noget op:

- **Den aktuelle Omarchy ISO krypterer dit system og dine filer.** Den bruger LUKS, standardkrypteringen til Linux-diske. Din diskadgangskode beskytter dine filer, hvis din computer bliver væk eller stjålet. Ældre installationer kan være sat op uden kryptering.
- **Firewallen er slået til.** Al indgående trafik blokeres, undtagen den smule et hjemmenetværk har brug for. Se [firewallen](#the-firewall).
- **Sikkerhedsrettelser kommer hurtigt.** Arch, distributionen Omarchy er bygget på, er en rullende distribution, så en rettelse til enhver sårbarhed er tilgængelig, så snart den er pakket. Kør `omarchy update`, så har du den.
- **Din software kommer fra en kort liste af kilder.** Se [hvor din software kommer fra](#where-your-software-comes-from).

Resten af dette kapitel handler om det, du kan ændre: dine adgangskoder, hvornår maskinen beder om dem, hvordan du giver en maskine videre, og Secure Boot. For login med fingeraftryk og FIDO2, se [hardwaregodkendelse](38-hardware-authentication.md).

## Ændring af dine adgangskoder

En krypteret installation har to adgangskoder: den ene låser drevet op ved opstart, den anden er til login og `sudo`. Opsætningen gør dem ens, og _Opdater > Adgangskode_ i Omarchy-menuen (`Super + Space`) ændrer begge sammen, så de forbliver ens. Den beder om den aktuelle drevadgangskode, derefter den nye, ændrer drevets og sætter derefter din loginadgangskode, så den matcher.

- På en maskine uden drevkryptering ændrer den kun din loginadgangskode.
- Hvis en ændring afbrydes, så kør _Opdater > Adgangskode_ igen. Den beder om den adgangskode, der låser drevet op nu, fuldfører ændringen og sætter din loginadgangskode til den.
- For at ændre adgangskoden til et andet krypteret drev skal du køre `omarchy drive password` i en terminal.

## Sudo uden adgangskode

Nogle gange vil du have, at `sudo` holder op med at spørge, oftest når en AI-agent laver et langt stykke systemarbejde for dig. _Opsætning > Sikkerhed > Sudo uden adgangskode_ spørger, hvor længe adgangen skal tillades: **15 minutter**, **1 time**, **1 dag** eller **Permanent**. Et rødt advarselsikon vises ved siden af de andre indikatorer i den øverste bjælke, mens adgangen er aktiv. Klik på det, eller kør kommandoen igen for at slå adgangen fra. Du kan også angive dit eget antal minutter (fra 1 til 1440) med `omarchy sudo passwordless 30` eller bruge `omarchy sudo passwordless permanent`.

Tidsbegrænset adgang udløber automatisk, også straks efter vækning fra en dvale, der passerede fristen. Genstart af computeren afslutter den før tid. Permanent adgang overlever genstarter og forbliver aktiveret, indtil du deaktiverer den.

En Omarchy-opdatering kan afslutte tidsbegrænset adgang før tid. Og hvis kommandoen rapporterer en fejl ved autorisation eller oprydning, skal du løse den, før du prøver igen: en fejl betyder ikke, at adgang uden adgangskode er slået fra.

Vær klarøjet omkring den her: mens den er slået til, kan alt, der kører som din bruger, gøre alt som root uden at blive spurgt. Det er hele pointen, og det er også hele risikoen.

## Login uden adgangskode

Nogle maskiner skal starte, uden at nogen er der til at indtaste diskadgangskoden: en fjernmaskine, en hjemmeserver eller en, du har givet til en agent. _Opsætning > Sikkerhed > Login uden adgangskode_ lægger en nøgle, der låser disken op, ind i opstartsbilledet, så maskinen starter direkte til dit skrivebord, for **Næste opstart**, de **Næste 3 opstarter** eller **Altid**. Vækning fra søvn holder også op med at bede om din adgangskode. Kør den igen for at slå den fra, hvilket fjerner nøglen fra disken.

Mens den er slået til, beskytter krypteringen ikke længere maskinen mod en, der tager den: nøglen rejser med den. Slå den kun til, så længe du har brug for den. (For installationer af sådanne maskiner uden opsyn, se [uovervågede installationer](06-unattended-installs.md).)

## SSH-agent

Hvis din SSH-nøgle har en adgangsfrase, bliver du bedt om den, hver gang du bruger `ssh` eller `git push`. En SSH-agent holder den ulåste nøgle for dig, så du kun indtaster adgangsfrasen én gang. Omarchy kører ikke en fra start, men det kræver kun ét trin at slå den til:

1. Vælg _Opsætning > Sikkerhed > SSH Agent_ i Omarchy-menuen.
2. Log ud og ind igen, så alle apps ved besked om den.

Første gang du bruger en nøgle med en adgangsfrase, beder en dialog om den, med mulighed for at huske den i din nøglering, så du ikke bliver bedt om den igen.

For at slå den fra skal du vælge _Fjern > Tjenester > SSH Agent_ og logge ud og ind igen.

Hvis du bruger 1Password til dine SSH-nøgler, har du ikke brug for det her. 1Password har sin egen agent.

## Firewallen

Firewallen er slået til som standard og blokerer al indgående trafik, med få undtagelser:

| Tilladt ind | Hvorfor |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildeling |
| Multicast DNS (port 5353) | Lader printere og andre enheder på dit netværk finde hinanden. Den annoncerer også din computers navn der. |
| Ping, DHCP og UPnP-opdagelse | UFW's standardtilladelser, herunder at få en adresse fra din router |
| DNS-forespørgsler fra Docker-containere | Accepteres kun på Docker-bridgeadressen (172.17.0.1), computerens egen resolver, fra de private adresseområder, Docker giver sine containere |

To ting mere er låst ned, som du måske ville forvente var åbne:

- **SSH er slået fra**, indtil du slår det til via _Opsætning > Sikkerhed > SSHD_, som autoriserer din SSH-nøgle, slår adgangskodelogins fra og først derefter åbner port 22 (hastighedsbegrænset mod brute force).
- **Docker kan ikke ved et uheld åbne porte mod verden.** Omarchy bruger [ufw-docker](https://github.com/chaifeng/ufw-docker)-opsætningen til at forhindre, at dine containere bliver eksponeret.

## Hvor din software kommer fra

Som standard bruger Omarchy kun pakker fra Archs egne core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) og sit eget Omarchy Package Repository. Du kan installere software fra AUR, men basisinstallationen gør det ikke. Kun få valgfrie installationer, som tredjepartsbrowserne, henter fra AUR.

Omarchys distributionsinfrastruktur (ISO'erne, Omarchy-pakkerne, Arch-spejlet) hostes på Cloudflares CDN, bag dets DDoS-beskyttelse, som holder det tilgængeligt. Alt er signeret, se [signeringsnøgler](#signing-keys).

## Videregivelse af en maskine, du allerede har brugt

Hvis du giver din maskine videre til en anden, behøver du ikke geninstallere den. Kør _Fjern > Fabriksnulstilling_ i Omarchy-menuen, skriv `reset` for at bekræfte, indtast din drevkrypteringsadgangskode, hvis du bliver bedt om det, og genstart.

Det sletter alle brugerkonti og alt i `/home`, smider alle pakker og systemændringer, du har lavet siden installationen, væk og rydder maskinens identitet: netværksforbindelser, hostnøgler og det hele. Det, der starter op igen, er opsætningsguiden fra første opstart, klar til, at dens nye ejer kan indtaste sit eget navn og en adgangskode, som også låser drevet op, hvis det er krypteret.

Tre ting, du skal vide først:

- Det virker ved at gendanne det grundlæggende [snapshot](48-system-snapshots.md), som installationsprogrammet tager, så det er kun tilgængeligt på maskiner, der er installeret fra Omarchy ISO'en.
- Fabriksnulstilling er ikke en sikker sletning. På et ukrypteret drev sletter den dine filer, og på et krypteret drev ændrer den adgangskoden uden at genkryptere det, der var der. Hvis dataene var følsomme, skal du bruge drevproducentens procedure til sikker sletning, før du geninstallerer og giver maskinen videre.
- Hvis du har slået Secure Boot til, så [slå det fra](#turn-off-secure-boot) før nulstillingen. En maskine, der blev flyttet til systemd-boot for Secure Boot, går tilbage til sin oprindelige bootloader, så dens næste ejer sætter Secure Boot op fra starten.

## Signeringsnøgler

Alle Omarchy ISO'er og pakker er signerede, så du kan kontrollere, at det, du downloadede, er det, Omarchy udgav. Den offentlige nøgle til alle ISO-signaturer og pakker fra Omarchy-repositoriet er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificer på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` indeholder den også og er den måde, enhver fremtidig nøgleændring når din maskine på.

Du kan finde signaturen til enhver ISO-udgivelse ved at tilføje `.sig` til dens URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kina-udgavens ISO'er starter i stedet med `omarchy-cn`, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din computer til at kontrollere, at bootloaderen (det lille program, der starter Omarchy) og kernen er signerede, før den starter dem, så intet, der er manipuleret med, kan indlæses ved opstart. Du har ikke brug for det til daglig brug, men nogle spil gør, som [Fortnite](23-gaming.md#fortnite).

Det virker på de fleste Intel- og AMD-pc'er. Det er ikke tilgængeligt på ARM-maskiner (RTX Spark-bærbare, DGX Spark, Snapdragon-bærbare, Raspberry Pi), Macs, Steam Deck eller HP ZBook Ultra G3a 16. ZBook har brug for en løsning til søvn, der er i konflikt med Secure Boot.

Den nemmeste måde at sætte det op på er _Opsætning > Sikkerhed > Secure Boot_ i Omarchy-menuen (`Super + Space`), som guider dig igennem alt herunder og åbner igen efter hver genstart. Hvis det menupunkt ikke er der, er Secure Boot ikke tilgængeligt på denne installation. Trinene herunder er det samme gjort manuelt.

Flere trin foregår i dine UEFI-indstillinger, firmwareopsætningsskærmen, der før blev kaldt BIOS. `systemctl reboot --firmware-setup` genstarter direkte ind i den.

### Før du starter

Vid, hvad du giver afkald på:

- Dvale virker ikke, mens Secure Boot er slået til.
- Nogle ældre snapshots kan ikke gendannes.

Kontrollér derefter hvert af disse punkter:

- **Windows med BitLocker?** [Suspender BitLocker](#windows-and-bitlocker), før du ændrer noget i dine UEFI-indstillinger.
- **Opdateret?** Kør `omarchy update`, og genstart, hvis den beder dig om det.
- **TPM 2.0 og IOMMU slået til?** I dine UEFI-indstillinger skal du slå **TPM 2.0**, sikkerhedschippen i din computer (ofte kaldet Intel PTT eller AMD fTPM), og **IOMMU**, som afgrænser, hvad enheder kan nå i hukommelsen (Intel VT-d eller AMD-Vi), til.
- **Kan du rydde Secure Boot-nøglerne?** Dine UEFI-indstillinger skal lade dig gøre det. Nogle bærbare, som mange Razer Blades, gør ikke, og kan endnu ikke bruge Secure Boot.
- **Hvilken bootloader?** Kør `omarchy boot backend`. Hvis den siger `limine`, skal du bruge menuen i stedet for trinene herunder, fordi den først flytter din computer til systemd-boot, den bootloader Secure Boot har brug for. Det tager to genstarter og kan ikke fortrydes. Flytningen sletter dine ældre snapshots, og Windows kan falde ud af opstartsmenuen, så sørg for, at din computers egen opstartsmenu kan starte Windows, før du begynder.

### Slå Secure Boot til

1. Kontrollér, om din computer er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke skriver noget, er du klar. Hvis den rapporterer et problem, så løs det (se [Fejlfinding](#troubleshooting)), og kør kontrollen igen.

2. Hvis du allerede har sat Omarchy Secure Boot op og beholdt dens nøgler, eller du administrerer dine nøgler med `sbctl`, så spring til trin 3. Hvis du er afhængig af andre brugerdefinerede Secure Boot-nøgler, så stop her og tjek med den, der administrerer de nøgler. Rydning af dem kan forhindre et andet styresystem i at starte. Ellers genstart ind i dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, ryd alle Secure Boot-nøgler som vist i tabellen herunder, gem derefter og afslut.

3. Tilbage i Omarchy skal du slå Secure Boot til og genstarte:

   ```bash
   sudo omarchy boot secure enable
   ```

4. De fleste computere slår selv Secure Boot til efter dette. Hvis din ikke gør, så slå det til i dine UEFI-indstillinger. På ASUS-kort skal du også sætte **OS Type** til **Windows UEFI Mode**.

5. Kontrollér, at det virker. Hver linje bør sige `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du suspenderede BitLocker, så start Windows, og [slå det til igen](#windows-and-bitlocker).

### Rydning af Secure Boot-nøgler

Vælg den indstilling, der rydder **alle** nøgler. Vælg ikke **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menunavne varierer mellem modeller, så tjek din computers manual, hvis du ikke kan finde det.

| Mærke | Her finder du det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivér **Custom Mode**, derefter **Delete All Keys**. Lad Custom Mode være slået til. Hvis skærmen forbliver sort ved opstart bagefter på en stationær med et grafikkort, så sæt skærmen i bundkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På nogle modeller rydder **Reset to Setup Mode** dem ikke alle. |
| **ASUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, slå **Provision Factory Default Keys** fra, derefter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Reset to Setup Mode_. Svar nej, hvis den tilbyder **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, bekræft derefter, når du genstarter. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lad **Enforce Secure Boot** være slået til. |

### Windows og BitLocker

BitLocker er Windows' diskkryptering, og den kan kræve sin gendannelsesnøgle, når opstartsopsætningen ændres. Så hvis du også bruger Windows med BitLocker, skal du suspendere den, mens du sætter Secure Boot op. (Suspendering er nok her. Installation af Omarchy ved siden af Windows er anderledes: til det skal BitLocker være [slået helt fra](04-dual-boot-install.md#bitlocker).)

Gem først din 48-cifrede gendannelsesnøgle et andet sted end på denne computer. Før du ændrer nogen UEFI-indstillinger, skal du derefter åbne en terminal som administrator i Windows og køre:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til at slå BitLocker til igen, skal du starte Windows fra din computers egen opstartsmenu og køre dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå Secure Boot fra

1. Hvis du bruger Windows med BitLocker, så [suspender den](#windows-and-bitlocker) først.
2. Genstart ind i dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, og sæt **Secure Boot** til **Disabled**.
3. Tilbage i Omarchy skal du køre:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du suspenderede BitLocker, så start Windows, og [slå den til igen](#windows-and-bitlocker).

### Fejlfinding

| Problem | Løsning |
|---|---|
| Kontrollen nævner DKMS-moduler | DKMS-moduler er drivere, din computer selv har bygget, og Secure Boot kan ikke indlæse dem. Fjern den `-dkms`-pakke, den nævner, og dens efterladte mappe i `/var/lib/dkms`, eller erstat den med Omarchys signerede version, såsom `linux-omarchy-nvidia-open` til `nvidia-open-dkms`. For Xbox-controllere skal du køre `omarchy install gaming xbox-controllers`. Signerede drivere kræver, at `linux-omarchy` er din eneste kerne og ikke holdes tilbage fra opdateringer. |
| TPM 2.0 mangler | Slå **TPM 2.0** (Intel PTT eller AMD fTPM) til i dine UEFI-indstillinger. Hvis der er en PCR-bankindstilling, så vælg **SHA-256**. |
| IOMMU er ikke tilgængelig | Slå **Intel VT-d** eller **AMD-Vi** til i dine UEFI-indstillinger. |
| `iommu.passthrough=0 missing or overridden` | Kør `sudo omarchy boot rebuild`, og genstart. |
| En `immutable`-nøglefejl under nøgleregistrering | Din firmware har muligvis kun ryddet én nøgle. Hvis du sætter op med nye nøgler, så brug indstillingen, der rydder **alle** Secure Boot-nøgler. |
| `SecureBoot=0` efter genstart | Slå **Secure Boot** til i dine UEFI-indstillinger. På ASUS-kort skal du også sætte **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-fejl | Et andet værktøj, såsom `sbctl sign`, har signeret Omarchys opstartsfiler igen. Kør `sudo omarchy boot secure status`, og brug `sudo sbctl remove-file <path>` for hver sti, der er angivet på `sbctl tracking`-linjen. Hvis fejlen nævner kernen, så geninstaller den med `sudo pacman -S linux-omarchy`. Hvis den nævner loaderen, så kør `sudo pacman -S systemd-boot-omarchy-signed`. Kør derefter `sudo omarchy boot rebuild`. Brug ikke `sbctl sign` på Omarchys filer. |
| Fabriksnulstilling eller gendannelse af snapshot nægter at køre | [Slå Secure Boot fra](#turn-off-secure-boot) først. |
