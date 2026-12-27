# Augšējā josla

Josla ekrāna augšmalā ir augšējā josla. Tā rāda jūsu darbvietas, pulksteni un skaņas, tīkla, akumulatora un pārējo lietu stāvokli, un katra ikona tajā atver paneli, kur jūs šīs lietas maināt. Tas ir vienīgais darbvirsmas elements, kas vienmēr ir redzams ekrānā, tāpēc ir vērts zināt, ko dara visi tie mazie glifi.

Augšējā josla ir daļa no Omarchy čaulas — vienas programmas, kas zīmē arī izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Tāpēc tā lieliski sader ar visu pārējo un tāpēc panelis atveras uzreiz, nevis palaiž jaunu lietotni.

## Kas tajā ir pēc noklusējuma

Augšējai joslai ir trīs sadaļas:

- **Kreisajā pusē:** Omarchy logotips (kas atver Omarchy izvēlni) un darbvietu rādītāji.
- **Centrā:** statusa [rādītāji](#indicators), pulkstenis, Elsewhen (pasaules pulkstenis), laikapstākļi un Omarchy atjauninājuma nozīmīte.
- **Labajā pusē:** sistēmas tekne (ikonas no darbojošām lietotnēm), tastatūras izkārtojums, aģenti, bluetooth, audio, tīkls, displejs un barošana.

![Augšējās joslas kreisā puse: Omarchy logotips un darbvietu numuri](images/top-bar-left.webp)
![Augšējās joslas centrs: statusa rādītāji, pulkstenis, pasaules pulkstenis un laikapstākļi](images/top-bar-center.webp)

![Augšējās joslas labā puse: tekne, pēc tam aģenti, bluetooth, audio, displejs, tīkls un barošana](images/top-bar-right.webp)

Daži no tiem parādās tikai tad, kad tiem ir kas sakāms:

- Tastatūras izkārtojums parādās tikai tad, ja esat konfigurējis vairāk nekā vienu izkārtojumu vai ievades metodi.
- Atjauninājuma nozīmīte parādās tikai tad, kad gaida Omarchy atjauninājums.
- Kameras logrīks parādās labajā pusē, kamēr jūsu tīmekļa kamera tiek lietota, ar gamma, kontrastu un piesātinājumu tās attēlam.
- Shure MV7+ logrīks parādās labajā pusē, kamēr tas mikrofons ir pievienots.

## Klikšķināšana

Gandrīz katrs logrīks kaut ko dara ar kreiso, labo un vidējo klikšķi, un vairāki reaģē uz ritināšanu. Šī ir daļa, ko cilvēki palaiž garām: labajā un vidējā pogā slēpjas daudz kā laba.

| Logrīks | Kreisais | Labais | Vidējais / ritināšana |
| --- | --- | --- | --- |
| Izvēlne | Omarchy izvēlne | Jauns terminālis | — |
| Darbvietas | Fokusēt to darbvietu šajā monitorā | — | Ritināšana: nākamā/iepriekšējā darbvieta |
| Pulkstenis | Kalendāra uznirstošais logs | Pārslēgt etiķetes formātu ciklā | Vidējais: laika joslas izvēlne |
| Pasaules pulkstenis | Pasaules pulksteņa panelis | Atsvaidzināt | Vidējais: atsvaidzināt |
| Laikapstākļi | Prognozes uznirstošais logs | Pilni laikapstākļi kā paziņojums | Vidējais: atsvaidzināt |
| Audio | Audio panelis | Izslēgt skaņu | Vidējais: panelis · ritināšana: skaļums |
| Mikrofons | Izslēgt mikrofonu | — | Vidējais: audio panelis · ritināšana: ievades skaļums |
| Tīkls | Tīkla panelis | — | — |
| Bluetooth | Bluetooth panelis | Pārslēgt radio | — |
| Displejs | Displeja panelis | — | Ritināšana: spilgtums |
| Barošana | Barošanas panelis | Pārslēgt akumulatora procentus | — |
| Multivide | Atskaņot/pauzēt | Vāka attēla uznirstošais logs | Vidējais: nākamais · ritināšana: iepriekšējais/nākamais |
| Aģenti | Aģentu panelis | Palaist jūsu aģentu | Vidējais: atsvaidzināt lietojumu |
| Tekne | Novietot kursoru, lai atklātu atvilktni | Labais klikšķis uz ševrona, lai pārvaldītu | — |
| Omarchy atjauninājums | Palaist atjauninājumu | — | — |

Ne viss šajā tabulā jūsu augšējā joslā ir jau no sākuma. Multivides logrīks (kas pašlaik skan, ar ritinošu celiņu un izpildītāju) un mikrofona logrīks abi ir iebūvēti, bet pēc noklusējuma izslēgti. Pievienojiet tos, ja vēlaties, kā aprakstīts sadaļā [joslas pārkārtošana](#rearranging-the-bar).

## Paneļi

Klikšķis uz ikonas augšējā joslā atver paneli, kas ir kārtīgs uznirstošais logs ar slīdņiem, sarakstiem un tastatūras navigāciju, nevis rīka padoms. Katram ir arī karstais taustiņš, tāpēc jums nekad nav jātrāpa 16 pikseļu glifam:

| Karstais taustiņš | Panelis |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Tīkls |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Displejs |
| `Super + Ctrl + P` | Barošana |
| `Super + Ctrl + Alt + D` | Kalendārs |
| `Super + Ctrl + Alt + E` | Pasaules pulkstenis |
| `Super + Ctrl + X` | Aģenti |
| `Super + Ctrl + 1-9` | Pārslēgt n-to paneli labajā sadaļā |

Bluetooth, Audio, Display un Power ir arī Omarchy izvēlnē sadaļā _Setup > Hardware_, un Wi-Fi sadaļā _Setup > Network_, katrs tik ilgi, kamēr tā ikona ir joslā.

Paneļi nav tikai rādījumi. Tajos jūs patiešām darāt vajadzīgo:

- **Audio** ir galvenā skaļuma slīdnis, izvades ierīces izvēlne un mikseris katrai lietotnei, tāpēc jūs varat pieklusināt to vienu pārlūka cilni, neaiztiekot visu pārējo.
- **Network** meklē Wi-Fi, rāda signāla stiprumu, izveido savienojumu un ļauj izvēlēties DNS nodrošinātāju.
- **Bluetooth** uzskaita jūsu ierīces ar savienošanu/atvienošanu un akumulatora līmeņiem. Jaunas ierīces savienošana pārī ir aprakstīta sadaļā [skaņa un Bluetooth](#sound-and-bluetooth).
- **Power** rāda jūsu akumulatora uzlādi, izmēru un veselību, un cik daudz akumulatora patērēja pēdējais miegs. Tas attēlo pēdējo 24 stundu akumulatora līmeni un laiku pie barošanas (novietojiet kursoru uz stundas, lai redzētu, ko tā patērēja) līdzās jūsu ekrāna ieslēgšanas laikam. Tas arī ierobežo uzlādi, lai saudzētu akumulatoru (ar vienreizēju uzpildīšanu līdz 100% ceļojumiem), un pārslēdz barošanas profilus (tas atceras atsevišķu izvēli akumulatoram un AC).
- **Display** rāda vienu displeju vienā reizē ar tā spilgtumu, teksta izmēru, mērogu, izšķirtspēju un atsvaidzes biežumu. Ja ekrānu ir vairāki, karte zemāk rāda tos visus to relatīvajos izmēros: velciet vienu blakus otram, lai tos sakārtotu, ar labo pogu noklikšķiniet uz viena, lai to pagrieztu, vai pārslēdziet visu konfigurāciju starp Extend un Mirror. Vairāk skatiet sadaļā [monitori](34-monitors.md).
- **Clock** atver mēneša režģi ar ISO nedēļu numuriem un pārslēgšanos starp mēnešiem.
- **World clock** katrai pilsētai tur vienu rindu ar tās laikapstākļiem un to, kā tai paiet diena. Meklēšana atrod gan pilsētas, gan laika joslas, tāpēc Fort Lauderdale ir Fort Lauderdale, nevis New York. Ja rindā augšā nosaukta nepareiza pilsēta, noklikšķiniet uz tās un pasakiet, kur atrodaties. Izvēlieties vietu citā laika joslā, un sistēmas pulkstenis arī pārvietosies uz turieni, kas ir ērti ceļojot. Novietojiet kursoru uz pilsētas un noklikšķiniet uz personas pogas, lai norādītu, kas tur dzīvo: parastus vārdus vai `@` GitHub lietotājvārdus, lai līdzi parādītos arī viņu sejas.

Katrs panelis pieņem gan tastatūru, gan peli: bultiņas pārvieto, `Return` aktivizē, `Tab` pāriet uz blakus paneli un `Esc` aizver.

`Super + Ctrl + 1-9` skaita paneļus no kreisās uz labo labajā sadaļā, izlaižot tekni, jo tai nav sava paneļa. Tāpēc numurs atbilst ikonai, uz kuru jūs norādītu.

### Tailscale un Dropbox

Vēl divi logrīki parādās augšējā joslā tikai tad, kad instalējat atbilstošo pakalpojumu no _Install > Service_, un abi dara vairāk nekā tikai ziņo par statusu. Pašus pakalpojumus skatiet sadaļā [komerciālās lietotnes un pakalpojumi](22-commercial-apps-services.md).

**Tailscale** panelis savieno un atvieno jūsu tailnet (privāto tīklu, ko Tailscale izveido no jūsu ierīcēm), pārslēdzas starp kontiem un izvēlas izejas mezglu — ierīci, caur kuru iziet jūsu interneta trafiks (tajā sarakstā parādās gan jūsu ierīces, gan Mullvad reģioni).

Tas arī pārlūko jūsu ierīces. Kad viena ir atlasīta, `s` nosūta tai failus ar Taildrop, Tailscale failu pārsūtīšanu, kas ir ātrākais veids, kā pārvietot failu uz jūsu tālruni vai citu klēpjdatoru. `c` kopē ierīces IP, `n` tās nosaukumu un `d` tās pilno DNS nosaukumu. Katrā ierīces rindā ir arī sūtīšanas poga, ja drīzāk klikšķinātu. Tas pats no termināļa ir `omarchy tailscale send <machine> [file...]`. Vairāk skatiet sadaļā [tīklošana](36-networking.md).

**Dropbox** panelis apstrādā pieteikšanos, rāda, cik daudz krātuves esat izmantojis, un uzskaita nesen sinhronizētos failus.

Jebkura pakalpojuma noņemšana noņem arī tā logrīku no augšējās joslas.

## Skaņa un Bluetooth

Divi paneļi aptver visu par to, ko jūs dzirdat un kas dzird jūs: Audio ar `Super + Ctrl + A` un Bluetooth ar `Super + Ctrl + B`. Abi atveras arī no to ikonām augšējā joslā.

### Bluetooth austiņu, skaļruņu, peļu un tastatūru pievienošana

1. Ieslēdziet ierīcē savienošanas pārī režīmu. Parasti tas ir garš spiediens uz tās barošanas vai Bluetooth pogas, līdz sāk mirgot gaismiņa.
2. Atveriet Bluetooth paneli ar `Super + Ctrl + B`. Tas sāk meklēt, tiklīdz atveras. Ja Bluetooth ir izslēgts, vispirms ieslēdziet to panelī.
3. Atrodiet ierīci sadaļā _AVAILABLE_ un nospiediet _Pair_.

Tas ir viss. Ierīce pārvietojas uz _CONNECTED_, un no tā brīža tā pati atjauno savienojumu, kad tiek ieslēgta tuvumā. Kamēr tā ir prom, tā paliek panelī sadaļā _PAIRED_, kur jūs varat to manuāli _Connect_, _Disconnect_ vai _Forget_, lai sāktu no jauna.

Ja pēc austiņu pievienošanas skaņa joprojām nāk no klēpjdatora, izvēlieties tās kā izvadi Audio panelī.

### Skaņas izvades un ievades vietas izvēle

Audio panelim ir trīs daļas:

- _OUTPUT_ ir skaļums un visas vietas, kur skaņa var nonākt: klēpjdatora skaļruņi, austiņas, monitors caur HDMI, Bluetooth skaļrunis. Noklikšķiniet uz vienas, lai sūtītu visu uz turieni, ieskaitot to, kas jau skan. AirPods ar trokšņu slāpēšanu šeit rāda arī savu akumulatoru un trīs klausīšanās režīmus: _Noiseless_ izslēdz pasauli, _Adaptive_ pielāgojas tai un _Transparent_ ielaiž to iekšā.
- _INPUT_ dara to pašu mikrofoniem.
- _SOURCES_ uzskaita katru lietotni, kas pašlaik rada skaņu, ar tās pašas skaļumu, tāpēc jūs varat pieklusināt vienu pārlūka cilni vai spēli, neaiztiekot pārējo. Tas parādās tikai tad, kamēr kaut kas skan.

Uz tastatūras skaļuma un skaņas izslēgšanas taustiņi dara gaidīto, un `Alt` kopā ar skaļuma palielināšanu vai samazināšanu pārvietojas smalkākos soļos. `Shift + Mute` pāriet uz nākamo izvadi, kas ir ātrs veids, kā pārslēgties starp skaļruņiem un austiņām. Mikrofona izslēgšanas taustiņš izslēdz mikrofonu.

### No termināļa

| Komanda | Ko tā dara |
| --- | --- |
| `omarchy bluetooth status` | Vai Bluetooth ir ieslēgts un kas ir pievienots |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radio, ko atceras arī pēc pārstartēšanas |
| `omarchy bluetooth scan` | Meklēt tuvumā esošas ierīces |
| `omarchy bluetooth pair "AirPods Pro"` | Savienot pārī, uzticēties un pievienot ierīci pēc nosaukuma vai adreses |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tas pats, ko paneļa pogas |
| `omarchy audio output switch` | Pāriet uz nākamo izvadi |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Skaļums, vai `+1` un `-1` smalkiem soļiem |
| `omarchy audio input mute` | Izslēgt vai ieslēgt mikrofonu |

Ja skaņa vai Bluetooth pārstāj darboties pavisam, skatiet [problēmu novēršana](50-troubleshooting.md).

## Rādītāji

Mazā kopa centrā ir rādītāju logrīks. Tie ir statusa glifi režīmiem, ko esat ieslēdzis: netraucēt, nakts apgaismojums, rindā ievietots [atgādinājums](13-reminders.md), aktīva ekrāna ierakstīšana un palikšana nomodā, kā arī sarkani brīdinājumi, kamēr ieslēgts sudo bez paroles vai [pieteikšanās bez paroles](49-security.md#passwordless-login). Tie iedegas, kad režīms ir aktīvs, un citādi netraucē. Novietojiet kursoru tieši blakus tiem, kur sēdētu neaktīvie, un tie parādīsies aptumšoti, tāpēc jūs varat noklikšķināt uz viena, lai to ieslēgtu, nezinot tā karsto taustiņu. Noklikšķinot uz aktīva, tas izslēdzas. Vēl viens ir tikai statusam: attāla sesija iedegas sarkanā krāsā, kamēr kāds ir savienots ar šo ierīci caur gliff. Paši režīmi ir aprakstīti sadaļā [pārslēgi](16-toggles-idle-screensaver.md).

Ja drīzāk vēlaties, lai tie vienmēr būtu redzami, iestatiet `alwaysShow` uz `true` ierakstam `omarchy.indicators` [konfigurācijas failā](#the-config-file). Un, ja jums rūp tikai daži no tiem, uzskaitiet vēlamos parametrā `items`: `["Dnd", "Reminder", "NightLight"]`. Jums var būt vairāki rādītāju logrīki, tāpēc dažādas sadaļas var rādīt dažādas apakškopas.

## Joslas pārkārtošana

Jums nav jāatver konfigurācijas fails, lai kaut ko pārvietotu. Jūs to darāt ar peli:

- **Pārvietot joslu.** Satveriet tukšu joslas vietu ap centru un velciet to uz citu ekrāna malu, un josla pārvietosies uz turieni. Kreisā, labā, augšējā vai apakšējā mala — visas der, un katrs logrīks pielāgojas (vertikālās joslas pāriet uz kompaktām tikai ikonu formām). Klikšķis un turēšana sāk to pašu vilkšanu.
- **Mainīt tās fonu.** Veiciet dubultu kreiso klikšķi tajā pašā tukšajā vietā, lai pārslēgtu joslas fonu ciklā no caurspīdīga uz stiklainu uz necaurspīdīgu.
- **Pārvietot logrīku.** Velciet jebkuru logrīku, lai to pārkārtotu vai iemestu citā sadaļā. Pārējie logrīki pabīdās, lai atbrīvotu vietu tur, kur tas nolaidīsies.

Joslas vidus ir kaste: viss, kas tajā atrodas, paliek centrēts kā viena grupa, un logrīki abās tās pusēs karājas pie tās malām. Kamēr velkat logrīku, kaste parādās kā kontūra vai kā līnija pāri joslai, kad tā ir tukša, un jūs varat nomest logrīku tajā vai blakus tai. Kad nomešana nonāktu kastē, kaste izaug, lai uzņemtu logrīku.

Logrīks, ko vēlaties turēt līdzās, bet ne vienmēr redzamu, var nonākt teknes atvilktnē: velciet to uz tekni, un atvilktne atvērsies, lai to uzņemtu. Tas tur atrodas aiz lietotņu ikonām, parādās ikreiz, kad parādās atvilktne, un tur savu atvilktni atvērtu, kamēr tā panelis ir atvērts. Velciet to atpakaļ uz joslu, lai to atgrieztu.

Ja drīzāk izvēlētos no izvēlnes, _Appearance > Menu Bar_ ir novietojums, un _Background_ izvēlas, kā josla tiek zīmēta: _Opaque_, _Glassy_ (caurspīdīga, ar aizmugurē esošo izpludinātu) vai _Clear_.

Tām pašām lietām ir komandas, kas ir tieši tas, ko vēlaties [dotfiles](44-dotfiles.md) konfigurācijai:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Lai logrīku pievienotu vai noņemtu pavisam, izmantojiet spraudņu komandas. `omarchy plugin list` izdrukā katru logrīku, ko čaula pazīst, ar tā id, un pēc tam:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Uzdevumjosla vai izvēlņu josla

Vēl trīs logrīki ir iebūvēti un pēc noklusējuma izslēgti joslai, kas darbojas kā tā, kas bija datorā, no kura nācāt. Tie parādās joslā augšā vai apakšā.

| Logrīks | Kas tas ir | Kā to ieslēgt |
| --- | --- | --- |
| Logu saraksts | Darbvietas logi pēc ikonas un virsraksta. Noklikšķiniet uz viena, lai to fokusētu vai minimizētu to, kurā atrodaties; vidējais klikšķis to aizver | `omarchy plugin enable omarchy.window-list` |
| Izvēlņu josla | Izvēlnes lietotnei, kurā atrodaties, un tās logiem, un viena sistēmai, kad Omarchy izvēlne nav joslā | `omarchy plugin enable omarchy.menu-bar` |
| Ekrāna virsraksts | Omarchy versija un brīvā atmiņa | `omarchy plugin enable omarchy.screen-title` |

Logu saraksts un izvēlņu josla arī atgriež minimizētos logus. Bez neviena no tiem doks, kas ir izslēgts, parādās, kamēr logs ir minimizēts.

Omarchy izvēlne blakus savam logotipam var nest vārdu, piemēram, Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Joslas slēpšana

`Super + Shift + Space` izslēdz joslu un ieslēdz to atpakaļ. Paneļi un karstie taustiņi turpina darboties, jūs vienkārši iegūstat pikseļus atpakaļ. Tas ir arī izvēlnē sadaļā _Appearance > Menu Bar > Hide_.

## Konfigurācijas fails

Viss tas glabājas `~/.config/omarchy/shell.json` ar atslēgu `bar`. Šeit ir saīsināta versija:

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

Katrs logrīks ir viens ieraksts vienā no pieciem izkārtojuma masīviem, un tā iestatījumi atrodas tieši tajā ierakstā. Nav atsevišķa iestatījumu faila un nav `config` apakšobjekta. Pulksteņa `format`, `formatAlt` (uz ko pārslēdz labais klikšķis ciklā) un `verticalFormat` visi atrodas tieši tur, ierakstā `{ "id": "omarchy.clock" }`.

`center` ir kaste joslas vidū: viss tajā ir centrēts ekrānā kā viena grupa. `centerBegin` un `centerEnd` karājas abās kastes pusēs, un tā pulkstenis paliek precīzi centrā, pat kad laikapstākļi un atjauninājuma nozīmīte nāk un iet. Ievietojiet `center` vairāk nekā vienu logrīku, un tie tiks centrēti kopā; atstājiet to tukšu, un `centerBegin` un `centerEnd` satiekas joslas vidū.

Viens noteikums, ko vērts iegaumēt: **kad jums ir savs `shell.json`, tieši tas ir noteicošais**. Kamēr neko nepielāgojat, čaula lasa Omarchy noklusējuma failu. Tiklīdz velkat logrīku, palaižat `omarchy bar` vai pats rediģējat failu, tas ir jūsu. Omarchy neapvieno savus noklusējumus jūsu failā, tāpēc jauni noklusējuma logrīki turpmākajos Omarchy izlaidumos jūsu joslā automātiski neparādīsies. `omarchy bar defaults` atgriež piegādāto izkārtojumu ikreiz, kad vēlaties sākt no tīras lapas.

Tajā pašā failā augšējā līmenī, ārpus `bar` atslēgas, glabājas arī jūsu dīkstāves laiki. Skatiet [dīkstāve](16-toggles-idle-screensaver.md#idle).
