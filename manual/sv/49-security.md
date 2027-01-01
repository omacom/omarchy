# Säkerhet

Omarchy tar säkerhet på största allvar. Det här är tänkt att vara ett operativsystem som du kan använda för att göra _Real Work_ i _Real World_, där en borttappad bärbar dator inte kan leda till en säkerhetskris. Direkt ur lådan, utan att du behöver ställa in någonting:

- **Den aktuella Omarchy-ISO:n krypterar ditt system och dina filer.** Den använder LUKS, standarden för diskkryptering i Linux. Ditt disklösenord skyddar dina filer om datorn tappas bort eller blir stulen. Äldre installationer kan ha installerats utan kryptering.
- **Brandväggen är på.** All inkommande trafik blockeras utom det lilla som ett hemnätverk behöver. Se [brandväggen](#the-firewall).
- **Säkerhetsfixar kommer snabbt.** Arch, distributionen som Omarchy bygger på, är en rullande distribution, så en fix för en sårbarhet finns tillgänglig så snart den har paketerats. Kör `omarchy update` så har du den.
- **Din programvara kommer från en kort lista med källor.** Se [var din programvara kommer ifrån](#where-your-software-comes-from).

Resten av det här kapitlet handlar om vad du kan ändra: dina lösenord, när datorn ber om dem, hur du lämnar vidare en dator, och Secure Boot. För inloggning med fingeravtryck och FIDO2, se [maskinvaruautentisering](38-hardware-authentication.md).

## Ändra dina lösenord

En krypterad installation har två lösenord: ett låser upp disken vid start, det andra är för inloggning och `sudo`. Installationen gör dem likadana, och _Update > Password_ i Omarchy-menyn (`Super + Space`) ändrar båda tillsammans, så att de förblir likadana. Den ber om det aktuella disklösenordet, sedan det nya, ändrar diskens, och sätter sedan ditt inloggningslösenord så att det matchar.

- På en dator utan diskkryptering ändrar den bara ditt inloggningslösenord.
- Om en ändring avbryts, kör _Update > Password_ igen. Den ber om lösenordet som låser upp disken nu, slutför ändringen och sätter ditt inloggningslösenord till det.
- För att ändra lösenordet för en annan krypterad disk, kör `omarchy drive password` i en terminal.

## Dela en dator

_Setup > Users > Add_ ger någon annan ett konto på din dator. Alla väljer ett eget lösenord, och det lösenordet är allt som krävs för att säga vem du är: skriv ditt när datorn startar så öppnas ditt skrivbord, skriv deras så öppnas deras. Inloggningsskärmen fungerar på samma sätt.

För att byta person, lås skärmen och låt dem skriva sitt lösenord. Ditt skrivbord förblir öppet bakom deras, och kommer tillbaka som du lämnade det när du låser deras och skriver ditt. Personikonen i den högra änden av den övre panelen visar vem som är inloggad och hur mycket utrymme vars och ens filer tar upp; att välja någon där låser skärmen åt dig. Att stänga av eller starta om varnar dig när någon annan fortfarande är inloggad.

- **Administratörer** kan ändra systemet och lägga till eller ta bort personer. **Standard**-användare kan inte det.
- Varje lösenord måste skilja sig från alla andras. En administratör kan sätta ett nytt för vem som helst under _Setup > Users_. Standardanvändare ändrar sitt eget under _Update > Password_, om inte datorn är krypterad, där en administratör gör det.
- På en krypterad dator öppnar varje persons lösenord disken, så disken är bara så säker som det svagaste av dem. Konton hindrar personer från varandras filer i vardaglig användning, men någon som kan öppna disken och vet hur kan läsa allt på den, så dela en dator med personer du litar på.
- Disk Lock (nedan) fungerar för en person. Att lägga till en andra stänger av det, tillsammans med dess återställningsnyckel.
- När du tar bort någon slutar deras lösenord att öppna disken. Du kan behålla deras filer, som då blir dina.

## Lösenordsfri sudo

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör ett långt stycke systemarbete åt dig. _Setup > Security > Passwordless Sudo_ slår på det, och det förblir på, även efter omstarter, tills du stänger av det. En varningsikon, röd i de flesta teman, sitter bredvid de andra indikatorerna i den övre panelen hela tiden. Klicka på den, eller kör kommandot igen, för att stänga av lösenordsfri sudo. Från en terminal är det `omarchy security passwordless sudo`.

Om kommandot rapporterar ett fel om auktorisering eller upprensning, lös det innan du försöker igen: ett fel betyder inte att lösenordsfri sudo är av.

Var klarsynt med det här: medan det är på kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Disklås

På en dator med ett TPM 2.0-säkerhetschip binder _Setup > Security > Disk Lock_ din krypterade disk till den här datorn. Du skriver fortfarande samma disklösenord vid start, men det fungerar bara tillsammans med chippet, så någon som tar ut disken, eller kopierar den, kan inte öppna den med bara lösenordet. En ny installation slår normalt på det här av sig själv när datorn har stöd för det, men lämnar det av på en krypterad disk som du har förberett själv.

Att slå på det ger dig en återställningsnyckel, om inte disken redan har en. Spara den i din lösenordshanterare: den öppnar disken om chippet någonsin återställs eller byts ut. Välj Disk Lock igen för att stänga av det, vilket du bör göra innan du flyttar disken till en annan dator eller byter moderkort. I en terminal gör `omarchy security tpm` samma sak.

## Lösenordsfri inloggning

Vissa datorer måste starta utan att någon är där för att skriva disklösenordet: en fjärrdator, en hemserver, eller en som du har lämnat över till en agent. _Setup > Security > Passwordless Login_ lägger en nyckel som låser upp disken i startavbildningen, så datorn startar rakt till ditt skrivbord. Att vakna från vila eller från en inaktiv skärm slutar också be om ditt lösenord, så du blir bara tillfrågad när du själv låste skärmen. Det förblir på, med en varningsikon i den övre panelen, tills du klickar på den ikonen eller kör det igen för att stänga av det, vilket tar bort nyckeln från disken.

Medan det är på skyddar krypteringen inte längre datorn mot någon som tar den: nyckeln följer med den. Slå bara på det så länge du behöver det. (För installation av sådana datorer utan handpåläggning, se [obevakade installationer](06-unattended-installs.md).)

## SSH-nycklar

Varje dator med en TPM, säkerhetschippet som är inbyggt i de flesta bärbara datorer sedan 2016, kan ha en egen SSH-nyckel, bunden till det chippet. Inget hemligt kopieras någonsin mellan dina datorer, och att tappa bort en bärbar dator betyder att du tar bort en nyckel. Kör `omarchy security ssh key` för att se den här datorns publika nyckel. Första gången skapar den en.

Nyckeln fungerar utan lösenfras eller fråga, och dess fil är värdelös på någon annan dator, så den kan inte kopieras bort och användas någon annanstans. Ett program som körs som du på den här datorn kan fortfarande använda den medan det körs. TPM-nycklar är ECDSA, inte Ed25519, vilket både GitHub och OpenSSH accepterar.

En dator utan en TPM, till exempel en Apple Silicon Mac, får ingen nyckel från Omarchy. Ta med din egen, med en lösenfras.

För att använda nyckeln mellan dina datorer, logga in med `gh auth login` för att visa Publish och Revoke i SSH-menyn.

1. Välj _Setup > Security > SSH > Publish Key to GitHub_ på varje dator, eller kör `omarchy security ssh publish`. Den skapar nyckeln om det inte redan finns en, kopierar den och öppnar GitHubs sida för att lägga till den. Ge den datorns namn som titel, så att du kan skilja dem åt. Det är också det som låter dig `git push` via SSH.
2. På en dator du vill logga in på, välj _Setup > Security > SSH > Allow Logins_ och välj att hämta dina nycklar från GitHub.
3. När du lägger till eller pensionerar en dator, välj _Setup > Security > SSH > Sync Keys from GitHub_ (eller kör `omarchy security ssh sync`) på dem du loggar in på. Den lägger till nycklarna som har publicerats sedan dess och tar bort dem som du har tagit bort från GitHub. Nycklar som du har lagt till för hand lämnas ifred. Varje konto är fäst vid sitt GitHub-konto-ID, så om någon annan någonsin tar över ditt användarnamn vägrar synkroniseringen i stället för att släppa in deras nycklar. Efter att du har bytt namn på ditt eget konto, synkronisera det nya namnet.

För att pensionera en dator, eller stänga ute en som du har tappat bort, välj _Setup > Security > SSH > Revoke Key on GitHub_ (eller kör `omarchy security ssh revoke`). Den öppnar GitHubs sida med dina nycklar och visar den här datorns fingeravtryck, så att du kan ta bort rätt, synkronisera sedan som i steg 3. Om du tar bort den sista nyckeln på ditt GitHub-konto vägrar synkroniseringen i stället för att låsa ute dig, så ta bort dess `github:`-rad från `~/.ssh/authorized_keys` för hand.

Om varje nyckel på ett synkroniserat konto redan har lokala SSH-begränsningar registrerar synkroniseringen dess GitHub-konto-ID i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Ta bort den kommentaren för att sluta synkronisera medan du behåller dina begränsade nycklar.

GitHub tar bort nycklar som inte har använts med det på ett år. En dator som bara någonsin loggar in på dina andra datorer kommer att falla bort på det sättet, och nästa synkronisering tar bort dess åtkomst.

## SSH-agent

På en dator med en TPM kör Omarchy en SSH-agent direkt ur lådan: TPM-agenten, som håller den här datorns nyckel. Andra nycklar som du lägger till med `ssh-add` går vidare till OpenSSH:s egen agent bakom den, så en agent betjänar båda, och du skriver en nyckels lösenfras en gång per inloggning.

Om du ställde in den äldre gcr-agenten tidigare lämnade Omarchy den ifred. Välj _Setup > Security > SSH > Switch to TPM_ för att flytta över, logga sedan ut och in igen. Den skapar den här datorns nyckel, och om `~/.ssh/config` skickar ssh till gcr pekar den den raden mot TPM-agenten och behåller den gamla filen som `~/.ssh/config.bak`. Kör `ssh-add path/to/private-key` efter varje inloggning för att låsa upp en nyckel som gcr brukade låsa upp från din nyckelring.

Om du använder 1Password för SSH skickar dess `IdentityAgent`-rad i `~/.ssh/config` ssh förbi den här datorns nyckel, och `omarchy security ssh key` säger det. Ta bort den raden för att använda TPM-nyckeln, eller behåll båda: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` visar hur du låter TPM-agenten nå 1Passwords nycklar också.

## Brandväggen

Brandväggen är på som standard och blockerar all inkommande trafik, med några undantag:

| Tillåtet inåt | Varför |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildelning |
| Multicast DNS (port 5353) | Låter skrivare och andra enheter på ditt nätverk hitta varandra. Det annonserar också din dators namn där. |
| Ping, DHCP och UPnP-upptäckt | UFW:s standardundantag, inklusive att få en adress från din router |
| DNS-förfrågningar från Docker-containrar | Accepteras bara på Docker-bryggans adress (172.17.0.1), datorns egen resolver, från de privata adressintervall som Docker ger sina containrar |

Ytterligare två saker är låsta som du kanske väntar dig vara öppna:

- **SSH är av** tills du slår på det via _Setup > Security > SSH > Allow Logins_, vilket auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar och först därefter öppnar port 22 (hastighetsbegränsad mot brute force). _Stop Logins_ i samma meny stänger av det igen.
- **Docker kan inte öppna portar mot världen av misstag.** Omarchy använder [ufw-docker](https://github.com/chaifeng/ufw-docker)-inställningen för att hindra dina containrar från att exponeras.

## Var din programvara kommer ifrån

Som standard förlitar sig Omarchy bara på paket från Archs egna core/extra/multilib-repositorier (Arch Linux ARMs på ARM-datorer) och sitt eget Omarchy Package Repository. De inbyggda installationsprogrammen för webbläsare och editor använder också dessa repositorier. Du kan fortfarande installera programvara från AUR med _Install > AUR_.

Omarchys distributionsinfrastruktur (ISO:erna, Omarchy-paketen, Arch-spegeln) driftas på Cloudflares CDN, bakom dess DDoS-skydd, vilket håller den tillgänglig. Allt är signerat, se [signeringsnycklar](#signing-keys).

## Lämna vidare en dator du redan har använt

Om du lämnar över din dator till någon annan behöver du inte installera om den. Kör _Remove > Factory Reset_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt diskkrypteringslösenord om du blir tillfrågad, och starta om.

Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar som du har gjort sedan installationen, och rensar datorns identitet: nätverksanslutningar, värdnycklar och allt. Det som kommer upp igen är installationsguiden från första starten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, vilket också låser upp disken om den är krypterad.

Tre saker att veta först:

- Det fungerar genom att återställa den grundläggande [ögonblicksbilden](48-system-snapshots.md) som installationsprogrammet tar, så det finns bara på datorer som har installerats från Omarchy-ISO:n.
- Fabriksåterställning är inte en säker radering. På en okrypterad disk tar den bort dina filer, och på en krypterad ändrar den lösenordet utan att kryptera om det som fanns där. Om datan var känslig, använd disktillverkarens procedur för säker radering innan du installerar om och lämnar över datorn.
- Om du slog på Secure Boot, [stäng av den](#turn-off-secure-boot) innan återställningen. En dator som flyttades till systemd-boot för Secure Boot går tillbaka till sin ursprungliga bootloader, så dess nästa ägare ställer in Secure Boot från början.

## Signeringsnycklar

Varje Omarchy-ISO och paket är signerat, så du kan kontrollera att det du laddade ner är det som Omarchy publicerade. Den publika nyckeln för alla ISO-signaturer och paket i Omarchy-repot är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller den också, och är det sätt på vilket en framtida nyckeländring når din dator.

Du hittar signaturen för varje ISO-utgåva genom att lägga till `.sig` till dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinautgåvans ISO:er börjar med `omarchy-cn` i stället, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din dator att kontrollera att bootloadern (det lilla programmet som startar Omarchy) och kärnan är signerade innan den startar dem, så inget som har manipulerats kan laddas vid start. Du behöver det inte för vardaglig användning, men vissa spel gör det, som [Fortnite](23-gaming.md#fortnite).

Det fungerar på de flesta Intel- och AMD-datorer, och på UEFI ARM64-datorer med TPM 2.0, ARM SMMU och den signerade ARM64-kärnan (`linux-omarchy-efi-signed`, till exempel stödda Snapdragon-datorer). Det finns inte på Macar, Raspberry Pi, Steam Deck, eller ARM-datorer utan TPM 2.0 eller hantering av UEFI Secure Boot-nycklar.

Det enklaste sättet att ställa in det är _Setup > Security > Secure Boot_ i Omarchy-menyn (`Super + Space`), som vägleder dig genom installationen och öppnas igen efter varje omstart. Om det menyalternativet inte finns där är Secure Boot inte tillgängligt på den här installationen. Stegen nedan är samma sak gjorda för hand. På MSI-kort, kontrollera också firmwareförinställningen i steg 4 av [Slå på Secure Boot](#turn-on-secure-boot).

Flera steg sker i dina UEFI-inställningar, firmwareinstallationsskärmen som brukade kallas BIOS. `systemctl reboot --firmware-setup` startar om rakt in i den.

### Innan du börjar

Vet vad du ger upp:

- Viloläge fungerar inte medan Secure Boot är på.
- Vissa äldre ögonblicksbilder kan inte återställas.

Kontrollera sedan vart och ett av detta:

- **Windows med BitLocker?** [Pausa BitLocker](#windows-and-bitlocker) innan du ändrar någonting i dina UEFI-inställningar.
- **Uppdaterad?** Kör `omarchy update` och starta om om den ber dig.
- **TPM 2.0 och IOMMU på?** Slå på **TPM 2.0** i dina UEFI-inställningar, säkerhetschippet i din dator (kallas ofta Intel PTT eller AMD fTPM), och **IOMMU**, som stänger in vad enheter kan nå i minnet (Intel VT-d eller AMD-Vi).
- **Kan du rensa Secure Boot-nycklarna?** Dina UEFI-inställningar måste låta dig. Vissa bärbara datorer, som många Razer Blades, gör inte det, och kan inte använda Secure Boot ännu.
- **Fortfarande på Limine med en MBR-disk?** Innan Omarchy kan växla till systemd-boot för Secure Boot måste disken som håller din EFI-systempartition använda GPT. Växlingen stannar innan den gör ändringar om den hittar MBR (`dos`).
- **Vilken bootloader?** Kör `omarchy boot backend`. Om den säger `limine` måste du använda menyn snarare än stegen nedan, eftersom den först flyttar din dator till systemd-boot, bootloadern som Secure Boot behöver. Det tar två omstarter och kan inte ångras. Flytten tar bort dina äldre ögonblicksbilder, och Windows kan falla bort från startmenyn, så se till att datorns egen startmeny kan starta Windows innan du börjar.

### Slå på Secure Boot

1. Kontrollera om din dator är redo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Om den inte skriver ut någonting är du redo. Om den rapporterar ett problem, fixa det (se [Felsökning](#troubleshooting)) och kör kontrollen igen.

2. Om du redan har ställt in Omarchy Secure Boot och behållit dess nycklar, eller du hanterar dina nycklar med `sbctl`, hoppa till steg 3. Om du förlitar dig på andra anpassade Secure Boot-nycklar, stanna här och kontrollera med den som hanterar de nycklarna. Att ändra dem kan hindra ett annat operativsystem från att starta. Annars, starta om till dina UEFI-inställningar med `systemctl reboot --firmware-setup` och följ stegen för din firmware nedan för att gå in i Setup Mode. Spara dina slutliga ändringar och starta Omarchy.

3. Tillbaka i Omarchy, registrera Secure Boot-nycklarna:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14, starta om rakt till UEFI-inställningar med `systemctl reboot --firmware-setup` och sätt **Secure Boot** till **Enabled** innan du startar Omarchy. Vid den första starten omedelbart efter **Clear All Secure Boot Keys** kan HP-firmware radera nyligen registrerade nycklar en gång (även när du går in i UEFI direkt); om UEFI fortfarande visar **Platform Key: Not Enrolled**, avsluta utan att spara, registrera en gång till, och aktivera sedan **Secure Boot** i UEFI. På andra modeller, starta om normalt.

4. De flesta datorer slår på Secure Boot av sig själva efter detta. Om din inte gör det, slå på det i dina UEFI-inställningar. På ASUS-kort, sätt också **OS Type** till **Windows UEFI Mode**.

   På MSI-kort, om dina UEFI-inställningar har ett alternativ för **Secure Boot Preset**, se till att det är satt till **Maximum Security**, även om Secure Boot slogs på automatiskt. Gör detta innan du återupptar BitLocker om du pausade det. Förinställningen **Hardware/OS Compatibility** kan tillåta startkomponenter som misslyckas med signaturkontroller.

5. Kontrollera att det fungerar. Varje rad ska säga `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Om du pausade BitLocker, starta till Windows och [slå på det igen](#windows-and-bitlocker).

### Rensa Secure Boot-nycklar

Använd stegen för din firmware för att gå in i Setup Mode. På andra märken, välj alternativet som rensar **alla** Secure Boot-nycklar. Välj **Restore Factory Keys** bara när de stegen kräver det. Undvik **Reset All Keys** och **Reset BIOS Defaults**. Menynamn varierar mellan modeller, så kontrollera datorns handbok om du inte hittar alternativet.

| Märke | Var du hittar det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivera **Custom Mode**, sedan **Delete All Keys**. Lämna Custom Mode på. På modeller med en InsydeH2O _Security_-meny (till exempel XPS 13 DX13260), sätt **Secure Boot** till **Enabled**, **Select Secure Mode** till **Audit Mode**, sedan under _Expert Key Management_ aktivera **Custom Mode** och sätt **Delete all Keys** till **YES**; acceptera eventuell bekräftelsekod som visas vid omstart. Se [Felsökning](#troubleshooting). Om skärmen förblir svart vid start efteråt på en stationär dator med ett grafikkort, anslut skärmen till moderkortet i stället. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På vissa modeller rensar inte **Reset to Setup Mode** alla. |
| **ASUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, stäng av **Provision Factory Default Keys**, sedan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Reset to Setup Mode_. Svara nej om den erbjuder **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, bekräfta sedan när du startar om. |
| **Framework** | _Security > Secure Boot > PK Options_: ta bara bort **Platform Key (PK)**. Lämna **Enforce Secure Boot** som det är medan du tar bort PK. Undvik **Erase all Secure Boot Settings**, vilket kan dölja Secure Boot-tillståndet för Linux på påverkad firmware. Om du redan raderade nycklarna, stäng av **Enforce Secure Boot**, välj **Restore Secure Boot to Factory Settings**, spara sedan och starta Omarchy en gång. Återvänd till firmware för att ta bort PK och lämna **Enforce Secure Boot** av tills Omarchy registrerar sina nycklar. Efter registrering och omstart, slå på **Enforce Secure Boot** igen i UEFI om Secure Boot förblir av. |

### Windows och BitLocker

BitLocker är Windows diskkryptering, och den kan kräva sin återställningsnyckel när startinstallationen ändras. Så om du också använder Windows med BitLocker, pausa den medan du ställer in Secure Boot. (Att pausa räcker här. Att installera Omarchy bredvid Windows är annorlunda: för det måste BitLocker [stängas av helt](04-dual-boot-install.md#bitlocker).)

Spara först din 48-siffriga återställningsnyckel någonstans annat än på den här datorn. Innan du ändrar några UEFI-inställningar, öppna sedan en terminal som administratör i Windows och kör:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

När du är redo att slå på BitLocker igen, starta Windows från datorns egen startmeny och kör detta i en administratörsterminal.

```powershell
manage-bde -protectors -enable C:
```

### Stäng av Secure Boot

1. Om du använder Windows med BitLocker, [pausa det](#windows-and-bitlocker) först.
2. Starta om till dina UEFI-inställningar med `systemctl reboot --firmware-setup` och sätt **Secure Boot** till **Disabled**.
3. Tillbaka i Omarchy, kör:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Om du pausade BitLocker, starta till Windows och [slå på det igen](#windows-and-bitlocker).

### Felsökning

| Problem | Lösning |
|---|---|
| Kontrollen nämner DKMS-moduler | DKMS-moduler är drivrutiner som din dator byggde själv, och Secure Boot kan inte ladda dem. Ta bort `-dkms`-paketet som den nämner och dess kvarvarande mapp i `/var/lib/dkms`, eller ersätt det med Omarchys signerade version, till exempel `linux-omarchy-nvidia-open` för `nvidia-open-dkms`. För Xbox-kontroller, kör `omarchy install gaming xbox-controllers`. Signerade drivrutiner kräver att `linux-omarchy` är din enda kärna, och inte hålls tillbaka från uppdateringar. |
| TPM 2.0 saknas | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i dina UEFI-inställningar. Om det finns en inställning för PCR-bank, välj **SHA-256**. |
| IOMMU är inte tillgänglig | Slå på **Intel VT-d** eller **AMD-Vi** i dina UEFI-inställningar. |
| `iommu.passthrough=0 missing or overridden` | Kör `sudo omarchy boot rebuild` och starta om. |
| Ett `immutable`-nyckelfel under registrering | En befintlig firmware-nyckel kan blockera registreringen. Om du ställer in med nya nycklar, följ [instruktionerna för din firmware](#clearing-secure-boot-keys) för att gå in i Setup Mode. |
| Installationen fortsätter be dig rensa nycklarna, eller UEFI erbjuder bara **Audit Mode** | På påverkad Dell-firmware, rensa alla Secure Boot-nycklar och välj **Audit Mode** i UEFI. På XPS 13 DX13260 InsydeH2O-firmware (fliken _Security_), sätt **Secure Boot** till **Enabled**, **Select Secure Mode** till **Audit Mode**, sedan under _Expert Key Management_ sätt **Custom Mode** till **Enabled** och **Delete all Keys** till **YES**, och acceptera bekräftelsekoden som visas vid omstart. Secure Boot-tillämpning förblir av medan firmwaren är i Audit Mode. Starta Omarchy och öppna _Setup > Security > Secure Boot_. Välj **Re-enroll Secure Boot keys** om det erbjuds, bekräfta sedan **Enable Secure Boot now?** och följ guidens instruktioner för omstart. |
| `SecureBoot=0` efter omstart | Slå på **Secure Boot** i dina UEFI-inställningar. På ASUS-kort, sätt också **OS Type** till **Windows UEFI Mode**. |
| Ett `extra signature`-fel | Ett annat verktyg, till exempel `sbctl sign`, signerade om Omarchys startfiler. Kör `sudo omarchy boot secure status` och använd `sudo sbctl remove-file <path>` för varje sökväg som listas på `sbctl tracking`-raden. Om felet nämner kärnan, installera om den med `sudo pacman -S linux-omarchy`. Om det nämner laddaren, kör `sudo pacman -S systemd-boot-omarchy-signed`. Kör sedan `sudo omarchy boot rebuild`. Använd inte `sbctl sign` på Omarchys filer. |
| Fabriksåterställning eller återställning av ögonblicksbild vägrar köra | [Stäng av Secure Boot](#turn-off-secure-boot) först. |
