# Augšējā josla

Josla gar ekrāna augšpusi ir augšējā josla. Tā rāda jūsu darbvietas, pulksteni un skaņas, tīkla, akumulatora un pārējo stāvokli, un katra ikona tajā atver paneli, kurā šīs lietas maināt. Tā ir vienīgā darbvirsmas daļa, kas vienmēr ir redzama ekrānā, tāpēc ir vērts zināt, ko visas šīs mazās zīmes dara.

Augšējā josla ir daļa no Omarchy čaulas, vienīgās programmas, kas zīmē arī izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Tāpēc tā lieliski sader ar visu pārējo un panelis atveras uzreiz, nevis palaiž jaunu lietotni.

## Kas tajā ir pēc noklusējuma

Augšējai joslai ir trīs sadaļas:

- **Kreisā:** Omarchy logotips (kas atver Omarchy izvēlni) un darbvietu indikatori.
- **Centrā:** statusa [indikatori](#indicators), pulkstenis, Elsewhen (pasaules pulkstenis), laikapstākļi un Omarchy atjauninājuma nozīmīte.
- **Labā:** sistēmas tekne (ikonas no palaistajām lietotnēm), tastatūras izkārtojums, aģenti, bluetooth, audio, tīkls, displejs un barošana.

![Augšējās joslas kreisā puse: Omarchy logotips un darbvietu numuri](images/top-bar-left.webp)
![Augšējās joslas centrs: statusa indikatori, pulkstenis, pasaules pulkstenis un laikapstākļi](images/top-bar-center.webp)

![Augšējās joslas labā puse: tekne, pēc tam aģenti, bluetooth, audio, displejs, tīkls un barošana](images/top-bar-right.webp)

Dažas no tām parādās tikai tad, kad tām ir ko teikt:

- Tastatūras izkārtojums parādās tikai tad, ja esat konfigurējis vairāk nekā vienu izkārtojumu vai ievades metodi.
- Atjauninājuma nozīmīte parādās tikai tad, kad gaida Omarchy atjauninājums.
- Kamēr izmantojat tīmekļa kameru, labajā pusē parādās kameras logrīks ar tās attēla gamma, kontrastu un piesātinājumu.
- Kamēr šis mikrofons ir pievienots, labajā pusē parādās Shure MV7+ logrīks.

## Klikšķināšana

Gandrīz katrs logrīks kaut ko dara ar kreiso, labo un vidējo klikšķi, un vairāki reaģē uz ritināšanu. Šī ir daļa, ko cilvēki palaiž garām: ar labo un vidējo pogu slēpjas daudz labu lietu.

| Logrīks | Kreisais | Labais | Vidējais / ritināšana |
| --- | --- | --- | --- |
| Izvēlne | Omarchy izvēlne | Jauns terminālis | — |
| Darbvietas | Fokusēt šo darbvietu šajā monitorā | — | Ritināšana: nākamā/iepriekšējā darbvieta |
| Pulkstenis | Kalendāra uznirstošais logs | Cikliski mainīt etiķetes formātu | Vidējais: laika joslu izvēlne |
| Pasaules pulkstenis | Pasaules pulksteņa panelis | Atsvaidzināt | Vidējais: atsvaidzināt |
| Laikapstākļi | Prognozes uznirstošais logs | Pilni laikapstākļi kā paziņojums | Vidējais: atsvaidzināt |
| Audio | Audio panelis | Izslēgt skaņu | Vidējais: panelis · ritināšana: skaļums |
| Mikrofons | Izslēgt mikrofonu | — | Vidējais: audio panelis · ritināšana: ievades skaļums |
| Tīkls | Tīkla panelis | — | — |
| Bluetooth | Bluetooth panelis | Pārslēgt radio | — |
| Displejs | Displeja panelis | — | Ritināšana: spilgtums |
| Barošana | Barošanas panelis | Pārslēgt akumulatora procentus | — |
| Multivide | Atskaņot/pauzēt | Vāka attēla uznirstošais logs | Vidējais: nākamais · ritināšana: iepriekšējais/nākamais |
| Aģenti | Aģentu panelis | Palaist savu aģentu | Vidējais: atsvaidzināt izmantojumu |
| Tekne | Virzīt kursoru, lai atklātu atvilktni | Labais klikšķis uz ševrona, lai pārvaldītu | — |
| Omarchy atjauninājums | Palaist atjauninājumu | — | — |

Ne viss šajā tabulā uzreiz ir jūsu augšējā joslā. Multivides logrīks (kas pašlaik skan, ar ritinošu dziesmu un izpildītāju) un mikrofona logrīks abi ir iebūvēti, bet pēc noklusējuma izslēgti. Pievienojiet tos, ja vēlaties, kā aprakstīts sadaļā [joslas pārkārtošana](#rearranging-the-bar).

## Paneļi

Klikšķinot uz ikonas augšējā joslā, atveras panelis, kas ir kārtīgs uznirstošais logs ar slīdņiem, sarakstiem un tastatūras navigāciju, nevis rīka padoms. Katram ir arī karstais taustiņš, tāpēc jums nekad nav jātēmē uz 16 pikseļu zīmi:

| Karstais taustiņš | Panelis |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Pārslēgt n-to paneli labajā sadaļā |

Bluetooth, Audio, Display un Power ir arī Omarchy izvēlnē sadaļā _Iestatīšana > Aparatūra_, un Wi-Fi sadaļā _Iestatīšana > Tīkls_, katrs tik ilgi, kamēr tā ikona ir uz joslas.

Paneļi nav tikai rādījumi. Tajos jūs patiešām darāt vajadzīgo:

- **Audio** ir galvenais skaļuma slīdnis, izvades ierīces izvēlne un mikseris katrai lietotnei, tāpēc varat pieklusināt to vienu pārlūka cilni, neaizskarot visu pārējo.
- **Tīkls** meklē Wi-Fi, rāda signāla stiprumu, izveido savienojumu un ļauj izvēlēties DNS nodrošinātāju.
- **Bluetooth** uzskaita jūsu ierīces ar savienošanu/atvienošanu un akumulatora līmeņiem. Jaunas ierīces savienošana pāri ir aprakstīta sadaļā [skaņa un Bluetooth](#sound-and-bluetooth).
- **Barošana** rāda jūsu akumulatora uzlādi, izmēru un veselību, un cik daudz akumulatora patērēja pēdējā miega reize. Tas attēlo pēdējo 24 stundu akumulatora līmeni un laiku pie barošanas (virziet kursoru uz stundu, lai redzētu, ko tā patērēja) līdzās jūsu ekrāna ieslēgšanas laikam. Tas arī ierobežo uzlādi, lai saudzētu akumulatoru (ar vienreizēju uzlādi līdz 100% ceļojumiem), un pārslēdz barošanas profilus (tas atceras atsevišķu izvēli akumulatoram un AC).
- **Displejs** rāda vienu displeju vienā reizē ar tā spilgtumu, teksta izmēru, mērogu, izšķirtspēju un atsvaidzes intensitāti. Ja ekrānu ir vairāk nekā viens, karte zemāk rāda tos visus to relatīvajos izmēros: velciet vienu blakus otram, lai tos sakārtotu, ar labo pogu noklikšķiniet uz viena, lai to pagrieztu, vai pārslēdziet visu iestatījumu starp Paplašināt un Spoguļot. Vairāk skatiet sadaļā [monitori](34-monitors.md).
- **Pulkstenis** atver mēneša režģi ar ISO nedēļu numuriem un mēnešu pārslēgšanu.
- **Pasaules pulkstenis** katrai pilsētai saglabā rindu ar tās laikapstākļiem un to, kā paiet tās diena. Meklēšana atrod gan pilsētas, gan laika joslas, tāpēc Fort Lauderdale ir Fort Lauderdale, nevis Ņujorka. Ja rinda augšpusē nosauc nepareizu pilsētu, noklikšķiniet uz tās un pasakiet, kur atrodaties. Izvēlieties vietu citā laika joslā, un sistēmas pulkstenis arī pārvietojas turp, kas ir ērti ceļojot. Virziet kursoru uz pilsētu un noklikšķiniet uz personas pogas, lai pateiktu, kurš tur dzīvo: vienkārši vārdi vai `@` GitHub lietotājvārdi, lai atnestu līdzi viņu sejas.

Katrs panelis pieņem gan tastatūru, gan peli: bultiņas pārvieto, `Return` aktivizē, `Tab` pāriet uz blakus paneli, un `Esc` aizver.

`Super + Ctrl + 1-9` skaita paneļus no kreisās uz labo labajā sadaļā, izlaižot tekni, jo tai nav sava paneļa. Tāpēc numurs atbilst ikonai, uz kuru jūs rādītu.

### Tailscale un Dropbox

Vēl divi logrīki parādās augšējā joslā tikai tad, kad no _Instalēt > Pakalpojums_ instalējat atbilstošo pakalpojumu, un abi dara vairāk nekā tikai rāda statusu. Pašus pakalpojumus skatiet sadaļā [komerciālās lietotnes un pakalpojumi](22-commercial-apps-services.md).

**Tailscale** panelis savieno un atvieno jūsu tailnet (privāto tīklu, ko Tailscale izveido no jūsu ierīcēm), pārslēdzas starp kontiem un izvēlas izejas mezglu, ierīci, caur kuru iziet jūsu interneta trafiks (šajā sarakstā parādās gan jūsu ierīces, gan Mullvad reģioni).

Tas arī pārlūko jūsu ierīces. Kad viena ir izvēlēta, `s` nosūta tai failus ar Taildrop, Tailscale failu pārsūtīšanu, kas ir ātrākais veids, kā pārvietot failu uz jūsu tālruni vai citu klēpjdatoru. `c` kopē ierīces IP, `n` tās nosaukumu un `d` tās pilno DNS nosaukumu. Katrā ierīces rindā ir arī sūtīšanas poga, ja drīzāk vēlaties klikšķināt. Tas pats no termināļa ir `omarchy tailscale send <machine> [file...]`. Vairāk skatiet sadaļā [tīklošana](36-networking.md).

**Dropbox** panelis apstrādā pieteikšanos, rāda, cik daudz krātuves esat izmantojis, un uzskaita nesen sinhronizētos failus.

Noņemot jebkuru pakalpojumu, tā logrīks tiek noņemts no augšējās joslas.

## Skaņa un Bluetooth

Divi paneļi aptver visu par to, ko dzirdat un kas dzird jūs: Audio ar `Super + Ctrl + A` un Bluetooth ar `Super + Ctrl + B`. Abi atveras arī no to ikonām augšējā joslā.

### Bluetooth austiņu, skaļruņu, peļu un tastatūru savienošana

1. Ieslēdziet ierīci savienošanas pāri režīmā. Parasti tas ir ilgs spiediens uz tās barošanas vai Bluetooth pogas, līdz sāk mirgot gaismiņa.
2. Atveriet Bluetooth paneli ar `Super + Ctrl + B`. Tas sāk meklēt, tiklīdz atveras. Ja Bluetooth ir izslēgts, vispirms ieslēdziet to panelī.
3. Atrodiet ierīci sadaļā _PIEEJAMS_ un nospiediet _Savienot pāri_.

Tas arī viss. Ierīce pārvietojas uz augšu uz _SAVIENOTS_, un no tā brīža tā pati atjauno savienojumu, kad tiek ieslēgta tuvumā. Kamēr tā ir prom, tā paliek panelī sadaļā _SAVIENOTS PĀRĪ_, kur varat to manuāli _Savienot_, _Atvienot_ vai _Aizmirst_, lai sāktu no jauna.

Ja skaņa turpina skanēt no klēpjdatora pēc austiņu savienošanas, izvēlieties tās kā izvadi Audio panelī.

### Izvēle, kur skaņa skan un tiek uztverta

Audio panelim ir trīs daļas:

- _IZVADE_ ir skaļums un visas vietas, kur skaņa var skanēt: klēpjdatora skaļruņi, austiņas, monitors caur HDMI, Bluetooth skaļrunis. Noklikšķiniet uz vienas, lai visu nosūtītu turp, arī to, kas jau skan. AirPods ar trokšņu slāpēšanu šeit rāda arī savu akumulatoru un trīs klausīšanās režīmus: _Bez trokšņa_ bloķē pasauli, _Adaptīvais_ pielāgojas tai un _Caurspīdīgais_ to ielaiž.
- _IEVADE_ dara to pašu mikrofoniem.
- _AVOTI_ uzskaita katru lietotni, kas pašlaik rada skaņu, ar tās pašas skaļumu, tāpēc varat pieklusināt vienu pārlūka cilni vai spēli, neaizskarot pārējo. Tas parādās tikai tad, kamēr kaut kas skan.

Uz tastatūras skaļuma un skaņas izslēgšanas taustiņi dara gaidīto, un `Alt` kopā ar skaļuma palielināšanu vai samazināšanu pārvietojas smalkākos soļos. `Shift + Mute` pāriet uz nākamo izvadi, kas ir ātrs veids, kā pārslēgties starp skaļruņiem un austiņām. Mikrofona skaņas izslēgšanas taustiņš izslēdz mikrofona skaņu.

### No termināļa

| Komanda | Ko tā dara |
| --- | --- |
| `omarchy bluetooth status` | Vai Bluetooth ir ieslēgts un kas ir savienots |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radio, ko atceras pēc pārstartēšanas |
| `omarchy bluetooth scan` | Meklēt tuvumā esošas ierīces |
| `omarchy bluetooth pair "AirPods Pro"` | Savienot pāri, uzticēties un savienot ierīci pēc nosaukuma vai adreses |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tas pats, ko paneļa pogas |
| `omarchy audio output switch` | Pāriet uz nākamo izvadi |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Skaļums vai `+1` un `-1` smalkiem soļiem |
| `omarchy audio input mute` | Izslēgt vai ieslēgt mikrofona skaņu |

Ja skaņa vai Bluetooth pārstāj darboties vispār, skatiet [problēmu novēršanu](50-troubleshooting.md).

## Indikatori

Mazā kopa centrā ir indikatoru logrīks. Tās ir statusa zīmes režīmiem, ko esat ieslēdzis: netraucēt, nakts apgaismojums, rindā ievietots [atgādinājums](13-reminders.md), aktīva ekrāna ierakstīšana un palikšana nomodā, kā arī sarkani brīdinājumi, kamēr ir ieslēgts sudo bez paroles vai [pieteikšanās bez paroles](49-security.md#passwordless-login). Tās iedegas, kad režīms ir aktīvs, un citādi paliek malā. Virziet kursoru tieši blakus tām, kur sēdētu neaktīvās, un tās parādās aptumšotas, tāpēc varat noklikšķināt uz vienas, lai to ieslēgtu, nezinot tās karsto taustiņu. Noklikšķinot uz aktīvas, tā tiek izslēgta atpakaļ. Vēl viena ir tikai statusam: attāla sesija iedegas sarkanā krāsā, kamēr kāds ir savienots ar šo ierīci caur gliff. Paši režīmi ir aprakstīti sadaļā [pārslēgi](16-toggles-idle-screensaver.md).

Ja vēlaties, lai tās vienmēr būtu redzamas, iestatiet `alwaysShow` uz `true` ierakstā `omarchy.indicators` [konfigurācijas failā](#the-config-file). Un ja jums rūp tikai dažas no tām, uzskaitiet vajadzīgās `items`: `["Dnd", "Reminder", "NightLight"]`. Jums var būt vairāk nekā viens indikatoru logrīks, tāpēc dažādas sadaļas var rādīt dažādas apakškopas.

## Joslas pārkārtošana

Jums nav jāatver konfigurācijas fails, lai kaut ko pārvietotu. Jūs to darāt ar peli:

- **Pārvietot joslu.** Satveriet tukšu joslas laukumu ap centru un velciet to uz citu ekrāna malu, un josla pārvietojas turp. Kreisā, labā, augšējā vai apakšējā mala — visas der, un katrs logrīks pielāgojas (vertikālās joslas atgriežas pie kompaktām tikai ikonu formām). Klikšķis un turēšana sāk to pašu vilkšanu.
- **Mainīt tās fonu.** Veiciet dubultklikšķi ar kreiso pogu uz tās pašas tukšās vietas, lai cikliski mainītu joslas fonu no caurspīdīga uz stiklainu uz necaurspīdīgu.
- **Pārvietot logrīku.** Velciet jebkuru logrīku, lai to pārkārtotu vai iemestu citā sadaļā. Pārējie logrīki pašķiras, lai atbrīvotu vietu tur, kur tas nolaidīsies.

Joslas vidus ir kaste: viss, kas tajā atrodas, paliek centrēts kā viena grupa, un logrīki abās tās pusēs karājas pie tās malām. Kamēr velkat logrīku, kaste parādās kā kontūra vai kā līnija pāri joslai, kad tā ir tukša, un varat nomest tajā vai blakus tai. Kad nomešana nonāktu kastē, kaste izaug, lai uzņemtu logrīku.

Logrīku, ko vēlaties tuvumā, bet ne vienmēr redzamu, var ievietot teknes atvilktnē: velciet to uz tekni, un atvilktne atveras, lai to uzņemtu. Tas tur atrodas pēc lietotņu ikonām, parādās ikreiz, kad parādās atvilktne, un tur savu atvilktni atvērtu, kamēr tā panelis ir atvērts. Velciet to atpakaļ uz joslas, lai to noliktu atpakaļ.

Ja drīzāk vēlaties izvēlēties no izvēlnes, _Izskats > Izvēlnes josla_ ir pozīcija, un _Fons_ izvēlas, kā josla tiek zīmēta: _Necaurspīdīgs_, _Stiklains_ (caurspīdīgs, ar aizmugurē esošā izpludināšanu) vai _Caurspīdīgs_.

Tām pašām lietām ir komandas, kas ir tas, ko vēlaties [dotfiles](44-dotfiles.md) iestatījumam:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Lai pilnībā pievienotu vai noņemtu logrīku, izmantojiet spraudņa komandas. `omarchy plugin list` izdrukā katru logrīku, ko čaula pazīst, ar tā id, un pēc tam:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Joslas slēpšana

`Super + Shift + Space` izslēdz joslu un ieslēdz to atpakaļ. Paneļi un karstie taustiņi turpina darboties, jūs vienkārši atgūstat pikseļus. Tas ir arī izvēlnē sadaļā _Izskats > Izvēlnes josla > Slēpt_.

## Konfigurācijas fails

Viss tas tiek glabāts `~/.config/omarchy/shell.json`, zem `bar` atslēgas. Šeit ir saīsināta versija:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Katrs logrīks ir viens ieraksts vienā no pieciem izkārtojuma masīviem, un tā iestatījumi atrodas tieši šajā ierakstā. Nav atsevišķa iestatījumu faila un nav `config` apakšobjekta. Pulksteņa `format`, `formatAlt` (uz ko ciklē labais klikšķis) un `verticalFormat` visi atrodas tieši tur uz `{ "id": "omarchy.clock" }`.

`center` ir kaste joslas vidū: viss tajā ir centrēts ekrānā kā viena grupa. `centerBegin` un `centerEnd` karājas kastes abās pusēs, un tā pulkstenis paliek precīzi centrā, pat kad laikapstākļi un atjauninājuma nozīmīte nāk un iet. Ievietojiet `center` vairāk nekā vienu logrīku, un tie tiek centrēti kopā; atstājiet to tukšu, un `centerBegin` un `centerEnd` satiekas joslas vidū.

Viens noteikums, ko vērts iegaumēt: **kad jums ir savs `shell.json`, tas ir tas, kas skaitās**. Kamēr neko nepielāgojat, čaula lasa Omarchy noklusējuma failu. Tiklīdz velkat logrīku, palaižat `omarchy bar` vai rediģējat failu pats, tas pieder jums. Omarchy nesapludina savus noklusējumus jūsu failā, tāpēc jauni noklusējuma logrīki turpmākajos Omarchy izlaidumos automātiski neparādīsies jūsu joslā. `omarchy bar defaults` atgriež piegādāto izkārtojumu, kad vien vēlaties tīru sākumu.

Tajā pašā failā augšējā līmenī, ārpus `bar` atslēgas, glabājas arī jūsu dīkstāves laiki. Skatiet [dīkstāvi](16-toggles-idle-screensaver.md#idle).
