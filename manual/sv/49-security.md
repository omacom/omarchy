# Säkerhet

Omarchy tar säkerhet på extremt stort allvar. Det här är tänkt att vara ett operativsystem som du kan använda för att göra _Verkligt Arbete_ i _Verkliga Världen_, där en förlorad bärbar dator inte kan leda till en säkerhetskris. Direkt från start, utan att du behöver ställa in någonting:

- **Den aktuella Omarchy-ISO:n krypterar ditt system och dina filer.** Den använder LUKS, standarden för diskkryptering i Linux. Ditt disklösenord skyddar dina filer om datorn försvinner eller blir stulen. Äldre installationer kan ha installerats utan kryptering.
- **Brandväggen är på.** All inkommande trafik blockeras utom det lilla ett hemnätverk behöver. Se [brandväggen](#the-firewall).
- **Säkerhetsfixar kommer snabbt.** Arch, distributionen som Omarchy bygger på, är en rullande distribution, så en fix för varje sårbarhet finns tillgänglig så snart den har paketerats. Kör `omarchy update` så har du den.
- **Din programvara kommer från en kort lista med källor.** Se [varifrån din programvara kommer](#where-your-software-comes-from).

Resten av det här kapitlet handlar om vad du kan ändra: dina lösenord, när datorn frågar efter dem, hur du lämnar vidare en dator, och Secure Boot. För inloggning med fingeravtryck och FIDO2, se [maskinvaruautentisering](38-hardware-authentication.md).

## Ändra dina lösenord

En krypterad installation har två lösenord: ett låser upp disken vid start, det andra är för inloggning och `sudo`. Installationen gör dem till samma, och _Update > Password_ i Omarchy-menyn (`Super + Space`) ändrar båda tillsammans, så att de förblir samma. Den frågar efter det aktuella disklösenordet, sedan det nya, ändrar diskens, och sätter sedan ditt inloggningslösenord så att det matchar.

- På en dator utan diskkryptering ändrar den bara ditt inloggningslösenord.
- Om en ändring avbryts kör du _Update > Password_ igen. Den frågar efter lösenordet som låser upp disken nu, slutför ändringen och sätter ditt inloggningslösenord till det.
- För att ändra lösenordet för en annan krypterad disk kör du `omarchy drive password` i en terminal.

## Lösenordsfri sudo

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör ett långt stycke systemarbete åt dig. _Setup > Security > Passwordless Sudo_ frågar hur länge åtkomst ska tillåtas: **15 minutes**, **1 Hour**, **1 Day**, eller **Permanently**. En röd varningsikon visas bredvid de andra indikatorerna i den övre listen medan åtkomsten är aktiv. Klicka på den eller kör kommandot igen för att stänga av åtkomsten. Du kan också ange ditt eget antal minuter (från 1 till 1440) med `omarchy security passwordless sudo 30`, eller använda `omarchy security passwordless sudo permanent`.

Tidsbegränsad åtkomst upphör automatiskt, inklusive omedelbart efter att datorn väcks från ett viloläge som passerade tidsgränsen. Att starta om datorn avslutar den i förtid. Permanent åtkomst överlever omstarter och förblir aktiverad tills du inaktiverar den.

En Omarchy-uppdatering kan avsluta tidsbegränsad åtkomst i förtid. Och om kommandot rapporterar ett auktoriserings- eller rensningsfel ska du lösa det innan du försöker igen: ett fel betyder inte att lösenordsfri åtkomst är avstängd.

Var klarsynt med det här: medan den är på kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Lösenordsfri inloggning

Vissa datorer måste starta utan att någon är där och skriver in disklösenordet: en fjärrdator, en hemserver, eller en som du har lämnat över till en agent. _Setup > Security > Passwordless Login_ lägger en nyckel som låser upp disken i startavbilden, så att datorn startar rakt till skrivbordet, för **Next boot**, **Next 3 boots**, eller **Always**. Att väcka från viloläge slutar också fråga efter ditt lösenord. Kör det igen för att stänga av det, vilket tar bort nyckeln från disken.

Medan det är på skyddar krypteringen inte längre datorn mot någon som tar den: nyckeln följer med den. Slå bara på det så länge du behöver det. (För obevakade installationer av sådana datorer, se [obevakade installationer](06-unattended-installs.md).)

## SSH-nycklar

Varje dator med en TPM, säkerhetschipet som är inbyggt i de flesta bärbara datorer sedan 2016, kan ha en egen SSH-nyckel, bunden till det chipet. Inget hemligt kopieras någonsin mellan dina datorer, och att förlora en bärbar dator betyder att man tar bort en nyckel. Kör `omarchy security ssh key` för att se den här datorns publika nyckel. Första gången skapar den en.

Nyckeln fungerar utan lösenfras eller prompt, och dess fil är värdelös på varje annan dator, så den kan inte kopieras bort och användas någon annanstans. Ett program som körs som du på den här datorn kan fortfarande använda den medan det körs. TPM-nycklar är ECDSA, inte Ed25519, vilket både GitHub och OpenSSH accepterar.

En dator utan TPM, till exempel en Apple Silicon Mac, får ingen nyckel från Omarchy. Ta med din egen, med en lösenfras.

För att använda nyckeln mellan dina datorer loggar du in med `gh auth login` för att visa Publish och Revoke i SSH-menyn.

1. Välj _Setup > Security > SSH > Publish SSH Key to GitHub_ på varje dator, eller kör `omarchy security ssh publish`. Den skapar nyckeln om det inte redan finns en, kopierar den och öppnar GitHubs sida för att lägga till den. Ge den datorns namn som titel, så att du kan skilja dem åt. Det är också det som låter dig `git push` via SSH.
2. På en dator du vill logga in på väljer du _Setup > Security > SSH > Allow SSH Logins_ och väljer att hämta dina nycklar från GitHub.
3. När du lägger till eller pensionerar en dator väljer du _Setup > Security > SSH > Sync SSH Keys from GitHub_ (eller kör `omarchy security ssh sync`) på dem du loggar in på. Den lägger till nycklarna som har publicerats sedan dess och tar bort dem du har raderat från GitHub. Nycklar du har lagt till för hand lämnas i fred. Varje konto är fäst vid sitt GitHub-konto-ID, så om någon annan någonsin tar över ditt användarnamn vägrar synkroniseringen hellre än att släppa in deras nycklar. Efter att du har bytt namn på ditt eget konto synkroniserar du det nya namnet.

För att pensionera en dator, eller stänga av en du har förlorat, väljer du _Setup > Security > SSH > Revoke SSH Key on GitHub_ (eller kör `omarchy security ssh revoke`). Den öppnar GitHubs sida med dina nycklar och visar den här datorns fingeravtryck, så att du kan radera rätt nyckel, och synkroniserar sedan som i steg 3. Om du raderar den sista nyckeln på ditt GitHub-konto vägrar synkroniseringen hellre än att låsa ute dig, så ta bort dess `github:`-rad från `~/.ssh/authorized_keys` för hand.

Om varje nyckel på ett synkroniserat konto redan har lokala SSH-begränsningar registrerar synkroniseringen dess GitHub-konto-ID i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Ta bort den kommentaren för att sluta synkronisera samtidigt som du behåller dina begränsade nycklar.

GitHub tar bort nycklar som inte har använts med det på ett år. En dator som bara någonsin loggar in på dina andra datorer försvinner på det sättet, och nästa synkronisering tar bort dess åtkomst.

## SSH-agent

På en dator med TPM kör Omarchy en SSH-agent direkt från start: TPM-agenten, som håller den här datorns nyckel. Andra nycklar du lägger till med `ssh-add` hamnar hos OpenSSH:s egen agent bakom den, så en agent betjänar båda, och du skriver en nyckels lösenfras en gång per inloggning.

Om du tidigare installerade den äldre gcr-agenten lät Omarchy den vara. Välj _Setup > Security > SSH > Switch SSH to TPM_ för att byta över, och logga sedan ut och in igen. Den skapar den här datorns nyckel, och om `~/.ssh/config` skickar ssh till gcr pekar den om den raden till TPM-agenten och behåller den gamla filen som `~/.ssh/config.bak`. Kör `ssh-add path/to/private-key` efter varje inloggning för att låsa upp en nyckel som gcr brukade låsa upp från din nyckelring.

Om du använder 1Password för SSH skickar dess `IdentityAgent`-rad i `~/.ssh/config` ssh förbi den här datorns nyckel, och `omarchy security ssh key` säger det. Ta bort den raden för att använda TPM-nyckeln, eller behåll båda: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` visar hur du låter TPM-agenten nå 1Passwords nycklar också.

## Brandväggen

Brandväggen är på som standard och blockerar all inkommande trafik, med några få undantag:

| Tillåtet in | Varför |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildelning |
| Multicast DNS (port 5353) | Låter skrivare och andra enheter på ditt nätverk hitta varandra. Den annonserar också din dators namn där. |
| Ping, DHCP och UPnP-upptäckt | UFW:s standardtillåtelser, inklusive att få en adress från din router |
| DNS-frågor från Docker-containrar | Accepteras endast vid Docker-bryggans adress (172.17.0.1), datorns egen resolver, från de privata adressintervall som Docker ger sina containrar |

Ytterligare två saker är låsta som du kanske väntar dig ska vara öppna:

- **SSH är avstängt** tills du slår på det via _Setup > Security > SSH > Allow SSH Logins_, vilket auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar, och först då öppnar port 22 (hastighetsbegränsad mot brute force). _Stop SSH Logins_ i samma meny stänger av det igen.
- **Docker kan inte öppna portar mot världen av misstag.** Omarchy använder [ufw-docker](https://github.com/chaifeng/ufw-docker)-konfigurationen för att hindra dina containrar från att exponeras.

## Varifrån din programvara kommer

Som standard förlitar sig Omarchy bara på paket från Archs egna core/extra/multilib-repositorier (Arch Linux ARMs på ARM-datorer) och sitt eget Omarchy Package Repository. Du kan installera programvara från AUR, men basinstallationen gör det inte. Bara några få valfria installationer, som webbläsarna från tredje part, hämtar från AUR.

Omarchys distributionsinfrastruktur (ISO:erna, Omarchy-paketen, Arch-spegeln) hostas på Cloudflares CDN, bakom dess DDoS-skydd, vilket håller den tillgänglig. Allt är signerat, se [signeringsnycklar](#signing-keys).

## Lämna vidare en dator du redan har använt

Om du lämnar över din dator till någon annan behöver du inte installera om den. Kör _Remove > Factory Reset_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt diskkrypteringslösenord om du blir tillfrågad, och starta om.

Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar du har gjort sedan installationen, och rensar datorns identitet: nätverksanslutningar, värdnycklar och allt. Det som kommer tillbaka är installationsguiden från första starten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, vilket också låser upp disken om den är krypterad.

Tre saker att veta först:

- Det fungerar genom att återställa baslinje-[ögonblicksbilden](48-system-snapshots.md) som installationsprogrammet tar, så det är bara tillgängligt på datorer installerade från Omarchy-ISO:n.
- Fabriksåterställning är inte en säker radering. På en okrypterad disk raderar den dina filer, och på en krypterad ändrar den lösenordet utan att kryptera om det som fanns där. Om datan var känslig använder du disktillverkarens procedur för säker radering innan du installerar om och lämnar över datorn.
- Om du slog på Secure Boot, [stäng av den](#turn-off-secure-boot) innan återställningen. En dator som flyttades till systemd-boot för Secure Boot går tillbaka till sin ursprungliga bootloader, så dess nästa ägare sätter upp Secure Boot från början.

## Signeringsnycklar

Varje Omarchy-ISO och paket är signerat, så du kan kontrollera att det du laddade ner är det Omarchy publicerade. Den publika nyckeln för alla ISO-signaturer och paket i Omarchy-repot är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller den också, och är så en framtida nyckeländring når din dator.

Du hittar signaturen för varje ISO-utgåva genom att lägga till `.sig` på dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinesiska utgåvans ISO:er börjar med `omarchy-cn` i stället, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din dator att kontrollera att bootloadern (det lilla programmet som startar Omarchy) och kärnan är signerade innan den startar dem, så att inget manipulerat kan laddas vid start. Du behöver den inte för vardagligt bruk, men vissa spel gör det, som [Fortnite](23-gaming.md#fortnite).

Det fungerar på de flesta Intel- och AMD-PC, och på UEFI ARM64-datorer med TPM 2.0, ARM SMMU, och den signerade ARM64-kärnan (`linux-omarchy-efi-signed`, till exempel stödda Snapdragon-bärbara datorer). Det finns inte tillgängligt på Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, eller ARM-datorer utan TPM 2.0 eller hantering av UEFI Secure Boot-nycklar. ZBook behöver en vilolägeslösning som står i konflikt med Secure Boot.

Det enklaste sättet att ställa in den är _Setup > Security > Secure Boot_ i Omarchy-menyn (`Super + Space`), som guidar dig genom allt nedan och öppnas igen efter varje omstart. Om det menyalternativet inte finns där är Secure Boot inte tillgängligt på den här installationen. Stegen nedan är samma sak gjorda för hand.

Flera steg händer i dina UEFI-inställningar, firmware-installationsskärmen som brukade kallas BIOS. `systemctl reboot --firmware-setup` startar om rakt in i den.

### Innan du börjar

Vet vad du ger upp:

- Viloläget fungerar inte medan Secure Boot är på.
- Vissa äldre ögonblicksbilder kan inte återställas.

Kontrollera sedan var och en av dessa:

- **Windows med BitLocker?** [Pausa BitLocker](#windows-and-bitlocker) innan du ändrar något i dina UEFI-inställningar.
- **Uppdaterad?** Kör `omarchy update` och starta om om den ber dig.
- **TPM 2.0 och IOMMU på?** I dina UEFI-inställningar slår du på **TPM 2.0**, säkerhetschipet i din dator (kallas ofta Intel PTT eller AMD fTPM), och **IOMMU**, som avgränsar vad enheter kan nå i minnet (Intel VT-d eller AMD-Vi).
- **Kan du rensa Secure Boot-nycklarna?** Dina UEFI-inställningar måste låta dig göra det. Vissa bärbara datorer, som många Razer Blades, gör inte det, och kan ännu inte använda Secure Boot.
- **Fortfarande på Limine med en MBR-disk?** Innan Omarchy kan byta till systemd-boot för Secure Boot måste disken som håller din EFI-systempartition använda GPT. Bytet stannar innan den gör ändringar om den hittar MBR (`dos`).
- **Vilken bootloader?** Kör `omarchy boot backend`. Om den säger `limine` måste du använda menyn snarare än stegen nedan, eftersom den först flyttar din dator till systemd-boot, bootloadern som Secure Boot behöver. Det tar två omstarter och kan inte ångras. Flytten raderar dina äldre ögonblicksbilder, och Windows kan försvinna från startmenyn, så se till att datorns egen startmeny kan starta Windows innan du börjar.

### Slå på Secure Boot

1. Kontrollera om din dator är redo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Om den inte skriver ut något är du redo. Om den rapporterar ett problem åtgärdar du det (se [Felsökning](#troubleshooting)) och kör kontrollen igen.

2. Om du redan har ställt in Omarchy Secure Boot och behållit dess nycklar, eller du hanterar dina nycklar med `sbctl`, hoppar du till steg 3. Om du förlitar dig på andra anpassade Secure Boot-nycklar stannar du här och kontrollerar med den som hanterar de nycklarna. Att rensa dem kan hindra ett annat operativsystem från att starta. Annars startar du om till dina UEFI-inställningar med `systemctl reboot --firmware-setup`, rensar alla Secure Boot-nycklar som visas i tabellen nedan, och sparar och avslutar sedan.

3. Tillbaka i Omarchy registrerar du Secure Boot-nycklarna:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14 startar du om rakt till UEFI-inställningarna med `systemctl reboot --firmware-setup` och sätter **Secure Boot** till **Enabled** innan du startar Omarchy. Vid första starten omedelbart efter **Clear All Secure Boot Keys** kan HP-firmware radera nyregistrerade nycklar en gång (även när du går in i UEFI direkt); om UEFI fortfarande visar **Platform Key: Not Enrolled**, avslutar du utan att spara, registrerar en gång till, och aktiverar sedan **Secure Boot** i UEFI. På andra modeller startar du om normalt.

4. De flesta datorer slår på Secure Boot själva efter detta. Om din inte gör det slår du på den i dina UEFI-inställningar. På ASUS-kort sätter du också **OS Type** till **Windows UEFI Mode**.

5. Kontrollera att det fungerar. Varje rad ska säga `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Om du pausade BitLocker startar du till Windows och [slår på den igen](#windows-and-bitlocker).

### Rensa Secure Boot-nycklar

Välj alternativet som rensar **alla** nycklar. Välj inte **Restore Factory Keys**, **Reset All Keys**, eller **Reset BIOS Defaults**. Menynamn varierar mellan modeller, så kontrollera datorns manual om du inte kan hitta det.

| Märke | Var du hittar det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivera **Custom Mode**, sedan **Delete All Keys**. Lämna Custom Mode på. Om skärmen förblir svart vid start efteråt på en stationär dator med ett grafikkort kopplar du monitorn till moderkortet i stället. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På vissa modeller rensar **Reset to Setup Mode** inte alla. |
| **ASUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, stäng av **Provision Factory Default Keys**, sedan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Reset to Setup Mode_. Svara nej om den erbjuder **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, och bekräfta sedan när du startar om. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lämna **Enforce Secure Boot** på. |

### Windows and BitLocker

BitLocker är Windows diskkryptering, och den kan kräva sin återställningsnyckel när startkonfigurationen ändras. Så om du också använder Windows med BitLocker pausar du den medan du ställer in Secure Boot. (Att pausa räcker här. Att installera Omarchy bredvid Windows är annorlunda: för det måste BitLocker vara [helt avstängd](04-dual-boot-install.md#bitlocker).)

Spara först din 48-siffriga återställningsnyckel någon annanstans än på den här datorn. Sedan, innan du ändrar några UEFI-inställningar, öppnar du en terminal som administratör i Windows och kör:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

När du är redo att slå på BitLocker igen startar du Windows från datorns egen startmeny och kör detta i en administratörsterminal.

```powershell
manage-bde -protectors -enable C:
```

### Stäng av Secure Boot

1. Om du använder Windows med BitLocker, [pausa den](#windows-and-bitlocker) först.
2. Starta om till dina UEFI-inställningar med `systemctl reboot --firmware-setup` och sätt **Secure Boot** till **Disabled**.
3. Tillbaka i Omarchy kör du:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Om du pausade BitLocker startar du till Windows och [slår på den igen](#windows-and-bitlocker).

### Felsökning

| Problem | Åtgärd |
|---|---|
| Kontollen nämner DKMS-moduler | DKMS-moduler är drivrutiner som din dator byggde själv, och Secure Boot kan inte ladda dem. Ta bort `-dkms`-paketet den namnger och dess kvarlämnade mapp i `/var/lib/dkms`, eller ersätt det med Omarchys signerade version, till exempel `linux-omarchy-nvidia-open` för `nvidia-open-dkms`. För Xbox-kontroller kör du `omarchy install gaming xbox-controllers`. Signerade drivrutiner kräver att `linux-omarchy` är din enda kärna, och inte hålls tillbaka från uppdateringar. |
| TPM 2.0 saknas | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i dina UEFI-inställningar. Om det finns en inställning för PCR-bank väljer du **SHA-256**. |
| IOMMU är inte tillgänglig | Slå på **Intel VT-d** eller **AMD-Vi** i dina UEFI-inställningar. |
| `iommu.passthrough=0 missing or overridden` | Kör `sudo omarchy boot rebuild` och starta om. |
| Ett `immutable`-nyckelfel vid registrering | Din firmware kan ha rensat bara en nyckel. Om du ställer in med nya nycklar använder du alternativet som rensar **alla** Secure Boot-nycklar. |
| `SecureBoot=0` efter omstart | Slå på **Secure Boot** i dina UEFI-inställningar. På ASUS-kort sätter du också **OS Type** till **Windows UEFI Mode**. |
| Ett `extra signature`-fel | Ett annat verktyg, till exempel `sbctl sign`, signerade om Omarchys startfiler. Kör `sudo omarchy boot secure status` och använd `sudo sbctl remove-file <path>` för varje sökväg som listas på `sbctl tracking`-raden. Om felet namnger kärnan installerar du om den med `sudo pacman -S linux-omarchy`. Om det namnger laddaren kör du `sudo pacman -S systemd-boot-omarchy-signed`. Kör sedan `sudo omarchy boot rebuild`. Använd inte `sbctl sign` på Omarchys filer. |
| Fabriksåterställning eller återställning av ögonblicksbild vägrar att köra | [Stäng av Secure Boot](#turn-off-secure-boot) först. |
