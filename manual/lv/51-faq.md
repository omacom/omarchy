# Biežāk uzdotie jautājumi

Īsas atbildes uz jautājumiem, ko cilvēki uzdod pirmajās nedēļās, ar saiti uz nodaļu, kurā ir pilns stāsts. Ja kaut kas ir salūzis, nevis nezināms, skatiet [problēmu novēršana](50-troubleshooting.md).

## Pirmā diena

### Kā atvērt izvēlni vai palaist lietotni?

Nospiediet `Super + Space`. Tas atver Omarchy izvēlni, kas ir arī lietotņu palaidējs: sāciet rakstīt lietotnes nosaukumu un nospiediet `Enter`. `Super + Alt + Space` parāda visas lietotnes režģī. Skatiet [logi un darbvietas](08-navigation.md).

### Kā aizvērt logu?

`Super + W`. Skatiet [logi un darbvietas](08-navigation.md), lai uzzinātu par pārvietošanu, izmēru mainīšanu un pārējo.

### Kā apskatīt visus īsinājumtaustiņus?

`Super + K` ekrānā parāda visus galvenos. Pilnu sarakstu skatiet [īsinājumtaustiņi](10-hotkeys.md).

### Kā instalēt lietotni?

Omarchy izvēlnē izvēlieties _Install > Package_ un ierakstiet tās nosaukumu. Ja tās tur nav, izmēģiniet _Install > AUR_. Skatiet [programmatūras instalēšana un noņemšana](17-other-packages.md).

### Kā atbrīvoties no visas liekās programmatūras?

Ja nevēlaties tādas programmas kā Obsidian vai LibreOffice vai jebkuru citu iepriekš instalēto lieko programmatūru, varat to ļoti viegli noņemt:

- **Pa vienai pakotnei:** palaidiet _Remove > Package_, lai redzētu visas instalētās pakotnes. Ar `Tab` atlasiet ikvienu, ko vēlaties noņemt, un pēc tam ar `Return` noņemiet visu atlasīto.
- **Tīmekļa lietotnes:** izmantojiet _Remove > Web App_, lai noņemtu jebkuru no iepriekš instalētajām tīmekļa lietotnēm, ko nevēlaties.
- **Visu uzreiz:** palaidiet _Remove > Preinstalls_, lai vienā piegājienā iztīrītu visas iepriekš instalētās piedevas (tīmekļa lietotnes, TUIs un izvēles lietojumprogrammas). Īsinājumtaustiņi, kas tās palaida, pazudīs kopā ar tām, tāpēc jums paliks tīrs sākums ar saistījumiem, ko aizpildīt ar saviem sadaļā _Setup > Keyboard > Keybindings_.

### Kā atsaukt atjauninājumu, kas nogāja greizi?

Sāknējiet atpakaļ momentuzņēmumā, ko Omarchy izveidoja pirms atjauninājuma. Skatiet [sistēmas momentuzņēmumi](48-system-snapshots.md).

### Kā mainīt paroli?

Omarchy izvēlnē _Update > Password_ maina jūsu pieteikšanās paroli un diska paroli kopā. Skatiet [drošība](49-security.md#changing-your-passwords).

### Kā palaist Omarchy līdzās Windows?

Skatiet [dubultā sāknēšana ar Windows](04-dual-boot-install.md). Lai tā vietā palaistu Windows iekš Omarchy, skatiet [Windows VM](24-windows-vm.md).

## Tastatūra, pulkstenis un reģions

### Kā pārslēgties starp tastatūras izkārtojumiem?

Omarchy izvēlnē sadaļā _Setup > Keyboard > Layouts_ izvēlieties vajadzīgos izkārtojumus, pēc tam nospiediet `Super + I`, lai cikliski pārslēgtos starp tiem, un `Super + Shift + I`, lai dotos atpakaļ. Augšējā josla parāda jūsu pašreizējo izkārtojumu, tiklīdz jums ir vairāk nekā viens, un varat arī noklikšķināt uz tā, lai pārslēgtos. Skatiet [Tastatūra, pele, skārienpaliktnis](35-keyboard-mouse-trackpad.md).

### Kā mainīt pulksteņa formātu uz 12 stundu?

Ar peles labo pogu noklikšķiniet uz pulksteņa augšējā joslā, lai cikliski pārslēgtos starp izplatītākajiem formātiem, tostarp 12 stundu formātiem. Formātu varat iestatīt arī tieši:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Šādi tiks attēlots Svētdiena 10:55 AM.

### Kā mainīt laika joslu?

Omarchy izvēlnē palaidiet _Setup > Region > Timezone_ un izvēlieties no saraksta. Ja laika josla ir pareiza, bet pats pulkstenis ir novirzījies, _Update > Time_ jūsu vietā restartē laika sinhronizāciju.

## Tīkls un diski

### Kā mainīt DNS, kopīgot Wi-Fi vai pārbaudīt savienojuma ātrumu?

DNS atrodas sadaļā _Setup > Network > DNS_, _Setup > Network > QR Code_ parāda kodu, ko tālrunis var noskenēt, lai pievienotos jūsu Wi-Fi, un _Trigger > Speed Test > Network_ mēra jūsu savienojumu. Skatiet [tīklošana](36-networking.md).

### Kā pārbaudīt, cik ātrs ir mans disks?

_Trigger > Speed Test > Disk_ mēra jūsu diska lasīšanas un rakstīšanas ātrumu reāllaikā vai `omarchy disk speedtest` no termināļa.

## Printeri un displeji

### Kā pievienot printeri?

Drukāšana ir iestatīta un darbojas uzreiz pēc instalēšanas, bet tīklā esošie printeri paši par sevi neparādās, tāpēc katru pievienojat paši:

1. Atveriet _Print Settings_ no lietotņu režģa (`Super + Alt + Space`).
2. Izvēlieties _Add_ un uzgaidiet brīdi, kamēr tiek meklēts. Printeris, kas pievienots ar USB, un lielākā daļa tīkla printeru tiks atrasti jūsu vietā.
3. Ja jūsu printera nav sarakstā, izvēlieties _Network Printer > Internet Printing Protocol (ipp)_ un ievadiet tā adresi. Printera paša displejs vai tā tīmekļa lapa jums pateiks, kāda tā ir, parasti kaut kas tāds kā `192.168.1.50` ar `ipp/print` rindu.
4. Izvēlieties _Forward_ un izvēlieties draiveri. Mūsdienīgam printerim vislabāk der bezdraivera profils _IPP Everywhere_, bet vecākam vajadzīgs modeļa paša draiveris.

Ar peles labo pogu noklikšķiniet uz printera un izvēlieties _Set as Default_, lai izvēlētos, pie kura jūsu lietotnes vēršas vispirms, un _Properties_, lai iestatītu papīra izmēru, abpusējo drukāšanu un kvalitāti.

Drukāšana PDF failā darbojas arī bez jebkāda printera.

### Kā panākt, lai manā Apple Studio Display darbotos skaļruņi + tīmekļa kamera?

Varētu domāt, ka visam vajadzētu darboties, vienkārši pievienojot USB-C, bet diemžēl tā nav. Risinājums, ko esmu atradis, lai tas darbotos uzticami, ir izmantot [WJESOG DisplayPort + USB-A => USB-C kabeli](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Tad skaļruņi un tīmekļa kamera darbojas nevainojami.

Spilgtuma regulēšana Apple displejiem (gan Studio, gan XDR) ir iebūvēta uz parastajiem tastatūras spilgtuma taustiņiem. Skatiet [monitori](34-monitors.md#apple-displays).

## Faili

### Kā mainīt, kur tiek saglabāti ekrānuzņēmumi vai ekrāna ieraksti?

Ekrānuzņēmumi pēc noklusējuma tiek saglabāti mapē `~/Pictures/Screenshots`. Lai izmantotu citu direktoriju, pievienojiet šo failam mapē `~/.config/uwsm/env.d/` (piemēram, `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

To pašu varat izdarīt ekrāna ierakstiem, izmantojot `OMARCHY_SCREENRECORD_DIR`.

Omasnap, ekrānuzņēmumu rīks, automātiski izveido savu ekrānuzņēmumu direktoriju. Ekrāna ierakstu direktoriju izveidojiet paši, pēc tam restartējiet Omarchy, lai jebkuras no šīm izmaiņām stātos spēkā.
