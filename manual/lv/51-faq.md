# FAQ

Īsas atbildes uz jautājumiem, ko cilvēki uzdod pirmajās nedēļās, ar saiti uz nodaļu, kurā ir viss stāsts. Ja kaut kas ir salūzis, nevis vienkārši neskaidrs, skatiet [Problēmu novēršana](50-troubleshooting.md).

## Pirmā diena

### Kā atvērt izvēlni vai palaist lietotni?

Nospiediet `Super + Space`. Tas atver Omarchy izvēlni, kas ir arī lietotņu palaidējs: sāciet rakstīt lietotnes nosaukumu un nospiediet `Enter`. `Super + Alt + Space` parāda visas lietotnes režģī. Skatiet [logi un darbvietas](08-navigation.md).

### Kā aizvērt logu?

`Super + W`. Par pārvietošanu, izmēru maiņu un pārējo skatiet [logi un darbvietas](08-navigation.md).

### Kā redzēt visus karstos taustiņus?

`Super + K` ekrānā parāda visus galvenos. Pilnu uzziņu skatiet [karstie taustiņi](10-hotkeys.md).

### Kā instalēt lietotni?

Omarchy izvēlnē izvēlieties _Install > Package_ un ierakstiet tās nosaukumu. Ja tās tur nav, izmēģiniet _Install > AUR_. Skatiet [programmatūras instalēšana un noņemšana](17-other-packages.md).

### Kā atbrīvoties no visas liekās programmatūras?

Ja nevēlaties tādas programmas kā Obsidian vai LibreOffice vai jebko citu no iepriekš instalētā, varat to ļoti viegli noņemt:

- **Pa vienai pakotnei:** palaidiet _Remove > Package_, lai redzētu visas instalētās pakotnes. Ar `Tab` atlasiet jebkuru, ko vēlaties noņemt, pēc tam ar `Return` noņemiet visu atlasīto.
- **Tīmekļa lietotnes:** izmantojiet _Remove > Web App_, lai noņemtu jebkuru no iepriekš instalētajām tīmekļa lietotnēm, ko nevēlaties.
- **Visu uzreiz:** palaidiet _Remove > Preinstalls_, lai vienā piegājienā izsviestu visus iepriekš instalētos papildinājumus (tīmekļa lietotnes, TUI un izvēles lietojumprogrammas). Karstie taustiņi, kas tās palaida, pazudīs kopā ar tām, tāpēc jums paliks tīrs saistījumu lauks, ko aizpildīt ar savējiem sadaļā _Setup > Keyboard > Keybindings_.

### Kā atsaukt atjauninājumu, kas nogāja greizi?

Ielādējieties atpakaļ momentuzņēmumā, ko Omarchy izveidoja pirms atjauninājuma. Skatiet [sistēmas momentuzņēmumi](48-system-snapshots.md).

### Kā nomainīt paroli?

_Update > Password_ Omarchy izvēlnē vienlaikus nomaina jūsu pieteikšanās paroli un diska paroli. Skatiet [drošība](49-security.md#changing-your-passwords).

### Kā darbināt Omarchy blakus Windows?

Skatiet [duālā sāknēšana ar Windows](04-dual-boot-install.md). Lai tā vietā darbinātu Windows iekš Omarchy, skatiet [Windows VM](24-windows-vm.md).

## Tastatūra, pulkstenis un reģions

### Kā pārslēgties starp tastatūras izkārtojumiem?

Omarchy izvēlnē sadaļā _Setup > Keyboard > Keyboard Inputs_ izvēlieties vajadzīgos izkārtojumus, pēc tam nospiediet `Super + I`, lai cikliski pārslēgtos starp tiem, un `Super + Shift + I`, lai dotos atpakaļ. Augšējā josla rāda pašreizējo izkārtojumu, tiklīdz jums ir vairāk nekā viens, un varat arī noklikšķināt uz tā, lai pārslēgtos. Skatiet [Tastatūra, pele, skārienpaliktnis](35-keyboard-mouse-trackpad.md).

### Kā nomainīt pulksteņa formātu uz 12 stundu?

Ar labo pogu noklikšķiniet uz pulksteņa augšējā joslā, lai cikliski pārslēgtos starp izplatītākajiem formātiem, tostarp 12 stundu formātiem. Formātu varat iestatīt arī tieši:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Tas parādīs Svētdiena 10:55 AM.

### Kā nomainīt laika joslu?

Omarchy izvēlnē palaidiet _Setup > Region > Timezone_ un izvēlieties no saraksta. Ja laika josla ir pareiza, bet pats pulkstenis ir nobīdījies, _Update > Time_ jūsu vietā restartē laika sinhronizāciju.

## Tīkls un diski

### Kā nomainīt DNS, kopīgot Wi-Fi vai pārbaudīt savienojuma ātrumu?

DNS ir sadaļā _Setup > Network > DNS_, _Setup > Network > QR Code_ parāda kodu, ko tālrunis var noskenēt, lai pievienotos jūsu Wi-Fi, un _Trigger > Speed Test > Network Speed Test_ mēra jūsu savienojumu. Skatiet [tīklošana](36-networking.md).

### Kā pārbaudīt, cik ātrs ir mans disks?

_Trigger > Speed Test > Disk Speed Test_ mēra jūsu diska lasīšanas un rakstīšanas ātrumu reāllaikā, vai arī terminālī izmantojiet `omarchy disk speedtest`.

## Printeri un displeji

### Kā pievienot printeri?

Drukāšana ir iestatīta un darbojas uzreiz pēc instalēšanas, taču tīklā esošie printeri paši no sevis neparādās, tāpēc katru pievienojat pats:

1. Atveriet _Print Settings_ lietotņu režģī (`Super + Alt + Space`).
2. Izvēlieties _Add_ un uzgaidiet brīdi, kamēr tiek meklēts. Printeris, kas pievienots ar USB, un lielākā daļa tīkla printeru tiks atrasti jūsu vietā.
3. Ja jūsu printera sarakstā nav, izvēlieties _Network Printer > Internet Printing Protocol (ipp)_ un ievadiet tā adresi. Printera paša displejs vai tā tīmekļa lapa pateiks, kas tā ir, parasti kaut kas līdzīgs `192.168.1.50` ar rindu `ipp/print`.
4. Izvēlieties _Forward_ un izvēlieties draiveri. Moderns printeris vislabāk darbojas ar bezdraivera _IPP Everywhere_ profilu, bet vecākam vajadzīgs modeļa paša draiveris.

Ar labo pogu noklikšķiniet uz printera un izvēlieties _Set as Default_, lai izvēlētos, kuru jūsu lietotnes izmantos pirmo, un _Properties_, lai iestatītu papīra izmēru, abpusēju drukāšanu un kvalitāti.

Drukāšana PDF failā darbojas arī bez jebkāda printera.

### Kā panākt, lai Apple Studio Display darbotos skaļruņi un tīmekļa kamera?

Varētu domāt, ka visam vajadzētu darboties, vienkārši pievienojot USB-C, bet diemžēl tā nav. Risinājums, ko esmu atradis, lai tas darbotos uzticami, ir izmantot [WJESOG DisplayPort + USB-A => USB-C kabeli](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Tad skaļruņi un tīmekļa kamera darbojas kā pa sviestu.

Spilgtuma regulēšana Apple displejiem (gan Studio, gan XDR) ir iebūvēta, ar parastajiem tastatūras spilgtuma taustiņiem. Skatiet [monitori](34-monitors.md#apple-displays).

## Faili

### Kā nomainīt, kur tiek saglabāti ekrānuzņēmumi vai ekrāna ieraksti?

Saglabātie ekrānuzņēmumi pēc noklusējuma nonāk `~/Pictures/Screenshots`. Lai izmantotu citu direktoriju, pievienojiet šo failā zem `~/.config/uwsm/env.d/` (piemēram, `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

To pašu varat izdarīt ekrāna ierakstiem, izmantojot `OMARCHY_SCREENRECORD_DIR`.

Omasnap, ekrānuzņēmumu rīks, savu ekrānuzņēmumu direktoriju izveido automātiski. Ekrāna ierakstu direktoriju izveidojiet pats, pēc tam restartējiet Omarchy, lai jebkuras no šīm izmaiņām stātos spēkā.
