# Sikkerhed

Omarchy tager sikkerhed ekstremt alvorligt. Det her skal være et operativsystem, du kan bruge til at udføre _Real Work_ i _Real World_. Hvor det at miste en bærbar computer ikke kan føre til en sikkerhedsnødsituation. Så her er, hvad vi gør:

1. *Kryptering af hele disken er altid slået til*: Det er det vigtigste skridt til at sikre den fysiske beskyttelse af dine data. Hvis din computer bliver væk eller stjålet, er dataene fuldt krypterede med standard-LUKS (Linux Unified Key Setup).
2. *Firewallen er aktiveret som standard*: Al indgående trafik blokeres som standard, med nogle få undtagelser: port 53317 til [LocalSend](https://localsend.org/); DNS-forespørgsler til computerens egen resolver på Docker-bridgeadressen (172.17.0.1), accepteret fra områderne med private adresser, som Docker giver sine containere; og multicast DNS (port 5353), som lader printere og andre enheder på dit netværk finde hinanden og også annoncerer din computers navn der. Oven i dem beholder firewallen UFWs standardtilladelser til ping, til at få en adresse fra din router (DHCP) og til UPnP-opdagelse. Selv ssh er slået fra, indtil du slår det til via _Opsætning > Sikkerhed > SSHD_, som autoriserer din SSH-nøgle, slår login med adgangskode fra og først derefter åbner port 22 (hastighedsbegrænset mod brute force). Vi låser endda Docker-adgangen ned ved hjælp af [ufw-docker](https://github.com/chaifeng/ufw-docker)-opsætningen for at forhindre, at dine containere ved et uheld bliver eksponeret for verden.
3. *Arch har altid de nyeste opdateringer*: Arch, den underliggende distro, som Omarchy er bygget på, er en rullende distribution. Det betyder, at enhver sikkerhedssårbarhed, der bliver opdaget og rettet i en pakke, hurtigt bliver tilgængelig til installation ved hjælp af `omarchy-update`. På den måde kører du altid de nyeste og mest sikre versioner af alting.
4. *Omarchy vedligeholder sine egne pakker og sit eget mirror*: Omarchy er som standard kun afhængig af pakker fra Archs egne core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) og sit eget Omarchy Package Repository. Du kan installere software direkte fra AUR, men basisinstallationen gør det ikke — kun nogle få valgfrie installationer, som tredjepartsbrowserne, henter fra AUR.
5. *Cloudflare beskytter os mod DDoS*: Omarchys distributionsinfrastruktur — ISOerne, Omarchy-pakkerne, Arch-mirroret — er beskyttet bag Cloudflares formidable DDoS-skjold og hostet på deres CDN. Det giver fremragende tilgængelighed.

## Ændring af dine adgangskoder

Du har to adgangskoder på en krypteret installation: den, der låser drevet op ved opstart, og den, du logger ind og bruger `sudo` med. Opsætningen gør dem ens. _Opdatering > Adgangskode_ i Omarchy-menuen ændrer begge på én gang, så de forbliver ens: den spørger efter den nuværende adgangskode til drevet, derefter den nye, ændrer drevets og indstiller derefter din loginadgangskode, så den passer. Uden drevkryptering ændrer den kun din loginadgangskode. Hvis en ændring bliver afbrudt, skal du køre _Opdatering > Adgangskode_ igen: den spørger efter den adgangskode, der låser drevet op nu, fuldfører ændringen og indstiller din loginadgangskode til den. Hvis du vil ændre adgangskoden til et andet krypteret drev, skal du køre `omarchy-drive-password` i en terminal.

## Videregivelse af en maskine, du allerede har brugt

Hvis du overdrager din maskine til en anden, behøver du ikke at geninstallere den. Kør _Fjern > Fabriksnulstilling_ i Omarchy-menuen, skriv `reset` for at bekræfte, indtast din adgangskode til drevkryptering, hvis du bliver bedt om det, og genstart. Det sletter hver eneste brugerkonto og alt i `/home`, smider alle pakkerne og systemændringerne, du har foretaget siden installationen, væk og rydder maskinens identitet — netværksforbindelser, værtsnøgler, det hele. Det, der starter op igen, er opsætningsguiden fra den første opstart, klar til, at dens nye ejer kan indtaste sit eget navn og en adgangskode, som også låser drevet op, hvis det er krypteret.

Det fungerer ved at gendanne det basissnapshot, som installeren tager, så det er kun tilgængeligt på maskiner, der er installeret fra Omarchy-ISOen. Og på et drev, der er installeret uden kryptering, som ældre installere tillod, er en nulstilling sletning snarere end sikker sletning, så hvis dataene var følsomme, skal du i stedet foretage en frisk installation.

## Sudo uden adgangskode

Nogle gange vil du have `sudo` til at holde op med at spørge, oftest når en AI-agent udfører et langt stykke systemarbejde for dig. _Opsætning > Sikkerhed > Sudo uden adgangskode_ spørger, hvor længe du vil tillade adgang: **15 minutter**, **1 time**, **1 dag** eller **Permanent**. Et rødt advarselsikon vises ved siden af de andre indikatorer på menulinjen, mens adgangen er aktiv. Klik på det, eller kør kommandoen igen, for at slå adgangen fra. Du kan også angive dit eget antal minutter (fra 1 til 1440) med `omarchy-sudo-passwordless 30`, eller bruge `omarchy-sudo-passwordless permanent`.

Tidsbegrænset adgang udløber automatisk, også umiddelbart efter genoptagelse fra en dvale, der krydsede fristen. Genstart af computeren afslutter den før tid. Permanent adgang overlever genstarter og forbliver aktiveret, indtil du deaktiverer den.

Opdatering eller fjernelse af Omarchys indstillingspakke afslutter enhver midlertidig bevilling, før dens understøttelse af udløb ændres. Hvis kommandoen rapporterer en autorisations- eller oprydningsfejl, skal du løse den, før du prøver at aktivere en anden bevilling; en fejl betyder ikke, at adgang uden adgangskode er inaktiv.

Vær klarsynet omkring den her: mens den er slået til, kan alt, der kører som din bruger, gøre alt som root uden at blive spurgt. Det er hele pointen, og det er også hele risikoen.

## Login uden adgangskode

Nogle maskiner skal starte, uden at nogen er der til at skrive adgangskoden til disken: en fjernmaskine, en hjemmeserver eller en, du har overdraget til en agent. _Opsætning > Sikkerhed > Login uden adgangskode_ lægger en nøgle, der låser disken op, ind i opstartsbilledet, så maskinen starter direkte til dit skrivebord, til **Næste opstart**, de **Næste 3 opstarter** eller **Altid**. Opvågning fra dvale holder også op med at spørge efter din adgangskode. Kør den igen for at slå den fra, hvilket fjerner nøglen fra disken.

Mens den er slået til, beskytter krypteringen ikke længere maskinen mod en, der tager den: nøglen rejser med den. Slå den kun til, så længe du har brug for den.

## Secure Boot

Secure Boot får din computer til at kontrollere, at bootloaderen og kernen er signerede, før den starter dem. Nogle spil har brug for det, f.eks. [Fortnite](26-gaming.md#fortnite). Det fungerer på de fleste Intel- og AMD-Pcer. Macs, Steam Deck og HP ZBook Ultra G3a 16 er udelukket. ZBook har brug for en løsning til dvale, der er i konflikt med Secure Boot.

### Før du går i gang

- Hvis du også bruger Windows med BitLocker, skal du [suspendere BitLocker](#windows-and-bitlocker), før du ændrer noget i dine UEFI-indstillinger.
- Kør `omarchy update`, og genstart, hvis du bliver bedt om det.
- Slå **TPM 2.0** (ofte kaldet Intel PTT eller AMD fTPM) og **IOMMU** (Intel VT-d eller AMD-Vi) til i dine UEFI-indstillinger.
- Kør `omarchy-boot-backend`. Hvis den siger `limine`, skal du først skifte til systemd-boot med _Opdatering > Secure Bootloader_ i Omarchy-menuen (`Super + Space`) og genstarte to gange, når du bliver bedt om det. Skiftet sletter dine ældre snapshots, og Windows forsvinder muligvis fra opstartsmenuen (du kan stadig starte det fra din computers egen opstartsmenu). Hvis det menupunkt ikke er der, er Secure Boot ikke tilgængelig på denne installation.
- Dine UEFI-indstillinger skal lade dig rydde Secure Boot-nøglerne. Nogle bærbare computere, som mange Razer Blades, gør ikke, og de kan ikke bruge Secure Boot endnu.
- Dvale fungerer ikke, mens Secure Boot er slået til, og nogle ældre snapshots kan ikke gendannes.

### Slå Secure Boot til

1. Kontrollér, om din computer er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke skriver noget, er du klar. Hvis den rapporterer et problem, skal du løse det (se [Fejlfinding](#troubleshooting)) og køre kontrollen igen.

2. Hvis du allerede har sat Omarchy Secure Boot op og beholdt dens nøgler, eller du administrerer dine nøgler med `sbctl`, skal du gå videre til trin 3. Hvis du er afhængig af andre tilpassede Secure Boot-nøgler, skal du stoppe her og tjekke med den, der administrerer de nøgler. At rydde dem kan forhindre et andet operativsystem i at starte. Ellers skal du genstarte til dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, rydde alle Secure Boot-nøgler som vist i tabellen nedenfor og derefter gemme og afslutte.

3. Tilbage i Omarchy skal du slå Secure Boot til og genstarte:

   ```bash
   sudo omarchy boot secure enable
   ```

4. De fleste computere slår Secure Boot til af sig selv efter det her. Hvis din ikke gør, skal du slå det til i dine UEFI-indstillinger. På ASUS-kort skal du også indstille **OS Type** til **Windows UEFI Mode**.

5. Kontrollér, at det virker. Hver linje bør sige `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du suspenderede BitLocker, skal du starte i Windows og [slå det til igen](#windows-and-bitlocker).

### Rydning af Secure Boot-nøgler

Vælg den indstilling, der rydder **alle** nøgler. Vælg ikke **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menunavne varierer mellem modeller, så tjek manualen til din computer, hvis du ikke kan finde det.

| Mærke | Her finder du det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivér **Custom Mode**, derefter **Delete All Keys**. Lad Custom Mode være slået til. Hvis skærmen bagefter forbliver sort ved opstart på en stationær computer med et grafikkort, skal du sætte skærmen i bundkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På nogle modeller rydder **Reset to Setup Mode** dem ikke alle. |
| **ASUS** | _Boot > Secure Boot_: indstil **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: indstil **Secure Boot Mode** til **Custom**, slå **Provision Factory Default Keys** fra, derefter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: indstil **Secure Boot Mode** til **Custom**, derefter _Key Management > Reset to Setup Mode_. Svar nej, hvis den tilbyder at **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: indstil **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, bekræft derefter, når du genstarter. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lad **Enforce Secure Boot** være slået til. |

### Windows og BitLocker

Hvis du også bruger Windows med BitLocker, skal du gemme din 48-cifrede gendannelsesnøgle et andet sted end på denne computer. Før du ændrer nogen UEFI-indstillinger, skal du åbne en terminal som administrator i Windows og køre:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til at slå BitLocker til igen, skal du starte Windows fra din computers egen opstartsmenu og køre dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå Secure Boot fra

1. Hvis du bruger Windows med BitLocker, skal du [suspendere den](#windows-and-bitlocker) først.
2. Genstart til dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, og indstil **Secure Boot** til **Disabled**.
3. Tilbage i Omarchy skal du køre:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du suspenderede BitLocker, skal du starte i Windows og [slå den til igen](#windows-and-bitlocker).

### Fejlfinding

| Problem | Løsning |
|---|---|
| Kontrollen nævner DKMS-moduler | Secure Boot kan ikke indlæse drivere, som din computer selv har bygget. Fjern den `-dkms`-pakke, som den nævner, og dens overskydende mappe i `/var/lib/dkms`, eller udskift den med Omarchys signerede version, f.eks. `linux-omarchy-nvidia-open` til `nvidia-open-dkms`. Til Xbox-controllere skal du køre `omarchy install gaming xbox-controllers`. Signerede drivere kræver, at `linux-omarchy` er din eneste kerne, og at den ikke holdes tilbage fra opdateringer. |
| TPM 2.0 mangler | Slå **TPM 2.0** (Intel PTT eller AMD fTPM) til i dine UEFI-indstillinger. Hvis der er en PCR bank-indstilling, skal du vælge **SHA-256**. |
| IOMMU er ikke tilgængelig | Slå **Intel VT-d** eller **AMD-Vi** til i dine UEFI-indstillinger. |
| `iommu.passthrough=0 missing or overridden` | Kør `sudo omarchy-boot-rebuild`, og genstart. |
| En `immutable` nøglefejl under registrering | Din firmware har muligvis kun ryddet én nøgle. Hvis du sætter det op med nye nøgler, skal du bruge den indstilling, der rydder **alle** Secure Boot-nøgler. |
| `SecureBoot=0` efter genstart | Slå **Secure Boot** til i dine UEFI-indstillinger. På ASUS-kort skal du også indstille **OS Type** til **Windows UEFI Mode**. |
| En `extra signature` fejl | Et andet værktøj, f.eks. `sbctl sign`, har signeret Omarchys opstartsfiler igen. Kør `sudo omarchy boot secure status`, og brug `sudo sbctl remove-file <path>` til hver sti, der er angivet på `sbctl tracking`-linjen. Hvis fejlen nævner kernen, skal du geninstallere den med `sudo pacman -S linux-omarchy`. Hvis den nævner loaderen, skal du køre `sudo pacman -S systemd-boot-omarchy-signed`. Kør derefter `sudo omarchy-boot-rebuild`. Brug ikke `sbctl sign` på Omarchys filer. |
| Fabriksnulstilling eller gendannelse af snapshot nægter at køre | [Slå Secure Boot fra](#turn-off-secure-boot) først. |

## Signeringsnøgler

Den offentlige nøgle til alle ISO-signaturer og Omarchy-repo-pakken er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bekræft på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` indeholder den også og vil blive brugt til problemfrit at udrulle eventuelle opdateringer.

Du kan finde signaturen til enhver ISO-udgivelse ved at tilføje `.sig` til dens URL, f.eks. `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
