# Säkerhet

Omarchy tar säkerhet på yttersta allvar. Detta är tänkt att vara ett operativsystem som du kan använda för att göra _Riktigt Arbete_ i _Verkliga Världen_, där en förlorad bärbar dator inte kan leda till en säkerhetskris. Direkt från start, utan att du behöver ställa in någonting:

- **Den aktuella Omarchy-ISO:n krypterar ditt system och dina filer.** Den använder LUKS, standardkrypteringen för Linux-diskar. Lösenordet till din disk skyddar dina filer om din dator försvinner eller blir stulen. Äldre installationer kan ha satts upp utan kryptering.
- **Brandväggen är på.** All inkommande trafik blockeras utom det lilla ett hemnätverk behöver. Se [brandväggen](#the-firewall).
- **Säkerhetsfixar kommer snabbt.** Arch, distributionen som Omarchy bygger på, är en rullande distribution, så en fix för varje sårbarhet är tillgänglig så snart den har paketerats. Kör `omarchy update` så har du den.
- **Din programvara kommer från en kort lista med källor.** Se [var din programvara kommer från](#where-your-software-comes-from).

Resten av detta kapitel handlar om vad du kan ändra: dina lösenord, när maskinen frågar efter dem, hur du lämnar över en maskin och Secure Boot. För inloggning med fingeravtryck och FIDO2, se [hårdvaruautentisering](38-hardware-authentication.md).

## Ändra dina lösenord

En krypterad installation har två lösenord: ett låser upp enheten vid start, det andra är för inloggning och `sudo`. Installationen gör dem till samma, och _Uppdatera > Lösenord_ i Omarchy-menyn (`Super + Space`) ändrar båda tillsammans, så de förblir samma. Den frågar efter det nuvarande enhetslösenordet, sedan det nya, ändrar enhetens och ställer sedan in ditt inloggningslösenord så att det matchar.

- På en maskin utan enhetskryptering ändrar den bara ditt inloggningslösenord.
- Om en ändring avbryts, kör _Uppdatera > Lösenord_ igen. Den frågar efter det lösenord som låser upp enheten nu, slutför ändringen och ställer in ditt inloggningslösenord till det.
- För att ändra lösenordet för en annan krypterad enhet, kör `omarchy drive password` i en terminal.

## Lösenordslös sudo

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör ett långt stycke systemarbete åt dig. _Inställningar > Säkerhet > Lösenordslös Sudo_ frågar hur länge åtkomst ska tillåtas: **15 minuter**, **1 timme**, **1 dag** eller **Permanent**. En röd varningsikon visas bredvid de andra indikatorerna i det övre fältet medan åtkomsten är aktiv. Klicka på den eller kör kommandot igen för att stänga av åtkomsten. Du kan också ange ditt eget antal minuter (från 1 till 1440) med `omarchy security passwordless sudo 30`, eller använda `omarchy security passwordless sudo permanent`.

Tidsbegränsad åtkomst upphör automatiskt, inklusive omedelbart efter att du återupptar från ett viloläge som passerade tidsgränsen. Att starta om datorn avslutar den i förtid. Permanent åtkomst överlever omstarter och förblir aktiverad tills du inaktiverar den.

En Omarchy-uppdatering kan avsluta tidsbegränsad åtkomst i förtid. Och om kommandot rapporterar ett behörighets- eller rensningsfel, lös det innan du försöker igen: ett fel betyder inte att lösenordslös åtkomst är avstängd.

Var klarsynt med just detta: medan den är på kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Lösenordslös inloggning

Vissa maskiner måste starta utan att någon är där för att skriva disklösenordet: en fjärrmaskin, en hemserver eller en som du har lämnat över till en agent. _Inställningar > Säkerhet > Lösenordslös inloggning_ lägger en nyckel som låser upp disken i startavbilden, så att maskinen startar rakt till ditt skrivbord, för **Nästa start**, **Nästa 3 starter** eller **Alltid**. Att vakna från viloläge slutar också att fråga efter ditt lösenord. Kör den igen för att stänga av den, vilket tar bort nyckeln från disken.

Medan den är på skyddar krypteringen inte längre maskinen mot någon som tar den: nyckeln reser med den. Slå bara på den så länge du behöver den. (För installationer av sådana maskiner utan uppsikt, se [obevakade installationer](06-unattended-installs.md).)

## SSH-agent

Om din SSH-nyckel har en lösenfras frågas du efter den varje gång du kör `ssh` eller `git push`. En SSH-agent håller den upplåsta nyckeln åt dig, så att du skriver lösenfrasen en gång. Omarchy kör ingen som standard, men det är ett steg för att slå på den:

1. Välj _Inställningar > Säkerhet > SSH Agent_ i Omarchy-menyn.
2. Logga ut och in igen, så att varje app känner till den.

Första gången du använder en nyckel med en lösenfras frågar en dialogruta efter den, med alternativet att komma ihåg den i din nyckelring så att du inte frågas igen.

För att stänga av den, välj _Ta bort > Tjänster > SSH Agent_ och logga ut och in igen.

Om du använder 1Password för dina SSH-nycklar behöver du inte detta. 1Password har sin egen agent.

## Brandväggen

Brandväggen är på som standard och blockerar all inkommande trafik, med några undantag:

| Tillåtet in | Varför |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildelning |
| Multicast DNS (port 5353) | Låter skrivare och andra enheter på ditt nätverk hitta varandra. Den annonserar också din dators namn där. |
| Ping, DHCP och UPnP-upptäckt | UFW:s standardtillåtelser, inklusive att få en adress från din router |
| DNS-frågor från Docker-containrar | Accepteras endast vid Docker-bryggadressen (172.17.0.1), datorns egen resolver, från de privata adressintervall som Docker ger sina containrar |

Två saker till är låsta som du kanske förväntar dig ska vara öppna:

- **SSH är avstängt** tills du slår på det via _Inställningar > Säkerhet > SSHD_, vilket auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar och först därefter öppnar port 22 (hastighetsbegränsad mot brute force).
- **Docker kan inte öppna portar mot världen av misstag.** Omarchy använder [ufw-docker](https://github.com/chaifeng/ufw-docker)-uppsättningen för att hålla dina containrar från att exponeras.

## Var din programvara kommer från

Som standard förlitar sig Omarchy endast på paket från Archs egna core/extra/multilib-repositorier (Arch Linux ARM:s på ARM-maskiner) och sitt eget Omarchy Package Repository. Du kan installera programvara från AUR, men basinstallationen gör det inte. Endast ett fåtal valfria installationer, som tredjepartswebbläsarna, hämtar från AUR.

Omarchys distributionsinfrastruktur (ISO:erna, Omarchy-paketen, Arch-spegeln) hostas på Cloudflares CDN, bakom dess DDoS-skydd, vilket håller den tillgänglig. Allt är signerat, se [signeringsnycklar](#signing-keys).

## Lämna över en maskin som du redan har använt

Om du lämnar över din maskin till någon annan behöver du inte installera om den. Kör _Ta bort > Fabriksåterställning_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt enhetskrypteringslösenord om du blir tillfrågad och starta om.

Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar du gjort sedan installationen och rensar maskinens identitet: nätverksanslutningar, värdnycklar och allt. Det som kommer upp igen är installationsguiden från första starten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, vilket också låser upp enheten om den är krypterad.

Tre saker att veta först:

- Den fungerar genom att återställa baslinje-[ögonblicksbilden](48-system-snapshots.md) som installatören tar, så den är endast tillgänglig på maskiner som installerats från Omarchy-ISO:n.
- Fabriksåterställning är inte en säker radering. På en okrypterad enhet raderar den dina filer, och på en krypterad ändrar den lösenordet utan att kryptera om det som fanns där. Om datan var känslig, använd enhetstillverkarens procedur för säker radering innan du installerar om och lämnar över maskinen.
- Om du slog på Secure Boot, [stäng av den](#turn-off-secure-boot) innan återställningen. En maskin som flyttades till systemd-boot för Secure Boot går tillbaka till sin ursprungliga bootloader, så dess nästa ägare sätter upp Secure Boot från början.

## Signeringsnycklar

Varje Omarchy-ISO och paket är signerat, så du kan kontrollera att det du laddade ner är det som Omarchy publicerade. Den publika nyckeln för alla ISO-signaturer och Omarchy-repo-paket är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller den också, och är hur varje framtida nyckeländring når din maskin.

Du kan hitta signaturen för varje ISO-utgåva genom att lägga till `.sig` till dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Den kinesiska utgåvans ISO:er börjar istället med `omarchy-cn`, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din dator att kontrollera att bootloadern (det lilla programmet som startar Omarchy) och kärnan är signerade innan den startar dem, så att inget manipulerat kan laddas vid start. Du behöver den inte för vardagligt bruk, men vissa spel gör det, som [Fortnite](23-gaming.md#fortnite).

Den fungerar på de flesta Intel- och AMD-datorer och på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU och den signerade ARM64-kärnan (`linux-omarchy-efi-signed`, såsom stödda Snapdragon-bärbara datorer). Den är inte tillgänglig på Mac-datorer, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eller ARM-maskiner utan TPM 2.0 eller UEFI Secure Boot-nyckelhantering. ZBook behöver en kringgåning för viloläge som står i konflikt med Secure Boot.

Det enklaste sättet att sätta upp den är _Inställningar > Säkerhet > Secure Boot_ i Omarchy-menyn (`Super + Space`), vilket guidar dig genom allt nedan och öppnas igen efter varje omstart. Om det menyalternativet inte finns där är Secure Boot inte tillgängligt på denna installation. Stegen nedan är samma sak gjorda för hand.

Flera steg sker i dina UEFI-inställningar, firmware-inställningsskärmen som förr kallades BIOS. `systemctl reboot --firmware-setup` startar om rakt in i den.

### Innan du börjar

Vet vad du ger upp:

- Djupviloläge fungerar inte medan Secure Boot är på.
- Vissa äldre ögonblicksbilder kan inte återställas.

Kontrollera sedan vart och ett av dessa:

- **Windows med BitLocker?** [Pausa BitLocker](#windows-and-bitlocker) innan du ändrar någonting i dina UEFI-inställningar.
- **Uppdaterad?** Kör `omarchy update` och starta om om den ber dig att göra det.
- **TPM 2.0 och IOMMU på?** Slå på **TPM 2.0**, säkerhetschippet i din dator (ofta kallat Intel PTT eller AMD fTPM), och **IOMMU**, som avgränsar vad enheter kan nå i minnet (Intel VT-d eller AMD-Vi), i dina UEFI-inställningar.
- **Kan du rensa Secure Boot-nycklarna?** Dina UEFI-inställningar måste låta dig göra det. Vissa bärbara datorer, som många Razer Blades, gör det inte och kan inte använda Secure Boot ännu.
- **Fortfarande på Limine med en MBR-disk?** Innan Omarchy kan byta till systemd-boot för Secure Boot måste disken som håller din EFI-systempartition använda GPT. Bytet stannar innan det gör några ändringar om det hittar MBR (`dos`).
- **Vilken bootloader?** Kör `omarchy boot backend`. Om den säger `limine` måste du använda menyn snarare än stegen nedan, eftersom den först flyttar din dator till systemd-boot, bootloadern som Secure Boot behöver. Det tar två omstarter och kan inte ångras. Flytten raderar dina äldre ögonblicksbilder, och Windows kan försvinna från startmenyn, så se till att din dators egen startmeny kan starta Windows innan du börjar.

### Slå på Secure Boot

1. Kontrollera om din dator är redo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Om den inte skriver ut någonting är du redo. Om den rapporterar ett problem, fixa det (se [Felsökning](#troubleshooting)) och kör kontrollen igen.

2. Om du redan har satt upp Omarchy Secure Boot och behållit dess nycklar, eller om du hanterar dina nycklar med `sbctl`, hoppa till steg 3. Om du förlitar dig på andra anpassade Secure Boot-nycklar, stanna här och kontrollera med den som hanterar de nycklarna. Att rensa dem kan hindra ett annat operativsystem från att starta. Starta annars om till dina UEFI-inställningar med `systemctl reboot --firmware-setup`, rensa alla Secure Boot-nycklar som visas i tabellen nedan, spara sedan och avsluta.

3. Tillbaka i Omarchy, registrera Secure Boot-nycklarna:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14, starta om rakt till UEFI-inställningar med `systemctl reboot --firmware-setup` och ställ in **Secure Boot** till **Enabled** innan du startar Omarchy. Vid den första starten omedelbart efter **Clear All Secure Boot Keys** kan HP-firmware radera nyregistrerade nycklar en gång (även när du går in i UEFI direkt); om UEFI fortfarande visar **Platform Key: Not Enrolled**, avsluta utan att spara, registrera en gång till och aktivera sedan **Secure Boot** i UEFI. På andra modeller, starta om normalt.

4. De flesta datorer slår på Secure Boot själva efter detta. Om din inte gör det, slå på den i dina UEFI-inställningar. På ASUS-kort, ställ också in **OS Type** till **Windows UEFI Mode**.

5. Kontrollera att det fungerar. Varje rad ska säga `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Om du pausade BitLocker, starta till Windows och [slå på det igen](#windows-and-bitlocker).

### Rensa Secure Boot-nycklar

Välj alternativet som rensar **alla** nycklar. Välj inte **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menynamn varierar mellan modeller, så kontrollera din dators manual om du inte kan hitta det.

| Märke | Var du hittar det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivera **Custom Mode**, sedan **Delete All Keys**. Lämna Custom Mode på. Om skärmen förblir svart vid start efteråt på en stationär dator med ett grafikkort, anslut istället skärmen till moderkortet. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På vissa modeller rensar inte **Reset to Setup Mode** dem alla. |
| **ASUS** | _Boot > Secure Boot_: ställ in **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ställ in **Secure Boot Mode** till **Custom**, stäng av **Provision Factory Default Keys**, sedan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ställ in **Secure Boot Mode** till **Custom**, sedan _Key Management > Reset to Setup Mode_. Svara nej om den erbjuder **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ställ in **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, bekräfta sedan när du startar om. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lämna **Enforce Secure Boot** på. |

### Windows och BitLocker

BitLocker är Windows diskkryptering, och den kan kräva sin återställningsnyckel när startuppsättningen ändras. Så om du också använder Windows med BitLocker, pausa den medan du sätter upp Secure Boot. (Att pausa räcker här. Att installera Omarchy bredvid Windows är annorlunda: för det måste BitLocker vara [helt avstängd](04-dual-boot-install.md#bitlocker).)

Spara först din återställningsnyckel med 48 siffror någonstans annan än på denna dator. Sedan, innan du ändrar några UEFI-inställningar, öppna en terminal som administratör i Windows och kör:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

När du är redo att slå på BitLocker igen, starta Windows från din dators egen startmeny och kör detta i en administratörsterminal.

```powershell
manage-bde -protectors -enable C:
```

### Stäng av Secure Boot

1. Om du använder Windows med BitLocker, [pausa den](#windows-and-bitlocker) först.
2. Starta om till dina UEFI-inställningar med `systemctl reboot --firmware-setup` och ställ in **Secure Boot** till **Disabled**.
3. Tillbaka i Omarchy, kör:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Om du pausade BitLocker, starta till Windows och [slå på den igen](#windows-and-bitlocker).

### Felsökning

| Problem | Åtgärd |
|---|---|
| Kontrollen nämner DKMS-moduler | DKMS-moduler är drivrutiner som din dator byggde själv, och Secure Boot kan inte ladda dem. Ta bort det `-dkms`-paket som den namnger och dess kvarvarande mapp i `/var/lib/dkms`, eller ersätt det med Omarchys signerade version, såsom `linux-omarchy-nvidia-open` för `nvidia-open-dkms`. För Xbox-kontroller, kör `omarchy install gaming xbox-controllers`. Signerade drivrutiner kräver att `linux-omarchy` är din enda kärna och inte hålls tillbaka från uppdateringar. |
| TPM 2.0 saknas | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i dina UEFI-inställningar. Om det finns en inställning för PCR-bank, välj **SHA-256**. |
| IOMMU är inte tillgänglig | Slå på **Intel VT-d** eller **AMD-Vi** i dina UEFI-inställningar. |
| `iommu.passthrough=0 missing or overridden` | Kör `sudo omarchy boot rebuild` och starta om. |
| Ett `immutable`-nyckelfel under registrering | Din firmware kan ha rensat endast en nyckel. Om du sätter upp med nya nycklar, använd alternativet som rensar **alla** Secure Boot-nycklar. |
| `SecureBoot=0` efter omstart | Slå på **Secure Boot** i dina UEFI-inställningar. På ASUS-kort, ställ också in **OS Type** till **Windows UEFI Mode**. |
| Ett `extra signature`-fel | Ett annat verktyg, såsom `sbctl sign`, signerade om Omarchys startfiler. Kör `sudo omarchy boot secure status` och använd `sudo sbctl remove-file <path>` för varje sökväg som listas på `sbctl tracking`-raden. Om felet namnger kärnan, installera om den med `sudo pacman -S linux-omarchy`. Om det namnger laddaren, kör `sudo pacman -S systemd-boot-omarchy-signed`. Kör sedan `sudo omarchy boot rebuild`. Använd inte `sbctl sign` på Omarchys filer. |
| Fabriksåterställning eller återställning av ögonblicksbild vägrar att köra | [Stäng av Secure Boot](#turn-off-secure-boot) först. |
