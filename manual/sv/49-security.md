# Säkerhet

Omarchy tar säkerhet på största allvar. Detta ska vara ett operativsystem som du kan använda för att göra _riktigt arbete_ i den _verkliga världen_, där en förlorad laptop inte kan leda till en säkerhetskris. Direkt från start, utan att du behöver ställa in något:

- **Den aktuella Omarchy-ISO:n krypterar ditt system och dina filer.** Den använder LUKS, standarden för diskkryptering i Linux. Ditt disklösenord skyddar dina filer om din dator försvinner eller blir stulen. Äldre installationer kan ha installerats utan kryptering.
- **Brandväggen är på.** All inkommande trafik blockeras förutom det lilla ett hemnätverk behöver. Se [brandväggen](#the-firewall).
- **Säkerhetsfixar kommer snabbt.** Arch, distributionen som Omarchy bygger på, är en rullande distribution, så en fix för varje sårbarhet finns tillgänglig så snart den har paketerats. Kör `omarchy update` så har du den.
- **Din mjukvara kommer från en kort lista med källor.** Se [var din mjukvara kommer ifrån](#where-your-software-comes-from).

Resten av detta kapitel handlar om vad du kan ändra: dina lösenord, när maskinen ber om dem, hur du lämnar över en maskin och Secure Boot. För fingeravtryck och FIDO2-inloggning, se [hårdvaruautentisering](38-hardware-authentication.md).

## Ändra dina lösenord

En krypterad installation har två lösenord: ett låser upp disken vid start, det andra är för inloggning och `sudo`. Installationen gör dem till samma, och _Update > Password_ i Omarchy-menyn (`Super + Space`) ändrar båda tillsammans, så de förblir samma. Den ber om det aktuella disklösenordet, sedan det nya, ändrar diskens och sätter sedan ditt inloggningslösenord så att det matchar.

- På en maskin utan diskkryptering ändrar den bara ditt inloggningslösenord.
- Om en ändring avbryts, kör _Update > Password_ igen. Den ber om lösenordet som låser upp disken nu, slutför ändringen och sätter ditt inloggningslösenord till det.
- För att ändra lösenordet för en annan krypterad disk, kör `omarchy drive password` i en terminal.

## Sudo utan lösenord

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör en lång sträcka systemarbete åt dig. _Setup > Security > Passwordless Sudo_ frågar hur länge du vill tillåta åtkomst: **15 minuter**, **1 timme**, **1 dag** eller **Permanent**. En röd varningsikon visas bredvid de andra indikatorerna i den övre listen medan åtkomsten är aktiv. Klicka på den eller kör kommandot igen för att stänga av åtkomsten. Du kan också ange ditt eget antal minuter (från 1 till 1440) med `omarchy security passwordless sudo 30`, eller använda `omarchy security passwordless sudo permanent`.

Tidsbegränsad åtkomst upphör automatiskt, inklusive omedelbart efter återgång från viloläge som passerade tidsgränsen. Att starta om datorn avslutar den i förtid. Permanent åtkomst överlever omstarter och förblir aktiverad tills du inaktiverar den.

En Omarchy-uppdatering kan avsluta tidsbegränsad åtkomst i förtid. Och om kommandot rapporterar ett fel om auktorisering eller rensning, lös det innan du försöker igen: ett fel betyder inte att åtkomst utan lösenord är avstängd.

Var klarsynt med detta: medan den är på kan allt som körs som din användare göra allt som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Inloggning utan lösenord

Vissa maskiner måste starta utan att någon är där och skriver disklösenordet: en fjärrmaskin, en hemserver eller en som du har lämnat över till en agent. _Setup > Security > Passwordless Login_ lägger en nyckel som låser upp disken i startavbilden, så maskinen startar direkt till ditt skrivbord, för **Nästa start**, **Nästa 3 starter** eller **Alltid**. Att vakna från viloläge slutar också be om ditt lösenord. Kör den igen för att stänga av den, vilket tar bort nyckeln från disken.

Medan den är på skyddar krypteringen inte längre maskinen mot någon som tar den: nyckeln följer med den. Slå bara på den så länge du behöver den. (För installationer av sådana maskiner utan uppsikt, se [installationer utan uppsikt](06-unattended-installs.md).)

## SSH-nycklar

Varje dator med en TPM, säkerhetschippet inbyggt i de flesta laptops sedan 2016, kan ha en egen SSH-nyckel, bunden till det chippet. Inget hemligt kopieras någonsin mellan dina datorer, och att förlora en laptop betyder att ta bort en nyckel. Kör `omarchy security ssh key` för att se den här datorns publika nyckel. Första gången skapar den en.

Nyckeln fungerar utan lösenfras eller fråga, och dess fil är värdelös på någon annan maskin, så den kan inte kopieras bort och användas någon annanstans. Ett program som körs som du på den här datorn kan fortfarande använda den medan det körs. TPM-nycklar är ECDSA, inte Ed25519, vilket både GitHub och OpenSSH accepterar.

En dator utan en TPM, till exempel en Apple Silicon Mac, får ingen nyckel från Omarchy. Ta med din egen, med en lösenfras.

För att använda nyckeln mellan dina datorer, logga in med `gh auth login` för att visa Publish och Revoke i SSH-menyn.

1. Välj _Setup > Security > SSH > Publish SSH Key to GitHub_ på varje dator, eller kör `omarchy security ssh publish`. Den skapar nyckeln om det inte redan finns en, kopierar den och öppnar GitHubs sida för att lägga till den. Ge den datorns namn som titel, så du kan skilja dem åt. Det är också det som låter dig `git push` via SSH.
2. På en dator du vill logga in på, välj _Setup > Security > SSH > Allow SSH Logins_ och välj att hämta dina nycklar från GitHub.
3. När du lägger till eller pensionerar en dator, välj _Setup > Security > SSH > Sync SSH Keys from GitHub_ (eller kör `omarchy security ssh sync`) på dem du loggar in på. Den lägger till nycklarna som publicerats sedan dess och tar bort dem du har tagit bort från GitHub. Nycklar du har lagt till för hand lämnas i fred. Varje konto är fäst vid sitt GitHub-konto-ID, så om någon annan någonsin tar över ditt användarnamn vägrar sync snarare än att släppa in deras nycklar. Efter att du har bytt namn på ditt eget konto, synka det nya namnet.

För att pensionera en dator, eller stänga ute en du har förlorat, välj _Setup > Security > SSH > Revoke SSH Key on GitHub_ (eller kör `omarchy security ssh revoke`). Den öppnar GitHubs sida med dina nycklar och visar den här datorns fingeravtryck, så du kan ta bort rätt, synka sedan som i steg 3. Om du tar bort den sista nyckeln på ditt GitHub-konto vägrar sync snarare än att låsa ute dig, så ta bort dess `github:`-rad från `~/.ssh/authorized_keys` för hand.

Om varje nyckel på ett synkat konto redan har lokala SSH-begränsningar registrerar sync sitt GitHub-konto-ID i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Ta bort den kommentaren för att sluta synka samtidigt som du behåller dina begränsade nycklar.

GitHub tar bort nycklar som inte har använts med det på ett år. En dator som bara någonsin loggar in på dina andra datorer kommer att falla bort på det sättet, och nästa sync tar bort dess åtkomst.

## SSH-agent

På en dator med en TPM kör Omarchy en SSH-agent direkt från start: TPM-agenten, som håller den här datorns nyckel. Andra nycklar du lägger till med `ssh-add` går vidare till OpenSSHs egen agent bakom den, så en agent betjänar båda, och du skriver en nyckels lösenfras en gång per inloggning.

Om du satte upp den äldre gcr-agenten tidigare lämnade Omarchy den i fred. Välj _Setup > Security > SSH > Switch SSH to TPM_ för att flytta över, logga sedan ut och in igen. Den skapar den här datorns nyckel, och om `~/.ssh/config` skickar ssh till gcr pekar den den raden mot TPM-agenten och behåller den gamla filen som `~/.ssh/config.bak`. Kör `ssh-add path/to/private-key` efter varje inloggning för att låsa upp en nyckel som gcr brukade låsa upp från din nyckelring.

Om du använder 1Password för SSH skickar dess `IdentityAgent`-rad i `~/.ssh/config` ssh förbi den här datorns nyckel, och `omarchy security ssh key` säger det. Ta bort den raden för att använda TPM-nyckeln, eller behåll båda: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` visar hur du låter TPM-agenten nå 1Passwords nycklar också.

## Brandväggen

Brandväggen är på som standard och blockerar all inkommande trafik, med några undantag:

| Tillåtet in | Varför |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildelning |
| Multicast DNS (port 5353) | Låter skrivare och andra enheter i ditt nätverk hitta varandra. Den annonserar också din dators namn där. |
| Ping, DHCP, och UPnP discovery | UFWs standardtillåtelser, inklusive att få en adress från din router |
| DNS-frågor från Docker-containrar | Accepteras bara på Docker-bryggadressen (172.17.0.1), datorns egen resolver, från de privata adressintervallen Docker ger sina containrar |

Ytterligare två saker är nedlåsta som du kanske förväntar dig vara öppna:

- **SSH är avstängt** tills du slår på det via _Setup > Security > SSH > Allow SSH Logins_, vilket auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar och först då öppnar port 22 (hastighetsbegränsad mot brute force). _Stop SSH Logins_ i samma meny stänger av det igen.
- **Docker kan inte öppna portar mot världen av misstag.** Omarchy använder [ufw-docker](https://github.com/chaifeng/ufw-docker)-inställningen för att hålla dina containrar från att exponeras.

## Var din mjukvara kommer ifrån

Som standard förlitar sig Omarchy bara på paket från Archs egna core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) och sitt eget Omarchy Package Repository. Du kan installera mjukvara från AUR, men basinstallationen gör det inte. Bara några valfria installationer, som tredjepartswebbläsarna, hämtar från AUR.

Omarchys distributionsinfrastruktur (ISO:erna, Omarchy-paketen, Arch-spegeln) hostas på Cloudflares CDN, bakom dess DDoS-skydd, vilket håller den tillgänglig. Allt är signerat, se [signeringsnycklar](#signing-keys).

## Lämna vidare en maskin du redan har använt

Om du lämnar över din maskin till någon annan behöver du inte installera om den. Kör _Remove > Factory Reset_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt diskkrypteringslösenord om du blir tillfrågad och starta om.

Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar du gjort sedan installationen och rensar maskinens identitet: nätverksanslutningar, host keys och allt. Det som kommer tillbaka är installationsguiden från första starten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, vilket också låser upp disken om den är krypterad.

Tre saker att veta först:

- Den fungerar genom att återställa den grundläggande [ögonblicksbilden](48-system-snapshots.md) som installatören tar, så den är bara tillgänglig på maskiner installerade från Omarchy-ISO:n.
- Fabriksåterställning är inte en säker radering. På en okrypterad disk raderar den dina filer, och på en krypterad ändrar den lösenordet utan att kryptera om det som fanns där. Om datan var känslig, använd disktillverkarens procedur för säker radering innan du installerar om och lämnar över maskinen.
- Om du slog på Secure Boot, [stäng av den](#turn-off-secure-boot) innan återställningen. En maskin som flyttades till systemd-boot för Secure Boot går tillbaka till sin ursprungliga bootloader, så dess nästa ägare sätter upp Secure Boot från början.

## Signeringsnycklar

Varje Omarchy-ISO och paket är signerat, så du kan kontrollera att det du laddade ner är det Omarchy publicerade. Den publika nyckeln för alla ISO-signaturer och Omarchy-repo-paket är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller den också, och är hur varje framtida nyckeländring når din maskin.

Du kan hitta signaturen för varje ISO-utgåva genom att lägga till `.sig` till dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinautgåvans ISO:er börjar med `omarchy-cn` istället, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din dator att kontrollera att bootloadern (det lilla programmet som startar Omarchy) och kärnan är signerade innan den startar dem, så inget manipulerat kan laddas vid start. Du behöver den inte för vardagligt bruk, men vissa spel gör det, som [Fortnite](23-gaming.md#fortnite).

Den fungerar på de flesta Intel- och AMD-PC:er, och på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU och den signerade ARM64-kärnan (`linux-omarchy-efi-signed`, till exempel stödda Snapdragon-laptops). Den är inte tillgänglig på Mac-datorer, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eller ARM-maskiner utan TPM 2.0 eller UEFI Secure Boot-nyckelhantering. ZBook behöver en lösning för viloläge som står i konflikt med Secure Boot.

Det enklaste sättet att sätta upp den är _Setup > Security > Secure Boot_ i Omarchy-menyn (`Super + Space`), vilket guidar dig genom allt nedan och öppnas igen efter varje omstart. Om det menyalternativet inte finns där är Secure Boot inte tillgänglig på den här installationen. Stegen nedan är samma sak gjorda för hand.

Flera steg sker i dina UEFI-inställningar, firmware-installationsskärmen som förr kallades BIOS. `systemctl reboot --firmware-setup` startar om direkt till den.

### Innan du börjar

Vet vad du ger upp:

- Hibernation fungerar inte medan Secure Boot är på.
- Vissa äldre ögonblicksbilder kan inte återställas.

Kontrollera sedan vart och ett av dessa:

- **Windows med BitLocker?** [Pausa BitLocker](#windows-and-bitlocker) innan du ändrar något i dina UEFI-inställningar.
- **Uppdaterad?** Kör `omarchy update` och starta om om den ber dig.
- **TPM 2.0 och IOMMU på?** I dina UEFI-inställningar, slå på **TPM 2.0**, säkerhetschippet i din dator (kallas ofta Intel PTT eller AMD fTPM), och **IOMMU**, vilket avgränsar vad enheter kan nå i minnet (Intel VT-d eller AMD-Vi).
- **Kan du rensa Secure Boot-nycklarna?** Dina UEFI-inställningar måste låta dig göra det. Vissa laptops, som många Razer Blades, gör inte det och kan inte använda Secure Boot ännu.
- **Fortfarande på Limine med en MBR-disk?** Innan Omarchy kan byta till systemd-boot för Secure Boot måste disken som håller din EFI-systempartition använda GPT. Bytet stannar innan den gör ändringar om den hittar MBR (`dos`).
- **Vilken bootloader?** Kör `omarchy boot backend`. Om den säger `limine` måste du använda menyn istället för stegen nedan, eftersom den först flyttar din dator till systemd-boot, bootloadern som Secure Boot behöver. Det tar två omstarter och kan inte ångras. Flytten raderar dina äldre ögonblicksbilder, och Windows kan försvinna från startmenyn, så se till att din dators egen startmeny kan starta Windows innan du börjar.

### Slå på Secure Boot

1. Kontrollera om din dator är redo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Om den inte skriver ut något är du redo. Om den rapporterar ett problem, fixa det (se [Felsökning](#troubleshooting)) och kör kontrollen igen.

2. Om du redan har satt upp Omarchy Secure Boot och behållit dess nycklar, eller du hanterar dina nycklar med `sbctl`, hoppa till steg 3. Om du förlitar dig på andra anpassade Secure Boot-nycklar, stanna här och kontrollera med den som hanterar de nycklarna. Att rensa dem kan stoppa ett annat operativsystem från att starta. Annars, starta om till dina UEFI-inställningar med `systemctl reboot --firmware-setup`, rensa alla Secure Boot-nycklar som visas i tabellen nedan, spara sedan och avsluta.

3. Tillbaka i Omarchy, registrera Secure Boot-nycklarna:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14, starta om direkt till UEFI-inställningar med `systemctl reboot --firmware-setup` och sätt **Secure Boot** till **Enabled** innan du startar Omarchy. Vid den första starten omedelbart efter **Clear All Secure Boot Keys** kan HP-firmware radera nyligen registrerade nycklar en gång (även när du går in i UEFI direkt); om UEFI fortfarande visar **Platform Key: Not Enrolled**, avsluta utan att spara, registrera en gång till, aktivera sedan **Secure Boot** i UEFI. På andra modeller, starta om normalt.

4. De flesta datorer slår på Secure Boot av sig själva efter detta. Om din inte gör det, slå på den i dina UEFI-inställningar. På ASUS-kort, sätt också **OS Type** till **Windows UEFI Mode**.

5. Kontrollera att den fungerar. Varje rad ska säga `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Om du pausade BitLocker, starta till Windows och [slå på den igen](#windows-and-bitlocker).

### Rensa Secure Boot-nycklar

Välj alternativet som rensar **alla** nycklar. Välj inte **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menynamn varierar mellan modeller, så kontrollera din dators manual om du inte kan hitta den.

| Märke | Var du hittar den |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivera **Custom Mode**, sedan **Delete All Keys**. Lämna Custom Mode på. På modeller med en InsydeH2O _Security_-meny (till exempel XPS 13 DX13260), sätt **Secure Boot** till **Enabled**, **Select Secure Mode** till **Audit Mode**, sedan under _Expert Key Management_ aktivera **Custom Mode** och sätt **Delete all Keys** till **YES**; acceptera varje bekräftelsekod som visas vid omstart. Se [Felsökning](#troubleshooting). Om skärmen förblir svart vid start efteråt på en stationär dator med ett grafikkort, anslut skärmen till moderkortet istället. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På vissa modeller rensar inte **Reset to Setup Mode** dem alla. |
| **ASUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, stäng av **Provision Factory Default Keys**, sedan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Reset to Setup Mode_. Svara nej om den erbjuder att **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, bekräfta sedan när du startar om. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lämna **Enforce Secure Boot** på. |

### Windows och BitLocker

BitLocker är Windows diskkryptering, och den kan kräva sin återställningsnyckel när startinställningen ändras. Så om du också använder Windows med BitLocker, pausa den medan du sätter upp Secure Boot. (Att pausa räcker här. Att installera Omarchy bredvid Windows är annorlunda: för det måste BitLocker vara [helt avstängd](04-dual-boot-install.md#bitlocker).)

Spara först din 48-siffriga återställningsnyckel någon annanstans än på den här datorn. Sedan, innan du ändrar några UEFI-inställningar, öppna en terminal som administratör i Windows och kör:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

När du är redo att slå på BitLocker igen, starta Windows från din dators egen startmeny och kör detta i en administratörsterminal.

```powershell
manage-bde -protectors -enable C:
```

### Stäng av Secure Boot

1. Om du använder Windows med BitLocker, [pausa den](#windows-and-bitlocker) först.
2. Starta om till dina UEFI-inställningar med `systemctl reboot --firmware-setup` och sätt **Secure Boot** till **Disabled**.
3. Tillbaka i Omarchy, kör:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Om du pausade BitLocker, starta till Windows och [slå på den igen](#windows-and-bitlocker).

### Felsökning

| Problem | Åtgärd |
|---|---|
| Kontrollen nämner DKMS-moduler | DKMS-moduler är drivrutiner din dator byggde själv, och Secure Boot kan inte ladda dem. Ta bort `-dkms`-paketet den nämner och dess överblivna mapp i `/var/lib/dkms`, eller ersätt den med Omarchys signerade version, till exempel `linux-omarchy-nvidia-open` för `nvidia-open-dkms`. För Xbox-kontroller, kör `omarchy install gaming xbox-controllers`. Signerade drivrutiner kräver att `linux-omarchy` är din enda kärna, och inte hålls tillbaka från uppdateringar. |
| TPM 2.0 saknas | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i dina UEFI-inställningar. Om det finns en inställning för PCR-bank, välj **SHA-256**. |
| IOMMU är inte tillgänglig | Slå på **Intel VT-d** eller **AMD-Vi** i dina UEFI-inställningar. |
| `iommu.passthrough=0 missing or overridden` | Kör `sudo omarchy boot rebuild` och starta om. |
| Ett `immutable`-nyckelfel vid registrering | Din firmware kan ha rensat bara en nyckel. Om du sätter upp med nya nycklar, använd alternativet som rensar **alla** Secure Boot-nycklar. |
| Installationen fortsätter be dig rensa nycklarna, eller UEFI erbjuder bara **Audit Mode** | På påverkad Dell-firmware, rensa alla Secure Boot-nycklar och välj **Audit Mode** i UEFI. På XPS 13 DX13260 InsydeH2O-firmware (fliken _Security_), sätt **Secure Boot** till **Enabled**, **Select Secure Mode** till **Audit Mode**, sedan under _Expert Key Management_ sätt **Custom Mode** till **Enabled** och **Delete all Keys** till **YES**, och acceptera bekräftelsekoden som visas vid omstart. Secure Boot-tvingande förblir avstängt medan firmware är i Audit Mode. Starta Omarchy och öppna _Setup > Security > Secure Boot_. Välj **Re-enroll Secure Boot keys** om det erbjuds, bekräfta sedan **Enable Secure Boot now?** och följ guidens omstartsinstruktioner. |
| `SecureBoot=0` efter omstart | Slå på **Secure Boot** i dina UEFI-inställningar. På ASUS-kort, sätt också **OS Type** till **Windows UEFI Mode**. |
| Ett `extra signature`-fel | Ett annat verktyg, till exempel `sbctl sign`, signerade om Omarchys startfiler. Kör `sudo omarchy boot secure status` och använd `sudo sbctl remove-file <path>` för varje sökväg som listas på `sbctl tracking`-raden. Om felet nämner kärnan, installera om den med `sudo pacman -S linux-omarchy`. Om den nämner laddaren, kör `sudo pacman -S systemd-boot-omarchy-signed`. Kör sedan `sudo omarchy boot rebuild`. Använd inte `sbctl sign` på Omarchys filer. |
| Fabriksåterställning eller återställning av ögonblicksbild vägrar köra | [Stäng av Secure Boot](#turn-off-secure-boot) först. |
