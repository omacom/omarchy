# Säkerhet

Omarchy tar säkerhet på största allvar. Det här ska vara ett operativsystem som du kan använda för att göra _Riktigt Arbete_ i _Den Verkliga Världen_. Där en förlorad bärbar dator inte kan leda till en säkerhetskris. Så här gör vi:

1. *Kryptering av hela disken är alltid på*: Det här är det viktigaste steget för att skydda dina data fysiskt. Om din dator tappas bort eller blir stulen är data helt krypterad med standard-LUKS (Linux Unified Key Setup).
2. *Brandväggen är aktiverad som standard*: All inkommande trafik blockeras som standard, med några få undantag: port 53317 för [LocalSend](https://localsend.org/); DNS-frågor till datorns egen resolver på Docker-bryggans adress (172.17.0.1), som accepteras från de privata adressintervall som Docker ger sina containrar; och multicast-DNS (port 5353), som låter skrivare och andra enheter på ditt nätverk hitta varandra och även tillkännager din dators namn där. Utöver dessa behåller brandväggen UFW:s standardtillåtelser för ping, att få en adress från din router (DHCP) och UPnP-upptäckt. Även ssh är avstängt tills du slår på det via _Konfiguration > Säkerhet > SSHD_, som auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar och först därefter öppnar port 22 (hastighetsbegränsad mot brute force). Vi låser till och med ner Docker-åtkomst med [ufw-docker](https://github.com/chaifeng/ufw-docker)-konfigurationen för att förhindra att dina containrar av misstag exponeras mot världen.
3. *Arch har alltid de senaste uppdateringarna*: Arch, den underliggande distributionen som Omarchy bygger på, är en rullande distribution. Det betyder att varje säkerhetssårbarhet som upptäcks och åtgärdas i något paket snabbt finns tillgänglig att installera med `omarchy-update`. På så sätt kör du alltid de senaste, säkraste versionerna av allt.
4. *Omarchy underhåller sina egna paket och sin egen spegel*: Omarchy förlitar sig som standard bara på paket från Archs egna core/extra/multilib-repositorier (Arch Linux ARM:s på ARM-maskiner) och sitt eget Omarchy Package Repository. Du kan installera programvara direkt från AUR, men basinstallationen gör det inte — endast ett fåtal valfria installationer, som webbläsarna från tredje part, hämtar från AUR.
5. *Cloudflare skyddar oss mot DDoS*: Omarchys distributionsinfrastruktur — ISO-filerna, Omarchy-paketen, Arch-spegeln — skyddas bakom Cloudflares formidabla DDoS-sköld och hostas på deras CDN. Det ger suverän tillgänglighet.

## Ändra dina lösenord

Du har två lösenord på en krypterad installation: det som låser upp disken vid start och det du loggar in och använder `sudo` med. Konfigurationen gör dem till samma. _Uppdatering > Lösenord_ i Omarchy-menyn ändrar båda på en gång, så de förblir samma: den ber om det nuvarande disklösenordet, sedan det nya, ändrar diskens och sätter sedan ditt inloggningslösenord så att det matchar. Utan diskkryptering ändrar den bara ditt inloggningslösenord. Om en ändring avbryts kör du _Uppdatering > Lösenord_ igen: den ber om lösenordet som låser upp disken nu, slutför ändringen och sätter ditt inloggningslösenord till det. För att ändra lösenordet för en annan krypterad disk kör du `omarchy-drive-password` i en terminal.

## Lämna vidare en dator du redan har använt

Om du lämnar över din dator till någon annan behöver du inte installera om den. Kör _Ta bort > Fabriksåterställning_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt diskkrypteringslösenord om du blir tillfrågad och starta om. Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar du har gjort sedan installationen och rensar datorns identitet — nätverksanslutningar, värdnycklar och allt. Det som startar upp igen är konfigurationsguiden från första starten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, som också låser upp disken om den är krypterad.

Det fungerar genom att återställa baslinjeögonblicksbilden som installeraren tar, så det är bara tillgängligt på datorer som installerats från Omarchy-ISO:n. Och på en disk som installerats utan kryptering, som äldre installerare tillät, är en återställning radering snarare än säker radering, så om data var känslig ska du göra en nyinstallation i stället.

## Lösenordsfri sudo

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör ett långt stycke systemarbete åt dig. _Konfiguration > Säkerhet > Lösenordsfri sudo_ frågar hur länge åtkomst ska tillåtas: **15 minuter**, **1 timme**, **1 dag** eller **Permanent**. En röd varningsikon visas bredvid de andra indikatorerna i menyraden medan åtkomsten är aktiv. Klicka på den eller kör kommandot igen för att stänga av åtkomsten. Du kan också ange ditt eget antal minuter (från 1 till 1440) med `omarchy-sudo-passwordless 30`, eller använda `omarchy-sudo-passwordless permanent`.

Tidsbegränsad åtkomst upphör automatiskt, inklusive omedelbart efter att datorn återupptagits från ett viloläge som passerade tidsgränsen. Att starta om datorn avslutar den i förtid. Permanent åtkomst överlever omstarter och förblir aktiverad tills du inaktiverar den.

Att uppdatera eller ta bort Omarchys inställningspaket avslutar varje tillfällig tilldelning innan dess stöd för utgång ändras. Om kommandot rapporterar ett auktoriserings- eller upprensningsfel ska du lösa det innan du försöker aktivera en annan tilldelning; ett fel betyder inte att lösenordsfri åtkomst är inaktiv.

Var klarsynt med det här: medan det är på kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Lösenordsfri inloggning

Vissa datorer måste starta utan att någon är där för att skriva disklösenordet: en fjärrdator, en hemserver eller en som du har lämnat till en agent. _Konfiguration > Säkerhet > Lösenordsfri inloggning_ lägger en nyckel som låser upp disken i startavbildningen, så datorn startar rakt till ditt skrivbord, för **Nästa start**, **Nästa 3 starter** eller **Alltid**. Att vakna från viloläge slutar också fråga efter ditt lösenord. Kör den igen för att stänga av den, vilket tar bort nyckeln från disken.

Medan den är på skyddar krypteringen inte längre datorn mot någon som tar den: nyckeln följer med den. Slå bara på den så länge du behöver den.

## Secure Boot

Secure Boot får din dator att kontrollera att bootloadern och kerneln är signerade innan den startar dem. Vissa spel behöver det, som [Fortnite](26-gaming.md#fortnite). Det fungerar på de flesta Intel- och AMD-datorer. Mac-datorer, Steam Deck och HP ZBook Ultra G3a 16 är undantagna. ZBook behöver en kringgång för viloläge som står i konflikt med Secure Boot.

### Innan du börjar

- Om du också använder Windows med BitLocker, [stäng av BitLocker tillfälligt](#windows-and-bitlocker) innan du ändrar något i dina UEFI-inställningar.
- Kör `omarchy update` och starta om om den ber dig om det.
- I dina UEFI-inställningar slår du på **TPM 2.0** (ofta kallat Intel PTT eller AMD fTPM) och **IOMMU** (Intel VT-d eller AMD-Vi).
- Dina UEFI-inställningar måste låta dig rensa Secure Boot-nycklarna. Vissa bärbara datorer, som många Razer Blades, gör inte det och kan inte använda Secure Boot ännu.
- Kör `omarchy-boot-backend`. Om den säger `limine` använder du _Konfiguration > Säkerhet > Secure Boot_ i Omarchy-menyn (`Super + Space`) i stället för stegen nedan. Den flyttar först din dator till systemd-boot, bootloadern som Secure Boot behöver, vilket tar två omstarter och inte kan ångras, och går sedan igenom hur du slår på Secure Boot med dig. Flytten raderar dina äldre ögonblicksbilder, och Windows kan försvinna från startmenyn, så se till att datorns egen startmeny kan starta Windows innan du börjar. Om det menyalternativet inte finns där är Secure Boot inte tillgängligt på den här installationen.
- Hibernation fungerar inte medan Secure Boot är på, och vissa äldre ögonblicksbilder kan inte återställas.

### Slå på Secure Boot

1. Kontrollera om din dator är redo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Om den inte skriver ut något är du redo. Om den rapporterar ett problem åtgärdar du det (se [Felsökning](#troubleshooting)) och kör kontrollen igen.

2. Om du redan har konfigurerat Omarchy Secure Boot och behållit dess nycklar, eller om du hanterar dina nycklar med `sbctl`, hoppar du till steg 3. Om du förlitar dig på andra anpassade Secure Boot-nycklar stannar du här och kontrollerar med den som hanterar de nycklarna. Att rensa dem kan hindra ett annat operativsystem från att starta. Annars startar du om till dina UEFI-inställningar med `systemctl reboot --firmware-setup`, rensar alla Secure Boot-nycklar som visas i tabellen nedan och sparar sedan och avslutar.

3. Tillbaka i Omarchy slår du på Secure Boot och startar om:

   ```bash
   sudo omarchy boot secure enable
   ```

4. De flesta datorer slår på Secure Boot av sig själva efter detta. Om din inte gör det slår du på det i dina UEFI-inställningar. På ASUS-kort ställer du också in **OS Type** på **Windows UEFI Mode**.

5. Kontrollera att det fungerar. Varje rad ska säga `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Om du stängde av BitLocker tillfälligt startar du Windows och [slår på det igen](#windows-and-bitlocker).

### Rensa Secure Boot-nycklar

Välj alternativet som rensar **alla** nycklar. Välj inte **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menynamn varierar mellan modeller, så kontrollera datorns manual om du inte kan hitta det.

| Märke | Var du hittar det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivera **Custom Mode**, sedan **Delete All Keys**. Lämna Custom Mode på. Om skärmen förblir svart vid start efteråt på en stationär dator med ett grafikkort ansluter du bildskärmen till moderkortet i stället. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På vissa modeller rensar inte **Reset to Setup Mode** alla. |
| **ASUS** | _Boot > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, stäng av **Provision Factory Default Keys**, sedan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, sedan _Key Management > Reset to Setup Mode_. Svara nej om den erbjuder **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ställ in **Secure Boot Mode** på **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, bekräfta sedan när du startar om. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lämna **Enforce Secure Boot** på. |

### Windows och BitLocker

Om du också använder Windows med BitLocker sparar du din 48-siffriga återställningsnyckel någon annanstans än på den här datorn. Innan du ändrar några UEFI-inställningar öppnar du en terminal som administratör i Windows och kör:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

När du är redo att slå på BitLocker igen startar du Windows från datorns egen startmeny och kör detta i en administratörsterminal.

```powershell
manage-bde -protectors -enable C:
```

### Stäng av Secure Boot

1. Om du använder Windows med BitLocker [stänger du av det tillfälligt](#windows-and-bitlocker) först.
2. Starta om till dina UEFI-inställningar med `systemctl reboot --firmware-setup` och ställ in **Secure Boot** på **Disabled**.
3. Tillbaka i Omarchy kör du:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Om du stängde av BitLocker tillfälligt startar du Windows och [slår på det igen](#windows-and-bitlocker).

### Felsökning

| Problem | Åtgärd |
|---|---|
| Kontrollen nämner DKMS-moduler | Secure Boot kan inte ladda drivrutiner som din dator byggde själv. Ta bort `-dkms`-paketet som den nämner och dess överblivna mapp i `/var/lib/dkms`, eller ersätt det med Omarchys signerade version, som `linux-omarchy-nvidia-open` för `nvidia-open-dkms`. För Xbox-kontroller kör du `omarchy install gaming xbox-controllers`. Signerade drivrutiner kräver att `linux-omarchy` är din enda kernel och inte hålls tillbaka från uppdateringar. |
| TPM 2.0 saknas | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i dina UEFI-inställningar. Om det finns en inställning för PCR-bank väljer du **SHA-256**. |
| IOMMU är inte tillgänglig | Slå på **Intel VT-d** eller **AMD-Vi** i dina UEFI-inställningar. |
| `iommu.passthrough=0 missing or overridden` | Kör `sudo omarchy-boot-rebuild` och starta om. |
| Ett `immutable`-nyckelfel under registrering | Din firmware kan ha rensat bara en nyckel. Om du konfigurerar med nya nycklar använder du alternativet som rensar **alla** Secure Boot-nycklar. |
| `SecureBoot=0` efter omstart | Slå på **Secure Boot** i dina UEFI-inställningar. På ASUS-kort ställer du också in **OS Type** på **Windows UEFI Mode**. |
| Ett `extra signature`-fel | Ett annat verktyg, som `sbctl sign`, signerade Omarchys startfiler på nytt. Kör `sudo omarchy boot secure status` och använd `sudo sbctl remove-file <path>` för varje sökväg som listas på raden `sbctl tracking`. Om felet nämner kerneln installerar du om den med `sudo pacman -S linux-omarchy`. Om det nämner loadern kör du `sudo pacman -S systemd-boot-omarchy-signed`. Kör sedan `sudo omarchy-boot-rebuild`. Använd inte `sbctl sign` på Omarchys filer. |
| Fabriksåterställning eller återställning av ögonblicksbild vägrar köra | [Stäng av Secure Boot](#turn-off-secure-boot) först. |

## Signeringsnycklar

Den publika nyckeln för alla ISO-signaturer och Omarchy-repo-paket är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller också denna och kommer att användas för att rulla ut eventuella uppdateringar sömlöst.

Du kan hitta signaturen för varje ISO-utgåva genom att lägga till `.sig` till dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
