# Sikkerhed

Omarchy tager sikkerhed ekstremt alvorligt. Dette er ment som et operativsystem, du kan bruge til at udføre _Real Work_ i _Real World_, hvor det at miste en bærbar computer ikke kan føre til en sikkerhedsnødsituation. Lige fra start, uden at du skal sætte noget op:

- **Den nuværende Omarchy ISO krypterer dit system og dine filer.** Den bruger LUKS, standarden til Linux-diskkryptering. Din diskadgangskode beskytter dine filer, hvis din computer bliver væk eller stjålet. Ældre installationer kan være sat op uden kryptering.
- **Firewallen er slået til.** Al indgående trafik blokeres undtagen det lille, et hjemmenetværk har brug for. Se [firewallen](#the-firewall).
- **Sikkerhedsrettelser ankommer hurtigt.** Arch, distributionen Omarchy er bygget på, er en rolling distribution, så en rettelse til enhver sårbarhed er tilgængelig, så snart den er pakket. Kør `omarchy update`, og så har du den.
- **Din software kommer fra en kort liste af kilder.** Se [hvor din software kommer fra](#where-your-software-comes-from).

Resten af dette kapitel er det, du kan ændre: dine adgangskoder, hvornår maskinen beder om dem, hvordan du videregiver en maskine, og Secure Boot. For login med fingeraftryk og FIDO2, se [hardwareautentificering](38-hardware-authentication.md).

## Skift dine adgangskoder

En krypteret installation har to adgangskoder: den ene låser drevet op ved opstart, den anden er til login og `sudo`. Opsætningen gør dem til den samme, og _Opdater > Adgangskode_ i Omarchy-menuen (`Super + Space`) ændrer begge sammen, så de forbliver den samme. Den beder om den nuværende drevadgangskode, derefter den nye, ændrer drevets, og indstiller derefter din loginadgangskode, så den matcher.

- På en maskine uden drevkryptering ændrer den kun din loginadgangskode.
- Hvis en ændring afbrydes, så kør _Opdater > Adgangskode_ igen. Den beder om den adgangskode, der låser drevet op nu, fuldfører ændringen og indstiller din loginadgangskode til den.
- For at ændre adgangskoden til et andet krypteret drev, så kør `omarchy drive password` i en terminal.

## Sudo uden adgangskode

Nogle gange vil du have, at `sudo` holder op med at spørge, oftest når en AI-agent udfører et langt stykke systemarbejde for dig. _Opsætning > Sikkerhed > Sudo uden adgangskode_ slår det til, og det forbliver slået til, også på tværs af genstarter, indtil du slår det fra. Et advarselsikon, rødt i de fleste temaer, sidder ved siden af de andre indikatorer i topbjælken hele tiden. Klik på det, eller kør kommandoen igen, for at slå sudo uden adgangskode fra. Fra en terminal er det `omarchy security passwordless sudo`.

Hvis kommandoen rapporterer en fejl vedrørende autorisation eller oprydning, så løs den, før du prøver igen: en fejl betyder ikke, at sudo uden adgangskode er slået fra.

Vær klarøjet omkring denne her: Mens den er slået til, kan alt, der kører som din bruger, gøre alt som root uden at blive spurgt. Det er hele pointen, og det er også hele risikoen.

## Disklås

På en computer med en TPM 2.0-sikkerhedschip binder _Opsætning > Sikkerhed > Disklås_ din krypterede disk til denne computer. Du skriver stadig den samme diskadgangskode ved opstart, men den virker kun sammen med chippen, så nogen, der tager disken ud eller kopierer den, kan ikke åbne den med adgangskoden alene. En ny installation slår normalt dette til af sig selv, når computeren understøtter det, men lader det være slået fra på en krypteret disk, du selv har klargjort.

Når du slår det til, får du en gendannelsesnøgle, medmindre disken allerede har en. Gem den i din adgangskodeadministrator: den åbner disken, hvis chippen nogensinde nulstilles eller udskiftes. Vælg Disklås igen for at slå det fra, hvilket du bør gøre, før du flytter disken til en anden computer eller udskifter bundkortet. I en terminal gør `omarchy security tpm` det samme.

## Login uden adgangskode

Nogle maskiner skal starte, uden at nogen er der til at skrive diskadgangskoden: en fjernmaskine, en hjemmeserver eller en, du har overladt til en agent. _Opsætning > Sikkerhed > Login uden adgangskode_ lægger en nøgle, der låser disken op, ind i opstartsbilledet, så maskinen starter direkte til dit skrivebord. Vækning fra dvale holder også op med at bede om din adgangskode. Det forbliver slået til, med et advarselsikon i topbjælken, indtil du klikker på det ikon eller kører det igen for at slå det fra, hvilket fjerner nøglen fra disken.

Mens det er slået til, beskytter krypteringen ikke længere maskinen mod nogen, der tager den: nøglen rejser med den. Slå det kun til, så længe du har brug for det. (For installationer af sådanne maskiner uden opsyn, se [installationer uden opsyn](06-unattended-installs.md).)

## SSH-nøgler

Enhver computer med en TPM, sikkerhedschippen der er indbygget i de fleste bærbare computere siden 2016, kan have sin egen SSH-nøgle, bundet til den chip. Intet hemmeligt kopieres nogensinde mellem dine computere, og at miste en bærbar computer betyder at fjerne én nøgle. Kør `omarchy security ssh key` for at se denne computers offentlige nøgle. Første gang opretter den en.

Nøglen virker uden en adgangssætning eller en prompt, og dens fil er ubrugelig på enhver anden maskine, så den kan ikke kopieres væk og bruges et andet sted. Et program, der kører som dig på denne computer, kan stadig bruge den, mens det kører. TPM-nøgler er ECDSA, ikke Ed25519, hvilket både GitHub og OpenSSH accepterer.

En computer uden en TPM, såsom en Apple Silicon Mac, får ingen nøgle fra Omarchy. Medbring din egen, med en adgangssætning.

For at bruge nøglen mellem dine computere, så log ind med `gh auth login` for at vise Udgiv og Tilbagekald i SSH-menuen.

1. Vælg _Opsætning > Sikkerhed > SSH > Udgiv nøgle til GitHub_ på hver computer, eller kør `omarchy security ssh publish`. Den opretter nøglen, hvis der ikke er en endnu, kopierer den og åbner GitHubs side til at tilføje den. Giv den computerens navn som titel, så du kan kende dem fra hinanden. Det er også det, der lader dig `git push` over SSH.
2. På en computer, du vil logge ind på, så vælg _Opsætning > Sikkerhed > SSH > Tillad login_ og vælg at hente dine nøgler fra GitHub.
3. Når du tilføjer eller pensionerer en computer, så vælg _Opsætning > Sikkerhed > SSH > Synkroniser nøgler fra GitHub_ (eller kør `omarchy security ssh sync`) på dem, du logger ind på. Den tilføjer de nøgler, der er udgivet siden sidst, og fjerner dem, du har slettet fra GitHub. Nøgler, du har tilføjet manuelt, lades i fred. Hver konto er fastgjort til dens GitHub-konto-ID, så hvis nogen anden nogensinde overtager dit brugernavn, nægter synkroniseringen i stedet for at lade deres nøgler komme ind. Efter at have omdøbt din egen konto, så synkroniser det nye navn.

For at pensionere en computer eller afskære en, du har mistet, så vælg _Opsætning > Sikkerhed > SSH > Tilbagekald nøgle på GitHub_ (eller kør `omarchy security ssh revoke`). Den åbner GitHubs side med dine nøgler og viser denne computers fingeraftryk, så du kan slette den rigtige, og derefter synkronisere som i trin 3. Hvis du sletter den sidste nøgle på din GitHub-konto, nægter synkroniseringen i stedet for at låse dig ude, så fjern dens `github:`-linje fra `~/.ssh/authorized_keys` manuelt.

Hvis hver nøgle på en synkroniseret konto allerede har lokale SSH-begrænsninger, registrerer synkroniseringen dens GitHub-konto-ID i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Fjern den kommentar for at stoppe synkroniseringen, mens du beholder dine begrænsede nøgler.

GitHub fjerner nøgler, der ikke har været brugt med det i et år. En computer, der kun nogensinde logger ind på dine andre computere, falder væk på den måde, og den næste synkronisering fjerner dens adgang.

## SSH-agent

På en computer med en TPM kører Omarchy en SSH-agent lige fra start: TPM-agenten, som holder denne computers nøgle. Andre nøgler, du tilføjer med `ssh-add`, går videre til OpenSSHs egen agent bag den, så én agent betjener begge, og du skriver en nøgles adgangssætning én gang pr. login.

Hvis du satte den ældre gcr-agent op før, lod Omarchy den være i fred. Vælg _Opsætning > Sikkerhed > SSH > Skift til TPM_ for at flytte over, og log derefter ud og ind igen. Den opretter denne computers nøgle, og hvis `~/.ssh/config` sender ssh til gcr, peger den den linje mod TPM-agenten og beholder den gamle fil som `~/.ssh/config.bak`. Kør `ssh-add path/to/private-key` efter hvert login for at låse en nøgle op, som gcr plejede at låse op fra din nøglering.

Hvis du bruger 1Password til SSH, sender dens `IdentityAgent`-linje i `~/.ssh/config` ssh forbi denne computers nøgle, og `omarchy security ssh key` siger det. Fjern den linje for at bruge TPM-nøglen, eller behold begge: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` viser, hvordan du lader TPM-agenten også nå 1Passwords nøgler.

## Firewallen

Firewallen er slået til som standard og blokerer al indgående trafik, med nogle få undtagelser:

| Tilladt ind | Hvorfor |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildeling |
| Multicast DNS (port 5353) | Lader printere og andre enheder på dit netværk finde hinanden. Den annoncerer også din computers navn der. |
| Ping, DHCP og UPnP-opdagelse | UFWs standardtilladelser, herunder at få en adresse fra din router |
| DNS-forespørgsler fra Docker-containere | Accepteres kun på Docker-broens adresse (172.17.0.1), computerens egen resolver, fra de private adresseområder, Docker giver sine containere |

To ting mere er låst ned, som du måske ville forvente var åbne:

- **SSH er slået fra**, indtil du slår det til via _Opsætning > Sikkerhed > SSH > Tillad login_, hvilket autoriserer din SSH-nøgle, slår adgangskodelogin fra og først derefter åbner port 22 (hastighedsbegrænset mod brute force). _Stop login_ i den samme menu slår det fra igen.
- **Docker kan ikke ved et uheld åbne porte mod verden.** Omarchy bruger [ufw-docker](https://github.com/chaifeng/ufw-docker)-opsætningen til at holde dine containere fra at blive eksponeret.

## Hvor din software kommer fra

Som standard er Omarchy kun afhængig af pakker fra Archs egne core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) og dens egen Omarchy Package Repository. De indbyggede browser- og editor-installationsprogrammer bruger også disse repositorier. Du kan stadig installere software fra AUR ved hjælp af _Installer > AUR_.

Omarchys distributionsinfrastruktur (ISOerne, Omarchy-pakkerne, Arch-spejlet) hostes på Cloudflares CDN, bag dens DDoS-beskyttelse, som holder den tilgængelig. Alt er signeret, se [signeringsnøgler](#signing-keys).

## Videregivelse af en maskine, du allerede har brugt

Hvis du overdrager din maskine til en anden, behøver du ikke at geninstallere den. Kør _Fjern > Fabriksnulstilling_ i Omarchy-menuen, skriv `reset` for at bekræfte, indtast din drevkrypteringsadgangskode, hvis du bliver bedt om det, og genstart.

Det sletter hver brugerkonto og alt i `/home`, smider alle pakker og systemændringer, du har foretaget siden installationen, væk, og rydder maskinens identitet: netværksforbindelser, værtsnøgler og det hele. Det, der kommer op igen, er opsætningsguiden fra første opstart, klar til, at dens nye ejer kan indtaste sit eget navn og en adgangskode, som også låser drevet op, hvis det er krypteret.

Tre ting, du skal vide først:

- Det virker ved at gendanne det grundlæggende [snapshot](48-system-snapshots.md), installationsprogrammet tager, så det er kun tilgængeligt på maskiner, der er installeret fra Omarchy ISOen.
- Fabriksnulstilling er ikke en sikker sletning. På et ukrypteret drev sletter den dine filer, og på et krypteret ændrer den adgangskoden uden at genkryptere det, der var der. Hvis dataene var følsomme, så brug drevproducentens procedure til sikker sletning, før du geninstallerer og overdrager maskinen.
- Hvis du slog Secure Boot til, så [slå det fra](#turn-off-secure-boot) før nulstillingen. En maskine, der blev flyttet til systemd-boot til Secure Boot, går tilbage til sin originale bootloader, så dens næste ejer sætter Secure Boot op fra starten.

## Signeringsnøgler

Hver Omarchy ISO og pakke er signeret, så du kan kontrollere, at det, du downloadede, er det, Omarchy udgav. Den offentlige nøgle til alle ISO-signaturer og Omarchy-repo-pakker er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bekræft på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` indeholder den også og er den måde, enhver fremtidig nøgleændring når din maskine på.

Du kan finde signaturen til enhver ISO-udgivelse ved at tilføje `.sig` til dens URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China-udgavens ISOer starter med `omarchy-cn` i stedet, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din computer til at kontrollere, at bootloaderen (det lille program, der starter Omarchy) og kernen er signeret, før den starter dem, så intet, der er pillet ved, kan indlæses ved opstart. Du har ikke brug for det til daglig brug, men nogle spil har, som [Fortnite](23-gaming.md#fortnite).

Det virker på de fleste Intel- og AMD-PCer og på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU og den signerede ARM64-kerne (`linux-omarchy-efi-signed`, såsom understøttede Snapdragon-bærbare). Det er ikke tilgængeligt på Macs, Raspberry Pi, Steam Deck eller ARM-maskiner uden TPM 2.0 eller UEFI Secure Boot-nøgleadministration.

Den nemmeste måde at sætte det op på er _Opsætning > Sikkerhed > Secure Boot_ i Omarchy-menuen (`Super + Space`), som guider dig gennem opsætningen og genåbner efter hver genstart. Hvis det menupunkt ikke er der, er Secure Boot ikke tilgængelig på denne installation. Trinnene nedenfor er det samme gjort manuelt. På MSI-kort, så tjek også firmware-forudindstillingen i trin 4 af [Slå Secure Boot til](#turn-on-secure-boot).

Flere trin sker i dine UEFI-indstillinger, firmware-opsætningsskærmen, der plejede at blive kaldt BIOS. `systemctl reboot --firmware-setup` genstarter direkte ind i den.

### Før du går i gang

Vid, hvad du opgiver:

- Dvale virker ikke, mens Secure Boot er slået til.
- Nogle ældre snapshots kan ikke gendannes.

Tjek derefter hver af disse:

- **Windows med BitLocker?** [Suspender BitLocker](#windows-and-bitlocker), før du ændrer noget i dine UEFI-indstillinger.
- **Opdateret?** Kør `omarchy update`, og genstart, hvis den beder dig om det.
- **TPM 2.0 og IOMMU slået til?** I dine UEFI-indstillinger, så slå **TPM 2.0**, sikkerhedschippen i din computer (ofte kaldet Intel PTT eller AMD fTPM), til, og **IOMMU**, som afgrænser, hvad enheder kan nå i hukommelsen (Intel VT-d eller AMD-Vi).
- **Kan du rydde Secure Boot-nøglerne?** Dine UEFI-indstillinger skal lade dig gøre det. Nogle bærbare computere, som mange Razer Blades, gør ikke, og kan endnu ikke bruge Secure Boot.
- **Stadig på Limine med en MBR-disk?** Før Omarchy kan skifte til systemd-boot til Secure Boot, skal disken, der holder din EFI-systempartition, bruge GPT. Skiftet stopper, før det foretager ændringer, hvis det finder MBR (`dos`).
- **Hvilken bootloader?** Kør `omarchy boot backend`. Hvis den siger `limine`, skal du bruge menuen frem for trinnene nedenfor, fordi den først flytter din computer til systemd-boot, bootloaderen Secure Boot har brug for. Det tager to genstarter og kan ikke fortrydes. Flytningen sletter dine ældre snapshots, og Windows kan falde af opstartsmenuen, så sørg for, at din computers egen opstartsmenu kan starte Windows, før du går i gang.

### Slå Secure Boot til

1. Tjek, om din computer er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke udskriver noget, er du klar. Hvis den rapporterer et problem, så løs det (se [Fejlfinding](#troubleshooting)), og kør kontrollen igen.

2. Hvis du allerede har sat Omarchy Secure Boot op og beholdt dens nøgler, eller du administrerer dine nøgler med `sbctl`, så spring til trin 3. Hvis du er afhængig af andre tilpassede Secure Boot-nøgler, så stop her, og tjek med den, der administrerer de nøgler. At ændre dem kan stoppe et andet operativsystem fra at starte. Ellers, så genstart ind i dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, og følg trinnene for din firmware nedenfor for at gå ind i Setup Mode. Gem dine endelige ændringer, og start Omarchy.

3. Tilbage i Omarchy, så tilmeld Secure Boot-nøglerne:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14, så genstart direkte ind i UEFI-indstillinger med `systemctl reboot --firmware-setup`, og indstil **Secure Boot** til **Enabled**, før du starter Omarchy. Ved den første opstart umiddelbart efter **Clear All Secure Boot Keys** kan HP-firmware slette nytilmeldte nøgler én gang (selv når du går direkte ind i UEFI); hvis UEFI stadig viser **Platform Key: Not Enrolled**, så afslut uden at gemme, tilmeld én gang mere, og slå derefter **Secure Boot** til i UEFI. På andre modeller, så genstart normalt.

4. De fleste computere slår Secure Boot til af sig selv efter dette. Hvis din ikke gør, så slå det til i dine UEFI-indstillinger. På ASUS-kort, så indstil også **OS Type** til **Windows UEFI Mode**.

   På MSI-kort, hvis dine UEFI-indstillinger har en **Secure Boot Preset**-mulighed, så sørg for, at den er indstillet til **Maximum Security**, selv hvis Secure Boot blev slået til automatisk. Gør dette, før du genoptager BitLocker, hvis du suspenderede den. Forudindstillingen **Hardware/OS Compatibility** kan tillade opstartskomponenter, der fejler signaturkontroller.

5. Tjek, at det virker. Hver linje bør sige `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du suspenderede BitLocker, så start ind i Windows, og [slå den til igen](#windows-and-bitlocker).

### Rydning af Secure Boot-nøgler

Brug trinnene for din firmware til at gå ind i Setup Mode. På andre mærker, så vælg muligheden, der rydder **alle** Secure Boot-nøgler. Vælg kun **Restore Factory Keys**, når de trin kalder på det. Undgå **Reset All Keys** og **Reset BIOS Defaults**. Menunavne varierer mellem modeller, så tjek din computers manual, hvis du ikke kan finde muligheden.

| Mærke | Hvor du finder det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktiver **Custom Mode**, derefter **Delete All Keys**. Lad Custom Mode være slået til. På modeller med en InsydeH2O _Security_-menu (såsom XPS 13 DX13260), så indstil **Secure Boot** til **Enabled**, **Select Secure Mode** til **Audit Mode**, og aktiver derefter under _Expert Key Management_ **Custom Mode** og indstil **Delete all Keys** til **YES**; accepter enhver bekræftelseskode, der vises ved genstart. Se [Fejlfinding](#troubleshooting). Hvis skærmen forbliver sort ved opstart bagefter på en stationær med et grafikkort, så sæt skærmen i bundkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På nogle modeller rydder **Reset to Setup Mode** dem ikke alle. |
| **ASUS** | _Boot > Secure Boot_: indstil **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: indstil **Secure Boot Mode** til **Custom**, slå **Provision Factory Default Keys** fra, derefter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: indstil **Secure Boot Mode** til **Custom**, derefter _Key Management > Reset to Setup Mode_. Svar nej, hvis den tilbyder at **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: indstil **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, og bekræft derefter, når du genstarter. |
| **Framework** | _Security > Secure Boot > PK Options_: slet kun **Platform Key (PK)**. Lad **Enforce Secure Boot** være, som den er, mens du sletter PK. Undgå **Erase all Secure Boot Settings**, som kan skjule Secure Boot-tilstanden fra Linux på berørt firmware. Hvis du allerede har slettet nøglerne, så slå **Enforce Secure Boot** fra, vælg **Restore Secure Boot to Factory Settings**, og gem og start derefter Omarchy én gang. Vend tilbage til firmware for at slette PK og lad **Enforce Secure Boot** være slået fra, indtil Omarchy tilmelder sine nøgler. Efter tilmelding og genstart, så slå **Enforce Secure Boot** til igen i UEFI, hvis Secure Boot forbliver slået fra. |

### Windows og BitLocker

BitLocker er Windows diskkryptering, og den kan kræve sin gendannelsesnøgle, når opstartsopsætningen ændrer sig. Så hvis du også bruger Windows med BitLocker, så suspender den, mens du sætter Secure Boot op. (At suspendere er nok her. At installere Omarchy ved siden af Windows er anderledes: til det skal BitLocker være [slået helt fra](04-dual-boot-install.md#bitlocker).)

Gem først din 48-cifrede gendannelsesnøgle et andet sted end på denne computer. Derefter, før du ændrer nogen UEFI-indstillinger, så åbn en terminal som administrator i Windows, og kør:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til at slå BitLocker til igen, så start Windows fra din computers egen opstartsmenu, og kør dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå Secure Boot fra

1. Hvis du bruger Windows med BitLocker, så [suspender den](#windows-and-bitlocker) først.
2. Genstart ind i dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, og indstil **Secure Boot** til **Disabled**.
3. Tilbage i Omarchy, så kør:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du suspenderede BitLocker, så start ind i Windows, og [slå den til igen](#windows-and-bitlocker).

### Fejlfinding

| Problem | Rettelse |
|---|---|
| Kontrollen nævner DKMS-moduler | DKMS-moduler er drivere, din computer selv har bygget, og Secure Boot kan ikke indlæse dem. Fjern den `-dkms`-pakke, den nævner, og dens efterladte mappe i `/var/lib/dkms`, eller udskift den med Omarchys signerede version, såsom `linux-omarchy-nvidia-open` til `nvidia-open-dkms`. Til Xbox-controllere, så kør `omarchy install gaming xbox-controllers`. Signerede drivere kræver, at `linux-omarchy` er din eneste kerne, og at den ikke holdes tilbage fra opdateringer. |
| TPM 2.0 mangler | Slå **TPM 2.0** (Intel PTT eller AMD fTPM) til i dine UEFI-indstillinger. Hvis der er en PCR-bankindstilling, så vælg **SHA-256**. |
| IOMMU er ikke tilgængelig | Slå **Intel VT-d** eller **AMD-Vi** til i dine UEFI-indstillinger. |
| `iommu.passthrough=0 missing or overridden` | Kør `sudo omarchy boot rebuild`, og genstart. |
| En `immutable`-nøglefejl under tilmelding | En eksisterende firmwarenøgle blokerer muligvis tilmeldingen. Hvis du sætter op med nye nøgler, så følg [instruktionerne til din firmware](#clearing-secure-boot-keys) for at gå ind i Setup Mode. |
| Opsætningen bliver ved med at bede dig om at rydde nøglerne, eller UEFI tilbyder kun **Audit Mode** | På berørt Dell-firmware, så ryd alle Secure Boot-nøgler, og vælg **Audit Mode** i UEFI. På XPS 13 DX13260 InsydeH2O-firmware (fanen _Security_), så indstil **Secure Boot** til **Enabled**, **Select Secure Mode** til **Audit Mode**, og indstil derefter under _Expert Key Management_ **Custom Mode** til **Enabled** og **Delete all Keys** til **YES**, og accepter bekræftelseskoden, der vises ved genstart. Secure Boot-håndhævelse forbliver slået fra, mens firmwaren er i Audit Mode. Start Omarchy, og åbn _Opsætning > Sikkerhed > Secure Boot_. Vælg **Tilmeld Secure Boot-nøgler igen**, hvis det tilbydes, bekræft derefter **Slå Secure Boot til nu?**, og følg guidens genstartsinstruktioner. |
| `SecureBoot=0` efter genstart | Slå **Secure Boot** til i dine UEFI-indstillinger. På ASUS-kort, så indstil også **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-fejl | Et andet værktøj, såsom `sbctl sign`, gensignerede Omarchys opstartsfiler. Kør `sudo omarchy boot secure status`, og brug `sudo sbctl remove-file <path>` til hver sti, der er anført på linjen `sbctl tracking`. Hvis fejlen nævner kernen, så geninstaller den med `sudo pacman -S linux-omarchy`. Hvis den nævner loaderen, så kør `sudo pacman -S systemd-boot-omarchy-signed`. Kør derefter `sudo omarchy boot rebuild`. Brug ikke `sbctl sign` på Omarchys filer. |
| Fabriksnulstilling eller gendannelse af snapshot nægter at køre | [Slå Secure Boot fra](#turn-off-secure-boot) først. |
