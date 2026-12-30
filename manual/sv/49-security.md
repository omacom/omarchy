# Säkerhet

Omarchy tar säkerhet på största allvar. Det här är tänkt att vara ett operativsystem som du kan använda för att göra _Real Work_ i _Real World_, där en förlorad laptop inte kan leda till en säkerhetskris. Direkt ur lådan, utan att du behöver ställa in någonting:

- **Den nuvarande Omarchy ISO:n krypterar ditt system och dina filer.** Den använder LUKS, standarden för diskkryptering på Linux. Ditt disklösenord skyddar dina filer om din dator försvinner eller blir stulen. Äldre installationer kan ha satts upp utan kryptering.
- **Brandväggen är på.** All inkommande trafik blockeras utom det lilla ett hemnätverk behöver. Se [brandväggen](#the-firewall).
- **Säkerhetsfixar kommer snabbt.** Arch, distributionen som Omarchy bygger på, är en rullande distribution, så en fix för varje sårbarhet finns tillgänglig så snart den har paketerats. Kör `omarchy update` så har du den.
- **Din programvara kommer från en kort lista med källor.** Se [var din programvara kommer ifrån](#where-your-software-comes-from).

Resten av det här kapitlet handlar om vad du kan ändra: dina lösenord, när maskinen ber om dem, hur du lämnar över en maskin till någon annan, och Secure Boot. För inloggning med fingeravtryck och FIDO2, se [hårdvaruautentisering](38-hardware-authentication.md).

## Ändra dina lösenord

En krypterad installation har två lösenord: ett låser upp disken vid start, det andra är för inloggning och `sudo`. Installationen gör dem till samma, och _Update > Password_ i Omarchy-menyn (`Super + Space`) ändrar båda tillsammans, så att de förblir samma. Den ber om det nuvarande disklösenordet, sedan det nya, ändrar diskens, och sätter sedan ditt inloggningslösenord så att det matchar.

- På en maskin utan diskkryptering ändrar den bara ditt inloggningslösenord.
- Om en ändring avbryts, kör _Update > Password_ igen. Den ber om lösenordet som låser upp disken nu, slutför ändringen, och sätter ditt inloggningslösenord till det.
- Om du vill ändra lösenordet för en annan krypterad disk, kör `omarchy drive password` i en terminal.

## Lösenordsfri sudo

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör ett långt stycke systemarbete åt dig. _Setup > Security > Passwordless Sudo_ slår på det, och det förblir på, även över omstarter, tills du slår av det. En varningsikon, röd i de flesta teman, sitter bredvid de andra indikatorerna i den övre panelen hela tiden. Klicka på den, eller kör kommandot igen, för att slå av lösenordsfri sudo. Från en terminal är det `omarchy security passwordless sudo`.

Om kommandot rapporterar ett fel med auktorisering eller upprensning, lös det innan du försöker igen: ett fel betyder inte att lösenordsfri sudo är av.

Var klarsynt med det här: medan det är på kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Disklås

På en dator med ett TPM 2.0-säkerhetschip binder _Setup > Security > Disk Lock_ din krypterade disk till den här datorn. Du skriver fortfarande samma disklösenord vid start, men det fungerar bara tillsammans med chipet, så någon som tar ut disken, eller kopierar den, kan inte öppna den med bara lösenordet. En ny installation slår normalt på det här av sig själv när datorn stöder det, men lämnar det av på en krypterad disk som du har förberett själv.

När du slår på det får du en återställningsnyckel, om inte disken redan har en. Spara den i din lösenordshanterare: den öppnar disken om chipet någonsin återställs eller byts ut. Välj Disk Lock igen för att slå av det, vilket du bör göra innan du flyttar disken till en annan dator eller byter moderkort. I en terminal gör `omarchy security tpm` samma sak.

## Lösenordsfri inloggning

Vissa maskiner måste starta utan att någon är där för att skriva disklösenordet: en fjärrmaskin, en hemserver, eller en som du har lämnat över till en agent. _Setup > Security > Passwordless Login_ lägger en nyckel som låser upp disken i startavbildningen, så att maskinen startar rakt in på ditt skrivbord. Att väcka den från viloläge slutar också att be om ditt lösenord. Det förblir på, med en varningsikon i den övre panelen, tills du klickar på den ikonen eller kör det igen för att slå av det, vilket tar bort nyckeln från disken.

Medan det är på skyddar krypteringen inte längre maskinen mot någon som tar den: nyckeln följer med den. Slå bara på det så länge du behöver det. (För installationer av sådana maskiner utan uppsikt, se [installationer utan uppsikt](06-unattended-installs.md).)

## SSH-nycklar

Varje dator med en TPM, säkerhetschipet som är inbyggt i de flesta laptops sedan 2016, kan ha en egen SSH-nyckel, bunden till det chipet. Inget hemligt kopieras någonsin mellan dina datorer, och att förlora en laptop innebär att ta bort en nyckel. Kör `omarchy security ssh key` för att se den här datorns publika nyckel. Första gången skapar den en.

Nyckeln fungerar utan lösenfras eller prompt, och dess fil är oanvändbar på varje annan maskin, så den kan inte kopieras iväg och användas någon annanstans. Ett program som körs som du på den här datorn kan fortfarande använda den medan det körs. TPM-nycklar är ECDSA, inte Ed25519, vilket både GitHub och OpenSSH accepterar.

En dator utan TPM, som en Apple Silicon Mac, får ingen nyckel från Omarchy. Ta med din egen, med en lösenfras.

För att använda nyckeln mellan dina datorer, logga in med `gh auth login` för att visa Publish och Revoke i SSH-menyn.

1. Välj _Setup > Security > SSH > Publish Key to GitHub_ på varje dator, eller kör `omarchy security ssh publish`. Den skapar nyckeln om det inte redan finns en, kopierar den, och öppnar GitHubs sida för att lägga till den. Ge den datorns namn som titel, så att du kan skilja dem åt. Det är också det som låter dig göra `git push` över SSH.
2. På en dator som du vill logga in på, välj _Setup > Security > SSH > Allow Logins_ och välj att hämta dina nycklar från GitHub.
3. När du lägger till eller pensionerar en dator, välj _Setup > Security > SSH > Sync Keys from GitHub_ (eller kör `omarchy security ssh sync`) på dem du loggar in på. Den lägger till nycklarna som har publicerats sedan dess och tar bort dem som du har raderat från GitHub. Nycklar som du har lagt till för hand lämnas i fred. Varje konto är fäst vid dess GitHub-konto-ID, så om någon annan någonsin tar över ditt användarnamn vägrar synkningen hellre än att släppa in deras nycklar. Efter att du har bytt namn på ditt eget konto, synka det nya namnet.

För att pensionera en dator, eller stänga ute en som du har förlorat, välj _Setup > Security > SSH > Revoke Key on GitHub_ (eller kör `omarchy security ssh revoke`). Den öppnar GitHubs sida med dina nycklar och visar den här datorns fingeravtryck, så att du kan radera rätt nyckel, och synka sedan som i steg 3. Om du raderar den sista nyckeln på ditt GitHub-konto vägrar synkningen hellre än att låsa ute dig, så ta bort dess `github:`-rad från `~/.ssh/authorized_keys` för hand.

Om varje nyckel på ett synkat konto redan har lokala SSH-begränsningar registrerar synkningen dess GitHub-konto-ID i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Ta bort den kommentaren för att sluta synka samtidigt som du behåller dina begränsade nycklar.

GitHub tar bort nycklar som inte har använts med det på ett år. En dator som bara någonsin loggar in på dina andra datorer kommer att falla bort på det sättet, och nästa synkning tar bort dess åtkomst.

## SSH-agent

På en dator med en TPM kör Omarchy en SSH-agent direkt ur lådan: TPM-agenten, som håller den här datorns nyckel. Andra nycklar som du lägger till med `ssh-add` hamnar hos OpenSSHs egen agent bakom den, så en agent betjänar båda, och du skriver en nyckels lösenfras en gång per inloggning.

Om du satte upp den äldre gcr-agenten tidigare lämnade Omarchy den i fred. Välj _Setup > Security > SSH > Switch to TPM_ för att flytta över, och logga sedan ut och in igen. Den skapar den här datorns nyckel, och om `~/.ssh/config` skickar ssh till gcr pekar den den raden mot TPM-agenten och behåller den gamla filen som `~/.ssh/config.bak`. Kör `ssh-add path/to/private-key` efter varje inloggning för att låsa upp en nyckel som gcr brukade låsa upp från din nyckelring.

Om du använder 1Password för SSH skickar dess `IdentityAgent`-rad i `~/.ssh/config` ssh förbi den här datorns nyckel, och `omarchy security ssh key` säger det. Ta bort den raden för att använda TPM-nyckeln, eller behåll båda: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` visar hur du låter TPM-agenten nå 1Passwords nycklar också.

## Brandväggen

Brandväggen är på som standard och blockerar all inkommande trafik, med några få undantag:

| Tillåtet in | Varför |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildelning |
| Multicast DNS (port 5353) | Låter skrivare och andra enheter på ditt nätverk hitta varandra. Den annonserar också din dators namn där. |
| Ping, DHCP, och UPnP-upptäckt | UFW:s standardtillåtelser, inklusive att få en adress från din router |
| DNS-frågor från Docker-containrar | Accepteras bara på Docker-bryggans adress (172.17.0.1), datorns egen resolver, från de privata adressintervall som Docker ger sina containrar |

Ytterligare två saker är låsta som du kanske skulle förvänta dig vara öppna:

- **SSH är av** tills du slår på det via _Setup > Security > SSH > Allow Logins_, vilket auktoriserar din SSH-nyckel, slår av lösenordsinloggningar, och först därefter öppnar port 22 (begränsad i hastighet mot brute force). _Stop Logins_ i samma meny slår av det igen.
- **Docker kan inte öppna portar mot världen av misstag.** Omarchy använder [ufw-docker](https://github.com/chaifeng/ufw-docker)-uppsättningen för att hålla dina containrar från att exponeras.

## Var din programvara kommer ifrån

Som standard förlitar sig Omarchy bara på paket från Archs egna core/extra/multilib-förråd (Arch Linux ARM:s på ARM-maskiner) och sitt eget Omarchy Package Repository. Du kan installera programvara från AUR, men basinstallationen gör det inte. Bara några få valfria installationer, som tredjepartswebbläsarna, hämtar från AUR.

Omarchys distributionsinfrastruktur (ISO:erna, Omarchy-paketen, Arch-spegeln) hostas på Cloudflares CDN, bakom dess DDoS-skydd, vilket håller den tillgänglig. Allt är signerat, se [signeringsnycklar](#signing-keys).

## Lämna över en maskin som du redan har använt

Om du lämnar över din maskin till någon annan behöver du inte installera om den. Kör _Remove > Factory Reset_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt diskkrypteringslösenord om du blir tillfrågad, och starta om.

Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar som du har gjort sedan installationen, och rensar maskinens identitet: nätverksanslutningar, värdnycklar, och allt. Det som kommer tillbaka upp är installationsguiden från första starten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, vilket också låser upp disken om den är krypterad.

Tre saker att veta först:

- Det fungerar genom att återställa baslinje-[snapshoten](48-system-snapshots.md) som installatören tar, så det finns bara tillgängligt på maskiner som är installerade från Omarchy ISO:n.
- Fabriksåterställning är inte en säker radering. På en okrypterad disk raderar den dina filer, och på en krypterad ändrar den lösenordet utan att kryptera om det som fanns där. Om datan var känslig, använd disktillverkarens procedur för säker radering innan du installerar om och lämnar över maskinen.
- Om du slog på Secure Boot, [slå av det](#turn-off-secure-boot) innan återställningen. En maskin som flyttades till systemd-boot för Secure Boot går tillbaka till sin ursprungliga bootloader, så dess nästa ägare sätter upp Secure Boot från början.

## Signeringsnycklar

Varje Omarchy ISO och paket är signerat, så du kan kontrollera att det du laddade ner är det som Omarchy publicerade. Den publika nyckeln för alla ISO-signaturer och Omarchy-repo-paket är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller den också, och är hur varje framtida nyckelbyte når din maskin.

Du kan hitta signaturen för varje ISO-utgåva genom att lägga till `.sig` på dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China-utgåvans ISO:er börjar med `omarchy-cn` istället, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din dator att kontrollera att bootloadern (det lilla programmet som startar Omarchy) och kerneln är signerade innan den startar dem, så att inget manipulerat kan laddas vid start. Du behöver det inte för vardagligt bruk, men vissa spel gör det, som [Fortnite](23-gaming.md#fortnite).

Det fungerar på de flesta Intel- och AMD-PC:er, och på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU, och den signerade ARM64-kerneln (`linux-omarchy-efi-signed`, som stödda Snapdragon-laptops). Det finns inte tillgängligt på Mac:ar, Raspberry Pi, Steam Deck, eller ARM-maskiner utan TPM 2.0 eller hantering av UEFI Secure Boot-nycklar.

Det enklaste sättet att sätta upp det är _Setup > Security > Secure Boot_ i Omarchy-menyn (`Super + Space`), vilket guidar dig genom installationen och öppnas igen efter varje omstart. Om den meny punkten inte finns där är Secure Boot inte tillgängligt på den här installationen. Stegen nedan är samma sak gjord för hand. På MSI-kort, kontrollera också firmware-förinställningen i steg 4 av [Slå på Secure Boot](#turn-on-secure-boot).

Flera steg händer i dina UEFI-inställningar, firmware-installationsskärmen som brukade kallas BIOS. `systemctl reboot --firmware-setup` startar om rakt in i den.

### Innan du börjar

Vet vad du ger upp:

- Hibernation fungerar inte medan Secure Boot är på.
- Vissa äldre snapshots kan inte återställas.

Kontrollera sedan vart och ett av dessa:

- **Windows med BitLocker?** [Stäng av BitLocker tillfälligt](#windows-and-bitlocker) innan du ändrar någonting i dina UEFI-inställningar.
- **Uppdaterad?** Kör `omarchy update` och starta om ifall den ber dig om det.
- **TPM 2.0 och IOMMU på?** I dina UEFI-inställningar, slå på **TPM 2.0**, säkerhetschipet i din dator (ofta kallat Intel PTT eller AMD fTPM), och **IOMMU**, vilket stänger av vad enheter kan nå i minnet (Intel VT-d eller AMD-Vi).
- **Kan du rensa Secure Boot-nycklarna?** Dina UEFI-inställningar måste låta dig göra det. Vissa laptops, som många Razer Blades, gör det inte, och kan inte använda Secure Boot ännu.
- **Fortfarande på Limine med en MBR-disk?** Innan Omarchy kan byta till systemd-boot för Secure Boot måste disken som håller din EFI-systempartition använda GPT. Bytet stannar innan det gör ändringar om det hittar MBR (`dos`).
- **Vilken bootloader?** Kör `omarchy boot backend`. Om den säger `limine` måste du använda menyn snarare än stegen nedan, eftersom den först flyttar din dator till systemd-boot, bootloadern som Secure Boot behöver. Det tar två omstarter och kan inte ångras. Flytten raderar dina äldre snapshots, och Windows kan försvinna från startmenyn, så se till att din dators egen startmeny kan starta Windows innan du börjar.

### Slå på Secure Boot

1. Kontrollera om din dator är redo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Om den inte skriver ut någonting är du redo. Om den rapporterar ett problem, fixa det (se [Felsökning](#troubleshooting)) och kör kontrollen igen.

2. Om du redan har satt upp Omarchy Secure Boot och behållit dess nycklar, eller om du hanterar dina nycklar med `sbctl`, hoppa till steg 3. Om du förlitar dig på andra anpassade Secure Boot-nycklar, stanna här och kontrollera med den som hanterar de nycklarna. Att ändra dem kan stoppa ett annat operativsystem från att starta. Annars, starta om in i dina UEFI-inställningar med `systemctl reboot --firmware-setup` och följ stegen för din firmware nedan för att gå in i Setup Mode. Spara dina slutliga ändringar och starta Omarchy.

3. Tillbaka i Omarchy, registrera Secure Boot-nycklarna:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14, starta om rakt in i UEFI-inställningar med `systemctl reboot --firmware-setup` och sätt **Secure Boot** till **Enabled** innan du startar Omarchy. Vid den första starten omedelbart efter **Clear All Secure Boot Keys** kan HP-firmware radera nyregistrerade nycklar en gång (även när du går in i UEFI direkt); om UEFI fortfarande visar **Platform Key: Not Enrolled**, avsluta utan att spara, registrera en gång till, och aktivera sedan **Secure Boot** i UEFI. På andra modeller, starta om normalt.

4. De flesta datorer slår på Secure Boot av sig själva efter det här. Om din inte gör det, slå på det i dina UEFI-inställningar. På ASUS-kort, sätt också **OS Type** till **Windows UEFI Mode**.

   På MSI-kort, om dina UEFI-inställningar har ett **Secure Boot Preset**-alternativ, se till att det är satt till **Maximum Security**, även om Secure Boot slogs på automatiskt. Gör det här innan du återupptar BitLocker om du stängde av det tillfälligt. Förinställningen **Hardware/OS Compatibility** kan tillåta startkomponenter som misslyckas med signaturkontroller.

5. Kontrollera att det fungerar. Varje rad bör säga `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Om du stängde av BitLocker tillfälligt, starta in i Windows och [slå på det igen](#windows-and-bitlocker).

### Rensa Secure Boot-nycklar

Använd stegen för din firmware för att gå in i Setup Mode. På andra märken, välj alternativet som rensar **alla** Secure Boot-nycklar. Välj **Restore Factory Keys** bara när de stegen kräver det. Undvik **Reset All Keys** och **Reset BIOS Defaults**. Menynamn varierar mellan modeller, så kontrollera din dators manual om du inte kan hitta alternativet.

| Märke | Var du hittar det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivera **Custom Mode**, sedan **Delete All Keys**. Lämna Custom Mode på. På modeller med en InsydeH2O _Security_-meny (som XPS 13 DX13260), sätt **Secure Boot** till **Enabled**, **Select Secure Mode** till **Audit Mode**, aktivera sedan under _Expert Key Management_ **Custom Mode** och sätt **Delete all Keys** till **YES**; acceptera varje bekräftelsekod som visas vid omstart. Se [Felsökning](#troubleshooting). Om skärmen förblir svart vid start efteråt på en stationär dator med ett grafikkort, koppla monitorn till moderkortet istället. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På vissa modeller rensar inte **Reset to Setup Mode** dem alla. |
| **ASUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, slå av **Provision Factory Default Keys**, sedan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Reset to Setup Mode_. Svara nej om den erbjuder **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, bekräfta sedan när du startar om. |
| **Framework** | _Security > Secure Boot > PK Options_: radera bara **Platform Key (PK)**. Lämna **Enforce Secure Boot** som den är medan du raderar PK:n. Undvik **Erase all Secure Boot Settings**, vilket kan dölja Secure Boot-tillståndet från Linux på påverkad firmware. Om du redan raderade nycklarna, slå av **Enforce Secure Boot**, välj **Restore Secure Boot to Factory Settings**, spara sedan och starta Omarchy en gång. Återvänd till firmware för att radera PK:n och lämna **Enforce Secure Boot** av tills Omarchy registrerar sina nycklar. Efter registrering och omstart, slå på **Enforce Secure Boot** igen i UEFI om Secure Boot förblir av. |

### Windows och BitLocker

BitLocker är Windows diskkryptering, och den kan kräva sin återställningsnyckel när startuppsättningen ändras. Så om du också använder Windows med BitLocker, stäng av den tillfälligt medan du sätter upp Secure Boot. (Att stänga av tillfälligt räcker här. Att installera Omarchy bredvid Windows är annorlunda: för det måste BitLocker vara [helt avstängt](04-dual-boot-install.md#bitlocker).)

Spara först din 48-siffriga återställningsnyckel någon annanstans än på den här datorn. Sedan, innan du ändrar några UEFI-inställningar, öppna en terminal som administratör i Windows och kör:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

När du är redo att slå på BitLocker igen, starta Windows från din dators egen startmeny och kör det här i en administratörsterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå av Secure Boot

1. Om du använder Windows med BitLocker, [stäng av den tillfälligt](#windows-and-bitlocker) först.
2. Starta om in i dina UEFI-inställningar med `systemctl reboot --firmware-setup` och sätt **Secure Boot** till **Disabled**.
3. Tillbaka i Omarchy, kör:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Om du stängde av BitLocker tillfälligt, starta in i Windows och [slå på den igen](#windows-and-bitlocker).

### Felsökning

| Problem | Åtgärd |
|---|---|
| Kontrollen nämner DKMS-moduler | DKMS-moduler är drivrutiner som din dator byggde själv, och Secure Boot kan inte ladda dem. Ta bort `-dkms`-paketet som den nämner och dess kvarlämnade mapp i `/var/lib/dkms`, eller ersätt det med Omarchys signerade version, som `linux-omarchy-nvidia-open` för `nvidia-open-dkms`. För Xbox-kontroller, kör `omarchy install gaming xbox-controllers`. Signerade drivrutiner kräver att `linux-omarchy` är din enda kernel, och inte hålls tillbaka från uppdateringar. |
| TPM 2.0 saknas | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i dina UEFI-inställningar. Om det finns en PCR-bankinställning, välj **SHA-256**. |
| IOMMU är inte tillgänglig | Slå på **Intel VT-d** eller **AMD-Vi** i dina UEFI-inställningar. |
| `iommu.passthrough=0 missing or overridden` | Kör `sudo omarchy boot rebuild` och starta om. |
| Ett `immutable` nyckelfel under registrering | En befintlig firmware-nyckel kan blockera registreringen. Om du sätter upp med nya nycklar, följ [instruktionerna för din firmware](#clearing-secure-boot-keys) för att gå in i Setup Mode. |
| Installationen fortsätter att be dig rensa nycklarna, eller UEFI erbjuder bara **Audit Mode** | På påverkad Dell-firmware, rensa alla Secure Boot-nycklar och välj **Audit Mode** i UEFI. På XPS 13 DX13260 InsydeH2O-firmware (fliken _Security_), sätt **Secure Boot** till **Enabled**, **Select Secure Mode** till **Audit Mode**, sätt sedan under _Expert Key Management_ **Custom Mode** till **Enabled** och **Delete all Keys** till **YES**, och acceptera bekräftelsekoden som visas vid omstart. Secure Boot-tvingande förblir av medan firmwaren är i Audit Mode. Starta Omarchy och öppna _Setup > Security > Secure Boot_. Välj **Re-enroll Secure Boot keys** om det erbjuds, bekräfta sedan **Enable Secure Boot now?** och följ guidens omstartsinstruktioner. |
| `SecureBoot=0` efter omstart | Slå på **Secure Boot** i dina UEFI-inställningar. På ASUS-kort, sätt också **OS Type** till **Windows UEFI Mode**. |
| Ett `extra signature`-fel | Ett annat verktyg, som `sbctl sign`, signerade om Omarchys startfiler. Kör `sudo omarchy boot secure status` och använd `sudo sbctl remove-file <path>` för varje sökväg som listas på `sbctl tracking`-raden. Om felet nämner kerneln, installera om den med `sudo pacman -S linux-omarchy`. Om det nämner loadern, kör `sudo pacman -S systemd-boot-omarchy-signed`. Kör sedan `sudo omarchy boot rebuild`. Använd inte `sbctl sign` på Omarchys filer. |
| Fabriksåterställning eller snapshot-återställning vägrar att köra | [Slå av Secure Boot](#turn-off-secure-boot) först. |
