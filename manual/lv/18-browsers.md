# Pārlūki

Omarchy nāk ar [Google Chrome](https://www.google.com/chrome/) kā noklusējuma pārlūku. `Super + Shift + Return` (vai `Super + Shift + B`) to atver, bet `Super + Shift + Alt + B` atver privāto logu. Tam ir tēma, kas pieskaņota pārējai jūsu sistēmai, un tieši tajā darbojas katra [tīmekļa lietotne](19-web-apps.md).

![Google Chrome Omarchy tēmā, kurā redzama omarchy.org](images/browsers-chrome.webp)

Chrome atveras tieši pārlūka logā: nav ne sveiciena ekrāna, ne pierakstīšanās uzaicinājuma, lietošanas statistika un avāriju atskaites netiek sūtītas uz Google, un reklāmu privātuma uzaicinājumi ir izslēgti. Ja vēlaties sinhronizāciju, savā Google kontā joprojām varat pierakstīties jebkurā brīdī, izmantojot profila pogu.

Ja Chrome nav pēc jūsu gaumes, jums nav ar to jāsamierinās. Omarchy izvēlnes sadaļā _Install > Browser_ atradīsiet [Chromium](https://www.chromium.org/) (vienkāršo atvērtā koda versiju, no kuras veidots Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) un [Ladybird](https://ladybird.org/) (Edge tikai x86 datoros). Izvēlieties vienu, un Omarchy to instalēs, iestatīs ar saprātīgiem noklusējumiem un piemēros tam jūsu pašreizējo tēmu.

## Kā padarīt vienu par noklusējuma pārlūku

Pārlūka instalēšana to nepadara par noklusējuma pārlūku. Lai pārslēgtos, atveriet _Setup > Defaults > Browser_ un izvēlieties vienu. Pašreizējais noklusējuma pārlūks ir atzīmēts ar ķeksīti, un, ja izvēlēsieties pārlūku, kura jums vēl nav, tas vispirms tiks instalēts.

No termināļa tas ir šādi:

```bash
omarchy default browser firefox
```

Palaidiet to bez argumenta, un tas parādīs pašreizējo noklusējuma pārlūku. Tas iestata noklusējumu visai sistēmai, tāpēc tam seko ne tikai Omarchy karstie taustiņi. Viss, kas atver saiti, — no čata lietotnes līdz termināļa komandai — nonāks jūsu izvēlētajā pārlūkā.

## URL kopēšana un video lejupielāde

Chromium saimes pārlūki (pats Chromium, Chrome, Edge, Brave un Brave Origin) nāk ar trim Omarchy paplašinājumiem: divi no tiem sniedzas ārpus pārlūka uz pārējo jūsu sistēmu, bet viens sakārto WhatsApp.

**Copy URL** ar `Alt + Shift + L` ievieto pašreizējās cilnes adresi jūsu starpliktuvē. Tas ir ātrāk nekā klikšķināt adreses joslā un kopēt, un, tā kā tas iet caur sistēmas starpliktuvi, nevis pārlūka starpliktuvi, jūs saņemat Omarchy paziņojumu, kas to apstiprina, un URL uzreiz ir pieejams [starpliktuves vēsturē](11-unified-clipboard-history.md) un katrā citā lietotnē. Ja dodat priekšroku klikšķināšanai, ir arī rīkjoslas poga.

**Download Video** ar `Alt + Shift + D` paņem video, kas tiek atskaņots lapā, kuru skatāties. Tas nodod URL programmai [yt-dlp](https://github.com/yt-dlp/yt-dlp), tāpēc tas darbojas daudz kur vairāk nekā tikai YouTube, un lejupielāde nonāk mapē `~/Videos`. Paziņojums seko lejupielādei ar tās nosaukumu un izmēru un, kad beigās uz tā noklikšķināt, atskaņo video. Ja lejupielāde neizdodas, tas pasaka, kāpēc, un piedāvā mēģināt vēlreiz. Iestatiet `OMARCHY_YTDLP_DIR`, ja vēlaties, lai faili nonāktu citur. Skatiet [FAQ](51-faq.md), lai uzzinātu, kur ievietot vides mainīgos.

Abi paplašinājumi sazinās ar Omarchy, izmantojot nelielu palīgu, kas tiek instalēts kopā ar pārlūku. Tieši šī daļa ļauj tīmekļa lapas video nonākt jūsu mājas direktorijā un URL nonākt jūsu starpliktuves vēsturē, ko parasts paplašinājums pats par sevi nevar izdarīt.

**WhatsApp Slim** liek WhatsApp Web sekot jūsu sistēmas tēmai un sakļauj tā čatu sarakstu, kad logs ir šaurs.

Tie ir paredzēti tikai Chromium saimei. Firefox un Zen tos nesaņem.

## Firefox un Zen

Firefox un Zen ir cita saime, tāpēc pret tiem ir cita attieksme: Omarchy tos iestata ar saprātīgiem noklusējumiem un pārslēdz tos vietējā Wayland režīmā (Wayland ir attēlošanas sistēma, uz kuras darbojas Omarchy), ko jūs vēlaties daļveida mērogošanai un vienmērīgai skārienpaliktņa ritināšanai.

Tie nesaņem iepriekš minētos Chromium paplašinājumus, un Omarchy tiem nepiešķir tēmu, tāpēc šīs pieredzes daļas jums jāiestata pašam.

## Ladybird

Ladybird ir pārlūks, kas uzrakstīts no nulles, ar savu dzinēju, nevis Chromium vai Firefox dzinēju. Tas joprojām ir alfa versijā, tāpēc sagaidiet vietnes, kas vēl nedarbojas, un Omarchy to instalē tādu, kāds tas ir: bez paplašinājumiem, bez tēmas, bez politikām. Tam nav arī privātā loga, tāpēc `Super + Shift + Alt + B` to atver ar pagaidu profilu, kas tiek izdzēsts, kad to aizverat. [Tīmekļa lietotnes](19-web-apps.md) turpina darboties pārlūkā Chrome vai Chromium.

## Kā kādu no tiem atkal noņemt

Jebkuru no šiem pārlūkiem, ieskaitot Chrome, var atkal noņemt sadaļā _Remove > Browser_. Saites tad nonāks pārlūkā Chrome vai Chromium, ja otrs joprojām ir instalēts.
