# Säkerhet

Omarchy tar säkerhet på största allvar. Det här ska vara ett operativsystem som du kan använda för att göra _riktigt arbete_ i _den verkliga världen_, där en förlorad bärbar dator inte kan leda till en säkerhetskris. Direkt från start, utan att du behöver ställa in någonting:

- **Den aktuella Omarchy-ISO:n krypterar ditt system och dina filer.** Den använder LUKS, standarden för diskkryptering i Linux. Ditt disklösenord skyddar dina filer om din dator försvinner eller blir stulen. Äldre installationer kan ha installerats utan kryptering.
- **Brandväggen är på.** All inkommande trafik blockeras, förutom det lilla ett hemnätverk behöver. Se [brandväggen](#the-firewall).
- **Säkerhetsfixar kommer snabbt.** Arch, distributionen som Omarchy bygger på, är en rullande distribution, så en fix för en sårbarhet är tillgänglig så snart den har paketerats. Kör `omarchy update` så har du den.
- **Din programvara kommer från en kort lista med källor.** Se [varifrån din programvara kommer](#where-your-software-comes-from).

Resten av det här kapitlet handlar om vad du kan ändra: dina lösenord, när datorn frågar efter dem, hur du lämnar vidare en dator och Secure Boot. För inloggning med fingeravtryck och FIDO2, se [hardware authentication](38-hardware-authentication.md).

## Ändra dina lösenord

En krypterad installation har två lösenord: ett låser upp disken vid start, det andra används för inloggning och `sudo`. Installationen gör dem likadana, och _Update > Password_ i Omarchy-menyn (`Super + Space`) ändrar båda samtidigt, så att de förblir likadana. Den frågar efter det aktuella disklösenordet, sedan efter det nya, ändrar diskens lösenord och ställer sedan in ditt inloggningslösenord så att det matchar.

- På en dator utan diskkryptering ändrar den bara ditt inloggningslösenord.
- Om en ändring avbryts kör du _Update > Password_ igen. Den frågar efter lösenordet som låser upp disken nu, slutför ändringen och ställer in ditt inloggningslösenord till det.
- Om du vill ändra lösenordet för en annan krypterad disk kör du `omarchy drive password` i en terminal.

## Lösenordsfri sudo

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör ett långt stycke systemarbete åt dig. _Setup > Security > Passwordless Sudo_ slår på det, och det förblir på, även efter omstarter, tills du stänger av det. En röd varningsikon sitter bredvid de andra indikatorerna i den övre raden hela tiden. Klicka på den, eller kör kommandot igen, för att stänga av lösenordsfri sudo. Från en terminal är det `omarchy security passwordless sudo`.

Om kommandot rapporterar ett fel om behörighet eller rensning löser du det innan du försöker igen: ett fel betyder inte att lösenordsfri sudo är avstängd.

Var klarsynt med det här: medan det är på kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Lösenordsfri inloggning

Vissa datorer måste starta utan att någon är där och skriver disklösenordet: en fjärrdator, en hemserver eller en som du har överlämnat till en agent. _Setup > Security > Passwordless Login_ lägger en nyckel som låser upp disken i startavbilden, så att datorn startar rakt in på ditt skrivbord. När datorn vaknar från viloläge slutar den också fråga efter ditt lösenord. Det förblir på, med en röd varningsikon i den övre raden, tills du klickar på den ikonen eller kör det igen för att stänga av det, vilket tar bort nyckeln från disken.

Medan det är på skyddar krypteringen inte längre datorn mot någon som tar den: nyckeln följer med den. Slå bara på det så länge du behöver det. (För obevakade installationer av sådana datorer, se [unattended installs](06-unattended-installs.md).)

## SSH-nycklar

Varje dator med en TPM, säkerhetschipet som finns inbyggt i de flesta bärbara datorer sedan 2016, kan ha en egen SSH-nyckel, bunden till det chipet. Inget hemligt kopieras någonsin mellan dina datorer, och att förlora en bärbar dator betyder att du tar bort en nyckel. Kör `omarchy security ssh key` för att se den här datorns publika nyckel. Första gången skapar den en.

Nyckeln fungerar utan lösenfras eller fråga, och dess fil är värdelös på någon annan dator, så den kan inte kopieras bort och användas någon annanstans. Ett program som körs som du på den här datorn kan fortfarande använda den medan det körs. TPM-nycklar är ECDSA, inte Ed25519, vilket både GitHub och OpenSSH accepterar.

En dator utan TPM, som en Apple Silicon Mac, får ingen nyckel från Omarchy. Ta med din egen, med en lösenfras.

För att använda nyckeln mellan dina datorer loggar du in med `gh auth login` för att visa Publish och Revoke i SSH-menyn.

1. Välj _Setup > Security > SSH > Publish SSH Key to GitHub_ på varje dator, eller kör `omarchy security ssh publish`. Det skapar nyckeln om det inte redan finns en, kopierar den och öppnar GitHubs sida för att lägga till den. Ge den datorns namn som titel, så att du kan skilja dem åt. Det är också det som låter dig köra `git push` via SSH.
2. På en dator som du vill logga in på väljer du _Setup > Security > SSH > Allow SSH Logins_ och väljer att hämta dina nycklar från GitHub.
3. När du lägger till eller pensionerar en dator väljer du _Setup > Security > SSH > Sync SSH Keys from GitHub_ (eller kör `omarchy security ssh sync`) på dem du loggar in på. Det lägger till nycklar som har publicerats sedan dess och tar bort dem du har raderat från GitHub. Nycklar som du har lagt till för hand lämnas orörda. Varje konto är bundet till sitt GitHub-konto-ID, så om någon annan någonsin tar över ditt användarnamn vägrar synkroniseringen i stället för att släppa in deras nycklar. Efter att du har bytt namn på ditt eget konto synkroniserar du det nya namnet.

För att pensionera en dator, eller stänga ute en som du har förlorat, väljer du _Setup > Security > SSH > Revoke SSH Key on GitHub_ (eller kör `omarchy security ssh revoke`). Det öppnar GitHubs sida med dina nycklar och visar den här datorns fingeravtryck, så att du kan radera rätt nyckel, och synkroniserar sedan som i steg 3. Om du raderar den sista nyckeln på ditt GitHub-konto vägrar synkroniseringen i stället för att låsa ute dig, så ta bort dess `github:`-rad från `~/.ssh/authorized_keys` för hand.

Om varje nyckel på ett synkroniserat konto redan har lokala SSH-begränsningar registrerar synkroniseringen dess GitHub-konto-ID i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Ta bort den kommentaren för att sluta synkronisera men behålla dina begränsade nycklar.

GitHub tar bort nycklar som inte har använts med det på ett år. En dator som bara någonsin loggar in på dina andra datorer försvinner på det sättet, och nästa synkronisering tar bort dess åtkomst.

## SSH-agent

På en dator med en TPM kör Omarchy en SSH-agent direkt från start: TPM-agenten, som håller den här datorns nyckel. Andra nycklar som du lägger till med `ssh-add` hamnar hos OpenSSH:s egen agent bakom den, så en agent betjänar båda, och du skriver en nyckels lösenfras en gång per inloggning.

Om du ställde in den äldre gcr-agenten tidigare lämnade Omarchy den orörd. Välj _Setup > Security > SSH > Switch SSH to TPM_ för att flytta över, och logga sedan ut och in igen. Det skapar den här datorns nyckel, och om `~/.ssh/config` skickar ssh till gcr riktar det den raden mot TPM-agenten och behåller den gamla filen som `~/.ssh/config.bak`. Kör `ssh-add path/to/private-key` efter varje inloggning för att låsa upp en nyckel som gcr brukade låsa upp från din nyckelring.

Om du använder 1Password för SSH skickar dess `IdentityAgent`-rad i `~/.ssh/config` ssh förbi den här datorns nyckel, och `omarchy security ssh key` säger det. Ta bort den raden för att använda TPM-nyckeln, eller behåll båda: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` visar hur du låter TPM-agenten nå 1Passwords nycklar också.

## Brandväggen

Brandväggen är på som standard och blockerar all inkommande trafik, med några få undantag:

| Tillåtet in | Varför |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildelning |
| Multicast DNS (port 5353) | Låter skrivare och andra enheter i ditt nätverk hitta varandra. Den annonserar också din dators namn där. |
| Ping, DHCP och UPnP-upptäckt | UFW:s standardundantag, inklusive att få en adress från din router |
| DNS-frågor från Docker-containrar | Accepteras endast på Docker-bryggans adress (172.17.0.1), datorns egen resolver, från de privata adressområden som Docker ger sina containrar |

Två saker till är låsta som du kanske förväntar dig ska vara öppna:

- **SSH är avstängt** tills du slår på det via _Setup > Security > SSH > Allow SSH Logins_, vilket auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar och först därefter öppnar port 22 (hastighetsbegränsad mot brute force). _Stop SSH Logins_ i samma meny stänger av det igen.
- **Docker kan inte öppna portar mot världen av misstag.** Omarchy använder [ufw-docker](https://github.com/chaifeng/ufw-docker)-uppsättningen för att hindra dina containrar från att exponeras.

## Varifrån din programvara kommer

Som standard förlitar sig Omarchy bara på paket från Archs egna förråd core/extra/multilib (Arch Linux ARMs på ARM-datorer) och sitt eget Omarchy Package Repository. Du kan installera programvara från AUR, men basinstallationen gör det inte. Endast ett fåtal valfria installationer, som webbläsarna från tredje part, hämtar från AUR.

Omarchys distributionsinfrastruktur (ISO:erna, Omarchy-paketen, Arch-spegeln) driftas på Cloudflares CDN, bakom dess DDoS-skydd, vilket håller den tillgänglig. Allt är signerat, se [signing keys](#signing-keys).

## Lämna vidare en dator som du redan har använt

Om du lämnar över din dator till någon annan behöver du inte installera om den. Kör _Remove > Factory Reset_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt lösenord för diskkryptering om du blir tillfrågad, och starta om.

Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar som du har gjort sedan installationen, och rensar datorns identitet: nätverksanslutningar, värdnycklar och allt. Det som kommer upp igen är installationsguiden från första starten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, vilket också låser upp disken om den är krypterad.

Tre saker att veta först:

- Det fungerar genom att återställa baslinje-[snapshot](48-system-snapshots.md) som installationsprogrammet tar, så det är bara tillgängligt på datorer som har installerats från Omarchy-ISO:n.
- Fabriksåterställning är inte en säker radering. På en okrypterad disk raderar den dina filer, och på en krypterad ändrar den lösenordet utan att kryptera om det som fanns där. Om datan var känslig använder du disktillverkarens procedur för säker radering innan du installerar om och lämnar över datorn.
- Om du slog på Secure Boot, [stäng av det](#turn-off-secure-boot) före återställningen. En dator som flyttades till systemd-boot för Secure Boot går tillbaka till sin ursprungliga starthanterare, så dess nästa ägare ställer in Secure Boot från början.

## Signeringsnycklar

Varje Omarchy-ISO och -paket är signerat, så att du kan kontrollera att det du laddade ner är det som Omarchy publicerade. Den publika nyckeln för alla ISO-signaturer och paket i Omarchy-förrådet är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verify at openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller den också, och det är så varje framtida nyckeländring når din dator.

Du hittar signaturen för varje ISO-utgåva genom att lägga till `.sig` till dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinautgåvans ISO:er börjar med `omarchy-cn` i stället, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din dator att kontrollera att starthanteraren (det lilla programmet som startar Omarchy) och kärnan är signerade innan den startar dem, så att inget manipulerat kan laddas vid start. Du behöver det inte för vardagligt bruk, men vissa spel gör det, som [Fortnite](23-gaming.md#fortnite).

Det fungerar på de flesta Intel- och AMD-PC, och på UEFI ARM64-datorer med TPM 2.0, ARM SMMU och den signerade ARM64-kärnan (`linux-omarchy-efi-signed`, som stödda Snapdragon-bärbara datorer). Det är inte tillgängligt på Mac-datorer, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eller ARM-datorer utan TPM 2.0 eller hantering av UEFI Secure Boot-nycklar. ZBook behöver en kringgåelse för viloläge som står i konflikt med Secure Boot.

Det enklaste sättet att ställa in det är _Setup > Security > Secure Boot_ i Omarchy-menyn (`Super + Space`), som vägleder dig genom installationen och öppnas igen efter varje omstart. Om det menyalternativet inte finns där är Secure Boot inte tillgängligt på den här installationen. Stegen nedan är samma sak gjorda för hand. På MSI-kort kontrollerar du också firmwareförinställningen i steg 4 av [Turn on Secure Boot](#turn-on-secure-boot).

Flera steg sker i dina UEFI-inställningar, firmwareinstallationsskärmen som brukade kallas BIOS. `systemctl reboot --firmware-setup` startar om rakt in i den.

### Innan du börjar

Vet vad du ger upp:

- Viloläge fungerar inte medan Secure Boot är på.
- Vissa äldre ögonblicksbilder kan inte återställas.

Kontrollera sedan vart och ett av dessa:

- **Windows med BitLocker?** [Suspend BitLocker](#windows-and-bitlocker) innan du ändrar någonting i dina UEFI-inställningar.
- **Uppdaterad?** Kör `omarchy update` och starta om om den ber dig om det.
- **TPM 2.0 och IOMMU på?** I dina UEFI-inställningar slår du på **TPM 2.0**, säkerhetschipet i din dator (kallas ofta Intel PTT eller AMD fTPM), och **IOMMU**, som avgränsar vad enheter kan nå i minnet (Intel VT-d eller AMD-Vi).
- **Kan du rensa Secure Boot-nycklarna?** Dina UEFI-inställningar måste låta dig göra det. Vissa bärbara datorer, som många Razer Blades, gör det inte, och kan inte använda Secure Boot än.
- **Fortfarande på Limine med en MBR-disk?** Innan Omarchy kan växla till systemd-boot för Secure Boot måste disken som håller din EFI-systempartition använda GPT. Växlingen stannar innan den gör ändringar om den hittar MBR (`dos`).
- **Vilken starthanterare?** Kör `omarchy boot backend`. Om den säger `limine` måste du använda menyn i stället för stegen nedan, eftersom den först flyttar din dator till systemd-boot, starthanteraren som Secure Boot behöver. Det tar två omstarter och kan inte ångras. Flytten raderar dina äldre ögonblicksbilder, och Windows kan försvinna från startmenyn, så se till att din dators egen startmeny kan starta Windows innan du börjar.

### Slå på Secure Boot

1. Kontrollera om din dator är redo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Om den inte skriver ut någonting är du redo. Om den rapporterar ett problem åtgärdar du det (se [Troubleshooting](#troubleshooting)) och kör kontrollen igen.

2. Om du redan har ställt in Omarchy Secure Boot och behållit dess nycklar, eller om du hanterar dina nycklar med `sbctl`, hoppar du till steg 3. Om du förlitar dig på andra anpassade Secure Boot-nycklar stannar du här och kontrollerar med den som hanterar de nycklarna. Att rensa dem kan hindra ett annat operativsystem från att starta. Annars startar du om till dina UEFI-inställningar med `systemctl reboot --firmware-setup`, rensar alla Secure Boot-nycklar så som visas i tabellen nedan, och sparar sedan och avslutar.

3. Tillbaka i Omarchy registrerar du Secure Boot-nycklarna:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14 startar du om rakt in i UEFI-inställningarna med `systemctl reboot --firmware-setup` och ställer in **Secure Boot** på **Enabled** innan du startar Omarchy. Vid den första starten omedelbart efter **Clear All Secure Boot Keys** kan HP-firmware radera nyregistrerade nycklar en gång (även när du går in i UEFI direkt); om UEFI fortfarande visar **Platform Key: Not Enrolled** avslutar du utan att spara, registrerar en gång till, och aktiverar sedan **Secure Boot** i UEFI. På andra modeller startar du om normalt.

4. De flesta datorer slår på Secure Boot själva efter detta. Om din inte gör det slår du på det i dina UEFI-inställningar. På ASUS-kort ställer du också in **OS Type** på **Windows UEFI Mode**.

   På MSI-kort, om dina UEFI-inställningar har ett alternativ för **Secure Boot Preset**, ser du till att det är inställt på **Maximum Security**, även om Secure Boot slogs på automatiskt. Gör detta innan du återupptar BitLocker om du stängde av det tillfälligt. Förinställningen **Hardware/OS Compatibility** kan tillåta startkomponenter som misslyckas med signaturkontroller.

5. Kontrollera att det fungerar. Varje rad ska säga `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Om du stängde av BitLocker tillfälligt startar du Windows och [slår på det igen](#windows-and-bitlocker).

### Rensa Secure Boot-nycklar

Välj alternativet som rensar **alla** nycklar. Välj inte **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menynamn varierar mellan modeller, så kontrollera din dators manual om du inte hittar det.

| Märke | Var du hittar det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivera **Custom Mode**, sedan **Delete All Keys**. Lämna Custom Mode på. På modeller med en InsydeH2O _Security_-meny (som XPS 13 DX13260) ställer du in **Secure Boot** på **Enabled**, **Select Secure Mode** på **Audit Mode**, och aktiverar sedan under _Expert Key Management_ **Custom Mode** och ställer in **Delete all Keys** på **YES**; acceptera varje bekräftelsekod som visas vid omstart. Se [Troubleshooting](#troubleshooting). Om skärmen förblir svart vid start efteråt på en stationär dator med ett grafikkort kopplar du bildskärmen till moderkortet i stället. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På vissa modeller rensar inte **Reset to Setup Mode** alla. |
| **ASUS** | _Boot > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, stäng av **Provision Factory Default Keys**, sedan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, sedan _Key Management > Reset to Setup Mode_. Svara nej om den erbjuder **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, och bekräfta sedan när du startar om. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lämna **Enforce Secure Boot** på. |

### Windows och BitLocker

BitLocker är Windows diskkryptering, och den kan kräva sin återställningsnyckel när startuppsättningen ändras. Så om du också använder Windows med BitLocker stänger du av det tillfälligt medan du ställer in Secure Boot. (Att stänga av det tillfälligt räcker här. Att installera Omarchy bredvid Windows är annorlunda: för det måste BitLocker vara [helt avstängt](04-dual-boot-install.md#bitlocker).)

Spara först din 48-siffriga återställningsnyckel någon annanstans än på den här datorn. Sedan, innan du ändrar några UEFI-inställningar, öppnar du en terminal som administratör i Windows och kör:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

När du är redo att slå på BitLocker igen startar du Windows från din dators egen startmeny och kör detta i en administratörsterminal.

```powershell
manage-bde -protectors -enable C:
```

### Stäng av Secure Boot

1. Om du använder Windows med BitLocker, [stäng av det tillfälligt](#windows-and-bitlocker) först.
2. Starta om till dina UEFI-inställningar med `systemctl reboot --firmware-setup` och ställ in **Secure Boot** på **Disabled**.
3. Tillbaka i Omarchy kör du:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Om du stängde av BitLocker tillfälligt startar du Windows och [slår på det igen](#windows-and-bitlocker).

### Felsökning

| Problem | Åtgärd |
|---|---|
| Kontrollen nämner DKMS-moduler | DKMS-moduler är drivrutiner som din dator byggde själv, och Secure Boot kan inte ladda dem. Ta bort `-dkms`-paketet som den nämner och dess kvarlämnade mapp i `/var/lib/dkms`, eller ersätt det med Omarchys signerade version, som `linux-omarchy-nvidia-open` för `nvidia-open-dkms`. För Xbox-kontroller kör du `omarchy install gaming xbox-controllers`. Signerade drivrutiner kräver att `linux-omarchy` är din enda kärna, och att den inte hålls tillbaka från uppdateringar. |
| TPM 2.0 saknas | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i dina UEFI-inställningar. Om det finns en inställning för PCR-bank väljer du **SHA-256**. |
| IOMMU är inte tillgängligt | Slå på **Intel VT-d** eller **AMD-Vi** i dina UEFI-inställningar. |
| `iommu.passthrough=0 missing or overridden` | Kör `sudo omarchy boot rebuild` och starta om. |
| Ett `immutable`-nyckelfel under registrering | Din firmware kan ha rensat bara en nyckel. Om du ställer in med nya nycklar använder du alternativet som rensar **alla** Secure Boot-nycklar. |
| Installationen fortsätter att be dig rensa nycklarna, eller UEFI erbjuder bara **Audit Mode** | På berörd Dell-firmware rensar du alla Secure Boot-nycklar och väljer **Audit Mode** i UEFI. På XPS 13 DX13260 InsydeH2O-firmware (fliken _Security_) ställer du in **Secure Boot** på **Enabled**, **Select Secure Mode** på **Audit Mode**, och ställer sedan under _Expert Key Management_ in **Custom Mode** på **Enabled** och **Delete all Keys** på **YES**, och accepterar bekräftelsekoden som visas vid omstart. Secure Boot-tillämpning förblir avstängd medan firmware är i Audit Mode. Starta Omarchy och öppna _Setup > Security > Secure Boot_. Välj **Re-enroll Secure Boot keys** om det erbjuds, bekräfta sedan **Enable Secure Boot now?** och följ guidens instruktioner för omstart. |
| `SecureBoot=0` efter omstart | Slå på **Secure Boot** i dina UEFI-inställningar. På ASUS-kort ställer du också in **OS Type** på **Windows UEFI Mode**. |
| Ett `extra signature`-fel | Ett annat verktyg, som `sbctl sign`, signerade om Omarchys startfiler. Kör `sudo omarchy boot secure status` och använd `sudo sbctl remove-file <path>` för varje sökväg som listas på `sbctl tracking`-raden. Om felet nämner kärnan installerar du om den med `sudo pacman -S linux-omarchy`. Om det nämner laddaren kör du `sudo pacman -S systemd-boot-omarchy-signed`. Kör sedan `sudo omarchy boot rebuild`. Använd inte `sbctl sign` på Omarchys filer. |
| Fabriksåterställning eller återställning av ögonblicksbild vägrar att köra | [Stäng av Secure Boot](#turn-off-secure-boot) först. |
