# Mac-stöd

Omarchy körs på båda sorters Mac, men de två installationerna har lite gemensamt:

- **[Mac-datorer med Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 och MacBook Neo) installeras från macOS, och Omarchy bor bredvid macOS.
- **[Intel-Mac-datorer](#intel-macs)** installeras från ett USB-minne som en PC, och Omarchy ersätter macOS.

Fick du ett meddelande om Omarchy Mac? Gå till [Kommer du från Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy för Apple Silicon

Omarchy för Apple Silicon är en officiell Omacom-lösning. Den installeras bredvid macOS, och du väljer mellan de två när din Mac startar.

Den körs på dessa Mac-datorer:

| Mac | Chip |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 och nyare Mac-datorer stöds inte än. Stöd för M4 testas på edge-kanalen och kommer härnäst. Installeraren kontrollerar din Mac innan den ändrar något.

På alla Mac-datorer med Apple Silicon, inklusive M4 och nyare, kan du köra Omarchy i en virtuell maskin med [Try Omarchy](https://github.com/omacom/try-omarchy).

### Vad du behöver

- macOS 15 Sequoia eller senare, och ett administratörskonto
- Ledigt diskutrymme för Omarchy. Installeraren föreslår en storlek och låter dig ändra den.
- En säkerhetskopia av din Mac, ström och en internetanslutning. Installationen laddar ner flera gigabyte.

### Installera

Du installerar från macOS. macOS stannar kvar på disken och inget USB-minne behövs.

1. Skaffa Omarchy Installer. Installera den antingen med [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Eller ladda ner den från [omarchy.org](https://omarchy.org/#install) och öppna den.

2. Kör installeraren. Den kontrollerar din Mac, visar dig planen och gör plats för Omarchy genom att krympa macOS-partitionen.
3. När det första steget är klart slutför du installationen i macOS Recovery, medan installeraren guidar dig: stäng av, håll ner strömbrytaren tills "Loading startup options" visas, välj Omarchy och följ stegen.
4. Vid första starten väljer du lösenordet som krypterar Omarchys disk. Det finns ingen återställningsnyckel: om du glömmer lösenordet kan dina Omarchy-filer inte återställas.

### Växla mellan Omarchy och macOS

Stäng av, håll sedan ner strömbrytaren tills startalternativen visas och välj ett.

### Bra att veta

- På MacBook-datorer med M1 och M2 väcker du från vila genom att öppna locket eller trycka på strömbrytaren.
- Nya installationer börjar på edge-[kanalen](47-updates.md#four-channels). Det finns en stabil kanal precis som på alla andra Omarchy-maskiner: växla under _Update > Channel_ i Omarchy-menyn.
- Djupvila och Secure Boot är inte tillgängliga på Mac-datorer med Apple Silicon.
- Frågor eller problem: fråga i [Discord](https://discord.gg/tXFUdasqhY).

[Installerarens README](https://github.com/omacom/omarchy-mac-installer#readme) täcker utgivningskanaler, uppdatering av installeraren och borttagning av Omarchy.

## Intel-Mac-datorer

I ett enkelt test fick en MacBook Pro från 2019 36 % bättre prestanda bara genom att installera Omarchy.

![Samma testsvit som slutförs på 396 sekunder på macOS och 253 sekunder på Omarchy](images/macbook-omarchy.webp)

På en Intel-Mac måste Omarchy vara det **enda** installerade operativsystemet. Under installationen raderas disken och macOS kommer inte längre att kunna startas. Du kan fortfarande återställa macOS senare via Internet Recovery om du vill.

### Installera på en Intel-Mac

Läs [Installera Omarchy](02-getting-started.md) först och ha ditt USB-minne med x86-ISO:n redo. Sedan finns det två Mac-specifika delar: att låta Mac-datorn starta från USB, och att starta från minnet.

#### 1. Inaktivera Secure Boot

Apples Secure Boot måste vara avstängd för att starta både USB-minnet och Omarchy själv:

1. Stäng av din Mac.
2. Slå på den och tryck _omedelbart_ ner och håll `Cmd + R` tills du ser laddningsskärmen visas.
3. Välj din användare och ange ditt lösenord om du blir ombedd.
4. När du är på återställningsskärmen väljer du _Utilities > Startup Security Utility_ från menyraden.
5. Ange ditt lösenord när du blir ombedd att autentisera dig.
6. Välj **No Security** bland alternativen för Secure Boot.
7. Välj **Allow booting from external or removable media** bland alternativen för External Boot.

#### 2. Starta installationen

1. Sätt in USB-minnet.
2. Starta om din Mac och tryck _omedelbart_ ner och håll `Option` tills du ser en skärm med startenheter.
3. Välj den orangea EFI Boot-enheten.
4. Fortsätt med [installationen som vanligt](02-getting-started.md).

Installeraren upptäcker Mac-hårdvara och tillämpar de korrigeringar som behövs automatiskt:

- Broadcom Wi-Fi-drivrutiner och firmware.
- Drivrutinen för FaceTime HD-kameran på maskiner med en Broadcom 1570. Dess firmware laddas ner från Apple när Mac-datorn är online, eftersom installeraren fungerar offline.
- SPI-tangentbordsdrivrutinen på de MacBook-modeller som behöver den, och en korrigering för NVMe-vila för samma modeller.

### Vilka Intel-Mac-datorer fungerar, och hur bra

Vad som fungerar beror mest på vilket säkerhetschip från Apple Mac-datorn har.

| Mac | Modell | Chip | Vad du kan förvänta dig |
| --- | --- | --- | --- |
| MacBook Pro 13-tum (2016, två Thunderbolt 3-portar) | A1706 | T1 | Touch Bar och ljud fungerar inte |
| MacBook Pro 13-tum (2016, fyra Thunderbolt 3-portar) | A1708 | T1 | Touch Bar och ljud fungerar inte |
| MacBook Pro 15-tum (2016) | A1707 | T1 | Touch Bar och ljud fungerar inte |
| iMac (Retina 5K, 27-tum, 2017) | A1419 | Ingen | Se [nedan](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Konfigureras automatiskt |
| MacBook Pro 13-tum (2018, fyra Thunderbolt 3-portar) | A1989 | T2 | Konfigureras automatiskt |
| MacBook Pro 15-tum (2018) | A1990 | T2 | Konfigureras automatiskt |
| MacBook Air (Retina, 13-tum, 2018) | A1932 | T2 | Konfigureras automatiskt |
| Mac mini (2018) | A1998 | T2 | Konfigureras automatiskt |
| MacBook Pro 13-tum (2019, två Thunderbolt 3-portar) | A2159 | T2 | Konfigureras automatiskt |
| MacBook Pro 13-tum (2019, fyra Thunderbolt 3-portar) | A2178 | T2 | Konfigureras automatiskt |
| MacBook Pro 15-tum (2019) | A1990 | T2 | Konfigureras automatiskt |
| iMac (Retina 5K, 27-tum, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Konfigureras automatiskt |
| MacBook Pro 13-tum (2020, två Thunderbolt 3-portar) | A2265 | T2 | Konfigureras automatiskt |
| MacBook Pro 15-tum (2020) | A1990 | T2 | Konfigureras automatiskt |

T1-chippet användes bara i första generationens MacBook Pro-modeller med Touch Bar, från slutet av 2016. T2-chippet följde 2017 och varade fram till övergången till Apple Silicon 2020.

På T2-modeller konfigurerar installeraren automatiskt den patchade `linux-t2`-kärnan, T2-ljudkonfigurationen, Apples Broadcom Wi-Fi/Bluetooth-firmware och fläktstyrning via `t2fanrd`. Touch Bar körs på kärnans inbyggda stöd i Boot Camp-stil.

Gemenskapen arbetar ständigt med de återstående luckorna, så om en av dem är ett problem för dig, gå med i #omarchy-on-other i [Discord](https://discord.gg/tXFUdasqhY) och se om det finns en aktuell korrigering.

#### iMac Retina 5K (2017)

Den 27-tums iMac-datorn från 2017 har inget T2-chip, så installeraren konfigurerar den som de andra Intel-Mac-datorerna. Den har dessa kända problem:

- Skärmen körs inte i sin inbyggda upplösning 5120×2880: panelen består av två plattor, och standarddrivrutinen tänder bara en.
- Ljud fungerar inte.
- Ljusstyrkeregleringen har ingen effekt.
- Vila hänger maskinen, och bara en strömcykel får tillbaka den.

En gemenskapspatchare för den här modellen fixar skärm, ljud och ljusstyrka: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD-kameran

Två saker att veta om den inbyggda kameran på Intel-Mac-datorer:

**Den fungerar bara när Mac-datorn har varit online.** Kamerans firmware laddas ner från Apple. Nedladdningen startar vid uppstart och försöker igen var 15:e minut medan nätverket är problemet; om Apples fil har ändrats stoppar den och väntar på en Omarchy-uppdatering. Om kameran inte visas:

| Kommando | Vad det gör |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Säger varför nedladdningen misslyckades |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Försöker ladda ner igen |

Om nedladdningen är klar men kameran fortfarande inte finns där startar du om för att ladda drivrutinen.

**Stäng kameraappar innan du går i djupvila.** Kameradrivrutinen hänger maskinen om den är laddad när Mac-datorn går i djupvila, så Omarchy laddar ur den först, och den kan inte laddas ur medan en app har kameran öppen. I så fall avbryts djupvilan med en avisering som namnger appen: stäng den och gå i djupvila igen. Det gäller även att gå i djupvila automatiskt vid kritisk batterinivå, och vila-sedan-djupvila, som nekas innan den går i vila. Vanlig vila nekas av drivrutinen själv medan kameran är öppen, utan någon avisering.

## Kommer du från Omarchy Mac

Omarchy Mac, den tidigare Omarchy för Mac-datorer med Apple Silicon, är nu en del av Omarchy för Apple Silicon, och alla Mac-datorer som körde den stöds. Din nuvarande installation fortsätter att köras, och dess systempaket uppdateras fortfarande, men den får inga fler Omarchy-uppdateringar.

Det finns ingen deadline och ingen uppgradering på plats: du säkerhetskopierar, tar bort den gamla installationen, installerar på nytt och återställer. Steg 2 till 5 sker i macOS, så öppna den här sidan på din telefon innan du startar om.

1. **Säkerhetskopiera från Omarchy, utanför Mac-datorn.** Att ta bort den gamla installationen raderar den, och macOS kan inte läsa Omarchy-disken. Kopiera din hemmapp till en extern disk eller en annan dator, inklusive SSH- och GPG-nycklar, webbläsarprofiler och arbete som inte har pushhats. Spara din paketlista med `pacman -Qqe > ~/packages.txt`. Säkerhetskopiera macOS också, eftersom både borttagning och installation ändrar storlek på dess disk.
2. **Starta din Mac i macOS.** Stäng av, håll ner strömbrytaren tills startalternativen visas och välj macOS.
3. **Installera Omarchy Installer** som visas i [Installera](#installing).
4. **Ta bort den gamla installationen.** Öppna Omarchy Installer och välj _Installation > Remove Omarchy_. Den visar vad den kommer att ta bort och återlämnar utrymmet till macOS. Om den inte känner igen din installation stoppar den utan att ändra disken. Be om hjälp i [Discord](https://discord.gg/tXFUdasqhY) i stället för att ta bort partitioner för hand, vilket kan radera macOS.
5. **Installera Omarchy för Apple Silicon** med installeraren.
6. **Återställ dina filer.** Ta tillbaka dina inställningar bit för bit i stället för att kopiera hela `~/.config` över de nya standardinställningarna, eftersom gamla inställningar kan skriva över dem.
