# Sikkerhed

Omarchy tager sikkerhed ekstremt alvorligt. Dette skal være et operativsystem, du kan bruge til at udføre _Rigtigt Arbejde_ i _Den Virkelige Verden_, hvor det at miste en bærbar computer ikke kan føre til en sikkerhedsnødsituation. Lige fra start, uden at du skal sætte noget op:

- **Den nuværende Omarchy ISO krypterer dit system og dine filer.** Den bruger LUKS, den standardmæssige Linux-diskkryptering. Din diskadgangskode beskytter dine filer, hvis din computer bliver væk eller stjålet. Ældre installationer kan være sat op uden kryptering.
- **Firewallen er slået til.** Al indgående trafik blokeres undtagen det lille, et hjemmenetværk har brug for. Se [firewallen](#the-firewall).
- **Sikkerhedsrettelser ankommer hurtigt.** Arch, den distribution Omarchy er bygget på, er en rullende distribution, så en rettelse til enhver sårbarhed er tilgængelig, så snart den er pakket. Kør `omarchy update`, og du har den.
- **Din software kommer fra en kort liste af kilder.** Se [hvor din software kommer fra](#where-your-software-comes-from).

Resten af dette kapitel er det, du kan ændre: dine adgangskoder, hvornår maskinen beder om dem, hvordan du giver en maskine videre, og Secure Boot. For fingeraftryks- og FIDO2-login, se [hardwareautentificering](38-hardware-authentication.md).

## Ændring af dine adgangskoder

En krypteret installation har to adgangskoder: den ene låser drevet op ved opstart, den anden er til login og `sudo`. Opsætningen gør dem til den samme, og _Opdater > Adgangskode_ i Omarchy-menuen (`Super + Space`) ændrer begge sammen, så de forbliver den samme. Den beder om den nuværende drevadgangskode, derefter den nye, ændrer drevets og sætter derefter din loginadgangskode, så den matcher.

- På en maskine uden drevkryptering ændrer den kun din loginadgangskode.
- Hvis en ændring afbrydes, så kør _Opdater > Adgangskode_ igen. Den beder om den adgangskode, der låser drevet op nu, fuldfører ændringen og sætter din loginadgangskode til den.
- For at ændre adgangskoden til et andet krypteret drev skal du køre `omarchy drive password` i en terminal.

## Adgangskodefri sudo

Nogle gange vil du have `sudo` til at holde op med at spørge, oftest når en AI-agent udfører et langt stykke systemarbejde for dig. _Opsætning > Sikkerhed > Adgangskodefri Sudo_ spørger, hvor længe adgangen skal tillades: **15 minutter**, **1 time**, **1 dag** eller **Permanent**. Et rødt advarselsikon vises ved siden af de andre indikatorer i den øverste linje, mens adgangen er aktiv. Klik på det eller kør kommandoen igen for at slå adgangen fra. Du kan også angive dit eget antal minutter (fra 1 til 1440) med `omarchy security passwordless sudo 30` eller bruge `omarchy security passwordless sudo permanent`.

Tidsbegrænset adgang udløber automatisk, også umiddelbart efter genoptagelse fra en søvn, der krydsede fristen. Genstart af computeren afslutter den tidligt. Permanent adgang overlever genstarter og forbliver aktiveret, indtil du deaktiverer den.

En Omarchy-opdatering kan afslutte tidsbegrænset adgang tidligt. Og hvis kommandoen rapporterer en autorisations- eller oprydningsfejl, skal du løse den, før du prøver igen: en fejl betyder ikke, at adgangskodefri adgang er slået fra.

Vær klarøjet omkring denne: mens den er slået til, kan alt, der kører som din bruger, gøre alt som root uden at blive spurgt. Det er hele pointen, og det er også hele risikoen.

## Adgangskodefrit login

Nogle maskiner skal starte, uden at nogen er der til at indtaste diskadgangskoden: en fjernmaskine, en hjemmeserver eller en, du har overdraget til en agent. _Opsætning > Sikkerhed > Adgangskodefrit Login_ lægger en nøgle, der låser disken op, i opstartsbilledet, så maskinen starter direkte til dit skrivebord, for **Næste opstart**, **Næste 3 opstarter** eller **Altid**. Opvågning fra søvn holder også op med at bede om din adgangskode. Kør den igen for at slå den fra, hvilket fjerner nøglen fra disken.

Mens den er slået til, beskytter krypteringen ikke længere maskinen mod nogen, der tager den: nøglen rejser med den. Slå den kun til, så længe du har brug for den. (For håndfri installationer af sådanne maskiner, se [uovervågede installationer](06-unattended-installs.md).)

## SSH-nøgler

Enhver computer med en TPM, sikkerhedschippen indbygget i de fleste bærbare computere siden 2016, kan have sin egen SSH-nøgle, bundet til den chip. Intet hemmeligt kopieres nogensinde mellem dine computere, og at miste en bærbar computer betyder at fjerne én nøgle. Kør `omarchy security ssh key` for at se denne computers offentlige nøgle. Første gang opretter den en.

Nøglen fungerer uden en adgangssætning eller en prompt, og dens fil er ubrugelig på enhver anden maskine, så den kan ikke kopieres væk og bruges et andet sted. Et program, der kører som dig på denne computer, kan stadig bruge den, mens det kører. TPM-nøgler er ECDSA, ikke Ed25519, hvilket både GitHub og OpenSSH accepterer.

En computer uden en TPM, såsom en Apple Silicon Mac, får ingen nøgle fra Omarchy. Medbring din egen, med en adgangssætning.

For at bruge nøglen mellem dine computere skal du logge ind med `gh auth login` for at vise Udgiv og Tilbagekald i SSH-menuen.

1. Vælg _Opsætning > Sikkerhed > SSH > Udgiv SSH-nøgle til GitHub_ på hver computer, eller kør `omarchy security ssh publish`. Den opretter nøglen, hvis der ikke er en endnu, kopierer den og åbner GitHubs side til at tilføje den. Giv den en titel med computerens navn, så du kan kende dem fra hinanden. Det er også det, der lader dig `git push` over SSH.
2. På en computer, du vil logge ind på, skal du vælge _Opsætning > Sikkerhed > SSH > Tillad SSH-logins_ og vælge at hente dine nøgler fra GitHub.
3. Når du tilføjer eller pensionerer en computer, skal du vælge _Opsætning > Sikkerhed > SSH > Synkroniser SSH-nøgler fra GitHub_ (eller køre `omarchy security ssh sync`) på dem, du logger ind på. Den tilføjer de nøgler, der er udgivet siden sidst, og fjerner dem, du har slettet fra GitHub. Nøgler, du tilføjede manuelt, lades i fred. Hver konto er fastgjort til sit GitHub-konto-ID, så hvis nogen anden nogensinde overtager dit brugernavn, nægter synkroniseringen i stedet for at lukke deres nøgler ind. Efter omdøbning af din egen konto skal du synkronisere det nye navn.

For at pensionere en computer eller afskære en, du har mistet, skal du vælge _Opsætning > Sikkerhed > SSH > Tilbagekald SSH-nøgle på GitHub_ (eller køre `omarchy security ssh revoke`). Den åbner GitHubs side med dine nøgler og viser denne computers fingeraftryk, så du kan slette den rigtige, og synkroniser derefter som i trin 3. Hvis du sletter den sidste nøgle på din GitHub-konto, nægter synkroniseringen i stedet for at låse dig ude, så fjern dens `github:`-linje fra `~/.ssh/authorized_keys` manuelt.

Hvis hver nøgle på en synkroniseret konto allerede har lokale SSH-begrænsninger, registrerer synkroniseringen sit GitHub-konto-ID i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Fjern den kommentar for at stoppe synkroniseringen, mens du beholder dine begrænsede nøgler.

GitHub fjerner nøgler, der ikke har været brugt med det i et år. En computer, der kun nogensinde logger ind på dine andre computere, vil falde fra på den måde, og den næste synkronisering fjerner dens adgang.

## SSH-agent

På en computer med en TPM kører Omarchy en SSH-agent lige fra start: TPM-agenten, som holder denne computers nøgle. Andre nøgler, du tilføjer med `ssh-add`, går videre til OpenSSHs egen agent bag den, så én agent betjener begge, og du indtaster en nøgles adgangssætning én gang pr. login.

Hvis du satte den ældre gcr-agent op før, lod Omarchy den være i fred. Vælg _Opsætning > Sikkerhed > SSH > Skift SSH til TPM_ for at flytte over, log derefter ud og ind igen. Den opretter denne computers nøgle, og hvis `~/.ssh/config` sender ssh til gcr, peger den den linje på TPM-agenten og beholder den gamle fil som `~/.ssh/config.bak`. Kør `ssh-add path/to/private-key` efter hvert login for at låse en nøgle op, som gcr plejede at låse op fra din nøglering.

Hvis du bruger 1Password til SSH, sender dens `IdentityAgent`-linje i `~/.ssh/config` ssh forbi denne computers nøgle, og `omarchy security ssh key` siger det. Fjern den linje for at bruge TPM-nøglen, eller behold begge: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` viser, hvordan du lader TPM-agenten nå 1Passwords nøgler også.

## Firewallen

Firewallen er slået til som standard og blokerer al indgående trafik med nogle få undtagelser:

| Tilladt ind | Hvorfor |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildeling |
| Multicast DNS (port 5353) | Lader printere og andre enheder på dit netværk finde hinanden. Den annoncerer også din computers navn der. |
| Ping, DHCP og UPnP-opdagelse | UFWs standardtilladelser, herunder at få en adresse fra din router |
| DNS-forespørgsler fra Docker-containere | Accepteres kun på Docker-bro-adressen (172.17.0.1), computerens egen resolver, fra de private adresseområder, Docker giver sine containere |

To ting mere er låst, som du måske ville forvente var åbne:

- **SSH er slået fra**, indtil du slår den til via _Opsætning > Sikkerhed > SSH > Tillad SSH-logins_, hvilket autoriserer din SSH-nøgle, slår adgangskodelogins fra og først derefter åbner port 22 (hastighedsbegrænset mod brute force). _Stop SSH-logins_ i den samme menu slår den fra igen.
- **Docker kan ikke åbne porte til verden ved et uheld.** Omarchy bruger [ufw-docker](https://github.com/chaifeng/ufw-docker)-opsætningen til at forhindre, at dine containere bliver eksponeret.

## Hvor din software kommer fra

Som standard stoler Omarchy kun på pakker fra Archs egne core/extra/multilib-lagre (Arch Linux ARMs på ARM-maskiner) og sit eget Omarchy Package Repository. Du kan installere software fra AUR, men basisinstallationen gør det ikke. Kun nogle få valgfrie installationer, som tredjepartsbrowserne, henter fra AUR.

Omarchys distributionsinfrastruktur (ISOerne, Omarchy-pakkerne, Arch-spejlet) hostes på Cloudflares CDN bag dens DDoS-beskyttelse, hvilket holder den tilgængelig. Alt er signeret, se [signeringsnøgler](#signing-keys).

## Sådan giver du en maskine videre, som du allerede har brugt

Hvis du overdrager din maskine til en anden, behøver du ikke geninstallere den. Kør _Fjern > Fabriksnulstilling_ i Omarchy-menuen, skriv `reset` for at bekræfte, indtast din drevkrypteringsadgangskode, hvis du bliver bedt om det, og genstart.

Det sletter hver brugerkonto og alt i `/home`, smider alle pakker og systemændringer væk, du har foretaget siden installationen, og rydder maskinens identitet: netværksforbindelser, værtsnøgler og det hele. Det, der kommer op igen, er opsætningsguiden fra første opstart, klar til, at dens nye ejer kan indtaste sit eget navn og en adgangskode, som også låser drevet op, hvis det er krypteret.

Tre ting, du skal vide først:

- Den virker ved at gendanne det grundlæggende [øjebliksbillede](48-system-snapshots.md), installationsprogrammet tager, så den er kun tilgængelig på maskiner installeret fra Omarchy ISOen.
- Fabriksnulstilling er ikke en sikker sletning. På et ukrypteret drev sletter den dine filer, og på et krypteret drev ændrer den adgangskoden uden at genkryptere det, der var der. Hvis dataene var følsomme, så brug drevproducentens sikre sletteprocedure, før du geninstallerer og overdrager maskinen.
- Hvis du slog Secure Boot til, så [slå den fra](#turn-off-secure-boot) før nulstillingen. En maskine, der blev flyttet til systemd-boot til Secure Boot, går tilbage til sin oprindelige bootloader, så dens næste ejer sætter Secure Boot op fra starten.

## Signeringsnøgler

Hver Omarchy ISO og pakke er signeret, så du kan kontrollere, at det, du downloadede, er det, Omarchy udgav. Den offentlige nøgle til alle ISO-signaturer og Omarchy-lagerpakker er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificer hos openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` indeholder den også og er den måde, enhver fremtidig nøgleændring når din maskine på.

Du kan finde signaturen for enhver ISO-udgivelse ved at tilføje `.sig` til dens URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kina-udgavens ISOer starter i stedet med `omarchy-cn`, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din computer til at kontrollere, at bootloaderen (det lille program, der starter Omarchy) og kernen er signeret, før den starter dem, så intet, der er pillet ved, kan indlæses ved opstart. Du har ikke brug for den til daglig brug, men nogle spil gør, som [Fortnite](23-gaming.md#fortnite).

Den virker på de fleste Intel- og AMD-PCer og på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU og den signerede ARM64-kerne (`linux-omarchy-efi-signed`, såsom understøttede Snapdragon-bærbare computere). Den er ikke tilgængelig på Macs, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eller ARM-maskiner uden TPM 2.0 eller UEFI Secure Boot-nøglehåndtering. ZBook har brug for en workaround til søvn, der er i konflikt med Secure Boot.

Den nemmeste måde at sætte den op på er _Opsætning > Sikkerhed > Secure Boot_ i Omarchy-menuen (`Super + Space`), som guider dig gennem alt nedenfor og genåbner efter hver genstart. Hvis det menupunkt ikke er der, er Secure Boot ikke tilgængelig på denne installation. Trinene nedenfor er det samme gjort manuelt.

Flere trin sker i dine UEFI-indstillinger, firmwareopsætningsskærmen, der plejede at blive kaldt BIOS. `systemctl reboot --firmware-setup` genstarter direkte til den.

### Før du starter

Ved, hvad du giver afkald på:

- Dvale virker ikke, mens Secure Boot er slået til.
- Nogle ældre øjebliksbilleder kan ikke gendannes.

Kontrollér derefter hvert af disse:

- **Windows med BitLocker?** [Suspender BitLocker](#windows-and-bitlocker), før du ændrer noget i dine UEFI-indstillinger.
- **Opdateret?** Kør `omarchy update`, og genstart, hvis den beder dig om det.
- **TPM 2.0 og IOMMU slået til?** I dine UEFI-indstillinger skal du slå **TPM 2.0** til, sikkerhedschippen i din computer (ofte kaldet Intel PTT eller AMD fTPM), og **IOMMU**, som afskærmer, hvad enheder kan nå i hukommelsen (Intel VT-d eller AMD-Vi).
- **Kan du rydde Secure Boot-nøglerne?** Dine UEFI-indstillinger skal lade dig gøre det. Nogle bærbare computere, som mange Razer Blades, gør ikke, og kan endnu ikke bruge Secure Boot.
- **Stadig på Limine med en MBR-disk?** Før Omarchy kan skifte til systemd-boot til Secure Boot, skal disken, der holder din EFI-systempartition, bruge GPT. Skiftet stopper, før det foretager ændringer, hvis det finder MBR (`dos`).
- **Hvilken bootloader?** Kør `omarchy boot backend`. Hvis den siger `limine`, skal du bruge menuen frem for trinene nedenfor, fordi den først flytter din computer til systemd-boot, den bootloader Secure Boot har brug for. Det tager to genstarter og kan ikke fortrydes. Flytningen sletter dine ældre øjebliksbilleder, og Windows kan falde af opstartsmenuen, så sørg for, at din computers egen opstartsmenu kan starte Windows, før du begynder.

### Slå Secure Boot til

1. Kontrollér, om din computer er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke udskriver noget, er du klar. Hvis den rapporterer et problem, så løs det (se [Fejlfinding](#troubleshooting)), og kør kontrollen igen.

2. Hvis du allerede har sat Omarchy Secure Boot op og beholdt dens nøgler, eller du administrerer dine nøgler med `sbctl`, så spring til trin 3. Hvis du stoler på andre tilpassede Secure Boot-nøgler, så stop her og tjek med den, der administrerer de nøgler. Rydning af dem kan forhindre et andet operativsystem i at starte. Ellers genstart til dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, ryd alle Secure Boot-nøgler som vist i tabellen nedenfor, gem derefter og afslut.

3. Tilbage i Omarchy, registrer Secure Boot-nøglerne:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14 skal du genstarte direkte til UEFI-indstillinger med `systemctl reboot --firmware-setup` og sætte **Secure Boot** til **Enabled**, før du starter Omarchy. Ved første opstart umiddelbart efter **Clear All Secure Boot Keys** kan HP-firmware slette nyregistrerede nøgler én gang (selv når du går direkte ind i UEFI); hvis UEFI stadig viser **Platform Key: Not Enrolled**, så afslut uden at gemme, registrer én gang til, og aktiver derefter **Secure Boot** i UEFI. På andre modeller skal du genstarte normalt.

4. De fleste computere slår selv Secure Boot til efter dette. Hvis din ikke gør, så slå den til i dine UEFI-indstillinger. På ASUS-kort skal du også sætte **OS Type** til **Windows UEFI Mode**.

5. Kontrollér, at den virker. Hver linje skal sige `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du suspenderede BitLocker, så start Windows og [slå den til igen](#windows-and-bitlocker).

### Rydning af Secure Boot-nøgler

Vælg den indstilling, der rydder **alle** nøgler. Vælg ikke **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menunavne varierer mellem modeller, så tjek din computers manual, hvis du ikke kan finde den.

| Mærke | Her finder du den |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktiver **Custom Mode**, derefter **Delete All Keys**. Lad Custom Mode være slået til. Hvis skærmen forbliver sort ved opstart bagefter på en stationær computer med et grafikkort, så sæt skærmen i bundkortet i stedet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På nogle modeller rydder **Reset to Setup Mode** ikke dem alle. |
| **ASUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, slå **Provision Factory Default Keys** fra, derefter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Reset to Setup Mode_. Svar nej, hvis den tilbyder **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, bekræft derefter, når du genstarter. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lad **Enforce Secure Boot** være slået til. |

### Windows og BitLocker

BitLocker er Windows' diskkryptering, og den kan forlange sin gendannelsesnøgle, når opstartsopsætningen ændres. Så hvis du også bruger Windows med BitLocker, så suspender den, mens du sætter Secure Boot op. (Suspendering er nok her. Installation af Omarchy ved siden af Windows er anderledes: til det skal BitLocker [slås helt fra](04-dual-boot-install.md#bitlocker).)

Gem først din 48-cifrede gendannelsesnøgle et andet sted end denne computer. Åbn derefter, før du ændrer nogen UEFI-indstillinger, en terminal som administrator i Windows og kør:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Når du er klar til at slå BitLocker til igen, så start Windows fra din computers egen opstartsmenu og kør dette i en administratorterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå Secure Boot fra

1. Hvis du bruger Windows med BitLocker, så [suspender den](#windows-and-bitlocker) først.
2. Genstart til dine UEFI-indstillinger med `systemctl reboot --firmware-setup`, og sæt **Secure Boot** til **Disabled**.
3. Tilbage i Omarchy, kør:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Hvis du suspenderede BitLocker, så start Windows og [slå den til igen](#windows-and-bitlocker).

### Fejlfinding

| Problem | Løsning |
|---|---|
| Kontrollen nævner DKMS-moduler | DKMS-moduler er drivere, din computer selv har bygget, og Secure Boot kan ikke indlæse dem. Fjern den `-dkms`-pakke, den nævner, og dens efterladte mappe i `/var/lib/dkms`, eller erstat den med Omarchys signerede version, såsom `linux-omarchy-nvidia-open` til `nvidia-open-dkms`. Til Xbox-controllere skal du køre `omarchy install gaming xbox-controllers`. Signerede drivere kræver, at `linux-omarchy` er din eneste kerne og ikke holdes tilbage fra opdateringer. |
| TPM 2.0 mangler | Slå **TPM 2.0** (Intel PTT eller AMD fTPM) til i dine UEFI-indstillinger. Hvis der er en PCR-bankindstilling, så vælg **SHA-256**. |
| IOMMU er ikke tilgængelig | Slå **Intel VT-d** eller **AMD-Vi** til i dine UEFI-indstillinger. |
| `iommu.passthrough=0 missing or overridden` | Kør `sudo omarchy boot rebuild`, og genstart. |
| En `immutable`-nøglefejl under registrering | Din firmware har måske kun ryddet én nøgle. Hvis du sætter op med nye nøgler, så brug indstillingen, der rydder **alle** Secure Boot-nøgler. |
| `SecureBoot=0` efter genstart | Slå **Secure Boot** til i dine UEFI-indstillinger. På ASUS-kort skal du også sætte **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-fejl | Et andet værktøj, såsom `sbctl sign`, gensignerede Omarchys opstartsfiler. Kør `sudo omarchy boot secure status`, og brug `sudo sbctl remove-file <path>` til hver sti, der er angivet på `sbctl tracking`-linjen. Hvis fejlen nævner kernen, så geninstaller den med `sudo pacman -S linux-omarchy`. Hvis den nævner loaderen, så kør `sudo pacman -S systemd-boot-omarchy-signed`. Kør derefter `sudo omarchy boot rebuild`. Brug ikke `sbctl sign` på Omarchys filer. |
| Fabriksnulstilling eller gendannelse af øjebliksbillede nægter at køre | [Slå Secure Boot fra](#turn-off-secure-boot) først. |
