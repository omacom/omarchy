# Mac-stöd

Omarchy fungerar på båda sorters Mac, men de två installationerna har inte mycket gemensamt:

- **[Apple Silicon-Macar](#omarchy-for-apple-silicon)** (M1, M2, M3 och MacBook Neo) installeras från macOS, och Omarchy bor bredvid macOS.
- **[Intel-Macar](#intel-macs)** installeras från ett USB-minne som en PC, och Omarchy ersätter macOS.

Har du fått ett meddelande om Omarchy Mac? Gå till [Kommer du från Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy för Apple Silicon

Omarchy för Apple Silicon är en officiell Omacom-lösning. Den installeras bredvid macOS, och du väljer mellan de två när din Mac startar.

Den fungerar på dessa Macar:

| Mac | Chip |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Macar med M4 och nyare stöds inte än. Stödet för M4 testas på edge-kanalen och kommer härnäst. Installationsprogrammet kontrollerar din Mac innan det ändrar något.

På alla Apple Silicon-Macar, inklusive M4 och nyare, kan du köra Omarchy i en virtuell maskin med [Try Omarchy](https://github.com/omacom/try-omarchy).

### Vad du behöver

- macOS 15 Sequoia eller senare, och ett administratörskonto
- Ledigt diskutrymme för Omarchy. Installationsprogrammet föreslår en storlek och låter dig ändra den.
- En säkerhetskopia av din Mac, ström och en internetanslutning. Installationen laddar ner flera gigabyte.

### Installation

Du installerar från macOS. macOS stannar kvar på disken och ingen USB-enhet behövs.

1. Skaffa Omarchy Installer. Installera den antingen med [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Eller ladda ner den från [omarchy.org](https://omarchy.org/#install) och öppna den.

2. Kör installationsprogrammet. Det kontrollerar din Mac, visar dig planen och frigör utrymme för Omarchy genom att krympa macOS-partitionen.
3. När första etappen är klar slutför du installationen i macOS Recovery, så som installationsprogrammet guidar dig: stäng av, håll in strömknappen tills "Loading startup options" visas, välj Omarchy och följ stegen.
4. Vid första starten väljer du lösenordet som krypterar Omarchys disk. Det finns ingen återställningsnyckel: om du glömmer lösenordet går dina Omarchy-filer inte att återställa.

### Växla mellan Omarchy och macOS

Stäng av, håll sedan in strömknappen tills startalternativen visas och välj ett.

### Bra att veta

- På MacBook med M1 och M2 väcker du datorn från viloläge genom att öppna locket eller trycka på strömknappen.
- Nya installationer startar på edge-[kanalen](47-updates.md#four-channels). Det finns en stable-kanal precis som på alla andra Omarchy-maskiner: byt under _Update > Channel_ i Omarchy-menyn.
- Dvala och Secure Boot är inte tillgängliga på Apple Silicon-Macar.
- Frågor eller problem: fråga i [Discord](https://discord.gg/tXFUdasqhY).

[README för installationsprogrammet](https://github.com/omacom/omarchy-mac-installer#readme) tar upp releasekanaler, uppdatering av installationsprogrammet och borttagning av Omarchy.

## Intel-Macar

I ett enkelt test blev en MacBook Pro från 2019 36% snabbare bara genom att installera Omarchy.

![Samma testsvit som slutförs på 396 sekunder på macOS och 253 sekunder på Omarchy](images/macbook-omarchy.webp)

På en Intel-Mac måste Omarchy vara det **enda** installerade operativsystemet. Under installationen raderas enheten och macOS går inte längre att starta. Du kan fortfarande återställa macOS senare via Internet Recovery om du vill.

### Installera på en Intel-Mac

Läs [Installera Omarchy](02-getting-started.md) först och ha ditt USB-minne med x86-ISO redo. Sedan följer två Mac-specifika delar: att låta Macen starta från USB och att starta från minnet.

#### 1. Inaktivera Secure Boot

Apples Secure Boot måste vara avstängd för att starta både USB-minnet och själva Omarchy:

1. Stäng av din Mac.
2. Slå på den och tryck _omedelbart_ ner och håll in `Cmd + R` tills du ser laddningsskärmen visas.
3. Välj din användare och ange ditt lösenord om du blir ombedd.
4. När du är på återställningsskärmen väljer du _Utilities > Startup Security Utility_ i menyraden.
5. Ange ditt lösenord när du blir ombedd att autentisera.
6. Välj **No Security** bland Secure Boot-alternativen.
7. Välj **Allow booting from external or removable media** bland External Boot-alternativen.

#### 2. Starta installationen

1. Sätt in USB-minnet.
2. Starta om din Mac och tryck _omedelbart_ ner och håll in `Option` tills du ser en skärm med startenheter.
3. Välj den orangea EFI Boot-enheten.
4. Fortsätt med [installationen som vanligt](02-getting-started.md).

Installationsprogrammet upptäcker Mac-hårdvaran och tillämpar de korrigeringar som behövs automatiskt:

- Drivrutiner och firmware för Broadcom Wi-Fi.
- Drivrutinen för FaceTime HD-kameran på maskiner med en Broadcom 1570. Dess firmware laddas ner från Apple när Macen är online, eftersom installationsprogrammet fungerar offline.
- SPI-tangentbordsdrivrutinen på de MacBook-modeller som behöver den, och en NVMe-korrigering för viloläge på samma modeller.

### Vilka Intel-Macar som fungerar, och hur bra

Vad som fungerar beror mest på vilket säkerhetschip från Apple som Macen har.

| Mac | Modell | Chip | Vad du kan förvänta dig |
| --- | --- | --- | --- |
| MacBook Pro 13-tums (2011) | A1278 (MacBookPro8,1) | Ingen | Konfigureras automatiskt |
| MacBook Pro 13-tums (2016, två Thunderbolt 3-portar) | A1706 | T1 | Touch Bar och ljud fungerar inte |
| MacBook Pro 13-tums (2016, fyra Thunderbolt 3-portar) | A1708 | T1 | Touch Bar och ljud fungerar inte |
| MacBook Pro 15-tums (2016) | A1707 | T1 | Touch Bar och ljud fungerar inte |
| iMac (Retina 5K, 27-tums, 2017) | A1419 | Ingen | Se [nedan](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Konfigureras automatiskt |
| MacBook Pro 13-tums (2018, fyra Thunderbolt 3-portar) | A1989 | T2 | Konfigureras automatiskt |
| MacBook Pro 15-tums (2018) | A1990 | T2 | Konfigureras automatiskt |
| MacBook Air (Retina, 13-tums, 2018) | A1932 | T2 | Konfigureras automatiskt |
| Mac mini (2018) | A1998 | T2 | Konfigureras automatiskt |
| MacBook Pro 13-tums (2019, två Thunderbolt 3-portar) | A2159 | T2 | Konfigureras automatiskt |
| MacBook Pro 13-tums (2019, fyra Thunderbolt 3-portar) | A2178 | T2 | Konfigureras automatiskt |
| MacBook Pro 15-tums (2019) | A1990 | T2 | Konfigureras automatiskt |
| iMac (Retina 5K, 27-tums, 2020) | A2115 (iMac20,1 och iMac20,2) | T2 | Konfigureras automatiskt |
| MacBook Pro 13-tums (2020, två Thunderbolt 3-portar) | A2265 | T2 | Konfigureras automatiskt |
| MacBook Pro 15-tums (2020) | A1990 | T2 | Konfigureras automatiskt |

T1-chippet användes bara i första generationens MacBook Pro-modeller med Touch Bar, från slutet av 2016. T2-chippet följde 2017 och blev kvar fram till övergången till Apple Silicon 2020.

På T2-modeller konfigurerar installationsprogrammet automatiskt den patchade `linux-t2`-kärnan, T2-ljudkonfigurationen, Apples firmware för Broadcom Wi-Fi/Bluetooth och fläktstyrning via `t2fanrd`. Touch Bar körs med kärnans inbyggda Boot Camp-liknande stöd.

Communityn arbetar ständigt med de återstående bristerna, så om någon av dem är ett problem för dig, gå med i #omarchy-on-other i [Discord](https://discord.gg/tXFUdasqhY) och se om det finns en aktuell korrigering.

#### iMac Retina 5K (2017)

Den 27-tums iMacen från 2017 har inget T2-chip, så installationsprogrammet konfigurerar den som de andra Intel-Macarna. Den har dessa kända problem:

- Skärmen körs inte i sin ursprungliga upplösning på 5120×2880: panelen består av två plattor, och standarddrivrutinen tänder bara en.
- Ljudet fungerar inte.
- Ljusstyrkeregleringen har ingen effekt.
- Viloläge får maskinen att hänga sig, och bara en omstart med strömknappen får tillbaka den.

En patcher från communityn för den här modellen fixar skärm, ljud och ljusstyrka: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD-kameran

Två saker att veta om den inbyggda kameran på Intel-Macar:

**Den fungerar först när Macen har varit online.** Kamerans firmware laddas ner från Apple. Nedladdningen startar vid uppstart och försöker igen var 15:e minut så länge nätverket är problemet; om Apples fil har ändrats stoppar den och väntar på en Omarchy-uppdatering. Om kameran inte dyker upp:

| Kommando | Vad det gör |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Säger varför nedladdningen misslyckades |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Försöker ladda ner igen |

Om nedladdningen är klar men kameran fortfarande inte finns där, starta om för att ladda drivrutinen.

**Stäng kameraappar innan du går i dvala.** Kameradrivrutinen får maskinen att hänga sig om den är laddad när Macen går i dvala, så Omarchy avlastar den först, och den kan inte avlastas medan en app har kameran öppen. I så fall avbryts dvalan med en avisering som nämner appen vid namn: stäng den och gå i dvala igen. Det inkluderar att gå i dvala automatiskt vid kritisk batterinivå, och suspend-then-hibernate, som nekas innan den går i viloläge. Vanligt viloläge nekas av själva drivrutinen medan kameran är öppen, utan någon avisering.

## Kommer du från Omarchy Mac

Omarchy Mac, den tidigare Omarchy för Apple Silicon-Macar, är nu en del av Omarchy för Apple Silicon, och alla Macar som körde den stöds. Din nuvarande installation fortsätter att fungera, och dess systempaket uppdateras fortfarande, men den får inga fler Omarchy-uppdateringar.

Det finns ingen deadline och ingen uppgradering på plats: du säkerhetskopierar, tar bort den gamla installationen, installerar på nytt och återställer. Steg 2 till 5 sker i macOS, så öppna den här sidan på din telefon innan du startar om.

1. **Säkerhetskopiera från Omarchy, bort från Macen.** Att ta bort den gamla installationen raderar den, och macOS kan inte läsa Omarchy-disken. Kopiera din hemmapp till en extern enhet eller en annan dator, inklusive SSH- och GPG-nycklar, webbläsarprofiler och arbete som du inte har pushat. Spara din paketlista med `pacman -Qqe > ~/packages.txt`. Säkerhetskopiera macOS också, eftersom både borttagning och installation ändrar storlek på dess disk.
2. **Starta din Mac i macOS.** Stäng av, håll in strömknappen tills startalternativen visas och välj macOS.
3. **Installera Omarchy Installer** enligt [Installation](#installing).
4. **Ta bort den gamla installationen.** Öppna Omarchy Installer och välj _Installation > Remove Omarchy_. Den visar vad den kommer att radera och återför utrymmet till macOS. Om den inte känner igen din installation stoppar den utan att ändra disken. Be om hjälp i [Discord](https://discord.gg/tXFUdasqhY) i stället för att radera partitioner för hand, vilket kan radera macOS.
5. **Installera Omarchy för Apple Silicon** med installationsprogrammet.
6. **Återställ dina filer.** Ta tillbaka dina inställningar en bit i taget i stället för att kopiera hela `~/.config` över de nya standardinställningarna, eftersom gamla inställningar kan skriva över dem.
