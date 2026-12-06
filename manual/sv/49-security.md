# Säkerhet

Omarchy tar säkerhet på yttersta allvar. Det här ska vara ett operativsystem som du kan använda för att göra _Real Work_ i _Real World_, där en förlorad bärbar dator inte kan leda till en säkerhetskris. Direkt från start, utan att du behöver ställa in någonting:

- **Den aktuella Omarchy-ISO:n krypterar ditt system och dina filer.** Den använder LUKS, standarden för diskkryptering i Linux. Ditt disklösenord skyddar dina filer om din dator försvinner eller blir stulen. Äldre installationer kan ha satts upp utan kryptering.
- **Brandväggen är på.** All inkommande trafik blockeras utom det lilla ett hemnätverk behöver. Se [brandväggen](#the-firewall).
- **Säkerhetsfixar kommer snabbt.** Arch, distributionen som Omarchy bygger på, är en rullande distribution, så en fix för en sårbarhet finns tillgänglig så snart den har paketerats. Kör `omarchy update` så har du den.
- **Din programvara kommer från en kort lista med källor.** Se [var din programvara kommer ifrån](#where-your-software-comes-from).

Resten av det här kapitlet handlar om vad du kan ändra: dina lösenord, när maskinen frågar efter dem, hur du lämnar vidare en maskin och Secure Boot. För inloggning med fingeravtryck och FIDO2, se [maskinvaruautentisering](38-hardware-authentication.md).

## Ändra dina lösenord

En krypterad installation har två lösenord: ett låser upp disken vid uppstart, det andra är för inloggning och `sudo`. Installationen gör dem till samma, och _Update > Password_ i Omarchy-menyn (`Super + Space`) ändrar båda tillsammans, så att de förblir samma. Den frågar efter det aktuella disklösenordet, sedan det nya, ändrar diskens och sätter sedan ditt inloggningslösenord så att det matchar.

- På en maskin utan diskkryptering ändrar den bara ditt inloggningslösenord.
- Om en ändring avbryts kör du _Update > Password_ igen. Den frågar efter lösenordet som låser upp disken nu, slutför ändringen och sätter ditt inloggningslösenord till det.
- För att ändra lösenordet för en annan krypterad disk kör du `omarchy drive password` i en terminal.

## Sudo utan lösenord

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör ett långt stycke systemarbete åt dig. _Setup > Security > Passwordless Sudo_ frågar hur länge åtkomst ska tillåtas: **15 minuter**, **1 timme**, **1 dag** eller **Permanent**. En röd varningsikon visas bredvid de andra indikatorerna i den övre listen medan åtkomsten är aktiv. Klicka på den eller kör kommandot igen för att stänga av åtkomsten. Du kan också ange ditt eget antal minuter (från 1 till 1440) med `omarchy security passwordless sudo 30`, eller använda `omarchy security passwordless sudo permanent`.

Tidsbegränsad åtkomst löper ut automatiskt, inklusive omedelbart efter att du återgår från ett viloläge som passerade tidsgränsen. Att starta om datorn avslutar den i förtid. Permanent åtkomst överlever omstarter och förblir aktiverad tills du inaktiverar den.

En Omarchy-uppdatering kan avsluta tidsbegränsad åtkomst i förtid. Och om kommandot rapporterar ett fel med auktorisering eller rensning löser du det innan du försöker igen: ett fel betyder inte att lösenordsfri åtkomst är avstängd.

Var klarsynt med det här: medan den är på kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Inloggning utan lösenord

Vissa maskiner måste starta utan att någon är där och skriver disklösenordet: en fjärrmaskin, en hemserver eller en som du har lämnat över till en agent. _Setup > Security > Passwordless Login_ lägger en nyckel som låser upp disken i uppstartsavbildningen, så att maskinen startar direkt till ditt skrivbord, för **Nästa uppstart**, **Nästa 3 uppstarter** eller **Alltid**. Att väcka den från vila slutar också fråga efter ditt lösenord. Kör det igen för att stänga av det, vilket tar bort nyckeln från disken.

Medan det är på skyddar krypteringen inte längre maskinen mot någon som tar den: nyckeln följer med den. Slå bara på det så länge du behöver det. (För installationer av sådana maskiner utan handpåläggning, se [obevakade installationer](06-unattended-installs.md).)

## SSH-agent

Om din SSH-nyckel har en lösenfras blir du tillfrågad om den varje gång du kör `ssh` eller `git push`. En SSH-agent håller den upplåsta nyckeln åt dig, så att du skriver lösenfrasen en gång. Omarchy kör ingen från start, men det går på ett steg att slå på den:

1. Välj _Setup > Security > SSH Agent_ i Omarchy-menyn.
2. Logga ut och in igen, så att varje app känner till den.

Första gången du använder en nyckel med en lösenfras frågar en dialogruta efter den, med möjlighet att komma ihåg den i din nyckelring så att du inte blir tillfrågad igen.

För att stänga av den väljer du _Remove > Services > SSH Agent_ och loggar ut och in igen.

Om du använder 1Password för dina SSH-nycklar behöver du inte detta. 1Password har sin egen agent.

## Brandväggen

Brandväggen är på som standard och blockerar all inkommande trafik, med några få undantag:

| Tillåtet in | Varför |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildelning |
| Multicast DNS (port 5353) | Låter skrivare och andra enheter på ditt nätverk hitta varandra. Den annonserar också din dators namn där. |
| Ping, DHCP och UPnP-upptäckt | UFW:s standardtillåtelser, inklusive att få en adress från din router |
| DNS-frågor från Docker-containrar | Accepteras endast på Docker-bryggadressen (172.17.0.1), datorns egen resolver, från de privata adressintervall som Docker ger sina containrar |

Ytterligare två saker är låsta som du kanske förväntar dig vara öppna:

- **SSH är avstängt** tills du slår på det via _Setup > Security > SSHD_, vilket auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar och först därefter öppnar port 22 (hastighetsbegränsad mot brute force).
- **Docker kan inte öppna portar mot världen av misstag.** Omarchy använder [ufw-docker](https://github.com/chaifeng/ufw-docker)-uppsättningen för att hindra att dina containrar exponeras.

## Var din programvara kommer ifrån

Som standard förlitar sig Omarchy endast på paket från Archs egna core/extra/multilib-förråd (Arch Linux ARMs på ARM-maskiner) och sitt eget Omarchy Package Repository. Du kan installera programvara från AUR, men basinstallationen gör det inte. Endast ett fåtal valfria installationer, som webbläsarna från tredje part, hämtar från AUR.

Omarchys distributionsinfrastruktur (ISO:erna, Omarchy-paketen, Arch-spegeln) ligger på Cloudflares CDN, bakom dess DDoS-skydd, vilket håller den tillgänglig. Allt är signerat, se [signeringsnycklar](#signing-keys).

## Lämna vidare en maskin du redan har använt

Om du lämnar över din maskin till någon annan behöver du inte installera om den. Kör _Remove > Factory Reset_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt lösenord för diskkryptering om du blir tillfrågad och starta om.

Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar du har gjort sedan installationen och rensar maskinens identitet: nätverksanslutningar, värdnycklar och allt. Det som kommer upp igen är installationsguiden från första uppstarten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, vilket också låser upp disken om den är krypterad.

Tre saker att veta först:

- Det fungerar genom att återställa den grundläggande [ögonblicksbild](48-system-snapshots.md) som installeraren tar, så det är endast tillgängligt på maskiner som installerats från Omarchy-ISO:n.
- Fabriksåterställning är inte en säker radering. På en okrypterad disk raderar den dina filer, och på en krypterad ändrar den lösenordet utan att kryptera om det som fanns där. Om uppgifterna var känsliga använder du disktillverkarens procedur för säker radering innan du installerar om och lämnar över maskinen.
- Om du slog på Secure Boot, [stäng av det](#turn-off-secure-boot) innan återställningen. En maskin som flyttades till systemd-boot för Secure Boot går tillbaka till sin ursprungliga bootloader, så att nästa ägare sätter upp Secure Boot från början.

## Signeringsnycklar

Varje Omarchy-ISO och paket är signerat, så att du kan kontrollera att det du laddade ner är det som Omarchy publicerade. Den offentliga nyckeln för alla ISO-signaturer och paket i Omarchy-förrådet är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller den också, och det är så varje framtida nyckeländring når din maskin.

Du hittar signaturen för varje ISO-utgåva genom att lägga till `.sig` i dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinautgåvans ISO:er börjar med `omarchy-cn` i stället, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot får din dator att kontrollera att bootloadern (det lilla programmet som startar Omarchy) och kärnan är signerade innan den startar dem, så att inget manipulerat kan laddas vid uppstart. Du behöver det inte för vardagligt bruk, men vissa spel gör det, som [Fortnite](23-gaming.md#fortnite).

Det fungerar på de flesta Intel- och AMD-datorer, och på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU och den signerade ARM64-kärnan (`linux-omarchy-efi-signed`, till exempel Snapdragon-bärbara datorer som stöds). Det är inte tillgängligt på Mac-datorer, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eller ARM-maskiner utan TPM 2.0 eller nyckelhantering för UEFI Secure Boot. ZBook behöver en lösning för viloläge som står i konflikt med Secure Boot.

Det enklaste sättet att sätta upp det är _Setup > Security > Secure Boot_ i Omarchy-menyn (`Super + Space`), som går igenom allt nedan med dig och öppnas igen efter varje omstart. Om det menyalternativet inte finns där är Secure Boot inte tillgängligt på den här installationen. Stegen nedan är samma sak gjort för hand.

Flera steg sker i dina UEFI-inställningar, firmware-inställningsskärmen som förr kallades BIOS. `systemctl reboot --firmware-setup` startar om direkt till den.

### Innan du börjar

Vet vad du ger upp:

- Viloläge fungerar inte medan Secure Boot är på.
- Vissa äldre ögonblicksbilder kan inte återställas.

Kontrollera sedan var och en av dessa:

- **Windows med BitLocker?** [Pausa BitLocker](#windows-and-bitlocker) innan du ändrar något i dina UEFI-inställningar.
- **Uppdaterat?** Kör `omarchy update` och starta om om den ber dig om det.
- **TPM 2.0 och IOMMU på?** Slå på **TPM 2.0**, säkerhetschipet i din dator (kallas ofta Intel PTT eller AMD fTPM), och **IOMMU**, som stänger av vad enheter kan nå i minnet (Intel VT-d eller AMD-Vi), i dina UEFI-inställningar.
- **Kan du rensa Secure Boot-nycklarna?** Dina UEFI-inställningar måste låta dig göra det. Vissa bärbara datorer, som många Razer Blades, gör det inte och kan inte använda Secure Boot ännu.
- **Vilken bootloader?** Kör `omarchy boot backend`. Om den säger `limine` måste du använda menyn i stället för stegen nedan, eftersom den först flyttar din dator till systemd-boot, bootloadern som Secure Boot behöver. Det tar två omstarter och kan inte ångras. Flytten raderar dina äldre ögonblicksbilder, och Windows kan försvinna från uppstartsmenyn, så se till att din dators egen uppstartsmeny kan starta Windows innan du börjar.

### Slå på Secure Boot

1. Kontrollera om din dator är redo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Om den inte skriver ut något är du redo. Om den rapporterar ett problem åtgärdar du det (se [Felsökning](#troubleshooting)) och kör kontrollen igen.

2. Om du redan har satt upp Omarchy Secure Boot och behållit dess nycklar, eller om du hanterar dina nycklar med `sbctl`, hoppar du till steg 3. Om du förlitar dig på andra anpassade Secure Boot-nycklar stannar du här och kontrollerar med den som hanterar dessa nycklar. Att rensa dem kan hindra ett annat operativsystem från att starta. Annars startar du om till dina UEFI-inställningar med `systemctl reboot --firmware-setup`, rensar alla Secure Boot-nycklar som visas i tabellen nedan och sparar sedan och avslutar.

3. Väl tillbaka i Omarchy registrerar du Secure Boot-nycklarna:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14 startar du om direkt till UEFI-inställningar med `systemctl reboot --firmware-setup` och ställer in **Secure Boot** på **Enabled** innan du startar Omarchy. Vid den första uppstarten omedelbart efter **Clear All Secure Boot Keys** kan HP:s firmware radera nyregistrerade nycklar en gång (även när du går in i UEFI direkt); om UEFI fortfarande visar **Platform Key: Not Enrolled** avslutar du utan att spara, registrerar en gång till och aktiverar sedan **Secure Boot** i UEFI. På andra modeller startar du om normalt.

4. De flesta datorer slår på Secure Boot av sig själva efter detta. Om din inte gör det slår du på det i dina UEFI-inställningar. På ASUS-kort ställer du också in **OS Type** på **Windows UEFI Mode**.

5. Kontrollera att det fungerar. Varje rad ska säga `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Om du pausade BitLocker startar du till Windows och [slår på det igen](#windows-and-bitlocker).

### Rensa Secure Boot-nycklar

Välj alternativet som rensar **alla** nycklar. Välj inte **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menynamn varierar mellan modeller, så kontrollera din dators manual om du inte hittar det.

| Märke | Var du hittar det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivera **Custom Mode**, sedan **Delete All Keys**. Lämna Custom Mode på. Om skärmen förblir svart vid start efteråt på en stationär dator med ett grafikkort ansluter du skärmen till moderkortet i stället. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På vissa modeller rensar **Reset to Setup Mode** inte alla. |
| **ASUS** | _Boot > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, stäng av **Provision Factory Default Keys**, sedan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, sedan _Key Management > Reset to Setup Mode_. Svara nej om den erbjuder **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, bekräfta sedan när du startar om. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lämna **Enforce Secure Boot** på. |

### Windows och BitLocker

BitLocker är Windows diskkryptering, och den kan kräva sin återställningsnyckel när uppstartsuppsättningen ändras. Så om du också använder Windows med BitLocker pausar du den medan du sätter upp Secure Boot. (Att pausa räcker här. Att installera Omarchy bredvid Windows är annorlunda: för det måste BitLocker [stängas av helt](04-dual-boot-install.md#bitlocker).)

Spara först din 48-siffriga återställningsnyckel någon annanstans än på den här datorn. Sedan, innan du ändrar några UEFI-inställningar, öppnar du en terminal som administratör i Windows och kör:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

När du är redo att slå på BitLocker igen startar du Windows från din dators egen uppstartsmeny och kör detta i en administratörsterminal.

```powershell
manage-bde -protectors -enable C:
```

### Stäng av Secure Boot

1. Om du använder Windows med BitLocker, [pausa det](#windows-and-bitlocker) först.
2. Starta om till dina UEFI-inställningar med `systemctl reboot --firmware-setup` och ställ in **Secure Boot** på **Disabled**.
3. Väl tillbaka i Omarchy kör du:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Om du pausade BitLocker startar du till Windows och [slår på det igen](#windows-and-bitlocker).

### Felsökning

| Problem | Åtgärd |
|---|---|
| Kontrollen nämner DKMS-moduler | DKMS-moduler är drivrutiner som din dator har byggt själv, och Secure Boot kan inte ladda dem. Ta bort `-dkms`-paketet som den nämner och den kvarlämnade mappen i `/var/lib/dkms`, eller ersätt det med Omarchys signerade version, till exempel `linux-omarchy-nvidia-open` för `nvidia-open-dkms`. För Xbox-handkontroller kör du `omarchy install gaming xbox-controllers`. Signerade drivrutiner kräver att `linux-omarchy` är din enda kärna och att den inte hålls tillbaka från uppdateringar. |
| TPM 2.0 saknas | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i dina UEFI-inställningar. Om det finns en inställning för PCR-bank väljer du **SHA-256**. |
| IOMMU är inte tillgänglig | Slå på **Intel VT-d** eller **AMD-Vi** i dina UEFI-inställningar. |
| `iommu.passthrough=0 missing or overridden` | Kör `sudo omarchy boot rebuild` och starta om. |
| Ett `immutable` nyckelfel vid registrering | Din firmware kan ha rensat endast en nyckel. Om du sätter upp med nya nycklar använder du alternativet som rensar **alla** Secure Boot-nycklar. |
| `SecureBoot=0` efter omstart | Slå på **Secure Boot** i dina UEFI-inställningar. På ASUS-kort ställer du också in **OS Type** på **Windows UEFI Mode**. |
| Ett `extra signature`-fel | Ett annat verktyg, som `sbctl sign`, signerade om Omarchys uppstartsfiler. Kör `sudo omarchy boot secure status` och använd `sudo sbctl remove-file <path>` för varje sökväg som listas på `sbctl tracking`-raden. Om felet nämner kärnan installerar du om den med `sudo pacman -S linux-omarchy`. Om det nämner laddaren kör du `sudo pacman -S systemd-boot-omarchy-signed`. Kör sedan `sudo omarchy boot rebuild`. Använd inte `sbctl sign` på Omarchys filer. |
| Fabriksåterställning eller återställning av ögonblicksbild vägrar köras | [Stäng av Secure Boot](#turn-off-secure-boot) först. |
