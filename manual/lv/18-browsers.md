# Pārlūki

Omarchy nāk ar [Google Chrome](https://www.google.com/chrome/) kā noklusējuma pārlūku. `Super + Shift + Return` (vai `Super + Shift + B`) to atver, un `Super + Shift + Alt + B` atver privātu logu. Tas ir noformēts atbilstoši pārējai jūsu sistēmai, un tieši tajā darbojas katra [tīmekļa lietotne](19-web-apps.md).

![Google Chrome Omarchy tēmā, kurā redzama omarchy.org](images/browsers-chrome.webp)

Chrome atveras uzreiz pārlūka logā: nav nekāda sagaidīšanas ekrāna vai aicinājuma pierakstīties, lietojuma statistika un avāriju ziņojumi netiek sūtīti Google, un reklāmu privātuma uzvednes ir izslēgtas. Joprojām varat pierakstīties savā Google kontā no profila pogas, kad vien vēlaties sinhronizāciju.

Ja Chrome nav pēc jūsu gaumes, jums ar to nav jāsamierinās. Omarchy izvēlnes sadaļā _Install > Browser_ atradīsiet [Chromium](https://www.chromium.org/) (vienkāršo atvērtā koda būvējumu, no kura veidots Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) un [Ladybird](https://ladybird.org/) (Edge tikai x86 datoros). Izvēlieties vienu, un Omarchy to instalēs, iestatīs ar saprātīgiem noklusējumiem un piemēros tam jūsu pašreizējo tēmu.

## Kā padarīt vienu par noklusējumu

Pārlūka instalēšana to nepadara par noklusējumu. Lai pārslēgtos, dodieties uz _Setup > Defaults > Browser_ un izvēlieties vienu. Pašreizējais noklusējums ir atzīmēts ar ķeksīti, un, ja izvēlēsieties pārlūku, kura jums vēl nav, tas vispirms tiks instalēts.

No termināļa tas ir šāds:

```bash
omarchy default browser firefox
```

Palaidiet to bez argumenta, un tas pateiks pašreizējo noklusējumu. Tas iestata noklusējumu visai sistēmai, tāpēc līdzi seko ne tikai Omarchy karstie taustiņi. Viss, kas atver saiti, no tērzēšanas lietotnes līdz termināļa komandai, dosies uz jūsu izvēlēto pārlūku.

## Copy URL un Download Video

Chromium saimes pārlūkiem (pašam Chromium, Chrome, Edge, Brave un Brave Origin) līdzi nāk trīs Omarchy paplašinājumi: divi, kas sniedzas ārpus pārlūka uz pārējo jūsu sistēmu, un viens, kas sakārto WhatsApp.

**Copy URL** ar `Alt + Shift + L` ievieto pašreizējās cilnes adresi jūsu starpliktuvē. Tas ir ātrāk nekā klikšķināt adreses joslā un kopēt, un, tā kā tas iet caur sistēmas starpliktuvi, nevis pārlūka starpliktuvi, jūs saņemat Omarchy paziņojumu, kas to apstiprina, un URL uzreiz ir pieejams [starpliktuves vēsturē](11-unified-clipboard-history.md) un katrā citā lietotnē. Ir arī rīkjoslas poga, ja dodat priekšroku klikšķināšanai.

**Download Video** ar `Alt + Shift + D` paņem video, kas tiek atskaņots jūsu skatītajā lapā. Tas nodod URL [yt-dlp](https://github.com/yt-dlp/yt-dlp), tāpēc tas darbojas daudz plašāk, ne tikai YouTube, un lejupielāde nonāk `~/Videos`. Progress tiek rādīts tajā pašā ekrāna displejā, ko izmanto skaļums un spilgtums, un tas atjauninās uz vietas, nevis krājas paziņojumos. Iestatiet `OMARCHY_YTDLP_DIR`, ja vēlaties, lai faili nonāktu citur. Skatiet [FAQ](51-faq.md), lai uzzinātu, kur likt vides mainīgos.

Abi paplašinājumi sazinās ar Omarchy caur nelielu palīgu, kas jums tiek instalēts kopā ar pārlūku. Tieši tas ļauj tīmekļa lapas video nonākt jūsu mājas direktorijā un URL nonākt jūsu starpliktuves vēsturē, ko parasts paplašinājums pats par sevi nevar izdarīt.

**WhatsApp Slim** liek WhatsApp Web sekot jūsu sistēmas tēmai un sakļauj tā tērzēšanas sarakstu, kad logs ir šaurs.

Tie ir tikai Chromium saimei. Firefox un Zen tos nesaņem.

## Firefox un Zen

Firefox un Zen ir cita saime, tāpēc pret tiem attieksme ir citāda: Omarchy tos iestata ar saprātīgiem noklusējumiem un pārslēdz vietējā Wayland režīmā (Wayland ir displeja sistēma, kurā darbojas Omarchy), ko jūs vēlaties daļējai mērogošanai un plūdenai skārienpaliktņa ritināšanai.

Tie nesaņem iepriekš minētos Chromium paplašinājumus, un Omarchy tos nenoformē, tāpēc tās pieredzes daļas jums jāiestata pašiem.

## Ladybird

Ladybird ir no nulles uzrakstīts pārlūks ar savu dzinēju, nevis Chromium vai Firefox dzinēju. Tas vēl ir alfa versijā, tāpēc rēķinieties, ka dažas vietnes vēl nedarbosies, un Omarchy to instalē tādu, kāds tas ir: bez paplašinājumiem, bez tēmas, bez politikām. Tam nav arī privāta loga, tāpēc `Super + Shift + Alt + B` to atver ar pagaidu profilu, kas tiek dzēsts, kad to aizverat. [Tīmekļa lietotnes](19-web-apps.md) turpina darboties Chrome vai Chromium.

## Kā kādu atkal noņemt

Jebkuru no šiem pārlūkiem, ieskaitot Chrome, var atkal noņemt sadaļā _Remove > Browser_. Saites tad dosies uz Chrome vai Chromium, ja otrs vēl ir instalēts.
