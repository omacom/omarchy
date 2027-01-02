# Biežāk uzdotie jautājumi

Īsas atbildes uz jautājumiem, ko cilvēki uzdod pirmajās nedēļās, ar saiti uz nodaļu, kurā ir pilns stāsts. Ja kaut kas ir salūzis, nevis nezināms, skatiet [Problēmu novēršana](50-troubleshooting.md).

## Pirmā diena

### Kā atvērt izvēlni vai palaist lietotni?

Nospiediet `Super + Space`. Tas atver Omarchy izvēlni, kas ir arī lietotņu palaidējs: sāciet rakstīt lietotnes nosaukumu un nospiediet `Enter`. `Super + Alt + Space` parāda visas lietotnes kā režģi. Skatiet [logus un darbvietas](08-navigation.md).

### Kā aizvērt logu?

`Super + W`. Par pārvietošanu, izmēra maiņu un pārējo skatiet [logus un darbvietas](08-navigation.md).

### Kā redzēt visus īsinājumtaustiņus?

`Super + K` parāda visus galvenos uz ekrāna. Pilnu uzziņu skatiet [īsinājumtaustiņi](10-hotkeys.md).

### Kā instalēt lietotni?

Omarchy izvēlnē izvēlieties _Instalēt > Pakotne_ un ierakstiet tās nosaukumu. Ja tās tur nav, izmēģiniet _Instalēt > AUR_. Skatiet [programmatūras instalēšana un noņemšana](17-other-packages.md).

### Kā atbrīvoties no visas liekās programmatūras?

Ja nevēlaties tādas programmas kā Obsidian vai LibreOffice vai jebkuru citu iepriekš instalēto lietu, varat tās ļoti viegli noņemt:

- **Pa vienai pakotnei:** palaidiet _Noņemt > Pakotne_, lai redzētu katru instalēto pakotni. Atlasiet jebkuru, ko vēlaties noņemt, ar `Tab`, pēc tam noņemiet visu atlasīto ar `Return`.
- **Tīmekļa lietotnes:** izmantojiet _Noņemt > Tīmekļa lietotne_, lai noņemtu jebkuru iepriekš instalēto tīmekļa lietotni, ko nevēlaties.
- **Visu uzreiz:** palaidiet _Noņemt > Iepriekšinstalētās_, lai vienā piegājienā iztīrītu visas iepriekš instalētās ekstras (tīmekļa lietotnes, TUI un izvēles lietojumprogrammas). Īsinājumtaustiņi, kas tās palaida, pazūd kopā ar tām, tāpēc jums paliek tīrs saistījumu saraksts, ko aizpildīt ar saviem sadaļā _Iestatījumi > Tastatūra > Taustiņu saistījumi_.

### Kā atsaukt atjauninājumu, kas nogāja greizi?

Sāknējiet atpakaļ momentuzņēmumā, ko Omarchy izveidoja pirms atjauninājuma. Skatiet [sistēmas momentuzņēmumi](48-system-snapshots.md).

### Kā nomainīt paroli?

_Atjaunināt > Parole_ Omarchy izvēlnē maina jūsu pieteikšanās paroli un diska paroli kopā. Skatiet [drošība](49-security.md#changing-your-passwords).

### Kā palaist Omarchy blakus Windows?

Skatiet [dubultsāknēšana ar Windows](04-dual-boot-install.md). Lai tā vietā palaistu Windows iekš Omarchy, skatiet [Windows VM](24-windows-vm.md).

## Tastatūra, pulkstenis un reģions

### Kā pārslēgties starp tastatūras izkārtojumiem?

Omarchy izvēlnē sadaļā _Iestatījumi > Tastatūra > Izkārtojumi_ izvēlieties vajadzīgos izkārtojumus, pēc tam nospiediet `Super + I`, lai cikliski pārslēgtos starp tiem, un `Super + Shift + I`, lai dotos atpakaļ. Augšējā josla parāda jūsu pašreizējo izkārtojumu, tiklīdz jums ir vairāk nekā viens, un varat arī noklikšķināt uz tā, lai pārslēgtu. Skatiet [Tastatūra, pele, skārienpaliktnis](35-keyboard-mouse-trackpad.md).

### Kā nomainīt pulksteņa formātu uz 12 stundu?

Ar peles labo pogu noklikšķiniet uz pulksteņa augšējā joslā, lai cikliski pārslēgtos starp izplatītākajiem formātiem, tostarp 12 stundu formātiem. Formātu varat iestatīt arī tieši:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Tas parādīs svētdiena 10:55 AM.

### Kā nomainīt laika joslu?

Omarchy izvēlnē palaidiet _Iestatījumi > Reģions > Laika josla_ un izvēlieties no saraksta. Kad ceļojat, Omarchy pamana, ka vietējais laiks atšķiras, un piedāvā pārslēgties. Ja laika josla ir pareiza, bet pats pulkstenis ir nobīdījies, _Atjaunināt > Laiks_ jūsu vietā restartē laika sinhronizāciju.

## Tīkls un diski

### Kā nomainīt DNS, kopīgot Wi-Fi vai pārbaudīt savienojuma ātrumu?

DNS ir sadaļā _Iestatījumi > Tīkls > DNS_, _Iestatījumi > Tīkls > QR kods_ parāda kodu, ko tālrunis var skenēt, lai pievienotos jūsu Wi-Fi, un _Iedarbināt > Ātruma tests > Tīkls_ mēra jūsu savienojumu. Skatiet [tīklošana](36-networking.md).

### Kā pārbaudīt, cik ātrs ir mans disks?

_Iedarbināt > Ātruma tests > Disks_ mēra jūsu diska reāllaika lasīšanas un rakstīšanas ātrumu, vai `omarchy disk speedtest` no termināļa.

## Printeri un displeji

### Kā pievienot printeri?

Drukāšana ir iestatīta un darbojas uzreiz pēc izņemšanas no kastes, bet tīklā esošie printeri paši par sevi neparādās, tāpēc katru pievienojat pats:

1. Atveriet _Print Settings_ no lietotņu režģa (`Super + Alt + Space`).
2. Izvēlieties _Pievienot_ un uzgaidiet brīdi, kamēr tas meklē. Printeris, kas pievienots ar USB, un lielākā daļa tīkla printeru tiek atrasti jūsu vietā.
3. Ja jūsu printera sarakstā nav, izvēlieties _Tīkla printeris > Internet Printing Protocol (ipp)_ un ievadiet tā adresi. Printera paša displejs vai tā tīmekļa lapa pateiks, kāda tā ir, parasti kaut kas līdzīgs `192.168.1.50` ar rindu `ipp/print`.
4. Izvēlieties _Tālāk_ un atlasiet draiveri. Mūsdienīgam printerim vislabāk der bezdraivera _IPP Everywhere_ profils, bet vecākam vajadzīgs modeļa paša draiveris.

Ar peles labo pogu noklikšķiniet uz printera un izvēlieties _Iestatīt kā noklusējumu_, lai izvēlētos, kuru jūsu lietotnes izmanto pirmo, un _Īpašības_, lai iestatītu papīra izmēru, abpusējo drukāšanu un kvalitāti.

Drukāšana PDF failā darbojas arī bez jebkāda printera.

### Kā panākt, lai Apple Studio Display darbotos skaļruņi + tīmekļa kamera?

Varētu domāt, ka visam vajadzētu darboties, vienkārši pievienojot USB-C, bet diemžēl tā nav. Risinājums, ko esmu atradis, lai tas darbotos uzticami, ir izmantot [WJESOG DisplayPort + USB-A => USB-C kabeli](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Tad skaļruņi un tīmekļa kamera darbojas kā pa sviestu.

Spilgtuma vadība Apple displejiem (gan Studio, gan XDR) ir iebūvēta, uz parastajiem tastatūras spilgtuma taustiņiem. Skatiet [monitori](34-monitors.md#apple-displays).

## Faili

### Kā nomainīt, kur tiek saglabāti ekrānuzņēmumi vai ekrāna ieraksti?

Saglabātie ekrānuzņēmumi pēc noklusējuma nonāk `~/Pictures/Screenshots`. Lai izmantotu citu direktoriju, pievienojiet šo failam mapē `~/.config/uwsm/env.d/` (piemēram, `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

To pašu varat izdarīt ekrāna ierakstiem, izmantojot `OMARCHY_SCREENRECORD_DIR`.

Omasnap, ekrānuzņēmumu rīks, automātiski izveido savu ekrānuzņēmumu direktoriju. Ekrāna ierakstu direktoriju izveidojiet pats, pēc tam restartējiet Omarchy, lai jebkuras izmaiņas stātos spēkā.
