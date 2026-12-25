# Säkerhet

Omarchy tar säkerhet på största allvar. Det här är tänkt att vara ett operativsystem som du kan använda för _Riktigt Arbete_ i _Verkliga Världen_, där en borttappad bärbar dator inte kan leda till en säkerhetskris. Direkt från start, utan att du behöver ställa in någonting:

- **Den aktuella Omarchy-ISO:n krypterar ditt system och dina filer.** Den använder LUKS, standarden för diskkryptering i Linux. Ditt disklösenord skyddar dina filer om datorn tappas bort eller blir stulen. Äldre installationer kan ha satts upp utan kryptering.
- **Brandväggen är på.** All inkommande trafik blockeras, förutom det lilla ett hemnätverk behöver. Se [brandväggen](#the-firewall).
- **Säkerhetsfixar kommer snabbt.** Arch, distributionen som Omarchy bygger på, är en rullande distribution, så en fix för en sårbarhet finns tillgänglig så snart den har paketerats. Kör `omarchy update` så har du den.
- **Din programvara kommer från en kort lista med källor.** Se [var din programvara kommer ifrån](#where-your-software-comes-from).

Resten av det här kapitlet handlar om det du kan ändra: dina lösenord, när datorn frågar efter dem, hur du lämnar vidare en dator, och Secure Boot. För inloggning med fingeravtryck och FIDO2, se [hardware authentication](38-hardware-authentication.md).

## Ändra dina lösenord

En krypterad installation har två lösenord: ett låser upp disken vid start, det andra är för inloggning och `sudo`. Installationen gör dem likadana, och _Update > Password_ i Omarchy-menyn (`Super + Space`) ändrar båda tillsammans, så de förblir likadana. Den frågar efter det aktuella disklösenordet, sedan det nya, ändrar diskens, och sätter sedan ditt inloggningslösenord så det matchar.

- På en dator utan diskkryptering ändrar den bara ditt inloggningslösenord.
- Om en ändring avbryts kör du _Update > Password_ igen. Den frågar efter lösenordet som låser upp disken nu, slutför ändringen, och sätter ditt inloggningslösenord till det.
- För att ändra lösenordet för en annan krypterad disk kör du `omarchy drive password` i en terminal.

## sudo utan lösenord

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör ett långt stycke systemarbete åt dig. _Setup > Security > Passwordless Sudo_ slår på det, och det förblir på, även över omstarter, tills du stänger av det. En röd varningsikon sitter bredvid de andra indikatorerna i den övre panelen hela tiden. Klicka på den, eller kör kommandot igen, för att stänga av sudo utan lösenord. Från en terminal är det `omarchy security passwordless sudo`.

Om kommandot rapporterar ett fel med auktorisering eller upprensning ska du lösa det innan du försöker igen: ett fel betyder inte att sudo utan lösenord är avstängt.

Var klarsynt med det här: medan det är på kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Disklås

På en dator med ett TPM 2.0-säkerhetschip binder _Setup > Security > Disk Lock_ din krypterade disk till just den här datorn. Du skriver fortfarande samma disklösenord vid start, men det fungerar bara tillsammans med chipet, så någon som tar ut disken, eller kopierar den, kan inte öppna den med lösenordet ensamt. En ny installation slår normalt på det här av sig själv när datorn stöder det, men lämnar det avstängt på en krypterad disk du förberett själv.

Att slå på det ger dig en återställningsnyckel, såvida inte disken redan har en. Spara den i din lösenordshanterare: den öppnar disken om chipet någonsin återställs eller byts ut. Välj Disk Lock igen för att stänga av det, vilket du bör göra innan du flyttar disken till en annan dator eller byter moderkort. I en terminal gör `omarchy security tpm` samma sak.

## Inloggning utan lösenord

Vissa datorer måste starta utan att någon är där och skriver disklösenordet: en fjärrdator, en hemserver, eller en du har överlämnat till en agent. _Setup > Security > Passwordless Login_ lägger en nyckel som låser upp disken i startavbilden, så datorn startar rakt till ditt skrivbord. Att vakna från viloläge slutar också fråga efter ditt lösenord. Det förblir på, med en röd varningsikon i den övre panelen, tills du klickar på den ikonen eller kör det igen för att stänga av det, vilket tar bort nyckeln från disken.

Medan det är på skyddar krypteringen inte längre datorn mot någon som tar den: nyckeln följer med den. Slå bara på det så länge du behöver det. (För obevakade installationer av sådana datorer, se [unattended installs](06-unattended-installs.md).)

## SSH-nycklar

Varje dator med en TPM, säkerhetschipet som finns inbyggt i de flesta bärbara datorer sedan 2016, kan ha en egen SSH-nyckel, bunden till det chipet. Inget hemligt kopieras någonsin mellan dina datorer, och att tappa bort en bärbar dator innebär att ta bort en nyckel. Kör `omarchy security ssh key` för att se den här datorns publika nyckel. Första gången skapar den en.

Nyckeln fungerar utan lösenfras eller prompt, och dess fil är värdelös på någon annan dator, så den kan inte kopieras bort och användas någon annanstans. Ett program som körs som du på den här datorn kan fortfarande använda den medan det körs. TPM-nycklar är ECDSA, inte Ed25519, vilket både GitHub och OpenSSH accepterar.

En dator utan TPM, som en Apple Silicon Mac, får ingen nyckel från Omarchy. Ta med din egen, med en lösenfras.

För att använda nyckeln mellan dina datorer loggar du in med `gh auth login` för att visa Publish och Revoke i SSH-menyn.

1. Välj _Setup > Security > SSH > Publish Key to GitHub_ på varje dator, eller kör `omarchy security ssh publish`. Det skapar nyckeln om det inte redan finns en, kopierar den, och öppnar GitHubs sida för att lägga till den. Döp den efter datorns namn, så du kan skilja dem åt. Det är också det som låter dig köra `git push` över SSH.
2. På en dator du vill logga in på väljer du _Setup > Security > SSH > Allow Logins_ och väljer att hämta dina nycklar från GitHub.
3. När du lägger till eller pensionerar en dator väljer du _Setup > Security > SSH > Sync Keys from GitHub_ (eller kör `omarchy security ssh sync`) på dem du loggar in på. Det lägger till nycklarna som publicerats sedan dess och tar bort dem du har raderat från GitHub. Nycklar du lagt till för hand lämnas i fred. Varje konto är bundet till sitt GitHub-konto-ID, så om någon annan någonsin tar över ditt användarnamn vägrar synkningen hellre än att släppa in deras nycklar. Efter att du bytt namn på ditt eget konto synkar du det nya namnet.

För att pensionera en dator, eller spärra en du har tappat bort, väljer du _Setup > Security > SSH > Revoke Key on GitHub_ (eller kör `omarchy security ssh revoke`). Det öppnar GitHubs sida med dina nycklar och visar den här datorns fingeravtryck, så du kan radera rätt nyckel, och sedan synka som i steg 3. Om du raderar den sista nyckeln på ditt GitHub-konto vägrar synkningen hellre än att låsa ute dig, så ta bort dess `github:`-rad från `~/.ssh/authorized_keys` för hand.

Om varje nyckel på ett synkat konto redan har lokala SSH-begränsningar registrerar synkningen dess GitHub-konto-ID i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Ta bort den kommentaren för att sluta synka samtidigt som du behåller dina begränsade nycklar.

GitHub tar bort nycklar som inte har använts med det på ett år. En dator som bara någonsin loggar in på dina andra datorer kommer att falla bort på det sättet, och nästa synk tar bort dess åtkomst.

## SSH-agent

På en dator med TPM kör Omarchy en SSH-agent direkt från start: TPM-agenten, som håller den här datorns nyckel. Andra nycklar du lägger till med `ssh-add` går vidare till OpenSSHs egen agent bakom den, så en agent betjänar båda, och du skriver en nyckels lösenfras en gång per inloggning.

Om du satte upp den äldre gcr-agenten tidigare lämnade Omarchy den i fred. Välj _Setup > Security > SSH > Switch to TPM_ för att flytta över, logga sedan ut och in igen. Det skapar den här datorns nyckel, och om `~/.ssh/config` skickar ssh till gcr pekar det den raden mot TPM-agenten och behåller den gamla filen som `~/.ssh/config.bak`. Kör `ssh-add path/to/private-key` efter varje inloggning för att låsa upp en nyckel som gcr brukade låsa upp från din nyckelring.

Om du använder 1Password för SSH skickar dess `IdentityAgent`-rad i `~/.ssh/config` ssh förbi den här datorns nyckel, och `omarchy security ssh key` säger det. Ta bort den raden för att använda TPM-nyckeln, eller behåll båda: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` visar hur du låter TPM-agenten nå 1Passwords nycklar också.

## Brandväggen

Brandväggen är på som standard och blockerar all inkommande trafik, med några få undantag:

| Tillåtet in | Varför |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildelning |
| Multicast DNS (port 5353) | Låter skrivare och andra enheter på ditt nätverk hitta varandra. Den annonserar också din dators namn där. |
| Ping, DHCP och UPnP-upptäckt | UFWs standardtillåtelser, inklusive att få en adress från din router |
| DNS-förfrågningar från Docker-containrar | Accepteras bara på Docker-bryggadressen (172.17.0.1), datorns egen resolver, från de privata adressintervall Docker ger sina containrar |

Ytterligare två saker är låsta som du kanske förväntar dig vara öppna:

- **SSH är avstängt** tills du slår på det via _Setup > Security > SSH > Allow Logins_, vilket auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar, och först då öppnar port 22 (hastighetsbegränsad mot brute force). _Stop Logins_ i samma meny stänger av det igen.
- **Docker kan inte öppna portar mot världen av misstag.** Omarchy använder [ufw-docker](https://github.com/chaifeng/ufw-docker)-uppsättningen för att hindra dina containrar från att exponeras.

## Var din programvara kommer ifrån

Som standard förlitar sig Omarchy bara på paket från Archs egna core/extra/multilib-repositorier (Arch Linux ARMs på ARM-datorer) och sitt eget Omarchy Package Repository. Du kan installera programvara från AUR, men basinstallationen gör det inte. Bara några få valfria installationer, som webbläsarna från tredje part, hämtar från AUR.

Omarchys distributionsinfrastruktur (ISO:erna, Omarchy-paketen, Arch-spegeln) hostas på Cloudflares CDN, bakom dess DDoS-skydd, vilket håller den tillgänglig. Allt är signerat, se [signing keys](#signing-keys).

## Lämna vidare en dator du redan har använt

Om du lämnar över din dator till någon annan behöver du inte installera om den. Kör _Remove > Factory Reset_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt diskkrypteringslösenord om du blir tillfrågad, och starta om.

Det rensar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar du gjort sedan installationen, och rensar datorns identitet: nätverksanslutningar, host-nycklar och allt. Det som kommer upp igen är installationsguiden från första starten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, vilket också låser upp disken om den är krypterad.

Tre saker att veta först:

- Det fungerar genom att återställa baslinje-[snapshot](48-system-snapshots.md) som installationsprogrammet tar, så det finns bara tillgängligt på datorer installerade från Omarchy-ISO:n.
- Fabriksåterställning är inte en säker radering. På en okrypterad disk raderar den dina filer, och på en krypterad ändrar den lösenordet utan att kryptera om det som fanns där. Om datan var känslig använder du disktillverkarens procedur för säker radering innan du installerar om och lämnar över datorn.
- Om du slog på Secure Boot ska du [stänga av det](#turn-off-secure-boot) före återställningen. En dator som flyttades till systemd-boot för Secure Boot går tillbaka till sin ursprungliga bootloader, så dess nästa ägare sätter upp Secure Boot från början.

## Signeringsnycklar

Varje Omarchy-ISO och paket är signerat, så du kan kontrollera att det du laddade ner är det Omarchy publicerade. Den publika nyckeln för alla ISO-signaturer och paket i Omarchy-repositoriet är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verify at openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller den också, och det är så varje framtida nyckeländring når din dator.

Du hittar signaturen för varje ISO-utgåva genom att lägga till `.sig` på dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China-utgåvans ISO:er börjar med `omarchy-cn` i stället, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din dator att kontrollera att bootloadern (det lilla program som startar Omarchy) och kärnan är signerade innan den startar dem, så inget manipulerat kan laddas vid start. Du behöver det inte för vardagligt bruk, men vissa spel gör det, som [Fortnite](23-gaming.md#fortnite).

Det fungerar på de flesta Intel- och AMD-PC, och på UEFI ARM64-datorer med TPM 2.0, ARM SMMU, och den signerade ARM64-kärnan (`linux-omarchy-efi-signed`, som stödda Snapdragon-laptops). Det finns inte tillgängligt på Mac, Raspberry Pi, Steam Deck, eller ARM-datorer utan TPM 2.0 eller nyckelhantering för UEFI Secure Boot.

Det enklaste sättet att sätta upp det är _Setup > Security > Secure Boot_ i Omarchy-menyn (`Super + Space`), som guidar dig genom uppsättningen och öppnas igen efter varje omstart. Om det menyvalet inte finns där är Secure Boot inte tillgängligt på den här installationen. Stegen nedan är samma sak gjort för hand. På MSI-kort ska du också kontrollera firmwareförinställningen i steg 4 av [Slå på Secure Boot](#turn-on-secure-boot).

Flera steg sker i dina UEFI-inställningar, firmwareuppsättningsskärmen som brukade kallas BIOS. `systemctl reboot --firmware-setup` startar om rakt in i den.

### Innan du börjar

Vet vad du ger upp:

- Viloläge fungerar inte medan Secure Boot är på.
- Vissa äldre snapshots kan inte återställas.

Kontrollera sedan var och en av dessa:

- **Windows med BitLocker?** [Pausa BitLocker](#windows-and-bitlocker) innan du ändrar någonting i dina UEFI-inställningar.
- **Uppdaterad?** Kör `omarchy update` och starta om ifall den ber dig.
- **TPM 2.0 och IOMMU på?** I dina UEFI-inställningar slår du på **TPM 2.0**, säkerhetschipet i din dator (ofta kallat Intel PTT eller AMD fTPM), och **IOMMU**, som stänger av vad enheter kan nå i minnet (Intel VT-d eller AMD-Vi).
- **Kan du rensa Secure Boot-nycklarna?** Dina UEFI-inställningar måste låta dig göra det. Vissa bärbara datorer, som många Razer Blades, gör det inte, och kan inte använda Secure Boot ännu.
- **Fortfarande på Limine med en MBR-disk?** Innan Omarchy kan byta till systemd-boot för Secure Boot måste disken som håller din EFI-systempartition använda GPT. Bytet stannar innan det gör ändringar om det hittar MBR (`dos`).
- **Vilken bootloader?** Kör `omarchy boot backend`. Om den säger `limine` måste du använda menyn snarare än stegen nedan, eftersom den först flyttar din dator till systemd-boot, bootloadern Secure Boot behöver. Det tar två omstarter och kan inte ångras. Flytten raderar dina äldre snapshots, och Windows kan falla bort från startmenyn, så se till att din dators egen startmeny kan starta Windows innan du börjar.

### Slå på Secure Boot

1. Kontrollera om din dator är redo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Om den inte skriver ut någonting är du redo. Om den rapporterar ett problem åtgärdar du det (se [Felsökning](#troubleshooting)) och kör kontrollen igen.

2. Om du redan har satt upp Omarchy Secure Boot och behållit dess nycklar, eller du hanterar dina nycklar med `sbctl`, hoppar du till steg 3. Om du förlitar dig på andra anpassade Secure Boot-nycklar stannar du här och kollar med den som hanterar de nycklarna. Att rensa dem kan hindra ett annat operativsystem från att starta. Annars startar du om in i dina UEFI-inställningar med `systemctl reboot --firmware-setup`, rensar alla Secure Boot-nycklar som visas i tabellen nedan, sparar sedan och avslutar.

3. Tillbaka i Omarchy registrerar du Secure Boot-nycklarna:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14 startar du om rakt in i UEFI-inställningarna med `systemctl reboot --firmware-setup` och sätter **Secure Boot** till **Enabled** innan du startar Omarchy. Vid den första starten omedelbart efter **Clear All Secure Boot Keys** kan HP-firmware rensa nyligen registrerade nycklar en gång (även när du går in i UEFI direkt); om UEFI fortfarande visar **Platform Key: Not Enrolled** avslutar du utan att spara, registrerar en gång till, och aktiverar sedan **Secure Boot** i UEFI. På andra modeller startar du om normalt.

4. De flesta datorer slår på Secure Boot av sig själva efter det här. Om din inte gör det slår du på det i dina UEFI-inställningar. På ASUS-kort sätter du också **OS Type** till **Windows UEFI Mode**.

   På MSI-kort, om dina UEFI-inställningar har ett **Secure Boot Preset**-alternativ, se till att det är satt till **Maximum Security**, även om Secure Boot slogs på automatiskt. Gör det här innan du återupptar BitLocker om du pausade det. Förinställningen **Hardware/OS Compatibility** kan tillåta startkomponenter som misslyckas med signaturkontroller.

5. Kontrollera att det fungerar. Varje rad ska säga `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Om du pausade BitLocker startar du in i Windows och [slår på det igen](#windows-and-bitlocker).

### Rensa Secure Boot-nycklar

Välj alternativet som rensar **alla** nycklar. Välj inte **Restore Factory Keys**, **Reset All Keys**, eller **Reset BIOS Defaults**. Menynamn varierar mellan modeller, så kolla din dators manual om du inte hittar det.

| Märke | Var du hittar det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivera **Custom Mode**, sedan **Delete All Keys**. Lämna Custom Mode på. På modeller med en InsydeH2O _Security_-meny (som XPS 13 DX13260) sätter du **Secure Boot** till **Enabled**, **Select Secure Mode** till **Audit Mode**, aktiverar sedan under _Expert Key Management_ **Custom Mode** och sätter **Delete all Keys** till **YES**; acceptera varje bekräftelsekod som visas vid omstart. Se [Felsökning](#troubleshooting). Om skärmen förblir svart vid start efteråt på en stationär dator med grafikkort kopplar du monitorn till moderkortet i stället. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På vissa modeller rensar inte **Reset to Setup Mode** dem alla. |
| **ASUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, stäng av **Provision Factory Default Keys**, sedan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Reset to Setup Mode_. Svara nej om den erbjuder **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, bekräfta sedan när du startar om. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lämna **Enforce Secure Boot** på. |

### Windows och BitLocker

BitLocker är Windows diskkryptering, och den kan kräva sin återställningsnyckel när startuppsättningen ändras. Så om du också använder Windows med BitLocker pausar du den medan du sätter upp Secure Boot. (Att pausa räcker här. Att installera Omarchy bredvid Windows är annorlunda: för det måste BitLocker vara [helt avstängt](04-dual-boot-install.md#bitlocker).)

Spara först din 48-siffriga återställningsnyckel någon annanstans än på den här datorn. Sedan, innan du ändrar några UEFI-inställningar, öppnar du en terminal som administratör i Windows och kör:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

När du är redo att slå på BitLocker igen startar du Windows från din dators egen startmeny och kör det här i en administratörsterminal.

```powershell
manage-bde -protectors -enable C:
```

### Stäng av Secure Boot

1. Om du använder Windows med BitLocker [pausar du det](#windows-and-bitlocker) först.
2. Starta om in i dina UEFI-inställningar med `systemctl reboot --firmware-setup` och sätt **Secure Boot** till **Disabled**.
3. Tillbaka i Omarchy kör du:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Om du pausade BitLocker startar du in i Windows och [slår på det igen](#windows-and-bitlocker).

### Felsökning

| Problem | Åtgärd |
|---|---|
| Kontrollen nämner DKMS-moduler | DKMS-moduler är drivrutiner din dator byggt själv, och Secure Boot kan inte ladda dem. Ta bort `-dkms`-paketet den nämner och dess kvarlämnade mapp i `/var/lib/dkms`, eller ersätt det med Omarchys signerade version, som `linux-omarchy-nvidia-open` för `nvidia-open-dkms`. För Xbox-kontroller kör du `omarchy install gaming xbox-controllers`. Signerade drivrutiner kräver att `linux-omarchy` är din enda kärna, och inte hålls tillbaka från uppdateringar. |
| TPM 2.0 saknas | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i dina UEFI-inställningar. Om det finns en inställning för PCR-bank väljer du **SHA-256**. |
| IOMMU är inte tillgängligt | Slå på **Intel VT-d** eller **AMD-Vi** i dina UEFI-inställningar. |
| `iommu.passthrough=0 missing or overridden` | Kör `sudo omarchy boot rebuild` och starta om. |
| Ett `immutable`-nyckelfel under registrering | Din firmware kan ha rensat bara en nyckel. Om du sätter upp med nya nycklar använder du alternativet som rensar **alla** Secure Boot-nycklar. |
| Uppsättningen fortsätter be dig rensa nycklarna, eller UEFI erbjuder bara **Audit Mode** | På berörd Dell-firmware rensar du alla Secure Boot-nycklar och väljer **Audit Mode** i UEFI. På XPS 13 DX13260 InsydeH2O-firmware (fliken _Security_) sätter du **Secure Boot** till **Enabled**, **Select Secure Mode** till **Audit Mode**, sätter sedan under _Expert Key Management_ **Custom Mode** till **Enabled** och **Delete all Keys** till **YES**, och accepterar bekräftelsekoden som visas vid omstart. Secure Boot-tillämpning förblir avstängd medan firmware är i Audit Mode. Starta Omarchy och öppna _Setup > Security > Secure Boot_. Välj **Re-enroll Secure Boot keys** om det erbjuds, bekräfta sedan **Enable Secure Boot now?** och följ guidens instruktioner för omstart. |
| `SecureBoot=0` efter omstart | Slå på **Secure Boot** i dina UEFI-inställningar. På ASUS-kort sätter du också **OS Type** till **Windows UEFI Mode**. |
| Ett `extra signature`-fel | Ett annat verktyg, som `sbctl sign`, har signerat om Omarchys startfiler. Kör `sudo omarchy boot secure status` och använd `sudo sbctl remove-file <path>` för varje sökväg som listas på `sbctl tracking`-raden. Om felet nämner kärnan installerar du om den med `sudo pacman -S linux-omarchy`. Om det nämner loadern kör du `sudo pacman -S systemd-boot-omarchy-signed`. Kör sedan `sudo omarchy boot rebuild`. Använd inte `sbctl sign` på Omarchys filer. |
| Fabriksåterställning eller återställning av snapshot vägrar köra | [Stäng av Secure Boot](#turn-off-secure-boot) först. |
