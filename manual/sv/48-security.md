# Säkerhet

Omarchy tar säkerhet på största allvar. Detta är tänkt att vara ett operativsystem som du kan använda för att göra _riktigt arbete_ i _den verkliga världen_. Där att tappa bort en bärbar dator inte kan leda till en säkerhetskris. Så här gör vi:

1. *Fullständig diskkryptering är alltid på*: Detta är det viktigaste steget för att säkra det fysiska skyddet av din data. Om din dator tappas bort eller blir stulen är datan helt krypterad med standard-LUKS (Linux Unified Key Setup).
2. *Brandväggen är aktiverad som standard*: All inkommande trafik blockeras som standard, med några få undantag: port 53317 för [LocalSend](https://localsend.org/); DNS-frågor till datorns egen resolver på Docker-bryggadressen (172.17.0.1), accepterade från de privata adressintervallen som Docker ger sina containrar; och multicast DNS (port 5353), som låter skrivare och andra enheter i ditt nätverk hitta varandra och även meddelar din dators namn där. Utöver dessa behåller brandväggen UFW:s standardtillåtelser för ping, att hämta en adress från din router (DHCP) och UPnP-upptäckt. Till och med ssh är avstängt tills du slår på det via _Setup > Security > SSHD_, vilket auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar och först då öppnar port 22 (frekvensbegränsad mot brute force). Vi låser till och med ner Docker-åtkomst med hjälp av [ufw-docker](https://github.com/chaifeng/ufw-docker)-uppsättningen för att förhindra att dina containrar av misstag exponeras mot världen.
3. *Arch har alltid de senaste uppdateringarna*: Arch, den underliggande distributionen som Omarchy bygger på, är en rullande distribution. Det betyder att varje säkerhetsbrist som upptäcks och åtgärdas i något paket snabbt blir tillgänglig att installera med `omarchy-update`. På så sätt kör du alltid de senaste, säkraste versionerna av allt.
4. *Omarchy underhåller sina egna paket och sin egen spegel*: Omarchy förlitar sig som standard endast på paket från Archs egna core/extra/multilib-förråd (Arch Linux ARMs på ARM-maskiner) och sitt eget Omarchy Package Repository. Du kan installera programvara direkt från AUR, men basinstallationen gör det inte — endast några få valfria installationer, som webbläsarna från tredje part, hämtar från AUR.
5. *Cloudflare skyddar oss mot DDoS*: Omarchys distributionsinfrastruktur — ISO-filerna, Omarchy-paketen, Arch-spegeln — skyddas bakom Cloudflares formidabla DDoS-sköld och driftas på deras CDN. Detta ger superb tillgänglighet.

## Ändra dina lösenord

Du har två lösenord på en krypterad installation: det som låser upp enheten vid start, och det du loggar in och använder `sudo` med. Installationen gör dem till samma. _Update > Password_ i Omarchy-menyn ändrar båda på en gång, så att de förblir samma: den frågar efter det nuvarande enhetslösenordet, sedan det nya, ändrar enhetens och sätter sedan ditt inloggningslösenord så att det matchar. Utan enhetskryptering ändrar den bara ditt inloggningslösenord. Om en ändring avbryts, kör _Update > Password_ igen: den frågar efter lösenordet som låser upp enheten nu, slutför ändringen och sätter ditt inloggningslösenord till det. För att ändra lösenordet för en annan krypterad enhet, kör `omarchy-drive-password` i en terminal.

## Lämna vidare en maskin du redan har använt

Om du lämnar över din maskin till någon annan behöver du inte installera om den. Kör _Remove > Factory Reset_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt enhetskrypteringslösenord om du blir tillfrågad, och starta om. Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar du gjort sedan installationen, och rensar maskinens identitet — nätverksanslutningar, värdnycklar och allt. Det som kommer tillbaka är installationsguiden från första starten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, vilket också låser upp enheten om den är krypterad.

Det fungerar genom att återställa den grundsnapshot som installationsprogrammet tar, så det är endast tillgängligt på maskiner installerade från Omarchy ISO. Och på en enhet installerad utan kryptering, som äldre installationsprogram tillät, är en återställning radering snarare än en säker radering, så om datan var känslig, gör en färsk installation istället. Om du slog på Secure Boot, [stäng av det](#turn-off-secure-boot) före återställningen. En maskin som flyttades till systemd-boot för Secure Boot går tillbaka till sin ursprungliga bootloader, så dess nästa ägare sätter upp Secure Boot från början.

## sudo utan lösenord

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör en lång sträcka systemarbete åt dig. _Setup > Security > Passwordless Sudo_ frågar hur länge åtkomst ska tillåtas: **15 minuter**, **1 timme**, **1 dag** eller **Permanent**. En röd varningsikon visas bredvid de andra menyradsindikatorerna medan åtkomsten är aktiv. Klicka på den eller kör kommandot igen för att stänga av åtkomsten. Du kan också ange ditt eget antal minuter (från 1 till 1440) med `omarchy-sudo-passwordless 30`, eller använda `omarchy-sudo-passwordless permanent`.

Tidsbegränsad åtkomst upphör automatiskt, inklusive omedelbart efter att du återupptar från ett viloläge som passerade tidsgränsen. Att starta om datorn avslutar den i förtid. Permanent åtkomst överlever omstarter och förblir aktiverad tills du inaktiverar den.

Att uppdatera eller ta bort Omarchys inställningspaket avslutar varje tillfälligt beviljande innan dess utgångsstöd ändras. Om kommandot rapporterar ett auktoriserings- eller rensningsfel, lös det innan du försöker aktivera ett annat beviljande; ett fel betyder inte att lösenordslös åtkomst är inaktiv.

Var klarögd med detta: medan det är på kan allt som körs som din användare göra allt som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Inloggning utan lösenord

Vissa maskiner måste starta utan att någon är där för att skriva in disklösenordet: en fjärrmaskin, en hemserver eller en du har lämnat över till en agent. _Setup > Security > Passwordless Login_ lägger en nyckel som låser upp disken i boot-avbildningen, så att maskinen startar rakt till ditt skrivbord, för **Nästa start**, **Nästa 3 starter** eller **Alltid**. Att vakna från viloläge slutar också fråga efter ditt lösenord. Kör det igen för att stänga av det, vilket tar bort nyckeln från disken.

Medan det är på skyddar krypteringen inte längre maskinen mot någon som tar den: nyckeln följer med den. Slå bara på det så länge du behöver det.

## Secure Boot

Secure Boot gör att din dator kontrollerar att bootloadern och kärnan är signerade innan den startar dem. Vissa spel behöver det, som [Fortnite](26-gaming.md#fortnite). Det fungerar på de flesta Intel- och AMD-datorer. Det är inte tillgängligt på ARM-maskiner (RTX Spark-bärbara datorer, DGX Spark, Snapdragon-bärbara datorer, Raspberry Pi), Mac-datorer, Steam Deck eller HP ZBook Ultra G3a 16. ZBook behöver en lösning för viloläge som står i konflikt med Secure Boot.

### Innan du börjar

- Om du också använder Windows med BitLocker, [pausa BitLocker](#windows-and-bitlocker) innan du ändrar något i dina UEFI-inställningar.
- Kör `omarchy update` och starta om om det ber dig om det.
- I dina UEFI-inställningar, slå på **TPM 2.0** (ofta kallat Intel PTT eller AMD fTPM) och **IOMMU** (Intel VT-d eller AMD-Vi).
- Dina UEFI-inställningar måste låta dig rensa Secure Boot-nycklarna. Vissa bärbara datorer, som många Razer Blades, gör inte det, och kan ännu inte använda Secure Boot.
- Det enklaste sättet är _Setup > Security > Secure Boot_ i Omarchy-menyn (`Super + Space`), som guidar dig genom allt nedan och öppnas igen efter varje omstart. Om det menyalternativet inte finns där är Secure Boot inte tillgängligt på denna installation.
- Kör `omarchy-boot-backend` först. Om det står `limine` måste du använda menyn, eftersom den först flyttar din dator till systemd-boot, bootloadern som Secure Boot behöver. Det tar två omstarter och kan inte ångras. Flytten raderar dina äldre snapshots, och Windows kan försvinna från boot-menyn, så se till att din dators egen boot-meny kan starta Windows innan du börjar.
- Djupviloläge fungerar inte medan Secure Boot är på, och vissa äldre snapshots kan inte återställas.

### Slå på Secure Boot

1. Kontrollera om din dator är redo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Om den inte skriver ut något är du redo. Om den rapporterar ett problem, åtgärda det (se [Felsökning](#troubleshooting)) och kör kontrollen igen.

2. Om du redan har satt upp Omarchy Secure Boot och behållit dess nycklar, eller du hanterar dina nycklar med `sbctl`, hoppa till steg 3. Om du förlitar dig på andra anpassade Secure Boot-nycklar, stanna här och kontrollera med den som hanterar dessa nycklar. Att rensa dem kan hindra ett annat operativsystem från att starta. Starta annars om till dina UEFI-inställningar med `systemctl reboot --firmware-setup`, rensa alla Secure Boot-nycklar enligt tabellen nedan, spara sedan och avsluta.

3. Tillbaka i Omarchy, slå på Secure Boot och starta om:

   ```bash
   sudo omarchy boot secure enable
   ```

4. De flesta datorer slår på Secure Boot av sig själva efter detta. Om din inte gör det, slå på det i dina UEFI-inställningar. På ASUS-kort, sätt även **OS Type** till **Windows UEFI Mode**.

5. Kontrollera att det fungerar. Varje rad ska säga `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Om du pausade BitLocker, starta till Windows och [slå på det igen](#windows-and-bitlocker).

### Rensa Secure Boot-nycklar

Välj alternativet som rensar **alla** nycklar. Välj inte **Restore Factory Keys**, **Reset All Keys** eller **Reset BIOS Defaults**. Menynamn varierar mellan modeller, så kontrollera din dators manual om du inte kan hitta det.

| Märke | Var du hittar det |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktivera **Custom Mode**, sedan **Delete All Keys**. Lämna Custom Mode på. Om skärmen förblir svart vid start efteråt på en stationär dator med ett grafikkort, anslut skärmen till moderkortet istället. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. På vissa modeller rensar inte **Reset to Setup Mode** dem alla. |
| **ASUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, stäng av **Provision Factory Default Keys**, sedan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Reset to Setup Mode_. Svara nej om den erbjuder **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sätt **Secure Boot Mode** till **Custom**, sedan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, bekräfta sedan när du startar om. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lämna **Enforce Secure Boot** på. |

### Windows och BitLocker

Om du också använder Windows med BitLocker, spara din 48-siffriga återställningsnyckel någonstans annat än på denna dator. Innan du ändrar några UEFI-inställningar, öppna en terminal som administratör i Windows och kör:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

När du är redo att slå på BitLocker igen, starta Windows från din dators egen boot-meny och kör detta i en administratörsterminal.

```powershell
manage-bde -protectors -enable C:
```

### Stäng av Secure Boot

1. Om du använder Windows med BitLocker, [pausa det](#windows-and-bitlocker) först.
2. Starta om till dina UEFI-inställningar med `systemctl reboot --firmware-setup` och sätt **Secure Boot** till **Disabled**.
3. Tillbaka i Omarchy, kör:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Om du pausade BitLocker, starta till Windows och [slå på det igen](#windows-and-bitlocker).

### Felsökning

| Problem | Åtgärd |
|---|---|
| Kontrollen nämner DKMS-moduler | Secure Boot kan inte ladda drivrutiner som din dator byggde själv. Ta bort `-dkms`-paketet den namnger och dess kvarvarande mapp i `/var/lib/dkms`, eller ersätt det med Omarchys signerade version, som `linux-omarchy-nvidia-open` för `nvidia-open-dkms`. För Xbox-kontroller, kör `omarchy install gaming xbox-controllers`. Signerade drivrutiner kräver att `linux-omarchy` är din enda kärna, och att den inte hålls tillbaka från uppdateringar. |
| TPM 2.0 saknas | Slå på **TPM 2.0** (Intel PTT eller AMD fTPM) i dina UEFI-inställningar. Om det finns en inställning för PCR-bank, välj **SHA-256**. |
| IOMMU är inte tillgängligt | Slå på **Intel VT-d** eller **AMD-Vi** i dina UEFI-inställningar. |
| `iommu.passthrough=0 missing or overridden` | Kör `sudo omarchy-boot-rebuild` och starta om. |
| Ett `immutable`-nyckelfel under registrering | Din firmware kan ha rensat endast en nyckel. Om du sätter upp med nya nycklar, använd alternativet som rensar **alla** Secure Boot-nycklar. |
| `SecureBoot=0` efter omstart | Slå på **Secure Boot** i dina UEFI-inställningar. På ASUS-kort, sätt även **OS Type** till **Windows UEFI Mode**. |
| Ett `extra signature`-fel | Ett annat verktyg, som `sbctl sign`, signerade om Omarchys boot-filer. Kör `sudo omarchy boot secure status` och använd `sudo sbctl remove-file <path>` för varje sökväg som listas på `sbctl tracking`-raden. Om felet namnger kärnan, installera om den med `sudo pacman -S linux-omarchy`. Om det namnger bootloadern, kör `sudo pacman -S systemd-boot-omarchy-signed`. Kör sedan `sudo omarchy-boot-rebuild`. Använd inte `sbctl sign` på Omarchys filer. |
| Fabriksåterställning eller snapshot-återställning vägrar att köra | [Stäng av Secure Boot](#turn-off-secure-boot) först. |

## Signeringsnycklar

Den offentliga nyckeln för alla ISO-signaturer och Omarchy-repo-paket är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller också detta och kommer att användas för att rulla ut eventuella uppdateringar sömlöst.

Du kan hitta signaturen för varje ISO-utgåva genom att lägga till `.sig` till dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinautgåvans ISO-filer börjar med `omarchy-cn` istället, som `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
