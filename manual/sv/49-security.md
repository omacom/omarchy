# Säkerhet

Omarchy tar säkerhet på största allvar. Detta ska vara ett operativsystem som du kan använda för att göra _Verkligt Arbete_ i _Den Verkliga Världen_, där en förlorad bärbar dator inte kan leda till en säkerhetskris. Direkt ur lådan, utan att du behöver ställa in någonting:

- **Den aktuella Omarchy-ISO:n krypterar ditt system och dina filer.** Den använder LUKS, standarden för diskkryptering i Linux. Ditt disklösenord skyddar dina filer om din dator försvinner eller blir stulen. Äldre installationer kan ha installerats utan kryptering.
- **Brandväggen är påslagen.** All inkommande trafik blockeras utom det lilla ett hemnätverk behöver. Se [brandväggen](#the-firewall).
- **Säkerhetsfixar kommer snabbt.** Arch, distributionen som Omarchy bygger på, är en rullande distribution, så en fix för varje sårbarhet finns tillgänglig så snart den har paketerats. Kör `omarchy update` så har du den.
- **Din programvara kommer från en kort lista med källor.** Se [varifrån din programvara kommer](#where-your-software-comes-from).

Resten av det här kapitlet handlar om vad du kan ändra: dina lösenord, när maskinen ber om dem, hur du lämnar över en maskin till någon annan, och Secure Boot. För inloggning med fingeravtryck och FIDO2, se [hårdvaruautentisering](38-hardware-authentication.md).

## Ändra dina lösenord

En krypterad installation har två lösenord: det ena låser upp disken vid start, det andra är för inloggning och `sudo`. Installationen gör dem likadana, och _Uppdatering > Lösenord_ i Omarchy-menyn (`Super + Space`) ändrar båda tillsammans, så att de förblir likadana. Den frågar efter det aktuella disklösenordet, sedan det nya, ändrar diskens, och ställer sedan in ditt inloggningslösenord så att det matchar.

- På en maskin utan diskkryptering ändrar den bara ditt inloggningslösenord.
- Om en ändring avbryts kör du _Uppdatering > Lösenord_ igen. Den frågar efter lösenordet som låser upp disken nu, slutför ändringen och ställer in ditt inloggningslösenord till det.
- För att ändra lösenordet för en annan krypterad disk kör du `omarchy drive password` i en terminal.

## sudo utan lösenord

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör ett långt stycke systemarbete åt dig. _Inställningar > Säkerhet > sudo utan lösenord_ slår på det, och det förblir påslaget, även över omstarter, tills du slår av det. En varningsikon, röd i de flesta teman, sitter bredvid de andra indikatorerna i den övre listen hela tiden. Klicka på den, eller kör kommandot igen, för att slå av sudo utan lösenord. Från en terminal är det `omarchy security passwordless sudo`.

Om kommandot rapporterar ett auktoriserings- eller rensningsfel löser du det innan du försöker igen: ett fel betyder inte att sudo utan lösenord är avstängt.

Var klar över det här: medan det är påslaget kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Disklås

På en dator med ett TPM 2.0-säkerhetschip binder _Inställningar > Säkerhet > Disklås_ din krypterade disk till den här datorn. Du skriver fortfarande samma disklösenord vid start, men det fungerar bara tillsammans med chipet, så någon som tar ut disken, eller kopierar den, kan inte öppna den med bara lösenordet. En ny installation slår normalt på det här av sig själv när datorn stöder det, men lämnar det avstängt på en krypterad disk som du har förberett själv.

När du slår på det får du en återställningsnyckel, om inte disken redan har en. Spara den i din lösenordshanterare: den öppnar disken om chipet någonsin återställs eller byts ut. Välj Disklås igen för att slå av det, vilket du bör göra innan du flyttar disken till en annan dator eller byter ut moderkortet. I en terminal gör `omarchy security tpm` samma sak.

## Inloggning utan lösenord

Vissa maskiner måste starta utan att någon är där för att skriva disklösenordet: en fjärrmaskin, en hemserver, eller en som du har lämnat över till en agent. _Inställningar > Säkerhet > Inloggning utan lösenord_ lägger en nyckel som låser upp disken i startavbildningen, så att maskinen startar rakt till ditt skrivbord. Att väcka den från viloläge slutar också fråga efter ditt lösenord. Det förblir påslaget, med en varningsikon i den övre listen, tills du klickar på den ikonen eller kör det igen för att slå av det, vilket tar bort nyckeln från disken.

Medan det är påslaget skyddar krypteringen inte längre maskinen mot någon som tar den: nyckeln följer med den. Slå bara på det så länge du behöver det. (För obevakade installationer av sådana maskiner, se [obevakade installationer](06-unattended-installs.md).)

## SSH-nycklar

Varje dator med en TPM, säkerhetschipet som är inbyggt i de flesta bärbara datorer sedan 2016, kan ha en egen SSH-nyckel, bunden till det chipet. Inget hemligt kopieras någonsin mellan dina datorer, och att förlora en bärbar dator innebär att ta bort en nyckel. Kör `omarchy security ssh key` för att se den här datorns publika nyckel. Första gången skapar den en.

Nyckeln fungerar utan lösenfras eller fråga, och dess fil är oanvändbar på någon annan maskin, så den kan inte kopieras bort och användas någon annanstans. Ett program som körs som du på den här datorn kan fortfarande använda den medan det körs. TPM-nycklar är ECDSA, inte Ed25519, vilket både GitHub och OpenSSH accepterar.

En dator utan TPM, som en Apple Silicon Mac, får ingen nyckel från Omarchy. Ta med din egen, med en lösenfras.

För att använda nyckeln mellan dina datorer loggar du in med `gh auth login` för att visa Publish och Revoke i SSH-menyn.

1. Välj _Inställningar > Säkerhet > SSH > Publicera nyckel till GitHub_ på varje dator, eller kör `omarchy security ssh publish`. Den skapar nyckeln om det inte redan finns en, kopierar den och öppnar GitHubs sida för att lägga till den. Ge den datorns namn som titel, så att du kan skilja dem åt. Det är också det som låter dig `git push` över SSH.
2. På en dator som du vill logga in på väljer du _Inställningar > Säkerhet > SSH > Tillåt inloggningar_ och väljer att hämta dina nycklar från GitHub.
3. När du lägger till eller pensionerar en dator väljer du _Inställningar > Säkerhet > SSH > Synkronisera nycklar från GitHub_ (eller kör `omarchy security ssh sync`) på dem du loggar in på. Den lägger till nycklarna som har publicerats sedan dess och tar bort dem som du har raderat från GitHub. Nycklar som du har lagt till för hand lämnas i fred. Varje konto är fäst vid dess GitHub-konto-ID, så om någon annan någonsin tar över ditt användarnamn vägrar synkroniseringen i stället för att släppa in deras nycklar. Efter att du har bytt namn på ditt eget konto synkroniserar du det nya namnet.

För att pensionera en dator, eller stänga ute en som du har förlorat, väljer du _Inställningar > Säkerhet > SSH > Återkalla nyckel på GitHub_ (eller kör `omarchy security ssh revoke`). Den öppnar GitHubs sida med dina nycklar och visar den här datorns fingeravtryck, så att du kan radera rätt nyckel, sedan synkroniserar du som i steg 3. Om du raderar den sista nyckeln på ditt GitHub-konto vägrar synkroniseringen i stället för att låsa ute dig, så ta bort dess `github:`-rad från `~/.ssh/authorized_keys` för hand.

Om varje nyckel på ett synkroniserat konto redan har lokala SSH-begränsningar registrerar synkroniseringen dess GitHub-konto-ID i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Ta bort den kommentaren för att sluta synkronisera samtidigt som du behåller dina begränsade nycklar.

GitHub tar bort nycklar som inte har använts med det på ett år. En dator som bara någonsin loggar in på dina andra datorer kommer att falla bort på det sättet, och nästa synkronisering tar bort dess åtkomst.

## SSH-agent

På en dator med en TPM kör Omarchy en SSH-agent direkt ur lådan: TPM-agenten, som håller den här datorns nyckel. Andra nycklar som du lägger till med `ssh-add` hamnar hos OpenSSH:s egen agent bakom den, så en agent betjänar båda, och du skriver en nyckels lösenfras en gång per inloggning.

Om du ställde in den äldre gcr-agenten tidigare lämnade Omarchy den i fred. Välj _Inställningar > Säkerhet > SSH > Byt till TPM_ för att flytta över, logga sedan ut och in igen. Den skapar den här datorns nyckel, och om `~/.ssh/config` skickar ssh till gcr pekar den den raden mot TPM-agenten och behåller den gamla filen som `~/.ssh/config.bak`. Kör `ssh-add path/to/private-key` efter varje inloggning för att låsa upp en nyckel som gcr brukade låsa upp från din nyckelring.

Om du använder 1Password för SSH skickar dess `IdentityAgent`-rad i `~/.ssh/config` ssh förbi den här datorns nyckel, och `omarchy security ssh key` säger det. Ta bort den raden för att använda TPM-nyckeln, eller behåll båda: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` visar hur du låter TPM-agenten nå 1Passwords nycklar också.

## Brandväggen

Brandväggen är påslagen som standard och blockerar all inkommande trafik, med några få undantag:

| Tillåtet in | Varför |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildelning |
| Multicast DNS (port 5353) | Låter skrivare och andra enheter på ditt nätverk hitta varandra. Den annonserar också din dators namn där. |
| Ping, DHCP och UPnP-upptäckt | UFW:s standardtillåtelser, inklusive att få en adress från din router |
| DNS-frågor från Docker-containrar | Accepteras bara på Docker-bryggadressen (172.17.0.1), datorns egen resolver, från de privata adressintervall som Docker ger sina containrar |

Två saker till är nedlåsta som du kanske förväntar dig ska vara öppna:

- **SSH är avstängt** tills du slår på det via _Inställningar > Säkerhet > SSH > Tillåt inloggningar_, vilket auktoriserar din SSH-nyckel, slår av lösenordsinloggningar, och först då öppnar port 22 (begränsad i hastighet mot brute force). _Stoppa inloggningar_ i samma meny slår av det igen.
- **Docker kan inte öppna portar mot världen av misstag.** Omarchy använder [ufw-docker](https://github.com/chaifeng/ufw-docker)-inställningen för att hålla dina containrar från att exponeras.

## Varifrån din programvara kommer

Som standard förlitar sig Omarchy bara på paket från Archs egna core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) och sitt eget Omarchy Package Repository. De inbyggda installatörerna för webbläsare och editor använder också dessa repositorier. Du kan fortfarande installera programvara från AUR med _Installera > AUR_.

Omarchys distributionsinfrastruktur (ISO:erna, Omarchy-paketen, Arch-spegeln) driftas på Cloudflares CDN, bakom dess DDoS-skydd, vilket håller den tillgänglig. Allt är signerat, se [signeringsnycklar](#signing-keys).

## Lämna vidare en maskin som du redan har använt

Om du lämnar över din maskin till någon annan behöver du inte installera om den. Kör _Ta bort > Fabriksåterställning_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt diskkrypteringslösenord om du blir tillfrågad, och starta om.

Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar som du har gjort sedan installationen, och rensar maskinens identitet: nätverksanslutningar, värdnycklar och allt. Det som kommer tillbaka är installationsguiden från första starten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, vilket också låser upp disken om den är krypterad.

Tre saker att känna till först:

- Den fungerar genom att återställa den baslinje-[ögonblicksbild](48-system-snapshots.md) som installatören tar, så den finns bara tillgänglig på maskiner som har installerats från Omarchy-ISO:n.
- Fabriksåterställning är inte en säker radering. På en okrypterad disk raderar den dina filer, och på en krypterad ändrar den lösenordet utan att kryptera om det som fanns där. Om datan var känslig använder du disktillverkarens procedur för säker radering innan du installerar om och lämnar över maskinen.
- Om du slog på Secure Boot, [slå av det](#turn-off-secure-boot) innan återställningen. En maskin som flyttades till systemd-boot för Secure Boot går tillbaka till sin ursprungliga bootloader, så dess nästa ägare ställer in Secure Boot från början.

## Signeringsnycklar

Varje Omarchy-ISO och -paket är signerat, så du kan kontrollera att det du har laddat ner är det som Omarchy publicerade. Den publika nyckeln för alla ISO-signaturer och paket i Omarchy-repositoriet är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller den också, och är så en framtida nyckeländring når din maskin.

Du kan hitta signaturen för varje ISO-utgåva genom att lägga till `.sig` till dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinautgåvans ISO:er börjar med `omarchy-cn` i stället, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din dator att kontrollera att bootloadern (det lilla programmet som startar Omarchy) och kärnan är signerade innan den startar dem, så att ingenting som har manipulerats kan laddas vid start. Du behöver det inte för vardaglig användning, men vissa spel gör det, som [Fortnite](23-gaming.md#fortnite).

Det fungerar på de flesta Intel- och AMD-PC, och på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU, och den signerade ARM64-kärnan (`linux-omarchy-efi-signed`, som stödda Snapdragon-bärbara). Det finns inte tillgängligt på Macar, Raspberry Pi, Steam Deck, eller ARM-maskiner utan TPM 2.0 eller hantering av UEFI Secure Boot-nycklar.

Det enklaste sättet att ställa in det är _Inställningar > Säkerhet > Secure Boot_ i Omarchy-menyn (`Super + Space`), vilket guidar dig genom installationen och öppnas igen efter varje omstart. Om det menyalternativet inte finns där är Secure Boot inte tillgängligt på den här installationen. Stegen nedan är samma sak gjorda för hand. På MSI-kort kontrollerar du också firmwareförinställningen i steg 4 av [Slå på Secure Boot](#turn-on-secure-boot).

Flera steg händer i dina UEFI-inställningar, firmwareinstallationsskärmen som brukade kallas BIOS. `systemctl reboot --firmware-setup` startar om rakt in i den.

### Innan du börjar

Vet vad du avstår från:

- Viloläge fungerar inte medan Secure Boot är påslaget.
- Vissa äldre ögonblicksbilder kan inte återställas.

Kontrollera sedan vart och ett av följande:

- **Windows med BitLocker?** [Pausa BitLocker](#windows-and-bitlocker) innan du ändrar någonting i dina UEFI-inställningar.
- **Uppdaterad?** Kör `omarchy update` och starta om om den ber dig.
- **TPM 2.0 och IOMMU påslagna?** I dina UEFI-inställningar slår du på **TPM 2.0**, säkerhetschipet i din dator (kallas ofta Intel PTT eller AMD fTPM), och **IOMMU**, vilket avgränsar vad enheter kan nå i minnet (Intel VT-d eller AMD-Vi).
- **Kan du rensa Secure Boot-nycklarna?** Dina UEFI-inställningar måste låta dig göra det. Vissa bärbara datorer, som många Razer Blades, gör det inte, och kan inte använda Secure Boot ännu.
- **Fortfarande på Limine med en MBR-disk?** Innan Omarchy kan byta till systemd-boot för Secure Boot måste disken som håller din EFI-systempartition använda GPT. Bytet stannar innan den gör ändringar om den hittar MBR (`dos`).
- **Vilken bootloader?** Kör `omarchy boot backend`. Om den säger `limine` måste du använda menyn snarare än stegen nedan, eftersom den först flyttar din dator till systemd-boot, bootloadern som Secure Boot behöver. Det tar två omstarter och kan inte ångras. Flytten raderar dina äldre ögonblicksbilder, och Windows kan försvinna från startmenyn, så se till att din dators egen startmeny kan starta Windows innan du börjar.

### Slå på Secure Boot

1. Kontrollera om din dator är redo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Om den inte skriver ut någonting är du redo. Om den rapporterar ett problem åtgärdar du det (se [Felsökning](#troubleshooting)) och kör kontrollen igen.

2. Om du redan har ställt in Omarchy Secure Boot och behållit dess nycklar, eller du hanterar dina nycklar med `sbctl`, hoppar du till steg 3. Om du förlitar dig på andra anpassade Secure Boot-nycklar stannar du här och kontrollerar med vem som än hanterar de nycklarna. Att ändra dem kan hindra ett annat operativsystem från att starta. Annars startar du om till dina UEFI-inställningar med `systemctl reboot --firmware-setup` och följer stegen för din firmware nedan för att gå in i Setup Mode. Spara dina slutliga ändringar och starta Omarchy.

3. Tillbaka i Omarchy registrerar du Secure Boot-nycklarna:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14 startar du om rakt till UEFI-inställningar med `systemctl reboot --firmware-setup` och ställer in **Secure Boot** till **Enabled** innan du startar Omarchy. Vid den första starten direkt efter **Clear All Secure Boot Keys** kan HP-firmware radera nyregistrerade nycklar en gång (även när du går in i UEFI direkt); om UEFI fortfarande visar **Platform Key: Not Enrolled** avslutar du utan att spara, registrerar en gång till, och aktiverar sedan **Secure Boot** i UEFI. På andra modeller startar du om normalt.

4. De flesta datorer slår på Secure Boot av sig själva efter detta. Om din inte gör det slår du på det i dina UEFI-inställningar. På ASUS-kort ställer du också in **OS Type** till **Windows UEFI Mode**.

   På MSI-kort, om dina UEFI-inställningar har ett alternativ för **Secure Boot Preset**, ser du till att det är inställt på **Maximum Security**, även om Secure Boot slogs på automatiskt. Gör detta innan du återupptar BitLocker om du pausade det. Förinställningen **Hardware/OS Compatibility** kan tillåta startkomponenter som misslyckas med signaturkontroller.

5. Kontrollera att det fungerar. Varje rad bör säga `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Om du pausade BitLocker startar du till Windows och [slår på det igen](#windows-and-bitlocker).

### Rensa Secure Boot-nycklar

Använd stegen för din firmware för att gå in i Setup Mode. På andra märken väljer du alternativet som rensar **alla** Secure Boot-nycklar. Välj **Restore Factory Keys** bara när de stegen kräver det. Undvik **Reset All Keys** och **Reset BIOS Defaults**. Menynamn varierar mellan modeller, så kontrollera din dators manual om du inte kan hitta alternativet.

| Märke | Var du hittar det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivera **Custom Mode**, sedan **Delete All Keys**. Lämna Custom Mode påslaget. På modeller med en InsydeH2O _Security_-meny (som XPS 13 DX13260) ställer du in **Secure Boot** till **Enabled**, **Select Secure Mode** till **Audit Mode**, sedan under _Expert Key Management_ aktiverar du **Custom Mode** och ställer in **Delete all Keys** till **YES**; acceptera varje bekräftelsekod som visas vid omstart. Se [Felsökning](#troubleshooting). Om skärmen förblir svart vid start efteråt på en stationär dator med ett grafikkort kopplar du monitorn till moderkortet i stället. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På vissa modeller rensar inte **Reset to Setup Mode** dem alla. |
| **ASUS** | _Boot > Secure Boot_: ställ in **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ställ in **Secure Boot Mode** till **Custom**, slå av **Provision Factory Default Keys**, sedan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ställ in **Secure Boot Mode** till **Custom**, sedan _Key Management > Reset to Setup Mode_. Svara nej om den erbjuder att **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ställ in **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, bekräfta sedan när du startar om. |
| **Framework** | _Security > Secure Boot > PK Options_: radera bara **Platform Key (PK)**. Lämna **Enforce Secure Boot** som det är medan du raderar PK:n. Undvik **Erase all Secure Boot Settings**, vilket kan dölja Secure Boot-tillståndet från Linux på påverkad firmware. Om du redan raderade nycklarna slår du av **Enforce Secure Boot**, väljer **Restore Secure Boot to Factory Settings**, sedan sparar du och startar Omarchy en gång. Återgå till firmware för att radera PK:n och lämna **Enforce Secure Boot** avstängt tills Omarchy registrerar sina nycklar. Efter att du har registrerat och startat om slår du på **Enforce Secure Boot** igen i UEFI om Secure Boot förblir avstängt. |

### Windows och BitLocker

BitLocker är Windows diskkryptering, och den kan kräva sin återställningsnyckel när startinställningen ändras. Så om du också använder Windows med BitLocker pausar du den medan du ställer in Secure Boot. (Att pausa räcker här. Att installera Omarchy bredvid Windows är annorlunda: för det måste BitLocker vara [helt avstängt](04-dual-boot-install.md#bitlocker).)

Spara först din 48-siffriga återställningsnyckel någon annanstans än på den här datorn. Sedan, innan du ändrar några UEFI-inställningar, öppnar du en terminal som administratör i Windows och kör:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

När du är redo att slå på BitLocker igen startar du Windows från din dators egen startmeny och kör detta i en administratörsterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå av Secure Boot

1. Om du använder Windows med BitLocker, [pausa det](#windows-and-bitlocker) först.
2. Starta om till dina UEFI-inställningar med `systemctl reboot --firmware-setup` och ställ in **Secure Boot** till **Disabled**.
3. Tillbaka i Omarchy kör du:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Om du pausade BitLocker startar du till Windows och [slår på det igen](#windows-and-bitlocker).

### Felsökning

| Problem | Åtgärd |
|---|---|
| Kontrollen nämner DKMS-moduler | DKMS-moduler är drivrutiner som din dator har byggt själv, och Secure Boot kan inte ladda dem. Ta bort `-dkms`-paketet som den nämner och dess kvarvarande mapp i `/var/lib/dkms`, eller ersätt det med Omarchys signerade version, som `linux-omarchy-nvidia-open` för `nvidia-open-dkms`. För Xbox-kontroller kör du `omarchy install gaming xbox-controllers`. Signerade drivrutiner kräver att `linux-omarchy` är din enda kärna, och inte hålls tillbaka från uppdateringar. |
| TPM 2.0 saknas | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i dina UEFI-inställningar. Om det finns en inställning för PCR-bank väljer du **SHA-256**. |
| IOMMU är inte tillgängligt | Slå på **Intel VT-d** eller **AMD-Vi** i dina UEFI-inställningar. |
| `iommu.passthrough=0 missing or overridden` | Kör `sudo omarchy boot rebuild` och starta om. |
| Ett `immutable`-nyckelfel under registrering | En befintlig firmware-nyckel kan blockera registreringen. Om du ställer in med nya nycklar följer du [instruktionerna för din firmware](#clearing-secure-boot-keys) för att gå in i Setup Mode. |
| Installationen fortsätter att be dig rensa nycklarna, eller UEFI erbjuder bara **Audit Mode** | På påverkad Dell-firmware rensar du alla Secure Boot-nycklar och väljer **Audit Mode** i UEFI. På XPS 13 DX13260 InsydeH2O-firmware (fliken _Security_) ställer du in **Secure Boot** till **Enabled**, **Select Secure Mode** till **Audit Mode**, sedan under _Expert Key Management_ ställer du in **Custom Mode** till **Enabled** och **Delete all Keys** till **YES**, och accepterar bekräftelsekoden som visas vid omstart. Secure Boot-tillämpning förblir avstängd medan firmware är i Audit Mode. Starta Omarchy och öppna _Inställningar > Säkerhet > Secure Boot_. Välj **Re-enroll Secure Boot keys** om det erbjuds, bekräfta sedan **Enable Secure Boot now?** och följ guidens omstartsinstruktioner. |
| `SecureBoot=0` efter omstart | Slå på **Secure Boot** i dina UEFI-inställningar. På ASUS-kort ställer du också in **OS Type** till **Windows UEFI Mode**. |
| Ett `extra signature`-fel | Ett annat verktyg, som `sbctl sign`, signerade om Omarchys startfiler. Kör `sudo omarchy boot secure status` och använd `sudo sbctl remove-file <path>` för varje sökväg som listas på raden `sbctl tracking`. Om felet nämner kärnan installerar du om den med `sudo pacman -S linux-omarchy`. Om det nämner laddaren kör du `sudo pacman -S systemd-boot-omarchy-signed`. Kör sedan `sudo omarchy boot rebuild`. Använd inte `sbctl sign` på Omarchys filer. |
| Fabriksåterställning eller återställning av ögonblicksbild vägrar att köra | [Slå av Secure Boot](#turn-off-secure-boot) först. |
