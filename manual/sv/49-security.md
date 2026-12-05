# Säkerhet

Omarchy tar säkerhet på största allvar. Det här ska vara ett operativsystem som du kan använda för att göra _Verkligt Arbete_ i den _Verkliga Världen_, där en borttappad bärbar dator inte kan leda till en säkerhetskris. Direkt ur lådan, utan att du behöver ställa in någonting:

- **Den aktuella ISO-filen för Omarchy krypterar ditt system och dina filer.** Den använder LUKS, standardmetoden för diskkryptering i Linux. Ditt lösenord för disken skyddar dina filer om datorn tappas bort eller blir stulen. Äldre installationer kan ha installerats utan kryptering.
- **Brandväggen är påslagen.** All inkommande trafik blockeras, förutom det lilla som ett hemnätverk behöver. Se [brandväggen](#the-firewall).
- **Säkerhetsfixar kommer snabbt.** Arch, distributionen som Omarchy bygger på, är en rullande distribution, så en fix för en sårbarhet blir tillgänglig så snart den har paketerats. Kör `omarchy update` så har du den.
- **Din programvara kommer från en kort lista med källor.** Se [var din programvara kommer från](#where-your-software-comes-from).

Resten av det här kapitlet handlar om det du kan ändra: dina lösenord, när maskinen ber om dem, hur du lämnar över en maskin till någon annan, och Secure Boot. För inloggning med fingeravtryck och FIDO2, se [hårdvaruautentisering](38-hardware-authentication.md).

## Ändra dina lösenord

En krypterad installation har två lösenord: ett låser upp disken vid uppstart, det andra används för inloggning och `sudo`. Installationen gör dem likadana, och _Uppdatera > Lösenord_ i Omarchy-menyn (`Super + Space`) ändrar båda samtidigt, så att de förblir likadana. Den ber om det nuvarande lösenordet för disken, sedan det nya, ändrar diskens lösenord och ställer sedan in ditt inloggningslösenord så att det matchar.

- På en maskin utan diskkryptering ändrar den bara ditt inloggningslösenord.
- Om en ändring avbryts, kör _Uppdatera > Lösenord_ igen. Den ber om lösenordet som låser upp disken nu, slutför ändringen och ställer in ditt inloggningslösenord till det.
- För att ändra lösenordet för en annan krypterad disk, kör `omarchy drive password` i en terminal.

## sudo utan lösenord

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör ett långt systemarbete åt dig. _Konfigurera > Säkerhet > sudo utan lösenord_ frågar hur länge åtkomst ska tillåtas: **15 minuter**, **1 timme**, **1 dag** eller **Permanent**. En röd varningsikon visas bredvid de andra indikatorerna i den övre panelen medan åtkomsten är aktiv. Klicka på den eller kör kommandot igen för att stänga av åtkomsten. Du kan också ange ett eget antal minuter (från 1 till 1440) med `omarchy sudo passwordless 30`, eller använda `omarchy sudo passwordless permanent`.

Tidsbegränsad åtkomst upphör automatiskt, inklusive direkt efter att datorn har väckts från ett viloläge som passerade tidsgränsen. Att starta om datorn avslutar den i förtid. Permanent åtkomst överlever omstarter och förblir aktiverad tills du inaktiverar den.

En uppdatering av Omarchy kan avsluta tidsbegränsad åtkomst i förtid. Och om kommandot rapporterar ett fel med auktorisering eller rensning, lös det innan du försöker igen: ett fel betyder inte att åtkomst utan lösenord är avstängd.

Var klarsynt med det här: medan den är på kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Inloggning utan lösenord

Vissa maskiner måste starta utan att någon är där och skriver in disklösenordet: en fjärrmaskin, en hemserver eller en som du har lämnat över till en agent. _Konfigurera > Säkerhet > Inloggning utan lösenord_ lägger en nyckel som låser upp disken i uppstartsavbildningen, så att maskinen startar rakt till skrivbordet, för **Nästa uppstart**, **Nästa 3 uppstarter** eller **Alltid**. Att väcka datorn från viloläge slutar också att fråga efter ditt lösenord. Kör den igen för att stänga av den, vilket tar bort nyckeln från disken.

Medan den är på skyddar krypteringen inte längre maskinen mot någon som tar den: nyckeln följer med den. Slå bara på den så länge du behöver den. (För installationer av sådana maskiner utan övervakning, se [installationer utan övervakning](06-unattended-installs.md).)

## SSH-agent

Om din SSH-nyckel har en lösenfras blir du tillfrågad om den varje gång du kör `ssh` eller `git push`. En SSH-agent håller den upplåsta nyckeln åt dig, så att du bara skriver lösenfrasen en gång. Omarchy kör ingen från start, men det är ett steg att slå på den:

1. Välj _Konfigurera > Säkerhet > SSH-agent_ i Omarchy-menyn.
2. Logga ut och in igen, så att alla appar känner till den.

Första gången du använder en nyckel med en lösenfras ber en dialogruta om den, med möjlighet att komma ihåg den i din nyckelring så att du inte blir tillfrågad igen.

För att stänga av den, välj _Ta bort > Tjänster > SSH-agent_, och logga ut och in igen.

Om du använder 1Password för dina SSH-nycklar behöver du inte det här. 1Password har sin egen agent.

## Brandväggen

Brandväggen är påslagen som standard och blockerar all inkommande trafik, med några få undantag:

| Tillåtet in | Varför |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fildelning |
| Multicast DNS (port 5353) | Gör att skrivare och andra enheter i ditt nätverk kan hitta varandra. Den annonserar också din dators namn där. |
| Ping, DHCP och UPnP-sökning | UFW:s standardundantag, inklusive att få en adress från din router |
| DNS-frågor från Docker-containrar | Accepteras bara på Docker-bryggans adress (172.17.0.1), datorns egen resolver, från de privata adressintervall som Docker ger sina containrar |

Ytterligare två saker är låsta som du kanske förväntar dig ska vara öppna:

- **SSH är avstängt** tills du slår på det via _Konfigurera > Säkerhet > SSHD_, vilket auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar, och först då öppnar port 22 (begränsad i hastighet mot brute force).
- **Docker kan inte öppna portar mot världen av misstag.** Omarchy använder [ufw-docker](https://github.com/chaifeng/ufw-docker)-konfigurationen för att hindra att dina containrar exponeras.

## Var din programvara kommer från

Som standard förlitar sig Omarchy bara på paket från Archs egna förråd core/extra/multilib (Arch Linux ARM:s på ARM-maskiner) och sitt eget Omarchy Package Repository. Du kan installera programvara från AUR, men grundinstallationen gör det inte. Endast några få valfria installationer, som webbläsarna från tredje part, hämtar från AUR.

Omarchys distributionsinfrastruktur (ISO-filerna, Omarchy-paketen, Arch-spegeln) driftas på Cloudflares CDN, bakom dess DDoS-skydd, vilket håller den tillgänglig. Allt är signerat, se [signeringsnycklar](#signing-keys).

## Lämna över en maskin som du redan har använt

Om du lämnar över din maskin till någon annan behöver du inte installera om den. Kör _Ta bort > Fabriksåterställning_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt lösenord för diskkryptering om du blir tillfrågad, och starta om.

Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar som du har gjort sedan installationen, och rensar maskinens identitet: nätverksanslutningar, värdnycklar och allt. Det som startar upp igen är installationsguiden från första uppstarten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, vilket också låser upp disken om den är krypterad.

Tre saker att veta först:

- Den fungerar genom att återställa den grundläggande [ögonblicksbild](48-system-snapshots.md) som installationsprogrammet tar, så den är bara tillgänglig på maskiner som har installerats från Omarchy-ISO:n.
- Fabriksåterställning är inte en säker radering. På en okrypterad disk raderar den dina filer, och på en krypterad disk ändrar den lösenordet utan att kryptera om det som fanns där. Om datan var känslig, använd disktillverkarens procedur för säker radering innan du installerar om och lämnar över maskinen.
- Om du slog på Secure Boot, [stäng av det](#turn-off-secure-boot) före återställningen. En maskin som flyttades till systemd-boot för Secure Boot går tillbaka till sin ursprungliga starthanterare, så dess nästa ägare ställer in Secure Boot från början.

## Signeringsnycklar

Varje ISO-fil och paket från Omarchy är signerat, så du kan kontrollera att det du laddade ner är det som Omarchy publicerade. Den offentliga nyckeln för alla ISO-signaturer och paket i Omarchy-förrådet är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller den också, och är det sätt på vilket en framtida nyckeländring når din maskin.

Du kan hitta signaturen för en ISO-version genom att lägga till `.sig` till dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-filerna för Kina-utgåvan börjar med `omarchy-cn` istället, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot gör att din dator kontrollerar att starthanteraren (det lilla programmet som startar Omarchy) och kärnan är signerade innan den startar dem, så att ingenting som har manipulerats kan laddas vid uppstart. Du behöver det inte för vardagligt bruk, men vissa spel gör det, som [Fortnite](23-gaming.md#fortnite).

Det fungerar på de flesta Intel- och AMD-datorer, och på UEFI ARM64-maskiner med TPM 2.0, ARM SMMU, och den signerade ARM64-kärnan (`linux-omarchy-efi-signed`, till exempel stödda Snapdragon-datorer). Det är inte tillgängligt på Mac-datorer, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, eller ARM-maskiner utan TPM 2.0 eller hantering av UEFI Secure Boot-nycklar. ZBook behöver en lösning för viloläge som står i konflikt med Secure Boot.

Det enklaste sättet att ställa in det är _Konfigurera > Säkerhet > Secure Boot_ i Omarchy-menyn (`Super + Space`), som guidar dig genom allt nedan och öppnas igen efter varje omstart. Om det menyalternativet inte finns där är Secure Boot inte tillgängligt på den här installationen. Stegen nedan är samma sak gjorda för hand.

Flera steg sker i dina UEFI-inställningar, skärmen för firmwareinställningar som brukade kallas BIOS. `systemctl reboot --firmware-setup` startar om rakt in i den.

### Innan du börjar

Vet vad du ger upp:

- Djupviloläge fungerar inte medan Secure Boot är påslaget.
- Vissa äldre ögonblicksbilder kan inte återställas.

Kontrollera sedan var och en av dessa:

- **Windows med BitLocker?** [Pausa BitLocker](#windows-and-bitlocker) innan du ändrar någonting i dina UEFI-inställningar.
- **Uppdaterad?** Kör `omarchy update` och starta om om den ber dig om det.
- **TPM 2.0 och IOMMU påslagna?** I dina UEFI-inställningar, slå på **TPM 2.0**, säkerhetschippet i din dator (kallas ofta Intel PTT eller AMD fTPM), och **IOMMU**, som avgränsar vad enheter kan nå i minnet (Intel VT-d eller AMD-Vi).
- **Kan du rensa Secure Boot-nycklarna?** Dina UEFI-inställningar måste tillåta det. Vissa bärbara datorer, som många Razer Blades, gör det inte, och kan ännu inte använda Secure Boot.
- **Vilken starthanterare?** Kör `omarchy boot backend`. Om den säger `limine` måste du använda menyn istället för stegen nedan, eftersom den först flyttar din dator till systemd-boot, starthanteraren som Secure Boot behöver. Det tar två omstarter och kan inte ångras. Flytten raderar dina äldre ögonblicksbilder, och Windows kan försvinna från startmenyn, så se till att datorns egen startmeny kan starta Windows innan du börjar.

### Slå på Secure Boot

1. Kontrollera om din dator är redo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Om den inte skriver ut någonting är du redo. Om den rapporterar ett problem, åtgärda det (se [Felsökning](#troubleshooting)) och kör kontrollen igen.

2. Om du redan har ställt in Omarchy Secure Boot och behållit dess nycklar, eller om du hanterar dina nycklar med `sbctl`, hoppa till steg 3. Om du förlitar dig på andra anpassade Secure Boot-nycklar, stanna här och kontrollera med den som hanterar de nycklarna. Att rensa dem kan hindra ett annat operativsystem från att starta. Annars starta om till dina UEFI-inställningar med `systemctl reboot --firmware-setup`, rensa alla Secure Boot-nycklar som visas i tabellen nedan, spara sedan och avsluta.

3. Tillbaka i Omarchy, registrera Secure Boot-nycklarna:

   ```bash
   sudo omarchy boot secure enable
   ```

   På Snapdragon X2 HP OmniBook Ultra 14, starta om rakt till UEFI-inställningarna med `systemctl reboot --firmware-setup` och ställ in **Secure Boot** på **Enabled** innan du startar Omarchy. Vid den första uppstarten direkt efter **Clear All Secure Boot Keys** kan HP-firmware radera nyligen registrerade nycklar en gång (även när du går in i UEFI direkt); om UEFI fortfarande visar **Platform Key: Not Enrolled**, avsluta utan att spara, registrera en gång till, aktivera sedan **Secure Boot** i UEFI. På andra modeller, starta om som vanligt.

4. De flesta datorer slår på Secure Boot av sig själva efter detta. Om din inte gör det, slå på det i dina UEFI-inställningar. På ASUS-moderkort, ställ också in **OS Type** på **Windows UEFI Mode**.

5. Kontrollera att det fungerar. Varje rad ska säga `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Om du pausade BitLocker, starta Windows och [slå på det igen](#windows-and-bitlocker).

### Rensa Secure Boot-nycklar

Välj alternativet som rensar **alla** nycklar. Välj inte **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menynamn varierar mellan modeller, så kontrollera datorns manual om du inte kan hitta det.

| Märke | Var du hittar det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivera **Custom Mode**, sedan **Delete All Keys**. Lämna Custom Mode påslaget. Om skärmen förblir svart vid start efteråt på en stationär dator med ett grafikkort, anslut skärmen till moderkortet istället. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På vissa modeller rensar **Reset to Setup Mode** inte alla. |
| **ASUS** | _Boot > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, stäng av **Provision Factory Default Keys**, sedan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, sedan _Key Management > Reset to Setup Mode_. Svara nej om den erbjuder **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eller _Boot Options_ på OmniBook): **Clear All Secure Boot Keys**, bekräfta sedan när du startar om. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lämna **Enforce Secure Boot** påslaget. |

### Windows och BitLocker

BitLocker är Windows diskkryptering, och den kan kräva sin återställningsnyckel när uppstartskonfigurationen ändras. Så om du också använder Windows med BitLocker, pausa den medan du ställer in Secure Boot. (Att pausa räcker här. Att installera Omarchy bredvid Windows är annorlunda: för det måste BitLocker [stängas av helt](04-dual-boot-install.md#bitlocker).)

Spara först din återställningsnyckel med 48 siffror någon annanstans än på den här datorn. Öppna sedan, innan du ändrar några UEFI-inställningar, en terminal som administratör i Windows och kör:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

När du är redo att slå på BitLocker igen, starta Windows från datorns egen startmeny och kör detta i en administratörsterminal.

```powershell
manage-bde -protectors -enable C:
```

### Stäng av Secure Boot

1. Om du använder Windows med BitLocker, [pausa det](#windows-and-bitlocker) först.
2. Starta om till dina UEFI-inställningar med `systemctl reboot --firmware-setup` och ställ in **Secure Boot** på **Disabled**.
3. Tillbaka i Omarchy, kör:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Om du pausade BitLocker, starta Windows och [slå på det igen](#windows-and-bitlocker).

### Felsökning

| Problem | Åtgärd |
|---|---|
| Kontrollen nämner DKMS-moduler | DKMS-moduler är drivrutiner som din dator har byggt själv, och Secure Boot kan inte ladda dem. Ta bort `-dkms`-paketet som den nämner och dess överblivna mapp i `/var/lib/dkms`, eller ersätt det med Omarchys signerade version, till exempel `linux-omarchy-nvidia-open` för `nvidia-open-dkms`. För Xbox-kontroller, kör `omarchy install gaming xbox-controllers`. Signerade drivrutiner kräver att `linux-omarchy` är din enda kärna, och att den inte hålls tillbaka från uppdateringar. |
| TPM 2.0 saknas | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i dina UEFI-inställningar. Om det finns en inställning för PCR-bank, välj **SHA-256**. |
| IOMMU är inte tillgängligt | Slå på **Intel VT-d** eller **AMD-Vi** i dina UEFI-inställningar. |
| `iommu.passthrough=0 missing or overridden` | Kör `sudo omarchy boot rebuild` och starta om. |
| Ett `immutable`-nyckelfel vid registrering | Din firmware kan ha rensat endast en nyckel. Om du ställer in med nya nycklar, använd alternativet som rensar **alla** Secure Boot-nycklar. |
| `SecureBoot=0` efter omstart | Slå på **Secure Boot** i dina UEFI-inställningar. På ASUS-moderkort, ställ också in **OS Type** på **Windows UEFI Mode**. |
| Ett `extra signature`-fel | Ett annat verktyg, till exempel `sbctl sign`, har signerat Omarchys startfiler på nytt. Kör `sudo omarchy boot secure status` och använd `sudo sbctl remove-file <path>` för varje sökväg som listas på raden `sbctl tracking`. Om felet nämner kärnan, installera om den med `sudo pacman -S linux-omarchy`. Om det nämner laddaren, kör `sudo pacman -S systemd-boot-omarchy-signed`. Kör sedan `sudo omarchy boot rebuild`. Använd inte `sbctl sign` på Omarchys filer. |
| Fabriksåterställning eller återställning av ögonblicksbild vägrar att köra | [Stäng av Secure Boot](#turn-off-secure-boot) först. |
