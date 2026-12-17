# Säkerhet

Omarchy tar säkerhet på största allvar. Det här ska vara ett operativsystem som du kan använda för att göra _Verkligt Arbete_ i _Verkliga Världen_, där en förlorad bärbar dator inte kan leda till en säkerhetskris. Direkt ur lådan, utan att du behöver ställa in någonting:

- **Den aktuella Omarchy ISO:n krypterar ditt system och dina filer.** Den använder LUKS, standarden för diskkryptering på Linux. Ditt disklösenord skyddar dina filer om din dator försvinner eller blir stulen. Äldre installationer kan ha installerats utan kryptering.
- **Brandväggen är på.** All inkommande trafik blockeras utom det lilla ett hemnätverk behöver. Se [brandväggen](#the-firewall).
- **Säkerhetsfixar kommer snabbt.** Arch, distributionen som Omarchy bygger på, är en rullande distribution, så en fix för en sårbarhet finns tillgänglig så snart den har paketerats. Kör `omarchy update` så har du den.
- **Din programvara kommer från en kort lista med källor.** Se [var din programvara kommer ifrån](#where-your-software-comes-from).

Resten av det här kapitlet handlar om det du kan ändra: dina lösenord, när maskinen ber om dem, hur du lämnar vidare en maskin, och Secure Boot. För inloggning med fingeravtryck och FIDO2, se [hårdvaruautentisering](38-hardware-authentication.md).

## Ändra dina lösenord

En krypterad installation har två lösenord: ett låser upp disken vid start, det andra är för inloggning och `sudo`. Installationen gör dem till samma, och _Uppdatera > Lösenord_ i Omarchy-menyn (`Super + Space`) ändrar båda tillsammans, så att de förblir samma. Den ber om det aktuella disklösenordet, sedan det nya, ändrar diskens, och sätter sedan ditt inloggningslösenord så att det matchar.

- På en maskin utan diskkryptering ändrar den bara ditt inloggningslösenord.
- Om en ändring avbryts, kör _Uppdatera > Lösenord_ igen. Den ber om lösenordet som låser upp disken nu, slutför ändringen, och sätter ditt inloggningslösenord till det.
- För att ändra lösenordet för en annan krypterad disk, kör `omarchy drive password` i en terminal.

## Lösenordslös sudo

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör ett långt stycke systemarbete åt dig. _Konfigurera > Säkerhet > Lösenordslös Sudo_ frågar hur länge du vill tillåta åtkomst: **15 minuter**, **1 timme**, **1 dag**, eller **Permanent**. En röd varningsikon visas bredvid de andra indikatorerna i den övre raden medan åtkomsten är aktiv. Klicka på den eller kör kommandot igen för att stänga av åtkomsten. Du kan också ange ditt eget antal minuter (från 1 till 1440) med `omarchy security passwordless sudo 30`, eller använda `omarchy security passwordless sudo permanent`.

Tidsbegränsad åtkomst upphör automatiskt, även omedelbart efter att du har återupptagit från ett viloläge som passerade tidsgränsen. Att starta om datorn avslutar den i förtid. Permanent åtkomst överlever omstarter och förblir aktiverad tills du inaktiverar den.

En Omarchy-uppdatering kan avsluta tidsbegränsad åtkomst i förtid. Och om kommandot rapporterar ett auktoriserings- eller rensningsfel, åtgärda det innan du försöker igen: ett fel betyder inte att lösenordslös åtkomst är avstängd.

Var klarsynt med det här: medan det är på kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Lösenordslös inloggning

Vissa maskiner måste starta utan att någon är där för att skriva in disklösenordet: en fjärrmaskin, en hemserver, eller en som du har lämnat över till en agent. _Konfigurera > Säkerhet > Lösenordslös Inloggning_ lägger en nyckel som låser upp disken i startavbildningen, så att maskinen startar rakt in i ditt skrivbord, för **Nästa start**, **Nästa 3 starter**, eller **Alltid**. Att väcka från viloläge slutar också fråga efter ditt lösenord. Kör den igen för att stänga av den, vilket tar bort nyckeln från disken.

Medan den är på skyddar krypteringen inte längre maskinen mot någon som tar den: nyckeln följer med den. Slå bara på den så länge du behöver den. (För installationer av sådana maskiner utan handpåläggning, se [obevakade installationer](06-unattended-installs.md).)

## SSH-nycklar

Varje dator med ett TPM, säkerhetschipet som är inbyggt i de flesta bärbara datorer sedan 2016, kan ha en egen SSH-nyckel, bunden till det chippet. Inget hemligt kopieras någonsin mellan dina datorer, och att förlora en bärbar dator betyder att du tar bort en nyckel. Kör `omarchy security ssh key` för att se den här datorns publika nyckel. Första gången skapar den en.

Nyckeln fungerar utan lösenfras eller prompt, och dess fil är värdelös på varje annan maskin, så den kan inte kopieras bort och användas någon annanstans. Ett program som körs som du på den här datorn kan fortfarande använda den medan det körs. TPM-nycklar är ECDSA, inte Ed25519, vilket både GitHub och OpenSSH accepterar.

En dator utan TPM, till exempel en Apple Silicon Mac, får ingen nyckel från Omarchy. Ta med din egen, med en lösenfras.

För att använda nyckeln mellan dina datorer, logga in med `gh auth login` för att visa Publicera och Återkalla i SSH-menyn.

1. Välj _Konfigurera > Säkerhet > SSH > Publicera SSH-nyckel på GitHub_ på varje dator, eller kör `omarchy security ssh publish`. Den skapar nyckeln om det inte finns en ännu, kopierar den, och öppnar GitHubs sida för att lägga till den. Ge den datorns namn som titel, så att du kan skilja dem åt. Det är också det som låter dig köra `git push` över SSH.
2. På en dator som du vill logga in på, välj _Konfigurera > Säkerhet > SSH > Tillåt SSH-inloggningar_ och välj att hämta dina nycklar från GitHub.
3. När du lägger till eller pensionerar en dator, välj _Konfigurera > Säkerhet > SSH > Synkronisera SSH-nycklar från GitHub_ (eller kör `omarchy security ssh sync`) på dem du loggar in på. Den lägger till nycklarna som publicerats sedan dess och tar bort dem du har raderat från GitHub. Nycklar du lagt till för hand lämnas i fred. Varje konto är fäst vid sitt GitHub-konto-ID, så om någon annan någonsin tar över ditt användarnamn vägrar synkroniseringen i stället för att släppa in deras nycklar. Efter att du har bytt namn på ditt eget konto, synkronisera det nya namnet.

För att pensionera en dator, eller stänga ute en som du har förlorat, välj _Konfigurera > Säkerhet > SSH > Återkalla SSH-nyckel på GitHub_ (eller kör `omarchy security ssh revoke`). Den öppnar GitHubs sida med dina nycklar och visar den här datorns fingeravtryck, så att du kan radera rätt nyckel, och synkronisera sedan som i steg 3. Om du raderar den sista nyckeln på ditt GitHub-konto vägrar synkroniseringen i stället för att låsa ute dig, så ta bort dess `github:`-rad från `~/.ssh/authorized_keys` för hand.

Om varje nyckel på ett synkroniserat konto redan har lokala SSH-begränsningar, registrerar synkroniseringen dess GitHub-konto-ID i en `# omarchy-ssh-sync`-kommentar i `~/.ssh/authorized_keys`. Ta bort den kommentaren för att sluta synkronisera medan du behåller dina begränsade nycklar.

GitHub tar bort nycklar som inte har använts med det på ett år. En dator som bara någonsin loggar in på dina andra datorer kommer att falla bort på det sättet, och nästa synkronisering tar bort dess åtkomst.

## SSH-agent

På en dator med ett TPM kör Omarchy en SSH-agent direkt ur lådan: TPM-agenten, som håller den här datorns nyckel. Andra nycklar som du lägger till med `ssh-add` går vidare till OpenSSH:s egen agent bakom den, så en agent betjänar båda, och du skriver en nyckels lösenfras en gång per inloggning.

Om du satte upp den äldre gcr-agenten innan, lämnade Omarchy den i fred. Välj _Konfigurera > Säkerhet > SSH > Byt SSH till TPM_ för att flytta över, och logga sedan ut och in igen. Den skapar den här datorns nyckel, och om `~/.ssh/config` skickar ssh till gcr, pekar den den raden mot TPM-agenten och behåller den gamla filen som `~/.ssh/config.bak`. Kör `ssh-add path/to/private-key` efter varje inloggning för att låsa upp en nyckel som gcr brukade låsa upp från din nyckelring.

Om du använder 1Password för SSH, skickar dess `IdentityAgent`-rad i `~/.ssh/config` ssh förbi den här datorns nyckel, och `omarchy security ssh key` säger det. Ta bort den raden för att använda TPM-nyckeln, eller behåll båda: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` visar hur du låter TPM-agenten nå 1Passwords nycklar också.

## Brandväggen

Brandväggen är på som standard och blockerar all inkommande trafik, med några få undantag:

| Tillåtet in | Varför |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildelning |
| Multicast DNS (port 5353) | Låter skrivare och andra enheter på ditt nätverk hitta varandra. Den annonserar också din dators namn där. |
| Ping, DHCP, och UPnP-upptäckt | UFW:s standardundantag, inklusive att få en adress från din router |
| DNS-frågor från Docker-containrar | Accepteras bara på Docker-bridgeadressen (172.17.0.1), datorns egen resolver, från de privata adressintervallen som Docker ger sina containrar |

Två saker till är nedlåsta som du kanske förväntar dig ska vara öppna:

- **SSH är avstängt** tills du slår på det via _Konfigurera > Säkerhet > SSH > Tillåt SSH-inloggningar_, vilket auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar, och först då öppnar port 22 (begränsad i hastighet mot brute force). _Stoppa SSH-inloggningar_ i samma meny stänger av det igen.
- **Docker kan inte öppna portar mot världen av misstag.** Omarchy använder [ufw-docker](https://github.com/chaifeng/ufw-docker)-uppsättningen för att hindra dina containrar från att exponeras.

## Var din programvara kommer ifrån

Som standard förlitar sig Omarchy bara på paket från Archs egna core/extra/multilib-förråd (Arch Linux ARM:s på ARM-maskiner) och sitt eget Omarchy Package Repository. Du kan installera programvara från AUR, men basinstallationen gör det inte. Bara några få valfria installationer, som webbläsarna från tredje part, hämtar från AUR.

Omarchys distributionsinfrastruktur (ISO:erna, Omarchy-paketen, Arch-spegeln) driftas på Cloudflares CDN, bakom dess DDoS-skydd, vilket håller den tillgänglig. Allt är signerat, se [signeringsnycklar](#signing-keys).

## Lämna vidare en maskin som du redan har använt

Om du lämnar över din maskin till någon annan behöver du inte installera om den. Kör _Ta bort > Fabriksåterställning_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt diskkrypteringslösenord om du blir tillfrågad, och starta om.

Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar du gjort sedan installationen, och rensar maskinens identitet: nätverksanslutningar, värdnycklar, och allt. Det som kommer upp igen är installationsguiden från första starten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, vilket också låser upp disken om den är krypterad.

Tre saker att veta först:

- Den fungerar genom att återställa baslinje-[ögonblicksbilden](48-system-snapshots.md) som installationsprogrammet tar, så den finns bara på maskiner som installerats från Omarchy ISO:n.
- Fabriksåterställning är inte en säker radering. På en okrypterad disk raderar den dina filer, och på en krypterad ändrar den lösenordet utan att kryptera om det som fanns där. Om datan var känslig, använd disktillverkarens procedur för säker radering innan du installerar om och lämnar över maskinen.
- Om du slog på Secure Boot, [slå av det](#turn-off-secure-boot) innan återställningen. En maskin som flyttades till systemd-boot för Secure Boot går tillbaka till sin ursprungliga bootloader, så dess nästa ägare sätter upp Secure Boot från början.

## Signeringsnycklar

Varje Omarchy ISO och paket är signerat, så du kan kontrollera att det du laddade ner är det som Omarchy publicerade. Den publika nyckeln för alla ISO-signaturer och Omarchy-förrådspaket är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller den också, och det är så varje framtida nyckelbyte når din maskin.

Du hittar signaturen för varje ISO-utgåva genom att lägga till `.sig` i dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinautgåvans ISO:er börjar med `omarchy-cn` i stället, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din dator att kontrollera att bootloadern (det lilla program som startar Omarchy) och kärnan är signerade innan den startar dem, så att inget manipulerat kan laddas vid start. Du behöver det inte för vardagligt bruk, men vissa spel gör det, som [Fortnite](23-gaming.md#fortnite).

Det fungerar på de flesta Intel- och AMD-datorer, och på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU, och den signerade ARM64-kärnan (`linux-omarchy-efi-signed`, till exempel stödda Snapdragon-laptops). Det finns inte på Macar, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, eller ARM-maskiner utan TPM 2.0 eller hantering av UEFI Secure Boot-nycklar. ZBook behöver en kringgåelse för viloläge som står i konflikt med Secure Boot.

Det enklaste sättet att sätta upp det är _Konfigurera > Säkerhet > Secure Boot_ i Omarchy-menyn (`Super + Space`), som vägleder dig genom installationen och öppnas igen efter varje omstart. Om den menyposten inte finns där är Secure Boot inte tillgängligt på den här installationen. Stegen nedan är samma sak gjord för hand. På MSI-kort, kontrollera också firmwareförinställningen i steg 4 av [Slå på Secure Boot](#turn-on-secure-boot).

Flera steg sker i dina UEFI-inställningar, firmwareinstallationsskärmen som förr kallades BIOS. `systemctl reboot --firmware-setup` startar om rakt in i den.

### Innan du börjar

Vet vad du ger upp:

- Viloläge fungerar inte medan Secure Boot är på.
- Vissa äldre ögonblicksbilder kan inte återställas.

Kontrollera sedan vart och ett av följande:

- **Windows med BitLocker?** [Pausa BitLocker](#windows-and-bitlocker) innan du ändrar någonting i dina UEFI-inställningar.
- **Uppdaterad?** Kör `omarchy update` och starta om ifall den ber dig.
- **TPM 2.0 och IOMMU på?** Slå på **TPM 2.0**, säkerhetschipet i din dator (ofta kallat Intel PTT eller AMD fTPM), och **IOMMU**, vilket stänger av vad enheter kan nå i minnet (Intel VT-d eller AMD-Vi), i dina UEFI-inställningar.
- **Kan du rensa Secure Boot-nycklarna?** Dina UEFI-inställningar måste låta dig göra det. Vissa bärbara datorer, som många Razer Blades, gör det inte, och kan inte använda Secure Boot ännu.
- **Fortfarande på Limine med en MBR-disk?** Innan Omarchy kan byta till systemd-boot för Secure Boot måste disken som håller din EFI-systempartition använda GPT. Bytet avbryts innan det gör ändringar om det hittar MBR (`dos`).
- **Vilken bootloader?** Kör `omarchy boot backend`. Om den säger `limine` måste du använda menyn i stället för stegen nedan, eftersom den först flyttar din dator till systemd-boot, bootloadern som Secure Boot behöver. Det tar två omstarter och kan inte ångras. Flytten raderar dina äldre ögonblicksbilder, och Windows kan försvinna från startmenyn, så se till att din dators egen startmeny kan starta Windows innan du börjar.

### Slå på Secure Boot

1. Kontrollera om din dator är redo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Om den inte skriver ut någonting är du redo. Om den rapporterar ett problem, åtgärda det (se [Felsökning](#troubleshooting)) och kör kontrollen igen.

2. Om du redan har satt upp Omarchy Secure Boot och behållit dess nycklar, eller om du hanterar dina nycklar med `sbctl`, hoppa till steg 3. Om du förlitar dig på andra anpassade Secure Boot-nycklar, stanna här och kontrollera med den som hanterar de nycklarna. Att rensa dem kan hindra ett annat operativsystem från att starta. Annars, starta om in i dina UEFI-inställningar med `systemctl reboot --firmware-setup`, rensa alla Secure Boot-nycklar som visas i tabellen nedan, och spara sedan och avsluta.

3. Tillbaka i Omarchy, registrera Secure Boot-nycklarna:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14, starta om rakt in i UEFI-inställningar med `systemctl reboot --firmware-setup` och sätt **Secure Boot** till **Enabled** innan du startar Omarchy. Vid den första starten omedelbart efter **Clear All Secure Boot Keys** kan HP-firmware radera nyregistrerade nycklar en gång (även när du går in i UEFI direkt); om UEFI fortfarande visar **Platform Key: Not Enrolled**, avsluta utan att spara, registrera en gång till, och aktivera sedan **Secure Boot** i UEFI. På andra modeller, starta om normalt.

4. De flesta datorer slår på Secure Boot av sig själva efter detta. Om din inte gör det, slå på det i dina UEFI-inställningar. På ASUS-kort, sätt också **OS Type** till **Windows UEFI Mode**.

   På MSI-kort, om dina UEFI-inställningar har ett alternativ för **Secure Boot Preset**, se till att det är satt till **Maximum Security**, även om Secure Boot slogs på automatiskt. Gör detta innan du återupptar BitLocker om du pausade det. Förinställningen **Hardware/OS Compatibility** kan tillåta startkomponenter som misslyckas med signaturkontroller.

5. Kontrollera att det fungerar. Varje rad ska säga `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Om du pausade BitLocker, starta in i Windows och [slå på det igen](#windows-and-bitlocker).

### Rensa Secure Boot-nycklar

Välj alternativet som rensar **alla** nycklar. Välj inte **Restore Factory Keys**, **Reset All Keys**, eller **Reset BIOS Defaults**. Menynamn varierar mellan modeller, så kontrollera din dators manual om du inte hittar det.

| Märke | Var du hittar det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivera **Custom Mode**, och sedan **Delete All Keys**. Låt Custom Mode vara på. På modeller med en InsydeH2O _Security_-meny (till exempel XPS 13 DX13260), sätt **Secure Boot** till **Enabled**, **Select Secure Mode** till **Audit Mode**, och aktivera sedan under _Expert Key Management_ **Custom Mode** och sätt **Delete all Keys** till **YES**; acceptera varje bekräftelsekod som visas vid omstart. Se [Felsökning](#troubleshooting). Om skärmen förblir svart vid uppstart efteråt på en stationär dator med grafikkort, anslut skärmen till moderkortet i stället. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På vissa modeller rensar **Reset to Setup Mode** inte alla. |
| **ASUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, och sedan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, stäng av **Provision Factory Default Keys**, och sedan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, och sedan _Key Management > Reset to Setup Mode_. Svara nej om den erbjuder att **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, och sedan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, och bekräfta sedan när du startar om. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Låt **Enforce Secure Boot** vara på. |

### Windows och BitLocker

BitLocker är Windows diskkryptering, och den kan kräva sin återställningsnyckel när startuppsättningen ändras. Så om du också använder Windows med BitLocker, pausa det medan du sätter upp Secure Boot. (Att pausa räcker här. Att installera Omarchy bredvid Windows är annorlunda: för det måste BitLocker vara [avstängt helt](04-dual-boot-install.md#bitlocker).)

Spara först din 48-siffriga återställningsnyckel någon annanstans än på den här datorn. Innan du ändrar några UEFI-inställningar, öppna sedan en terminal som administratör i Windows och kör:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

När du är redo att slå på BitLocker igen, starta Windows från din dators egen startmeny och kör detta i en administratörsterminal.

```powershell
manage-bde -protectors -enable C:
```

### Slå av Secure Boot

1. Om du använder Windows med BitLocker, [pausa det](#windows-and-bitlocker) först.
2. Starta om in i dina UEFI-inställningar med `systemctl reboot --firmware-setup` och sätt **Secure Boot** till **Disabled**.
3. Tillbaka i Omarchy, kör:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Om du pausade BitLocker, starta in i Windows och [slå på det igen](#windows-and-bitlocker).

### Felsökning

| Problem | Åtgärd |
|---|---|
| Kontrollen nämner DKMS-moduler | DKMS-moduler är drivrutiner som din dator byggde själv, och Secure Boot kan inte ladda dem. Ta bort `-dkms`-paketet som den namnger och dess kvarvarande mapp i `/var/lib/dkms`, eller ersätt det med Omarchys signerade version, till exempel `linux-omarchy-nvidia-open` för `nvidia-open-dkms`. För Xbox-kontroller, kör `omarchy install gaming xbox-controllers`. Signerade drivrutiner kräver att `linux-omarchy` är din enda kärna, och att den inte hålls tillbaka från uppdateringar. |
| TPM 2.0 saknas | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i dina UEFI-inställningar. Om det finns en inställning för PCR-bank, välj **SHA-256**. |
| IOMMU är inte tillgängligt | Slå på **Intel VT-d** eller **AMD-Vi** i dina UEFI-inställningar. |
| `iommu.passthrough=0 missing or overridden` | Kör `sudo omarchy boot rebuild` och starta om. |
| Ett `immutable`-nyckelfel under registrering | Din firmware kan ha rensat bara en nyckel. Om du sätter upp med nya nycklar, använd alternativet som rensar **alla** Secure Boot-nycklar. |
| Installationen fortsätter be dig rensa nycklarna, eller UEFI erbjuder bara **Audit Mode** | På berörd Dell-firmware, rensa alla Secure Boot-nycklar och välj **Audit Mode** i UEFI. På XPS 13 DX13260 InsydeH2O-firmware (fliken _Security_), sätt **Secure Boot** till **Enabled**, **Select Secure Mode** till **Audit Mode**, och sätt sedan under _Expert Key Management_ **Custom Mode** till **Enabled** och **Delete all Keys** till **YES**, och acceptera bekräftelsekoden som visas vid omstart. Secure Boot-tillämpning förblir avstängd medan firmware är i Audit Mode. Starta Omarchy och öppna _Konfigurera > Säkerhet > Secure Boot_. Välj **Re-enroll Secure Boot keys** om det erbjuds, bekräfta sedan **Enable Secure Boot now?** och följ guidens instruktioner för omstart. |
| `SecureBoot=0` efter omstart | Slå på **Secure Boot** i dina UEFI-inställningar. På ASUS-kort, sätt också **OS Type** till **Windows UEFI Mode**. |
| Ett `extra signature`-fel | Ett annat verktyg, till exempel `sbctl sign`, signerade Omarchys startfiler igen. Kör `sudo omarchy boot secure status` och använd `sudo sbctl remove-file <path>` för varje sökväg som listas på `sbctl tracking`-raden. Om felet namnger kärnan, installera om den med `sudo pacman -S linux-omarchy`. Om det namnger loadern, kör `sudo pacman -S systemd-boot-omarchy-signed`. Kör sedan `sudo omarchy boot rebuild`. Använd inte `sbctl sign` på Omarchys filer. |
| Fabriksåterställning eller återställning av ögonblicksbild vägrar köra | [Slå av Secure Boot](#turn-off-secure-boot) först. |
