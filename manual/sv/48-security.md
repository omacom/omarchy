# Säkerhet

Omarchy tar säkerhet på största allvar. Detta är avsett att vara ett operativsystem som du kan använda för att göra _Real Work_ i _Real World_. Där att tappa bort en bärbar dator inte kan leda till en säkerhetskris. Så här gör vi:

1. *Fulldiskkryptering är alltid på*: Detta är det viktigaste steget för att säkra det fysiska skyddet av din data. Om din dator tappas bort eller blir stulen är datan helt krypterad med standard-LUKS (Linux Unified Key Setup).
2. *Brandväggen är aktiverad som standard*: All inkommande trafik blockeras som standard, med några få undantag: port 53317 för [LocalSend](https://localsend.org/); DNS-frågor till datorns egen resolver på Docker-bryggans adress (172.17.0.1), accepterade från de privata adressintervallen Docker ger sina containrar; och multicast DNS (port 5353), som låter skrivare och andra enheter på ditt nätverk hitta varandra och även annonserar din dators namn där. Utöver dem behåller brandväggen UFW:s standardundantag för ping, att få en adress från din router (DHCP) och UPnP-upptäckt. Till och med ssh är avstängt tills du slår på det via _Setup > Security > SSHD_, vilket auktoriserar din SSH-nyckel, stänger av lösenordsinloggningar och först då öppnar port 22 (hastighetsbegränsad mot brute force). Vi låser till och med ner Docker-åtkomst med [ufw-docker](https://github.com/chaifeng/ufw-docker)-konfigurationen för att förhindra att dina containrar av misstag exponeras mot världen.
3. *Arch har alltid de senaste uppdateringarna*: Arch, den underliggande distron som Omarchy är byggd på, är en rullande distribution. Det betyder att alla säkerhetssårbarheter som upptäcks och åtgärdas i något paket snabbt blir tillgängliga för installation med `omarchy-update`. På så sätt kör du alltid de senaste, säkraste versionerna av allt.
4. *Omarchy underhåller sina egna paket och sin egen spegel*: Omarchy förlitar sig som standard endast på paket från Archs egna core/extra/multilib-repositorier (Arch Linux ARMs på ARM-maskiner) och sitt eget Omarchy Package Repository. Du kan installera programvara direkt från AUR, men basinstallationen gör det inte — endast några få valfria installationer, som tredjepartswebbläsarna, hämtar från AUR.
5. *Cloudflare skyddar oss från DDoS*: Omarchys distributionsinfrastruktur — ISO-filerna, Omarchy-paketen, Arch-spegeln — skyddas bakom Cloudflares formidabla DDoS-sköld och driftas på deras CDN. Det ger suverän tillgänglighet.

## Ändra dina lösenord

Du har två lösenord på en krypterad installation: det som låser upp disken vid start, och det som du loggar in och `sudo` med. Installationen gör dem till samma. _Update > Password_ i Omarchy-menyn ändrar båda samtidigt, så de förblir samma: den frågar efter det aktuella disklösenordet, sedan det nya, ändrar diskens och sätter sedan ditt inloggningslösenord så att det matchar. Utan diskkryptering ändrar den bara ditt inloggningslösenord. Om en ändring avbryts, kör _Update > Password_ igen: den frågar efter lösenordet som låser upp disken nu, slutför ändringen och sätter ditt inloggningslösenord till det. För att ändra lösenordet för en annan krypterad disk, kör `omarchy-drive-password` i en terminal.

## Lämna vidare en maskin du redan har använt

Om du lämnar över din maskin till någon annan behöver du inte installera om den. Kör _Remove > Factory Reset_ i Omarchy-menyn, skriv `reset` för att bekräfta, ange ditt diskkrypteringslösenord om du blir tillfrågad och starta om. Det raderar varje användarkonto och allt i `/home`, kastar bort alla paket och systemändringar du gjort sedan installationen och rensar maskinens identitet — nätverksanslutningar, värdnycklar och allt. Det som kommer upp igen är installationsguiden från första starten, redo för sin nya ägare att ange sitt eget namn och ett lösenord, som även låser upp disken om den är krypterad.

Det fungerar genom att återställa baslinjeögonblicksbilden som installeraren tar, så det är endast tillgängligt på maskiner installerade från Omarchy ISO. Och på en disk installerad utan kryptering, som äldre installerare tillät, är en återställning radering snarare än en säker radering, så om datan var känslig, gör en nyinstallation i stället.

## Lösenordsfri sudo

Ibland vill du att `sudo` ska sluta fråga, oftast när en AI-agent gör ett långt stycke systemarbete åt dig. _Setup > Security > Passwordless Sudo_ frågar hur länge åtkomst ska tillåtas: **15 minuter**, **1 timme**, **1 dag** eller **Permanent**. En röd varningsikon visas bredvid de andra indikatorerna i menyraden medan åtkomst är aktiv. Klicka på den eller kör kommandot igen för att stänga av åtkomsten. Du kan också ange ditt eget antal minuter (från 1 till 1440) med `omarchy-sudo-passwordless 30`, eller använda `omarchy-sudo-passwordless permanent`.

Tidsbegränsad åtkomst upphör automatiskt, inklusive omedelbart efter att ha återupptagits från ett viloläge som passerade tidsgränsen. Att starta om datorn avslutar den i förtid. Permanent åtkomst överlever omstarter och förblir aktiverad tills du inaktiverar den.

Att uppdatera eller ta bort Omarchys inställningspaket avslutar alla tillfälliga beviljanden innan dess stöd för utgång ändras. Om kommandot rapporterar ett auktoriserings- eller rensningsfel, åtgärda det innan du försöker aktivera ett annat beviljande; ett fel betyder inte att lösenordsfri åtkomst är inaktiv.

Var klarsynt med det här: medan det är på kan allt som körs som din användare göra vad som helst som root utan att bli tillfrågat. Det är hela poängen, och det är också hela risken.

## Lösenordsfri inloggning

Vissa maskiner måste starta utan att någon är där för att skriva disklösenordet: en fjärrmaskin, en hemserver eller en du har lämnat över till en agent. _Setup > Security > Passwordless Login_ lägger en nyckel som låser upp disken i startavbildningen, så maskinen startar direkt till ditt skrivbord, för **Nästa start**, **Nästa 3 starter** eller **Alltid**. Att vakna från viloläge slutar också fråga efter ditt lösenord. Kör det igen för att stänga av det, vilket tar bort nyckeln från disken.

Medan det är på skyddar krypteringen inte längre maskinen mot någon som tar den: nyckeln följer med den. Slå bara på det så länge du behöver det.

## Secure Boot

Omarchy erbjuder opt-in UEFI Secure Boot på x86_64 med Omarchy-signerade starthanterare och kärnor. Du genererar, lagrar eller roterar inte kärnsigneringsnycklar på din maskin: Omarchy signerar starthanteraren och kärnan centralt, och `omarchy-boot-secure` registrerar Omarchys offentliga Root CA tillsammans med Microsofts nycklar.

Innan du aktiverar Secure Boot, bekräfta att din maskin uppfyller dessa krav:

- **x86_64 UEFI-firmware** med **TPM 2.0** och **hårdvaru-IOMMU** (Intel VT-d eller AMD-Vi) aktiverat i UEFI-inställningarna. BIOS/legacy-start, Intel- och T2-Macar, Steam Deck, HP ZBook Ultra G3a 16 och ARM (`aarch64`) stöds inte i dag.
- **`systemd-boot` aktiv:** kontrollera med `omarchy-boot-backend`. Om din maskin använder Limine, växla först med _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), vilket kräver två lyckade starter för att slutföras, och bekräfta `Switch: active` med `omarchy-boot-switch status`. Att växla tar bort Limine-ögonblicksbilder och kan ta bort andra OS-poster från startmenyn.
- **Inga aktiva DKMS-moduler:** under kernel lockdown kan lokalt byggda osignerade DKMS-moduler inte laddas. Ta bort alla `*-dkms`-paket och kvarvarande träd under `/var/lib/dkms`, eller växla till förbyggda Omarchy-drivrutinspaket (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (eller befintliga `sbctl`-nycklar):** din firmware måste låta dig rensa Secure Boot-nycklar till Setup Mode så att `omarchy-boot-secure` kan registrera Omarchys Root CA. Bärbara datorer vars firmware döljer hantering av Secure Boot-nycklar (som många Razer Blade-modeller) kan inte registrera anpassade CA:er förrän Omarchy levererar en Microsoft-signerad shim.
- **Avvägning med viloläge:** kernel lockdown blockerar återupptagande av overifierade vilolägesavbildningar, så viloläge är inte tillgängligt medan Secure Boot är aktiverat.

### Aktivera Secure Boot

1. Kör `omarchy update` och starta om om en ny kärna installerades.

2. Installera installationsverktyget och kontrollera din maskin innan du rör UEFI-inställningar:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Om du dubbelstartar Windows med **BitLocker**, pausa BitLocker i en upphöjd Windows PowerShell **innan** du ändrar några Secure Boot-nycklar eller inställningar (inklusive nyckeluppdateringar i User Mode), och ha din 48-siffriga BitLocker-återställningsnyckel till hands:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Gå in i UEFI Setup Mode (ett engångssteg i BIOS).** Hoppa över detta steg om du redan hanterar nycklar med `sbctl` i User Mode eller om Omarchys Root CA redan är registrerad. Säkerhetskopiera alla anpassade nycklar du vill behålla, starta om till UEFI-inställningar med `systemctl reboot --firmware-setup`, och rensa **alla** Secure Boot-nycklar (välj inte _Restore Factory Keys_, Dells _Reset All Keys_ eller _Reset BIOS Defaults_):

   | Firmware / Tillverkare | Var du går in i Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (behåll _Enforce Secure Boot_ aktiverat). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Lämna _Custom Mode_ aktiverat och undvik _Reset All Keys_. På Dell XPS-stationära datorer med diskreta GPU:er (som XPS 8950/8960), växla skärmen till den integrerade skärmutgången om POST blir blank efter att nycklar raderats. |
   | **ThinkPad / Lenovo** | Använd det modellspecifika alternativet under _Security > Secure Boot_ som rensar **alla** Secure Boot-nycklar. Att bara rensa `PK` kan lämna `KEK` och `db` oföränderliga. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, stationära datorer)** | _Security_ eller _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (eller _Delete all Secure Boot variables_). |

5. Starta tillbaka in i Omarchy och aktivera Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Starta om. Många kort slår på Secure Boot automatiskt efter registrering; om ditt lämnar det avstängt, öppna UEFI-inställningar och sätt **Secure Boot** till **Enabled**. Efter att ha startat tillbaka in i Omarchy, verifiera att alla 14 kontroller passerar:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Om du dubbelstartar Windows, starta Windows via din firmware-startmeny för att bekräfta att det startar rent. Om BitLocker pausades i steg 3, verifiera att `Confirm-SecureBootUEFI` returnerar `True` i en upphöjd PowerShell och återuppta BitLocker så att det förseglas igen mot den uppdaterade Secure Boot-databasen:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Kör aldrig `sbctl sign` på Omarchys kärna eller `systemd-boot` — båda levereras försignerade av Omarchy, och `omarchy-boot-secure` avvisar lokalt omsignerade kopior.

### Inaktivera Secure Boot

1. Om du dubbelstartar Windows med BitLocker, pausa BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) innan du ändrar UEFI Secure Boot-inställningar eller återställer fabriksnycklar.
2. Starta om till UEFI-firmwareinställningar och sätt **Secure Boot** till **Disabled**.
3. Starta tillbaka in i Omarchy och kör:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` vägrar medan firmware fortfarande rapporterar Secure Boot aktiverat så att du inte av misstag kan lämna din maskin ostartbar. När det är inaktiverat kan du valfritt återställa fabriksnycklar i BIOS och sedan starta Windows för att återuppta BitLocker.

### Felsökning

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Ta bort det listade `*-dkms`-paketet och kvarvarande katalog under `/var/lib/dkms`, eller växla till ett förbyggt signerat paket som `linux-omarchy-nvidia-open` eller `linux-omarchy-nvidia-580xx`, kör sedan `sudo omarchy-boot-secure --check` igen.
- **`File is immutable: .../KEK-...` or `db-...`:** Endast `PK` rensades. Använd firmwarealternativet som rensar **alla** Secure Boot-nycklar, starta om och försök igen med `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` or `Signed systemd-boot loader has an extra signature`:** Avregistrera den rapporterade sökvägen med `sudo sbctl remove-file <path>`, installera om `linux-omarchy` eller `systemd-boot-omarchy-signed`, kör `sudo omarchy-boot-rebuild` och försök igen.
- **`Omarchy Secure Boot is enabled` under fabriksåterställning eller återställning av gammal ögonblicksbild:** Stäng av Secure Boot i firmware och kör `sudo omarchy-boot-secure disable` först.

## Signeringsnycklar

Den offentliga nyckeln för alla ISO-signaturer och Omarchy-repo-paket är `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiera på openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketet `omarchy/omarchy-keyring` innehåller även detta och kommer att användas för att rulla ut eventuella uppdateringar sömlöst.

Du kan hitta signaturen för varje ISO-utgåva genom att lägga till `.sig` i dess URL, som `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eller `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
