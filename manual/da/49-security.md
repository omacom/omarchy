# Sikkerhed

Omarchy tager sikkerhed ekstremt alvorligt. Dette skal være et operativsystem, som du kan bruge til at udføre _Real Work_ i _Real World_, hvor tab af en bærbar computer ikke kan føre til en sikkerhedsnødsituation. Ud af boksen, uden at du skal sætte noget op:

- **Den aktuelle Omarchy ISO krypterer dit system og dine filer.** Den bruger LUKS, standarden for Linux-diskkryptering. Din diskadgangskode beskytter dine filer, hvis din computer bliver væk eller stjålet. Ældre installationer kan være sat op uden kryptering.
- **Firewallen er slået til.** Al indgående trafik blokeres undtagen den lille smule, et hjemmenetværk har brug for. Se [firewallen](#the-firewall).
- **Sikkerhedsrettelser ankommer hurtigt.** Arch, distributionen som Omarchy er bygget på, er en rullende distribution, så en rettelse til enhver sårbarhed er tilgængelig, så snart den er pakket. Kør `omarchy update`, og du har den.
- **Din software kommer fra en kort liste af kilder.** Se [hvor din software kommer fra](#where-your-software-comes-from).

Resten af dette kapitel er det, du kan ændre: dine adgangskoder, hvornår maskinen beder om dem, hvordan du afleverer en maskine videre, og Secure Boot. For login med fingeraftryk og FIDO2, se [hardwaregodkendelse](38-hardware-authentication.md).

## Ændring af dine adgangskoder

En krypteret installation har to adgangskoder: den ene låser drevet op ved opstart, den anden er til login og `sudo`. Opsætningen gør dem til den samme, og _Update > Password_ i Omarchy-menuen (`Super + Space`) ændrer begge sammen, så de forbliver den samme. Den beder om den nuværende drevadgangskode, derefter den nye, ændrer drevets, og sætter derefter din loginadgangskode, så den matcher.

- På en maskine uden drevkryptering ændrer den kun din loginadgangskode.
- Hvis en ændring bliver afbrudt, skal du køre _Update > Password_ igen. Den beder om den adgangskode, der låser drevet op nu, fuldfører ændringen og sætter din loginadgangskode til den.
- For at ændre adgangskoden til et andet krypteret drev skal du køre `omarchy drive password` i en terminal.

## Adgangskodefri sudo

Nogle gange ønsker du, at `sudo` skal holde op med at spørge, oftest når en AI-agent udfører et langt stykke systemarbejde for dig. _Setup > Security > Passwordless Sudo_ spørger, hvor længe adgangen skal tillades: **15 minutes**, **1 Hour**, **1 Day** eller **Permanently**. Et rødt advarselsikon vises ved siden af de andre indikatorer i den øverste bjælke, mens adgangen er aktiv. Klik på det eller kør kommandoen igen for at slå adgangen fra. Du kan også angive dit eget antal minutter (fra 1 til 1440) med `omarchy security passwordless sudo 30`, eller bruge `omarchy security passwordless sudo permanent`.

Tidsbegrænset adgang udløber automatisk, også umiddelbart efter genoptagelse fra en dvale, som krydsede deadline. Genstart af computeren afslutter den tidligt. Permanent adgang overlever genstarter og forbliver aktiveret, indtil du deaktiverer den.

En Omarchy-opdatering kan afslutte tidsbegrænset adgang tidligt. Og hvis kommandoen rapporterer en autorisations- eller oprydningsfejl, skal du løse den, før du prøver igen: en fejl betyder ikke, at adgangskodefri adgang er slået fra.

Vær klarsynet om dette: mens den er slået til, kan alt, der kører som din bruger, gøre alt som root uden at blive spurgt. Det er hele pointen, og det er også hele risikoen.

## Adgangskodefrit login

Nogle maskiner skal starte, uden at nogen er der til at indtaste diskadgangskoden: en fjernmaskine, en hjemmeserver eller en, du har overdraget til en agent. _Setup > Security > Passwordless Login_ lægger en nøgle, der låser disken op, i opstartsimage, så maskinen starter direkte til dit skrivebord, for **Next boot**, **Next 3 boots** eller **Always**. Opvågning fra dvale holder også op med at bede om din adgangskode. Kør den igen for at slå den fra, hvilket fjerner nøglen fra disken.

Mens den er slået til, beskytter krypteringen ikke længere maskinen mod nogen, der tager den: nøglen rejser med den. Slå den kun til, så længe du har brug for den. (For håndfri installationer af sådanne maskiner, se [uovervågede installationer](06-unattended-installs.md).)

## SSH-nøgler

Enhver computer med en TPM, sikkerhedschippen indbygget i de fleste bærbare computere siden 2016, kan have sin egen SSH-nøgle, bundet til den chip. Intet hemmeligt kopieres nogensinde mellem dine computere, og tab af en bærbar computer betyder, at du fjerner én nøgle. Kør `omarchy security ssh key` for at se denne computers offentlige nøgle. Første gang opretter den en.

Nøglen virker uden en adgangsfrase eller en prompt, og dens fil er ubrugelig på enhver anden maskine, så den kan ikke kopieres væk og bruges et andet sted. Et program, der kører som dig på denne computer, kan stadig bruge den, mens det kører. TPM-nøgler er ECDSA, ikke Ed25519, hvilket både GitHub og OpenSSH accepterer.

En computer uden en TPM, såsom en Apple Silicon Mac, får ingen nøgle fra Omarchy. Medbring din egen, med en adgangsfrase.

For at bruge nøglen mellem dine computere skal du logge ind med `gh auth login` for at vise Publish og Revoke i SSH-menuen.

1. Vælg _Setup > Security > SSH > Publish SSH Key to GitHub_ på hver computer, eller kør `omarchy security ssh publish`. Den opretter nøglen, hvis der ikke er en endnu, kopierer den og åbner GitHubs side til at tilføje den. Giv den computerens navn som titel, så du kan kende dem fra hinanden. Det er også det, der lader dig `git push` over SSH.
2. På en computer, du vil logge ind på, skal du vælge _Setup > Security > SSH > Allow SSH Logins_ og vælge at hente dine nøgler fra GitHub.
3. Når du tilføjer eller pensionerer en computer, skal du vælge _Setup > Security > SSH > Sync SSH Keys from GitHub_ (eller køre `omarchy security ssh sync`) på dem, du logger ind på. Den tilføjer de nøgler, der er offentliggjort siden sidst, og fjerner dem, du har slettet fra GitHub. Nøgler, du har tilføjet manuelt, lades i fred. Hver konto er fastgjort til dens GitHub-konto-ID, så hvis en anden nogensinde overtager dit brugernavn, nægter sync i stedet for at slippe deres nøgler ind. Efter omdøbning af din egen konto skal du synkronisere det nye navn.

For at pensionere en computer eller afskære en, du har mistet, skal du vælge _Setup > Security > SSH > Revoke SSH Key on GitHub_ (eller køre `omarchy security ssh revoke`). Den åbner GitHubs side med dine nøgler og viser denne computers fingeraftryk, så du kan slette den rigtige, og derefter synkronisere som i trin 3. Hvis du sletter den sidste nøgle på din GitHub-konto, nægter sync i stedet for at låse dig ude, så fjern dens `github:`-linje fra `~/.ssh/authorized_keys` manuelt.

Hvis hver nøgle på en synkroniseret konto allerede har lokale SSH-begrænsninger, registrerer sync dens GitHub-konto-ID i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Fjern den kommentar for at stoppe synkroniseringen, mens du beholder dine begrænsede nøgler.

GitHub fjerner nøgler, der ikke har været brugt med det i et år. En computer, der kun nogensinde logger ind på dine andre computere, vil falde fra på den måde, og den næste synkronisering fjerner dens adgang.

## SSH-agent

På en computer med en TPM kører Omarchy en SSH-agent ud af boksen: TPM-agenten, som holder denne computers nøgle. Andre nøgler, du tilføjer med `ssh-add`, går videre til OpenSSHs egen agent bag den, så én agent betjener begge, og du indtaster en nøgles adgangsfrase én gang pr. login.

Hvis du tidligere har sat den ældre gcr-agent op, lod Omarchy den være. Vælg _Setup > Security > SSH > Switch SSH to TPM_ for at skifte over, og log derefter ud og ind igen. Den opretter denne computers nøgle, og hvis `~/.ssh/config` sender ssh til gcr, peger den den linje mod TPM-agenten og beholder den gamle fil som `~/.ssh/config.bak`. Kør `ssh-add path/to/private-key` efter hvert login for at låse en nøgle op, som gcr plejede at låse op fra din nøglering.

Hvis du bruger 1Password til SSH, sender dens `IdentityAgent`-linje i `~/.ssh/config` ssh forbi denne computers nøgle, og `omarchy security ssh key` siger det. Fjern den linje for at bruge TPM-nøglen, eller behold begge: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` viser, hvordan du lader TPM-agenten også nå 1Passwords nøgler.

## Firewallen

Firewallen er slået til som standard og blokerer al indgående trafik, med få undtagelser:

| Tilladt ind | Hvorfor |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildeling |
| Multicast DNS (port 5353) | Lader printere og andre enheder på dit netværk finde hinanden. Den annoncerer også din computers navn der. |
| Ping, DHCP og UPnP-discovery | UFWs standardtilladelser, herunder at få en adresse fra din router |
| DNS-forespørgsler fra Docker-containere | Accepteres kun på Docker-bridgeadressen (172.17.0.1), computerens egen resolver, fra de private adresseområder, Docker giver sine containere |

To ting mere er låst, som du måske ville forvente var åbne:

- **SSH er slået fra**, indtil du slår den til via _Setup > Security > SSH > Allow SSH Logins_, som autoriserer din SSH-nøgle, slår adgangskodelogins fra og først derefter åbner port 22 (hastighedsbegrænset mod brute force). _Stop SSH Logins_ i den samme menu slår den fra igen.
- **Docker kan ikke åbne porte mod verden ved et uheld.** Omarchy bruger opsætningen [ufw-docker](https://github.com/chaifeng/ufw-docker) til at forhindre, at dine containere bliver eksponeret.

## Hvor din software kommer fra

Som standard er Omarchy kun afhængig af pakker fra Archs egne core/extra/multilib-repositories (Arch Linux ARMs på ARM-maskiner) og dets eget Omarchy Package Repository. Du kan installere software fra AUR, men basisinstallationen gør det ikke. Kun få valgfrie installationer, ligesom tredjepartsbrowserne, henter fra AUR.

Omarchys distributionsinfrastruktur (ISOerne, Omarchy-pakkerne, Arch-spejlet) hostes på Cloudflares CDN, bag dets DDoS-beskyttelse, som holder det tilgængeligt. Alt er signeret, se [signeringsnøgler](#signing-keys).

## Videregivelse af en maskine, du allerede har brugt

Hvis du overdrager din maskine til en anden, behøver du ikke at geninstallere den. Kør _Remove > Factory Reset_ i Omarchy-menuen, indtast `reset` for at bekræfte, indtast din drevkrypteringsadgangskode, hvis du bliver bedt om det, og genstart.

Det sletter hver brugerkonto og alt i `/home`, smider alle pakker og systemændringer væk, som du har foretaget siden installationen, og rydder maskinens identitet: netværksforbindelser, host-nøgler og det hele. Det, der kommer op igen, er opsætningsguiden fra første opstart, klar til, at dens nye ejer kan indtaste deres eget navn og en adgangskode, som også låser drevet op, hvis det er krypteret.

Tre ting, du skal vide først:

- Det virker ved at gendanne det baseline-[snapshot](48-system-snapshots.md), som installeren tager, så det er kun tilgængeligt på maskiner installeret fra Omarchy ISOen.
- Fabriksnulstilling er ikke en sikker sletning. På et ukrypteret drev sletter den dine filer, og på et krypteret ændrer den adgangskoden uden at genkryptere det, der var der. Hvis dataene var følsomme, skal du bruge drevproducentens procedure til sikker sletning, før du geninstallerer og overdrager maskinen.
- Hvis du slog Secure Boot til, skal du [slå den fra](#turn-off-secure-boot), før nulstillingen. En maskine, der blev flyttet til systemd-boot for Secure Boot, går tilbage til sin oprindelige bootloader, så dens næste ejer sætter Secure Boot op fra starten.

## Signeringsnøgler

Hver Omarchy ISO og pakke er signeret, så du kan kontrollere, at det, du downloadede, er det, Omarchy udgav. Den offentlige nøgle til alle ISO-signaturer og pakker fra Omarchy-repoet er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificer på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` indeholder den også, og det er sådan, enhver fremtidig nøgleændring når din maskine.

Du kan finde signaturen for enhver ISO-udgivelse ved at tilføje `.sig` til dens URL, ligesom `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Den kinesiske udgaves ISOer starter med `omarchy-cn` i stedet, ligesom `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din computer til at kontrollere, at bootloaderen (det lille program, der starter Omarchy) og kernen er signeret, før den starter dem, så intet, der er manipuleret med, kan indlæses ved opstart. Du har ikke brug for den til daglig brug, men nogle spil gør, ligesom [Fortnite](23-gaming.md#fortnite).

Den virker på de fleste Intel- og AMD-PCer og på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU og den signerede ARM64-kerne (`linux-omarchy-efi-signed`, såsom understøttede Snapdragon-bærbare). Den er ikke tilgængelig på Macs, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eller ARM-maskiner uden TPM 2.0 eller UEFI Secure Boot-nøgleadministration. ZBook har brug for en omvej for dvale, som konflikter med Secure Boot.

Den nemmeste måde at sætte den op på er _Setup > Security > Secure Boot_ i Omarchy-menuen (`Super + Space`), som fører dig gennem alt herunder og genåbner efter hver genstart. Hvis det menupunkt ikke er der, er Secure Boot ikke tilgængelig på denne installation. Trinene herunder er det samme gjort manuelt.

Flere trin sker i dine UEFI-indstillinger, firmwarens opsætningsskærm, som plejede at blive kaldt BIOS. `systemctl reboot --firmware-setup` genstarter direkte ind i den.

### Før du starter

Vid, hvad du giver afkald på:

- Dvale virker ikke, mens Secure Boot er slået til.
- Nogle ældre snapshots kan ikke gendannes.

Kontrollér derefter hver af disse:

- **Windows med BitLocker?** [Suspender BitLocker](#windows-and-bitlocker), før du ændrer noget i dine UEFI-indstillinger.
- **Opdateret?** Kør `omarchy update`, og genstart, hvis den beder dig om det.
- **TPM 2.0 og IOMMU slået til?** I dine UEFI-indstillinger skal du slå **TPM 2.0**, sikkerhedschippen i din computer (ofte kaldet Intel PTT eller AMD fTPM), og **IOMMU** til, som afskærmer, hvad enheder kan nå i hukommelsen (Intel VT-d eller AMD-Vi).
- **Kan du rydde Secure Boot-nøglerne?** Dine UEFI-indstillinger skal lade dig gøre det. Nogle bærbare, ligesom mange Razer Blades, gør ikke, og kan endnu ikke bruge Secure Boot.
- **Stadig på Limine med en MBR-disk?** Før Omarchy kan skifte til systemd-boot for Secure Boot, skal disken, der holder din EFI-systempartition, bruge GPT. Skiftet stopper, før det foretager ændringer, hvis det finder MBR (`dos`).
- **Hvilken bootloader?** Kør `omarchy boot backend`. Hvis den siger `limine`, skal du bruge menuen i stedet for trinene herunder, fordi den først flytter din computer til systemd-boot, bootloaderen, som Secure Boot har brug for. Det tager to genstarter og kan ikke fortrydes. Flytningen sletter dine ældre snapshots, og Windows kan falde fra opstartsmenuen, så sørg for, at din computers egen opstartsmenu kan starte Windows, før du begynder.

### Slå Secure Boot til

1. Kontrollér, om din computer er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke udskriver noget, er du klar. Hvis den rapporterer et problem, skal du løse det (se [Fejlfinding](#troubleshooting)) og køre kontrollen igen.

2. Hvis du allerede har sat Omarchy Secure Boot op og beholdt dens nøgler, eller du administrerer dine nøgler med `sbctl`, skal du springe til trin 3. Hvis du er afhængig af andre brugerdefinerede Secure Boot-nøgler, skal du stoppe her og tjekke med den, der administrerer de nøgler. Rydning af dem kan forhindre et andet operativsystem i at starte. Ellers skal du genstarte ind i dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, rydde alle Secure Boot-nøgler som vist i tabellen herunder, og derefter gemme og afslutte.

3. Tilbage i Omarchy skal du tilmelde Secure Boot-nøglerne:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14 skal du genstarte direkte ind i UEFI-indstillinger med `systemctl reboot --firmware-setup` og sætte **Secure Boot** til **Enabled**, før du starter Omarchy. Ved første opstart umiddelbart efter **Clear All Secure Boot Keys** kan HP-firmware slette nyligt tilmeldte nøgler én gang (også når du går direkte ind i UEFI); hvis UEFI stadig viser **Platform Key: Not Enrolled**, skal du afslutte uden at gemme, tilmelde én gang til og derefter aktivere **Secure Boot** i UEFI. På andre modeller skal du genstarte normalt.

4. De fleste computere slår selv Secure Boot til efter dette. Hvis din ikke gør, skal du slå den til i dine UEFI-indstillinger. På ASUS-kort skal du også sætte **OS Type** til **Windows UEFI Mode**.

5. Kontrollér, at det virker. Hver linje bør sige `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du suspenderede BitLocker, skal du starte ind i Windows og [slå den til igen](#windows-and-bitlocker).

### Rydning af Secure Boot-nøgler

Vælg den mulighed, der rydder **alle** nøgler. Vælg ikke **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menunavne varierer mellem modeller, så tjek din computers manual, hvis du ikke kan finde den.

| Mærke | Hvor du finder den |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivér **Custom Mode**, derefter **Delete All Keys**. Lad Custom Mode være slået til. På modeller med en InsydeH2O _Security_-menu (såsom XPS 13 DX13260) skal du sætte **Secure Boot** til **Enabled**, **Select Secure Mode** til **Audit Mode**, derefter under _Expert Key Management_ aktivere **Custom Mode** og sætte **Delete all Keys** til **YES**; acceptér enhver bekræftelseskode, der vises ved genstart. Se [Fejlfinding](#troubleshooting). Hvis skærmen forbliver sort ved opstart derefter på en stationær med et grafikkort, skal du sætte monitoren i bundkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På nogle modeller rydder **Reset to Setup Mode** ikke dem alle. |
| **ASUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, slå **Provision Factory Default Keys** fra, derefter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Reset to Setup Mode_. Svar nej, hvis den tilbyder at **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, og bekræft derefter, når du genstarter. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lad **Enforce Secure Boot** være slået til. |

### Windows og BitLocker

BitLocker er Windows' diskkryptering, og den kan kræve sin gendannelsesnøgle, når opstartsopsætningen ændres. Så hvis du også bruger Windows med BitLocker, skal du suspendere den, mens du sætter Secure Boot op. (Suspendering er nok her. Installation af Omarchy ved siden af Windows er anderledes: til det skal BitLocker være [slået helt fra](04-dual-boot-install.md#bitlocker).)

Gem først din 48-cifrede gendannelsesnøgle et andet sted end denne computer. Før du ændrer nogen UEFI-indstillinger, skal du derefter åbne en terminal som administrator i Windows og køre:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til at slå BitLocker til igen, skal du starte Windows fra din computers egen opstartsmenu og køre dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå Secure Boot fra

1. Hvis du bruger Windows med BitLocker, skal du [suspendere den](#windows-and-bitlocker) først.
2. Genstart ind i dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, og sæt **Secure Boot** til **Disabled**.
3. Tilbage i Omarchy skal du køre:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du suspenderede BitLocker, skal du starte ind i Windows og [slå den til igen](#windows-and-bitlocker).

### Fejlfinding

| Problem | Løsning |
|---|---|
| Kontrollen nævner DKMS-moduler | DKMS-moduler er drivere, din computer selv har bygget, og Secure Boot kan ikke indlæse dem. Fjern den `-dkms`-pakke, den navngiver, og dens efterladte mappe i `/var/lib/dkms`, eller erstat den med Omarchys signerede version, såsom `linux-omarchy-nvidia-open` til `nvidia-open-dkms`. Til Xbox-controllere skal du køre `omarchy install gaming xbox-controllers`. Signerede drivere kræver, at `linux-omarchy` er din eneste kerne og ikke holdes tilbage fra opdateringer. |
| TPM 2.0 mangler | Slå **TPM 2.0** (Intel PTT eller AMD fTPM) til i dine UEFI-indstillinger. Hvis der er en PCR-bankindstilling, skal du vælge **SHA-256**. |
| IOMMU er ikke tilgængelig | Slå **Intel VT-d** eller **AMD-Vi** til i dine UEFI-indstillinger. |
| `iommu.passthrough=0 missing or overridden` | Kør `sudo omarchy boot rebuild`, og genstart. |
| En `immutable`-nøglefejl under tilmelding | Din firmware har måske kun ryddet én nøgle. Hvis du sætter op med nye nøgler, skal du bruge muligheden, der rydder **alle** Secure Boot-nøgler. |
| Opsætningen bliver ved med at bede dig om at rydde nøglerne, eller UEFI tilbyder kun **Audit Mode** | På berørt Dell-firmware skal du rydde alle Secure Boot-nøgler og vælge **Audit Mode** i UEFI. På XPS 13 DX13260 InsydeH2O-firmware (fanen _Security_) skal du sætte **Secure Boot** til **Enabled**, **Select Secure Mode** til **Audit Mode**, derefter under _Expert Key Management_ sætte **Custom Mode** til **Enabled** og **Delete all Keys** til **YES** og acceptere bekræftelseskoden, der vises ved genstart. Secure Boot-håndhævelse forbliver slået fra, mens firmwaren er i Audit Mode. Start Omarchy, og åbn _Setup > Security > Secure Boot_. Vælg **Re-enroll Secure Boot keys**, hvis den tilbydes, bekræft derefter **Enable Secure Boot now?** og følg guidens genstartsinstruktioner. |
| `SecureBoot=0` efter genstart | Slå **Secure Boot** til i dine UEFI-indstillinger. På ASUS-kort skal du også sætte **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-fejl | Et andet værktøj, såsom `sbctl sign`, har gensigneret Omarchys opstartsfiler. Kør `sudo omarchy boot secure status`, og brug `sudo sbctl remove-file <path>` for hver sti, der er listet på `sbctl tracking`-linjen. Hvis fejlen navngiver kernen, skal du geninstallere den med `sudo pacman -S linux-omarchy`. Hvis den navngiver loaderen, skal du køre `sudo pacman -S systemd-boot-omarchy-signed`. Kør derefter `sudo omarchy boot rebuild`. Brug ikke `sbctl sign` på Omarchys filer. |
| Fabriksnulstilling eller snapshotgendannelse nægter at køre | [Slå Secure Boot fra](#turn-off-secure-boot) først. |
