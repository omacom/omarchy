# FAQ

### Kā pārslēgties starp tastatūras izkārtojumiem?

Omarchy izvēlnē sadaļā _Iestatīšana > Tastatūra > Tastatūras ievades_ izvēlieties vajadzīgos izkārtojumus, pēc tam spiediet `Super + I`, lai pārslēgtos starp tiem uz priekšu, un `Super + Shift + I`, lai atgrieztos atpakaļ. Ja jums ir vairāk nekā viens izkārtojums, joslā tiek rādīts pašreizējais izkārtojums, un varat arī noklikšķināt uz tā, lai pārslēgtu. Vairāk skatiet sadaļā [Tastatūra, pele, skārienpaliktnis](34-keyboard-mouse-trackpad.md).

### Kā mainīt pulksteņa formātu uz 12 stundu?

Ar peles labo pogu noklikšķiniet uz pulksteņa joslā, lai pārslēgtos starp izplatītākajiem formātiem, tostarp 12 stundu formātiem. Formātu var iestatīt arī tieši:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Tas parādīs Svētdiena 10:55 AM.

### Kā mainīt laika joslu?

Omarchy izvēlnē palaidiet _Iestatīšana > Reģions > Laika josla_ un izvēlieties no saraksta. Ja laika josla ir pareiza, bet pats pulkstenis ir nobīdījies, _Atjaunināšana > Laiks_ jūsu vietā restartēs laika sinhronizāciju.

### Kā mainīt DNS, kopīgot Wi-Fi vai pārbaudīt savienojuma ātrumu?

Tas viss atrodams sadaļā [tīklošana](35-networking.md).

### Kā pārbaudīt, cik ātrs ir mans disks?

_Palaišana > Ātruma tests > Diska ātruma tests_ mēra jūsu diska reāllaika lasīšanas un rakstīšanas ātrumu, vai terminālī `omarchy disk speedtest`.

### Kā pievienot printeri?

Drukāšana ir iestatīta un darbojas uzreiz pēc instalēšanas, un katru printeri pievienojat pats no _Drukas iestatījumi_ lietotņu palaidējā (`Super + Alt + Space`).

Izvēlieties _Pievienot_ un uzgaidiet brīdi, kamēr tiek veikta meklēšana: pa USB pievienots printeris un lielākā daļa tīkla printeru tiks atrasti jūsu vietā. Ja jūsējais nav sarakstā, izvēlieties _Tīkla printeris > Internet Printing Protocol (ipp)_ un ievadiet tā adresi — printera paša ekrāns vai tā tīmekļa lapa pateiks, kāda tā ir, parasti kaut kas līdzīgs `192.168.1.50` ar rindas nosaukumu `ipp/print`. _Uz priekšu_ pēc tam piedāvās draiveri, kur moderns printeris vislabāk darbojas ar bezdraivera _IPP Everywhere_ profilu, bet vecākam vajadzīgs modeļa paša draiveris.

Ar peles labo pogu noklikšķiniet uz printera un izvēlieties _Iestatīt kā noklusējumu_, lai norādītu, kuru jūsu lietotnes izmanto pirmo, un _Rekvizīti_, lai iestatītu papīra izmēru, abpusējo druku un kvalitāti.

Automātiskā atklāšana, kad tīkla printeri parādās bez pievienošanas, pagaidām ir izslēgta, kamēr tā tiek pārstrādāta, tāpēc augstāk aprakstītais pirmais solis ir jūsu, nevis automātisks. Drukāšana PDF failā darbojas arī bez jebkāda printera.

### Kā mainīt, kur tiek saglabāti ekrānuzņēmumi vai ekrāna ieraksti?

Saglabātie ekrānuzņēmumi pēc noklusējuma nonāk `~/Pictures/Screenshots`. Lai izmantotu citu direktoriju, pievienojiet šo failā mapē `~/.config/uwsm/env.d/` (piemēram, `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

To pašu var darīt ekrāna ierakstiem, izmantojot `OMARCHY_SCREENRECORD_DIR`.

Omasnap automātiski izveido savu ekrānuzņēmumu direktoriju. Ekrāna ierakstu direktoriju izveidojiet pats, pēc tam restartējiet Omarchy, lai jebkuras vides izmaiņas stātos spēkā.

### Kā panākt, lai manā Apple Studio Display darbotos skaļruņi un tīmekļa kamera?

Varētu domāt, ka pietiek tikai pievienot USB C, bet diemžēl tā nav. Risinājums, ko esmu atradis, lai tas darbotos uzticami, ir izmantot [WJESOG DisplayPort + USB-A => USB-C kabeli](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Tad skaļruņi un tīmekļa kamera darbojas lieliski.

Atcerieties, ka Omarchy jums ir iebūvēta spilgtuma vadība Apple displejiem (gan Studio, gan XDR), izmantojot parastās tastatūras spilgtuma pogas.

### Kā atbrīvoties no visas papildu programmatūras?

Ja nevēlaties tādas programmas kā Obsidian vai LibreOffice vai kādu citu iepriekš instalēto lietu, varat tās ļoti viegli noņemt.

Palaidiet _Noņemt > Pakotne_, lai redzētu visas instalētās pakotnes. Pēc tam ar tab varat atlasīt jebkuru pakotni, ko vēlaties noņemt, un ar return sākt noņemt visu atlasīto.

Un no Omarchy izvēlnes varat izmantot _Noņemt > Tīmekļa lietotne_, lai noņemtu jebkuru iepriekš instalēto tīmekļa lietotni, ko nevēlaties.

Vai palaidiet _Noņemt > Iepriekš instalētās_, lai vienā piegājienā iztīrītu visus iepriekš instalētos papildinājumus — tīmekļa lietotnes, TUI un izvēles lietojumprogrammas. Karstie taustiņi, kas tās palaida, pazūd kopā ar tām, tāpēc jums paliek tīrs sasaistījumu lauks, ko aizpildīt ar savām sadaļā `~/.config/hypr/bindings.lua`.

---

Kļūdu un salūzušu lietu gadījumā skatiet [problēmu novēršanas sadaļu](45-troubleshooting.md).
