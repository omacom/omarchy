# Sikkerhed

Omarchy tager sikkerhed ekstremt alvorligt. Det her skal være et operativsystem, du kan bruge til at udføre _Rigtigt Arbejde_ i den _Virkelige Verden_. Hvor det at miste en bærbar ikke kan føre til en sikkerhedsnødsituation. Så her er, hvad vi gør:

1. *Fuld diskkryptering er altid slået til*: Det er det vigtigste skridt til at sikre den fysiske beskyttelse af dine data. Hvis din computer bliver væk eller stjålet, er dataene fuldt krypterede med standard LUKS (Linux Unified Key Setup).
2. *Firewallen er aktiveret som standard*: Al indgående trafik blokeres som standard, med få undtagelser: port 53317 til [LocalSend](https://localsend.org/); DNS-forespørgsler til computerens egen resolver på Docker bridge-adressen (172.17.0.1), accepteret fra de private adresseområder, Docker giver sine containere; og multicast DNS (port 5353), som lader printere og andre enheder på dit netværk finde hinanden og også annoncerer din computers navn der. Oven i dem beholder firewallen UFW's standardtilladelser til ping, til at få en adresse fra din router (DHCP) og til UPnP-discovery. Selv ssh er slået fra, indtil du slår det til via _Opsætning > Sikkerhed > SSHD_, som autoriserer din SSH-nøgle, slår adgangskodelogin fra og først derefter åbner port 22 (hastighedsbegrænset mod brute force). Vi låser endda Docker-adgang ned ved hjælp af [ufw-docker](https://github.com/chaifeng/ufw-docker)-opsætningen for at forhindre, at dine containere ved et uheld bliver eksponeret mod verden.
3. *Arch har altid de nyeste opdateringer*: Arch, den underliggende distro, som Omarchy er bygget på, er en rolling distribution. Det betyder, at enhver sikkerhedssårbarhed, der bliver opdaget og rettet i en pakke, hurtigt er tilgængelig til installation med `omarchy-update`. På den måde kører du altid de nyeste og mest sikre versioner af alt.
4. *Omarchy vedligeholder sine egne pakker og spejl*: Omarchy er som standard kun afhængig af pakker fra Archs egne core/extra/multilib-repositories (Arch Linux ARMs på ARM-maskiner) og sit eget Omarchy Package Repository. Du kan installere software direkte fra AUR, men basisinstallationen gør det ikke — kun nogle få valgfrie installationer, som tredjepartsbrowserne, henter fra AUR.
5. *Cloudflare beskytter os mod DDoS*: Omarchys distributionsinfrastruktur — ISO'erne, Omarchy-pakkerne, Arch-spejlet — er beskyttet bag Cloudflares formidable DDoS-skjold og hostet på deres CDN. Det giver fremragende tilgængelighed.

## Ændring af dine adgangskoder

Du har to adgangskoder på en krypteret installation: den, der låser drevet op ved opstart, og den, du logger ind og bruger `sudo` med. Opsætningen gør dem til den samme. _Opdater > Adgangskode_ i Omarchy-menuen ændrer begge på én gang, så de forbliver ens: den beder om den nuværende adgangskode til drevet, derefter den nye, ændrer drevets og sætter derefter din loginadgangskode, så den matcher. Uden drevkryptering ændrer den kun din loginadgangskode. Hvis en ændring bliver afbrudt, så kør _Opdater > Adgangskode_ igen: den beder om den adgangskode, der låser drevet op nu, fuldfører ændringen og sætter din loginadgangskode til den. Hvis du vil ændre adgangskoden til et andet krypteret drev, så kør `omarchy-drive-password` i en terminal.

## At give en maskine videre, som du allerede har brugt

Hvis du overdrager din maskine til en anden, behøver du ikke geninstallere den. Kør _Fjern > Fabriksnulstilling_ i Omarchy-menuen, skriv `reset` for at bekræfte, indtast din adgangskode til drevkryptering, hvis du bliver bedt om det, og genstart. Det sletter hver eneste brugerkonto og alt i `/home`, smider alle de pakker og systemændringer væk, du har lavet siden installationen, og rydder maskinens identitet — netværksforbindelser, host keys og alt. Det, der starter op igen, er opsætningsguiden fra første opstart, klar til, at dens nye ejer kan indtaste sit eget navn og en adgangskode, som også låser drevet op, hvis det er krypteret.

Det fungerer ved at gendanne det baseline-snapshot, som installeren tager, så det er kun tilgængeligt på maskiner installeret fra Omarchy ISO'en. Og på et drev installeret uden kryptering, som ældre installere tillod, er en nulstilling sletning snarere end en sikker sletning, så hvis dataene var følsomme, så lav en frisk installation i stedet.

## Sudo uden adgangskode

Nogle gange vil du have `sudo` til at holde op med at spørge, oftest når en AI-agent laver et langt stræk systemarbejde for dig. _Opsætning > Sikkerhed > Sudo uden adgangskode_ spørger, hvor længe adgangen skal tillades: **15 minutter**, **1 time**, **1 dag** eller **Permanent**. Et rødt advarselsikon vises ved siden af de andre indikatorer i menulinjen, mens adgangen er aktiv. Klik på det eller kør kommandoen igen for at slå adgangen fra. Du kan også angive dit eget antal minutter (fra 1 til 1440) med `omarchy-sudo-passwordless 30` eller bruge `omarchy-sudo-passwordless permanent`.

Tidsbegrænset adgang udløber automatisk, også umiddelbart efter genoptagelse fra en dvale, der krydsede deadline. Genstart af computeren afslutter den før tid. Permanent adgang overlever genstarter og forbliver aktiveret, indtil du deaktiverer den.

Opdatering eller fjernelse af Omarchys indstillingspakke afslutter enhver midlertidig tildeling, før dens udløbsunderstøttelse ændres. Hvis kommandoen rapporterer en autorisations- eller oprydningsfejl, så løs den, før du prøver at aktivere en anden tildeling; en fejl betyder ikke, at adgang uden adgangskode er inaktiv.

Vær klarøjet omkring den her: mens den er slået til, kan alt, der kører som din bruger, gøre alt som root uden at blive spurgt. Det er hele pointen, og det er også hele risikoen.

## Login uden adgangskode

Nogle maskiner skal starte, uden at nogen er der til at skrive adgangskoden til disken: en fjernmaskine, en hjemmeserver eller en, du har overdraget til en agent. _Opsætning > Sikkerhed > Login uden adgangskode_ lægger en nøgle, der låser disken op, ind i opstartsbilledet, så maskinen starter direkte til dit skrivebord, for **Næste opstart**, **Næste 3 opstarter** eller **Altid**. Opvågning fra søvn holder også op med at bede om din adgangskode. Kør den igen for at slå den fra, hvilket fjerner nøglen fra disken.

Mens den er slået til, beskytter krypteringen ikke længere maskinen mod nogen, der tager den: nøglen rejser med den. Slå den kun til, så længe du har brug for den.

## Secure Boot

Secure Boot får din computer til at kontrollere, at bootloaderen og kernen er signerede, før den starter dem. Nogle spil har brug for det, som [Fortnite](26-gaming.md#fortnite). Det virker på de fleste Intel- og AMD-PC'er. Macs, Steam Deck og HP ZBook Ultra G3a 16 er udelukket. ZBook har brug for en løsning til søvn, som er i konflikt med Secure Boot.

### Før du går i gang

- Hvis du også bruger Windows med BitLocker, så [suspender BitLocker](#windows-and-bitlocker), før du ændrer noget i dine UEFI-indstillinger.
- Kør `omarchy update`, og genstart, hvis den beder dig om det.
- Slå **TPM 2.0** (ofte kaldet Intel PTT eller AMD fTPM) og **IOMMU** (Intel VT-d eller AMD-Vi) til i dine UEFI-indstillinger.
- Dine UEFI-indstillinger skal lade dig rydde Secure Boot-nøglerne. Nogle bærbare, som mange Razer Blades, gør ikke, og kan endnu ikke bruge Secure Boot.
- Kør `omarchy-boot-backend`. Hvis den siger `limine`, så brug _Opsætning > Sikkerhed > Secure Boot_ i Omarchy-menuen (`Super + Space`) i stedet for trinene nedenfor. Den flytter først din computer til systemd-boot, den bootloader Secure Boot har brug for, hvilket tager to genstarter og ikke kan fortrydes, og går derefter med dig igennem at slå Secure Boot til. Flytningen sletter dine ældre snapshots, og Windows kan falde af opstartsmenuen, så sørg for, at din computers egen opstartsmenu kan starte Windows, før du går i gang. Hvis det menupunkt ikke er der, er Secure Boot ikke tilgængelig på denne installation.
- Dvale virker ikke, mens Secure Boot er slået til, og nogle ældre snapshots kan ikke gendannes.

### Slå Secure Boot til

1. Kontrollér, om din computer er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke skriver noget, er du klar. Hvis den rapporterer et problem, så løs det (se [Fejlfinding](#troubleshooting)), og kør kontrollen igen.

2. Hvis du allerede har sat Omarchy Secure Boot op og beholdt dens nøgler, eller du administrerer dine nøgler med `sbctl`, så spring til trin 3. Hvis du er afhængig af andre brugerdefinerede Secure Boot-nøgler, så stop her og tjek med den, der administrerer de nøgler. At rydde dem kan forhindre et andet operativsystem i at starte. Ellers genstart ind i dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, ryd alle Secure Boot-nøgler som vist i tabellen nedenfor, og gem derefter og afslut.

3. Tilbage i Omarchy, slå Secure Boot til og genstart:

   ```bash
   sudo omarchy boot secure enable
   ```

4. De fleste computere slår selv Secure Boot til efter det her. Hvis din ikke gør, så slå det til i dine UEFI-indstillinger. På ASUS-kort skal du også sætte **OS Type** til **Windows UEFI Mode**.

5. Kontrollér, at det virker. Hver linje bør sige `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du suspenderede BitLocker, så start Windows og [slå det til igen](#windows-and-bitlocker).

### Rydning af Secure Boot-nøgler

Vælg den mulighed, der rydder **alle** nøgler. Vælg ikke **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menunavne varierer mellem modeller, så tjek din computers manual, hvis du ikke kan finde det.

| Mærke | Her finder du det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktiver **Custom Mode**, derefter **Delete All Keys**. Lad Custom Mode være slået til. Hvis skærmen forbliver sort ved opstart bagefter på en stationær med et grafikkort, så sæt skærmen i bundkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På nogle modeller rydder **Reset to Setup Mode** dem ikke alle. |
| **ASUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, slå **Provision Factory Default Keys** fra, derefter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Reset to Setup Mode_. Svar nej, hvis den tilbyder at **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, bekræft derefter, når du genstarter. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lad **Enforce Secure Boot** være slået til. |

### Windows og BitLocker

Hvis du også bruger Windows med BitLocker, så gem din 48-cifrede gendannelsesnøgle et andet sted end på denne computer. Før du ændrer nogen UEFI-indstillinger, så åbn en terminal som administrator i Windows og kør:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til at slå BitLocker til igen, så start Windows fra din computers egen opstartsmenu og kør dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå Secure Boot fra

1. Hvis du bruger Windows med BitLocker, så [suspender det](#windows-and-bitlocker) først.
2. Genstart ind i dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, og sæt **Secure Boot** til **Disabled**.
3. Tilbage i Omarchy, kør:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du suspenderede BitLocker, så start Windows og [slå det til igen](#windows-and-bitlocker).

### Fejlfinding

| Problem | Løsning |
|---|---|
| Kontrollen nævner DKMS-moduler | Secure Boot kan ikke indlæse drivere, din computer selv har bygget. Fjern den `-dkms`-pakke, den nævner, og dens efterladte mappe i `/var/lib/dkms`, eller erstat den med Omarchys signerede version, som `linux-omarchy-nvidia-open` til `nvidia-open-dkms`. Til Xbox-controllere, kør `omarchy install gaming xbox-controllers`. Signerede drivere kræver, at `linux-omarchy` er din eneste kerne, og ikke holdes tilbage fra opdateringer. |
| TPM 2.0 mangler | Slå **TPM 2.0** (Intel PTT eller AMD fTPM) til i dine UEFI-indstillinger. Hvis der er en PCR bank-indstilling, så vælg **SHA-256**. |
| IOMMU er ikke tilgængelig | Slå **Intel VT-d** eller **AMD-Vi** til i dine UEFI-indstillinger. |
| `iommu.passthrough=0 missing or overridden` | Kør `sudo omarchy-boot-rebuild`, og genstart. |
| En `immutable` key-fejl under registrering | Din firmware har muligvis kun ryddet én nøgle. Hvis du sætter op med nye nøgler, så brug den mulighed, der rydder **alle** Secure Boot-nøgler. |
| `SecureBoot=0` efter genstart | Slå **Secure Boot** til i dine UEFI-indstillinger. På ASUS-kort skal du også sætte **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-fejl | Et andet værktøj, som `sbctl sign`, har re-signeret Omarchys opstartsfiler. Kør `sudo omarchy boot secure status`, og brug `sudo sbctl remove-file <path>` for hver sti angivet på `sbctl tracking`-linjen. Hvis fejlen navngiver kernen, så geninstaller den med `sudo pacman -S linux-omarchy`. Hvis den navngiver loaderen, så kør `sudo pacman -S systemd-boot-omarchy-signed`. Kør derefter `sudo omarchy-boot-rebuild`. Brug ikke `sbctl sign` på Omarchys filer. |
| Fabriksnulstilling eller gendannelse af snapshot nægter at køre | [Slå Secure Boot fra](#turn-off-secure-boot) først. |

## Signeringsnøgler

Den offentlige nøgle til alle ISO-signaturer og Omarchy repo-pakken er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bekræft på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` indeholder også denne og vil blive brugt til problemfrit at rulle eventuelle opdateringer ud.

Du kan finde signaturen til enhver ISO-udgivelse ved at føje `.sig` til dens URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
