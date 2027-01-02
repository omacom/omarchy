# Sikkerhed

Omarchy tager sikkerhed ekstremt alvorligt. Dette skal være et styresystem, som du kan bruge til at udføre _rigtigt arbejde_ i den _virkelige verden_, hvor det at miste en bærbar computer ikke kan føre til en sikkerhedsnødsituation. Ud af boksen, uden at du skal sætte noget op:

- **Den nuværende Omarchy ISO krypterer dit system og dine filer.** Den bruger LUKS, standarden for diskkryptering på Linux. Din diskadgangskode beskytter dine filer, hvis din computer bliver væk eller stjålet. Ældre installationer kan være blevet sat op uden kryptering.
- **Firewallen er slået til.** Al indgående trafik blokeres undtagen det lille, et hjemmenetværk har brug for. Se [firewallen](#the-firewall).
- **Sikkerhedsrettelser ankommer hurtigt.** Arch, den distribution Omarchy er bygget på, er en rullende distribution, så en rettelse til enhver sårbarhed er tilgængelig, så snart den er pakket. Kør `omarchy update`, og du har den.
- **Din software kommer fra en kort liste af kilder.** Se [hvor din software kommer fra](#where-your-software-comes-from).

Resten af dette kapitel handler om det, du kan ændre: dine adgangskoder, hvornår maskinen beder om dem, hvordan du giver en maskine videre, og Secure Boot. For login med fingeraftryk og FIDO2, se [hardwaregodkendelse](38-hardware-authentication.md).

## Ændring af dine adgangskoder

En krypteret installation har to adgangskoder: den ene låser drevet op ved opstart, den anden er til login og `sudo`. Opsætningen gør dem til den samme, og _Update > Password_ i Omarchy-menuen (`Super + Space`) ændrer begge sammen, så de forbliver den samme. Den beder om den nuværende drevadgangskode, derefter den nye, ændrer drevets og sætter derefter din loginadgangskode til at matche.

- På en maskine uden drevkryptering ændrer den kun din loginadgangskode.
- Hvis en ændring bliver afbrudt, skal du køre _Update > Password_ igen. Den beder om den adgangskode, der låser drevet op nu, fuldfører ændringen og sætter din loginadgangskode til den.
- For at ændre adgangskoden til et andet krypteret drev skal du køre `omarchy drive password` i en terminal.

## Deling af en computer

_Setup > Users > Add_ giver en anden person en konto på din computer. Alle vælger deres egen adgangskode, og den adgangskode er alt, hvad der skal til for at sige, hvem du er: skriv din, når computeren starter, og den åbner dit skrivebord, skriv deres, og den åbner deres. Loginskærmen fungerer på samme måde.

For at skifte person skal du låse skærmen og lade dem skrive deres adgangskode. Dit skrivebord forbliver åbent bag deres og kommer tilbage, som du forlod det, når du låser deres og skriver din. Personikonet i højre ende af topbjælken viser, hvem der er logget ind, og hvor meget plads alles filer fylder; vælger du nogen der, låses skærmen for dig. Nedlukning eller genstart advarer dig, når en anden stadig er logget ind.

- **Administratorer** kan ændre systemet og tilføje eller slette personer. **Standard**-brugere kan ikke.
- Hver adgangskode skal være forskellig fra alle andres. En administrator kan sætte en ny for hvem som helst under _Setup > Users_. Standardbrugere ændrer deres egen under _Update > Password_, medmindre computeren er krypteret, hvor en administrator gør det.
- På en krypteret computer åbner hver persons adgangskode disken, så disken kun er så sikker som den svageste af dem. Konti holder folk ude af hinandens filer i daglig brug, men en person, der kan åbne disken og ved hvordan, kan læse alt på den, så del kun en computer med folk, du stoler på.
- Disk Lock (nedenfor) fungerer for én person. Tilføjelse af en anden person slår den fra sammen med dens genoprettelsesnøgle.
- Når du sletter nogen, holder deres adgangskode op med at åbne disken. Du kan beholde deres filer, som derefter bliver dine.

## sudo uden adgangskode

Nogle gange vil du have, at `sudo` holder op med at spørge, oftest når en AI-agent udfører et langt stykke systemarbejde for dig. _Setup > Security > Passwordless Sudo_ slår det til, og det forbliver slået til, også på tværs af genstarter, indtil du slår det fra. Et advarselsikon, rødt i de fleste temaer, sidder ved siden af de andre indikatorer i topbjælken hele tiden. Klik på det, eller kør kommandoen igen, for at slå sudo uden adgangskode fra. Fra en terminal er det `omarchy security passwordless sudo`.

Hvis kommandoen rapporterer en godkendelses- eller oprydningsfejl, skal du løse den, før du prøver igen: en fejl betyder ikke, at sudo uden adgangskode er slået fra.

Vær klarøjet omkring dette: mens det er slået til, kan alt, der kører som din bruger, gøre alt som root uden at blive spurgt. Det er hele pointen, og det er også hele risikoen.

## Disklås

På en computer med en TPM 2.0-sikkerhedschip binder _Setup > Security > Disk Lock_ din krypterede disk til denne computer. Du skriver stadig den samme diskadgangskode ved opstart, men den fungerer kun sammen med chippen, så en person, der tager disken ud eller kopierer den, kan ikke åbne den med adgangskoden alene. En ny installation slår normalt dette til af sig selv, når computeren understøtter det, men lader det være slået fra på en krypteret disk, du selv har forberedt.

Når du slår det til, får du en genoprettelsesnøgle, medmindre disken allerede har en. Gem den i din adgangskodeadministrator: den åbner disken, hvis chippen nogensinde nulstilles eller udskiftes. Vælg Disk Lock igen for at slå det fra, hvilket du bør gøre, før du flytter disken til en anden computer eller udskifter bundkortet. I en terminal gør `omarchy security tpm` det samme.

## Login uden adgangskode

Nogle maskiner skal starte, uden at nogen er der til at skrive diskadgangskoden: en fjernmaskine, en hjemmeserver eller en, du har overladt til en agent. _Setup > Security > Passwordless Login_ lægger en nøgle, der låser disken op, ind i opstartsbilledet, så maskinen starter direkte til dit skrivebord. Opvågning fra dvale eller fra en inaktiv skærm holder også op med at bede om din adgangskode, så du kun bliver spurgt, når du selv har låst skærmen. Det forbliver slået til, med et advarselsikon i topbjælken, indtil du klikker på det ikon eller kører det igen for at slå det fra, hvilket fjerner nøglen fra disken.

Mens det er slået til, beskytter krypteringen ikke længere maskinen mod en person, der tager den: nøglen rejser med den. Slå det kun til, så længe du har brug for det. (For håndfri installationer af sådanne maskiner, se [uovervågede installationer](06-unattended-installs.md).)

## SSH-nøgler

Hver computer med en TPM, sikkerhedschippen indbygget i de fleste bærbare computere siden 2016, kan have sin egen SSH-nøgle, bundet til den chip. Intet hemmeligt kopieres nogensinde mellem dine computere, og at miste en bærbar computer betyder, at du skal fjerne én nøgle. Kør `omarchy security ssh key` for at se denne computers offentlige nøgle. Første gang opretter den en.

Nøglen fungerer uden en adgangssætning eller en prompt, og dens fil er ubrugelig på enhver anden maskine, så den kan ikke kopieres væk og bruges et andet sted. Et program, der kører som dig på denne computer, kan stadig bruge den, mens det kører. TPM-nøgler er ECDSA, ikke Ed25519, hvilket både GitHub og OpenSSH accepterer.

En computer uden en TPM, såsom en Apple Silicon Mac, får ingen nøgle fra Omarchy. Medbring din egen, med en adgangssætning.

For at bruge nøglen mellem dine computere skal du logge ind med `gh auth login` for at vise Publish og Revoke i SSH-menuen.

1. Vælg _Setup > Security > SSH > Publish Key to GitHub_ på hver computer, eller kør `omarchy security ssh publish`. Den opretter nøglen, hvis der ikke er en endnu, kopierer den og åbner GitHubs side til at tilføje den. Giv den computerens navn som titel, så du kan kende dem fra hinanden. Det er også det, der lader dig `git push` over SSH.
2. På en computer, du vil logge ind på, skal du vælge _Setup > Security > SSH > Allow Logins_ og vælge at hente dine nøgler fra GitHub.
3. Når du tilføjer eller pensionerer en computer, skal du vælge _Setup > Security > SSH > Sync Keys from GitHub_ (eller køre `omarchy security ssh sync`) på dem, du logger ind på. Den tilføjer de nøgler, der er offentliggjort siden da, og fjerner dem, du har slettet fra GitHub. Nøgler, du har tilføjet manuelt, lades i fred. Hver konto er fastgjort til sit GitHub-konto-ID, så hvis en anden nogensinde overtager dit brugernavn, nægter synkroniseringen i stedet for at lukke deres nøgler ind. Når du har omdøbt din egen konto, skal du synkronisere det nye navn.

For at pensionere en computer eller afskære en, du har mistet, skal du vælge _Setup > Security > SSH > Revoke Key on GitHub_ (eller køre `omarchy security ssh revoke`). Den åbner GitHubs side med dine nøgler og viser denne computers fingeraftryk, så du kan slette den rigtige, og synkroniser derefter som i trin 3. Hvis du sletter den sidste nøgle på din GitHub-konto, nægter synkroniseringen i stedet for at låse dig ude, så fjern dens `github:`-linje fra `~/.ssh/authorized_keys` manuelt.

Hvis hver nøgle på en synkroniseret konto allerede har lokale SSH-begrænsninger, registrerer synkroniseringen dens GitHub-konto-ID i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Fjern den kommentar for at stoppe synkroniseringen, mens du beholder dine begrænsede nøgler.

GitHub fjerner nøgler, der ikke har været brugt med det i et år. En computer, der kun nogensinde logger ind på dine andre computere, vil falde fra på den måde, og den næste synkronisering fjerner dens adgang.

## SSH-agent

På en computer med en TPM kører Omarchy en SSH-agent ud af boksen: TPM-agenten, som holder denne computers nøgle. Andre nøgler, du tilføjer med `ssh-add`, går videre til OpenSSHs egen agent bag den, så én agent betjener begge, og du skriver en nøgles adgangssætning én gang pr. login.

Hvis du tidligere har sat den ældre gcr-agent op, har Omarchy ladet den være i fred. Vælg _Setup > Security > SSH > Switch to TPM_ for at flytte over, og log derefter ud og ind igen. Den opretter denne computers nøgle, og hvis `~/.ssh/config` sender ssh til gcr, peger den den linje mod TPM-agenten og beholder den gamle fil som `~/.ssh/config.bak`. Kør `ssh-add path/to/private-key` efter hvert login for at låse en nøgle op, som gcr plejede at låse op fra din nøglering.

Hvis du bruger 1Password til SSH, sender dens `IdentityAgent`-linje i `~/.ssh/config` ssh forbi denne computers nøgle, og `omarchy security ssh key` siger det. Fjern den linje for at bruge TPM-nøglen, eller behold begge: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` viser, hvordan du lader TPM-agenten nå 1Passwords nøgler også.

## Firewallen

Firewallen er slået til som standard og blokerer al indgående trafik, med nogle få undtagelser:

| Tilladt ind | Hvorfor |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildeling |
| Multicast DNS (port 5353) | Lader printere og andre enheder på dit netværk finde hinanden. Den annoncerer også din computers navn der. |
| Ping, DHCP og UPnP-opdagelse | UFWs standardtilladelser, herunder at få en adresse fra din router |
| DNS-forespørgsler fra Docker-containere | Accepteres kun på Docker-broens adresse (172.17.0.1), computerens egen resolver, fra de private adresseområder, Docker giver sine containere |

To ting mere er låst ned, som du måske ville forvente var åbne:

- **SSH er slået fra**, indtil du slår det til via _Setup > Security > SSH > Allow Logins_, som autoriserer din SSH-nøgle, slår login med adgangskode fra og først derefter åbner port 22 (hastighedsbegrænset mod brute force). _Stop Logins_ i samme menu slår det fra igen.
- **Docker kan ikke ved et uheld åbne porte mod verden.** Omarchy bruger [ufw-docker](https://github.com/chaifeng/ufw-docker)-opsætningen til at forhindre, at dine containere bliver eksponeret.

## Hvor din software kommer fra

Som standard er Omarchy kun afhængig af pakker fra Archs egne core/extra/multilib-arkiver (Arch Linux ARMs på ARM-maskiner) og sit eget Omarchy Package Repository. De indbyggede installatører til browser og editor bruger også disse arkiver. Du kan stadig installere software fra AUR ved hjælp af _Install > AUR_.

Omarchys distributionsinfrastruktur (ISO'erne, Omarchy-pakkerne, Arch-spejlet) hostes på Cloudflares CDN, bag dets DDoS-beskyttelse, som holder det tilgængeligt. Alt er signeret, se [signeringsnøgler](#signing-keys).

## Videregivelse af en maskine, du allerede har brugt

Hvis du overlader din maskine til en anden, behøver du ikke at geninstallere den. Kør _Remove > Factory Reset_ i Omarchy-menuen, skriv `reset` for at bekræfte, indtast din drevkrypteringsadgangskode, hvis du bliver bedt om det, og genstart.

Det sletter hver brugerkonto og alt i `/home`, smider alle de pakker og systemændringer væk, du har foretaget siden installationen, og rydder maskinens identitet: netværksforbindelser, værtsnøgler og alt. Det, der starter op igen, er opsætningsguiden fra første opstart, klar til, at dens nye ejer kan indtaste deres eget navn og en adgangskode, som også låser drevet op, hvis det er krypteret.

Tre ting, du skal vide først:

- Den fungerer ved at gendanne det grundlæggende [snapshot](48-system-snapshots.md), som installatøren tager, så den kun er tilgængelig på maskiner, der er installeret fra Omarchy ISO'en.
- Fabriksnulstilling er ikke en sikker sletning. På et ukrypteret drev sletter den dine filer, og på et krypteret drev ændrer den adgangskoden uden at genkryptere det, der var der. Hvis dataene var følsomme, skal du bruge drevproducentens procedure til sikker sletning, før du geninstallerer og overlader maskinen.
- Hvis du har slået Secure Boot til, skal du [slå det fra](#turn-off-secure-boot) før nulstillingen. En maskine, der blev flyttet til systemd-boot for Secure Boot, går tilbage til sin oprindelige bootloader, så dens næste ejer sætter Secure Boot op fra starten.

## Signeringsnøgler

Hver Omarchy ISO og pakke er signeret, så du kan kontrollere, at det, du downloadede, er det, Omarchy offentliggjorde. Den offentlige nøgle til alle ISO-signaturer og Omarchy-arkivpakker er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bekræft på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakken `omarchy/omarchy-keyring` indeholder den også og er den måde, enhver fremtidig nøgleændring når din maskine på.

Du kan finde signaturen til enhver ISO-udgivelse ved at tilføje `.sig` til dens URL, såsom `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kina-udgavens ISO'er starter i stedet med `omarchy-cn`, såsom `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din computer til at kontrollere, at bootloaderen (det lille program, der starter Omarchy) og kernen er signerede, før den starter dem, så intet, der er pillet ved, kan indlæses ved opstart. Du har ikke brug for det til daglig brug, men nogle spil har, såsom [Fortnite](23-gaming.md#fortnite).

Det fungerer på de fleste Intel- og AMD-pc'er og på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU og den signerede ARM64-kerne (`linux-omarchy-efi-signed`, såsom understøttede Snapdragon-bærbare). Det er ikke tilgængeligt på Macs, Raspberry Pi, Steam Deck eller ARM-maskiner uden TPM 2.0 eller UEFI Secure Boot-nøgleadministration.

Den nemmeste måde at sætte det op på er _Setup > Security > Secure Boot_ i Omarchy-menuen (`Super + Space`), som guider dig gennem opsætningen og genåbner efter hver genstart. Hvis det menupunkt ikke er der, er Secure Boot ikke tilgængeligt på denne installation. Trinene nedenfor er det samme gjort manuelt. På MSI-kort skal du også kontrollere firmware-forudindstillingen i trin 4 i [Slå Secure Boot til](#turn-on-secure-boot).

Flere trin sker i dine UEFI-indstillinger, firmwareopsætningsskærmen, der plejede at blive kaldt BIOS. `systemctl reboot --firmware-setup` genstarter direkte ind i den.

### Før du starter

Vid, hvad du opgiver:

- Dvale fungerer ikke, mens Secure Boot er slået til.
- Nogle ældre snapshots kan ikke gendannes.

Kontroller derefter hver af disse:

- **Windows med BitLocker?** [Suspender BitLocker](#windows-and-bitlocker), før du ændrer noget i dine UEFI-indstillinger.
- **Opdateret?** Kør `omarchy update`, og genstart, hvis den beder dig om det.
- **TPM 2.0 og IOMMU slået til?** I dine UEFI-indstillinger skal du slå **TPM 2.0**, sikkerhedschippen i din computer (ofte kaldet Intel PTT eller AMD fTPM), og **IOMMU** til, som afgrænser, hvad enheder kan nå i hukommelsen (Intel VT-d eller AMD-Vi).
- **Kan du rydde Secure Boot-nøglerne?** Dine UEFI-indstillinger skal tillade dig det. Nogle bærbare computere, såsom mange Razer Blades, gør ikke, og kan endnu ikke bruge Secure Boot.
- **Stadig på Limine med en MBR-disk?** Før Omarchy kan skifte til systemd-boot for Secure Boot, skal disken, der holder din EFI-systempartition, bruge GPT. Skiftet stopper, før det foretager ændringer, hvis det finder MBR (`dos`).
- **Hvilken bootloader?** Kør `omarchy boot backend`. Hvis den siger `limine`, skal du bruge menuen i stedet for trinene nedenfor, fordi den først flytter din computer til systemd-boot, den bootloader, Secure Boot har brug for. Det tager to genstarter og kan ikke fortrydes. Flytningen sletter dine ældre snapshots, og Windows kan falde ud af opstartsmenuen, så sørg for, at din computers egen opstartsmenu kan starte Windows, før du begynder.

### Slå Secure Boot til

1. Kontroller, om din computer er klar.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hvis den ikke udskriver noget, er du klar. Hvis den rapporterer et problem, skal du løse det (se [Fejlfinding](#troubleshooting)) og køre kontrollen igen.

2. Hvis du allerede har sat Omarchy Secure Boot op og beholdt dens nøgler, eller du administrerer dine nøgler med `sbctl`, skal du springe til trin 3. Hvis du er afhængig af andre tilpassede Secure Boot-nøgler, skal du stoppe her og tjekke med den, der administrerer disse nøgler. Ændring af dem kan forhindre et andet styresystem i at starte. Ellers skal du genstarte ind i dine UEFI-indstillinger med `systemctl reboot --firmware-setup` og følge trinene for din firmware nedenfor for at gå ind i Setup Mode. Gem dine endelige ændringer, og start Omarchy.

3. Tilbage i Omarchy skal du tilmelde Secure Boot-nøglerne:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14 skal du genstarte direkte ind i UEFI-indstillingerne med `systemctl reboot --firmware-setup` og sætte **Secure Boot** til **Enabled**, før du starter Omarchy. Ved første opstart umiddelbart efter **Clear All Secure Boot Keys** kan HP-firmware slette nytilmeldte nøgler én gang (selv når du går direkte ind i UEFI); hvis UEFI stadig viser **Platform Key: Not Enrolled**, skal du afslutte uden at gemme, tilmelde endnu en gang og derefter aktivere **Secure Boot** i UEFI. På andre modeller skal du genstarte normalt.

4. De fleste computere slår Secure Boot til af sig selv efter dette. Hvis din ikke gør det, skal du slå det til i dine UEFI-indstillinger. På ASUS-kort skal du også sætte **OS Type** til **Windows UEFI Mode**.

   På MSI-kort, hvis dine UEFI-indstillinger har en **Secure Boot Preset**-mulighed, skal du sørge for, at den er sat til **Maximum Security**, selv hvis Secure Boot blev slået til automatisk. Gør dette, før du genoptager BitLocker, hvis du suspenderede den. Forudindstillingen **Hardware/OS Compatibility** kan tillade opstartskomponenter, der ikke består signaturkontroller.

5. Kontroller, at det fungerer. Hver linje bør sige `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Hvis du suspenderede BitLocker, skal du starte Windows og [slå det til igen](#windows-and-bitlocker).

### Rydning af Secure Boot-nøgler

Brug trinene for din firmware til at gå ind i Setup Mode. På andre mærker skal du vælge den mulighed, der rydder **alle** Secure Boot-nøgler. Vælg kun **Restore Factory Keys**, når disse trin kræver det. Undgå **Reset All Keys** og **Reset BIOS Defaults**. Menunavne varierer mellem modeller, så tjek din computers manual, hvis du ikke kan finde muligheden.

| Mærke | Hvor du finder det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivér **Custom Mode**, derefter **Delete All Keys**. Lad Custom Mode være slået til. På modeller med en InsydeH2O _Security_-menu (såsom XPS 13 DX13260) skal du sætte **Secure Boot** til **Enabled**, **Select Secure Mode** til **Audit Mode**, derefter under _Expert Key Management_ aktivere **Custom Mode** og sætte **Delete all Keys** til **YES**; acceptér enhver bekræftelseskode, der vises ved genstart. Se [Fejlfinding](#troubleshooting). Hvis skærmen forbliver sort ved opstart bagefter på en stationær computer med et grafikkort, skal du i stedet sætte skærmen i bundkortet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På nogle modeller rydder **Reset to Setup Mode** dem ikke alle. |
| **ASUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, slå **Provision Factory Default Keys** fra, derefter _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Reset to Setup Mode_. Svar nej, hvis den tilbyder at **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sæt **Secure Boot Mode** til **Custom**, derefter _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, bekræft derefter, når du genstarter. |
| **Framework** | _Security > Secure Boot > PK Options_: slet kun **Platform Key (PK)**. Lad **Enforce Secure Boot** være, som den er, mens du sletter PK'en. Undgå **Erase all Secure Boot Settings**, som kan skjule Secure Boot-tilstanden fra Linux på berørt firmware. Hvis du allerede slettede nøglerne, skal du slå **Enforce Secure Boot** fra, vælge **Restore Secure Boot to Factory Settings**, derefter gemme og starte Omarchy én gang. Vend tilbage til firmwaren for at slette PK'en og lad **Enforce Secure Boot** være slået fra, indtil Omarchy tilmelder sine nøgler. Når du har tilmeldt og genstartet, skal du slå **Enforce Secure Boot** til igen i UEFI, hvis Secure Boot forbliver slået fra. |

### Windows og BitLocker

BitLocker er Windows' diskkryptering, og den kan kræve sin genoprettelsesnøgle, når opstartsopsætningen ændres. Så hvis du også bruger Windows med BitLocker, skal du suspendere den, mens du sætter Secure Boot op. (Suspendering er nok her. Installation af Omarchy ved siden af Windows er anderledes: til det skal BitLocker være [slået helt fra](04-dual-boot-install.md#bitlocker).)

Gem først din 48-cifrede genoprettelsesnøgle et andet sted end på denne computer. Før du ændrer nogen UEFI-indstillinger, skal du derefter åbne en terminal som administrator i Windows og køre:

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

4. Hvis du suspenderede BitLocker, skal du starte Windows og [slå den til igen](#windows-and-bitlocker).

### Fejlfinding

| Problem | Løsning |
|---|---|
| Kontrollen nævner DKMS-moduler | DKMS-moduler er drivere, din computer selv har bygget, og Secure Boot kan ikke indlæse dem. Fjern den `-dkms`-pakke, den nævner, og dens efterladte mappe i `/var/lib/dkms`, eller erstat den med Omarchys signerede version, såsom `linux-omarchy-nvidia-open` til `nvidia-open-dkms`. Til Xbox-controllere skal du køre `omarchy install gaming xbox-controllers`. Signerede drivere kræver, at `linux-omarchy` er din eneste kerne og ikke holdes tilbage fra opdateringer. |
| TPM 2.0 mangler | Slå **TPM 2.0** (Intel PTT eller AMD fTPM) til i dine UEFI-indstillinger. Hvis der er en PCR-bankindstilling, skal du vælge **SHA-256**. |
| IOMMU er ikke tilgængelig | Slå **Intel VT-d** eller **AMD-Vi** til i dine UEFI-indstillinger. |
| `iommu.passthrough=0 missing or overridden` | Kør `sudo omarchy boot rebuild`, og genstart. |
| En `immutable`-nøglefejl under tilmelding | En eksisterende firmwarenøgle blokerer muligvis tilmeldingen. Hvis du sætter op med nye nøgler, skal du følge [instruktionerne til din firmware](#clearing-secure-boot-keys) for at gå ind i Setup Mode. |
| Opsætningen bliver ved med at bede dig om at rydde nøglerne, eller UEFI tilbyder kun **Audit Mode** | På berørt Dell-firmware skal du rydde alle Secure Boot-nøgler og vælge **Audit Mode** i UEFI. På XPS 13 DX13260 InsydeH2O-firmware (fanen _Security_) skal du sætte **Secure Boot** til **Enabled**, **Select Secure Mode** til **Audit Mode**, derefter under _Expert Key Management_ sætte **Custom Mode** til **Enabled** og **Delete all Keys** til **YES** og acceptere bekræftelseskoden, der vises ved genstart. Secure Boot-håndhævelse forbliver slået fra, mens firmwaren er i Audit Mode. Start Omarchy, og åbn _Setup > Security > Secure Boot_. Vælg **Re-enroll Secure Boot keys**, hvis det tilbydes, bekræft derefter **Enable Secure Boot now?**, og følg guidens instruktioner til genstart. |
| `SecureBoot=0` efter genstart | Slå **Secure Boot** til i dine UEFI-indstillinger. På ASUS-kort skal du også sætte **OS Type** til **Windows UEFI Mode**. |
| En `extra signature`-fejl | Et andet værktøj, såsom `sbctl sign`, signerede Omarchys opstartsfiler igen. Kør `sudo omarchy boot secure status`, og brug `sudo sbctl remove-file <path>` til hver sti, der er anført på `sbctl tracking`-linjen. Hvis fejlen nævner kernen, skal du geninstallere den med `sudo pacman -S linux-omarchy`. Hvis den nævner loaderen, skal du køre `sudo pacman -S systemd-boot-omarchy-signed`. Kør derefter `sudo omarchy boot rebuild`. Brug ikke `sbctl sign` på Omarchys filer. |
| Fabriksnulstilling eller gendannelse af snapshot nægter at køre | [Slå Secure Boot fra](#turn-off-secure-boot) først. |
