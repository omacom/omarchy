# Augšējā josla

Josla gar ekrāna augšmalu ir augšējā josla. Tā rāda jūsu darbvietas, pulksteni, kā arī skaņas, tīkla, akumulatora un pārējo lietu stāvokli, un katra ikona tajā atver paneli, kurā šīs lietas maināt. Tas ir vienīgais darbvirsmas elements, kas visu laiku ir redzams ekrānā, tāpēc ir vērts zināt, ko dara visas tās mazās zīmītes.

Augšējā josla ir daļa no Omarchy čaulas — tās vienas programmas, kas zīmē arī izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Tāpēc tā lieliski saskan ar visu pārējo un tāpēc panelis atveras uzreiz, nevis startē jaunu lietotni.

## Kas tajā ir pēc noklusējuma

Augšējai joslai ir trīs sadaļas:

- **Kreisā puse:** Omarchy logotips (kas atver Omarchy izvēlni) un darbvietu indikatori.
- **Vidus:** statusa [indikatori](#indicators), pulkstenis, Elsewhen (pasaules pulkstenis), laikapstākļi un Omarchy atjauninājuma nozīmīte.
- **Labā puse:** sistēmas tekne (ikonas no palaistajām lietotnēm), tastatūras izkārtojums, aģenti, bluetooth, audio, tīkls, displejs un barošana.

![Augšējās joslas kreisā puse: Omarchy logotips un darbvietu numuri](images/top-bar-left.webp)
![Augšējās joslas vidus: statusa indikatori, pulkstenis, pasaules pulkstenis un laikapstākļi](images/top-bar-center.webp)

![Augšējās joslas labā puse: tekne, tad aģenti, bluetooth, audio, displejs, tīkls un barošana](images/top-bar-right.webp)

Daži no tiem parādās tikai tad, kad tiem ir ko teikt:

- Tastatūras izkārtojums parādās tikai tad, ja esat konfigurējuši vairāk nekā vienu izkārtojumu vai ievades metodi.
- Atjauninājuma nozīmīte parādās tikai tad, kad gaida kāds Omarchy atjauninājums.
- Labajā pusē parādās kameras elements, kamēr tiek lietota jūsu tīmekļa kamera, ar tās attēla gammu, kontrastu un piesātinājumu.
- Labajā pusē parādās Shure MV7+ elements, kamēr ir pievienots tas mikrofons.

## Klikšķināšana apkārt

Gandrīz katrs elements kaut ko dara ar kreiso, labo un vidējo klikšķi, un vairāki reaģē uz ritināšanu. Šī ir daļa, kuru cilvēki palaiž garām: labā un vidējā poga ir tās vietas, kur slēpjas daudz kā laba.

| Elements | Kreisais klikšķis | Labais klikšķis | Vidējais / ritināšana |
| --- | --- | --- | --- |
| Izvēlne | Omarchy izvēlne | Jauns terminālis | — |
| Darbvietas | Fokusēt šo darbvietu šajā monitorā | — | Ritināšana: nākamā/iepriekšējā darbvieta |
| Pulkstenis | Kalendāra uznirstošais logs | Pārslēgt etiķetes formātu | Vidējais: laika joslu izvēlne |
| Pasaules pulkstenis | Pasaules pulksteņa panelis | Atsvaidzināt | Vidējais: atsvaidzināt |
| Laikapstākļi | Prognozes uznirstošais logs | Pilni laikapstākļi kā paziņojums | Vidējais: atsvaidzināt |
| Audio | Audio panelis | Izslēgt skaņu | Vidējais: panelis · ritināšana: skaļums |
| Mikrofons | Izslēgt mikrofonu | — | Vidējais: audio panelis · ritināšana: ievades skaļums |
| Tīkls | Tīkla panelis | — | — |
| Bluetooth | Bluetooth panelis | Pārslēgt radio | — |
| Displejs | Displeja panelis | — | Ritināšana: spilgtums |
| Barošana | Barošanas panelis | Pārslēgt akumulatora procentus | — |
| Multivide | Atskaņot/pauzēt | Vāka attēla uznirstošais logs | Vidējais: nākamais · ritināšana: iepriekšējais/nākamais |
| Aģenti | Aģentu panelis | Palaist jūsu aģentu | Vidējais: atsvaidzināt patēriņu |
| Tekne | Novietot kursoru, lai atklātu atvilktni | Labais klikšķis uz bultiņas, lai pārvaldītu | — |
| Omarchy atjauninājums | Palaist atjauninājumu | — | — |

Ne viss šajā tabulā uzreiz ir jūsu augšējā joslā. Multivides elements (kas pašlaik skan, ar ritinošu dziesmu un izpildītāju) un mikrofona elements abi ir iebūvēti, bet pēc noklusējuma izslēgti. Pievienojiet tos, ja vēlaties, kā aprakstīts sadaļā [joslas pārkārtošana](#rearranging-the-bar).

## Paneļi

Noklikšķinot uz ikonas augšējā joslā, atveras panelis, kas ir kārtīgs uznirstošais logs ar slīdņiem, sarakstiem un tastatūras navigāciju, nevis rīka padoms. Katram ir arī karstais taustiņš, tāpēc jums nekad nav jāmērķē uz 16 pikseļu zīmīti:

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

Paneļi nav tikai rādījumi. Tajos jūs patiešām darāt vajadzīgo:

- **Audio** ir galvenā skaļuma slīdnis, izvades ierīces izvēlne un mikseris katrai lietotnei, tāpēc varat pieklusināt to vienu pārlūka cilni, nepieskaroties visam pārējam.
- **Tīkls** meklē Wi-Fi, rāda signāla stiprumu, izveido savienojumu un ļauj izvēlēties DNS nodrošinātāju.
- **Bluetooth** uzskaita jūsu ierīces ar savienošanu/atvienošanu un akumulatora līmeņiem. Jaunas ierīces sapārošana ir aprakstīta sadaļā [skaņa un Bluetooth](#sound-and-bluetooth).
- **Barošana** rāda jūsu akumulatora uzlādi, izmēru un veselību, kā arī to, cik daudz akumulatora patērēja pēdējais miegs. Tas attēlo pēdējo 24 stundu akumulatora līmeni un laiku pie barošanas (novietojiet kursoru uz stundas, lai redzētu, ko tā patērēja) līdzās jūsu ekrāna ieslēgtības laikam. Tas arī ierobežo uzlādi, lai saudzētu akumulatoru (ar vienreizēju uzlādi līdz 100% gadījumiem, kad ceļojat), un pārslēdz barošanas profilus (tas atceras atsevišķu izvēli akumulatoram un AC).
- **Displejs** rāda vienu displeju vienā reizē ar tā spilgtumu, teksta izmēru, mērogu, izšķirtspēju un atsvaidzes intensitāti. Ja ekrānu ir vairāk nekā viens, karte zemāk rāda tos visus to relatīvajos izmēros: velciet vienu blakus citam, lai tos sakārtotu, ar labo klikšķi noklikšķiniet uz viena, lai to pagrieztu, vai pārslēdziet visu konfigurāciju starp Extend un Mirror. Vairāk skatiet sadaļā [monitori](34-monitors.md).
- **Pulkstenis** atver mēneša režģi ar ISO nedēļu numuriem un mēnešu pārslēgšanu.
- **Pasaules pulkstenis** katrai pilsētai tur vienu rindu ar tās laikapstākļiem un to, kā sokas tās dienai. Meklēšana atrod gan pilsētas, gan laika joslas, tāpēc Fort Lauderdale ir Fort Lauderdale, nevis New York. Ja rindā augšā nosaukta nepareiza pilsēta, noklikšķiniet uz tās un pasakiet, kur atrodaties. Izvēlieties vietu citā laika joslā, un arī sistēmas pulkstenis pārcelsies turp, kas ir ērti ceļojot. Novietojiet kursoru uz pilsētas un noklikšķiniet uz personas pogas, lai pateiktu, kurš tur dzīvo: vienkārši vārdi vai `@` GitHub lietotājvārdi, lai paņemtu līdzi arī viņu sejas.

Katrs panelis pieņem gan tastatūru, gan peli: bultiņas pārvietojas, `Return` aktivizē, `Tab` pārslēdzas uz blakus esošo paneli un `Esc` aizver.

`Super + Ctrl + 1-9` skaita paneļus no kreisās uz labo labajā sadaļā, izlaižot tekni, jo tai nav sava paneļa. Tāpēc numurs atbilst ikonai, uz kuru jūs rādītu.

### Tailscale un Dropbox

Vēl divi elementi parādās augšējā joslā tikai tad, kad instalējat atbilstošo pakalpojumu no _Install > Service_, un abi dara vairāk nekā tikai ziņo par statusu. Pašus pakalpojumus skatiet sadaļā [komerciālās lietotnes un pakalpojumi](22-commercial-apps-services.md).

**Tailscale** panelis savieno un atvieno jūsu tailnet (privāto tīklu, ko Tailscale izveido no jūsu iekārtām), pārslēdzas starp kontiem un izvēlas izejas mezglu — iekārtu, caur kuru iziet jūsu interneta datplūsma (šajā sarakstā parādās gan jūsu pašu iekārtas, gan Mullvad reģioni).

Tas arī pārlūko jūsu iekārtas. Kad viena ir izvēlēta, `s` sūta tai failus ar Taildrop, Tailscale failu pārsūtīšanu, kas ir ātrākais veids, kā pārvietot failu uz jūsu tālruni vai citu klēpjdatoru. `c` kopē iekārtas IP, `n` tās nosaukumu un `d` tās pilno DNS nosaukumu. Katrā iekārtas rindā ir arī sūtīšanas poga, ja labprātāk klikšķināt. Tas pats no termināļa ir `omarchy tailscale send <machine> [file...]`. Vairāk skatiet sadaļā [tīklošana](36-networking.md).

**Dropbox** panelis apstrādā pieteikšanos, rāda, cik daudz krātuves esat izmantojuši, un uzskaita nesen sinhronizētos failus.

Jebkura pakalpojuma noņemšana noņem arī tā elementu no augšējās joslas.

## Skaņa un Bluetooth

Divi paneļi aptver visu par to, ko jūs dzirdat un kas dzird jūs: Audio ar `Super + Ctrl + A` un Bluetooth ar `Super + Ctrl + B`. Abi atveras arī no to ikonām augšējā joslā.

### Bluetooth austiņu, skaļruņu, peļu un tastatūru savienošana

1. Ieslēdziet ierīci sapārošanas režīmā. Parasti tā ir ilgstoša tās barošanas vai Bluetooth pogas nospiešana, līdz sāk mirgot gaismiņa.
2. Atveriet Bluetooth paneli ar `Super + Ctrl + B`. Tas sāk meklēt, tiklīdz atveras. Ja Bluetooth ir izslēgts, vispirms ieslēdziet to panelī.
3. Atrodiet ierīci zem _AVAILABLE_ un nospiediet _Pair_.

Tas ir viss. Ierīce pārvietojas augšup uz _CONNECTED_, un no tā brīža tā pati atjauno savienojumu, kad tuvumā tiek ieslēgta. Kamēr tā ir prom, tā paliek panelī zem _PAIRED_, kur varat to manuāli _Connect_, _Disconnect_ vai _Forget_, lai sāktu no jauna.

Ja pēc austiņu pievienošanas skaņa joprojām nāk no klēpjdatora, Audio panelī izvēlieties tās kā izvadi.

### Kur skaņa nāk ārā un iet iekšā — izvēle

Audio panelim ir trīs daļas:

- _OUTPUT_ ir skaļums un katra vieta, kurp skaņa var iet: klēpjdatora skaļruņi, austiņas, monitors caur HDMI, Bluetooth skaļrunis. Noklikšķiniet uz vienas, lai visu sūtītu turp, tostarp to, kas jau skan.
- _INPUT_ dara to pašu mikrofoniem.
- _SOURCES_ uzskaita katru lietotni, kas pašlaik rada skaņu, ar tās pašas skaļumu, tāpēc varat pieklusināt vienu pārlūka cilni vai spēli, nepieskaroties pārējam. Tas parādās tikai tad, kamēr kaut kas skan.

Tastatūrā skaļuma un skaņas izslēgšanas taustiņi dara gaidīto, un `Alt` kopā ar skaļuma palielināšanu vai samazināšanu pārvietojas smalkākos soļos. `Shift + Mute` pāriet uz nākamo izvadi, kas ir ātrais veids, kā pārslēgties starp skaļruņiem un austiņām. Mikrofona izslēgšanas taustiņš izslēdz mikrofonu.

### No termināļa

| Komanda | Ko tā dara |
| --- | --- |
| `omarchy bluetooth status` | Vai Bluetooth ir ieslēgts un kas ir savienots |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radio, ko atceras starp pārstartēšanām |
| `omarchy bluetooth scan` | Meklēt tuvumā esošas ierīces |
| `omarchy bluetooth pair "AirPods Pro"` | Sapārot, uzticēties un savienot ierīci pēc nosaukuma vai adreses |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tas pats, ko paneļa pogas |
| `omarchy audio output switch` | Pāriet uz nākamo izvadi |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Skaļums vai `+1` un `-1` smalkiem soļiem |
| `omarchy audio input mute` | Izslēgt vai ieslēgt mikrofonu |

Ja skaņa vai Bluetooth pārstāj darboties pavisam, skatiet sadaļu [problēmu novēršana](50-troubleshooting.md).

## Indikatori

Mazā kopa vidū ir indikatoru elements. Tās ir statusa zīmītes režīmiem, kurus esat ieslēguši: netraucēt, nakts gaisma, rindā esošs [atgādinājums](13-reminders.md), aktīva ekrāna ierakstīšana un palikt nomodā, kā arī sarkani brīdinājumi, kamēr ir ieslēgts sudo bez paroles vai [pieteikšanās bez paroles](49-security.md#passwordless-login). Tās iedegas, kad režīms ir aktīvs, un citādi paliek malā. Novietojiet kursoru tieši blakus tiem, kur sēdētu neaktīvie, un tie izbalināti parādās, tāpēc varat noklikšķināt uz viena, lai to ieslēgtu, nezinot tā karsto taustiņu. Noklikšķinot uz aktīva, tas tiek izslēgts atpakaļ. Vēl viens ir tikai statusam: attāla sesija iedegas sarkanā krāsā, kamēr kāds ir savienojies ar šo iekārtu, izmantojot gliff. Paši režīmi ir aprakstīti sadaļā [slēdži](16-toggles-idle-screensaver.md).

Ja labprātāk vēlaties, lai tie vienmēr būtu redzami, iestatiet `alwaysShow` uz `true` ierakstā `omarchy.indicators` [konfigurācijas failā](#the-config-file). Un, ja jums rūp tikai daži no tiem, uzskaitiet vēlamos `items`: `["Dnd", "Reminder", "NightLight"]`. Jums var būt vairāk nekā viens indikatoru elements, tāpēc dažādas sadaļas var rādīt dažādas apakškopas.

## Joslas pārkārtošana

Jums nav jāatver konfigurācijas fails, lai pārvietotu lietas. Jūs to darāt ar peli:

- **Pārvietojiet joslu.** Satveriet tukšu joslas laukumu ap vidu un velciet to pret citu ekrāna malu, un josla pārvietosies turp. Kreisā, labā, augšējā vai apakšējā mala — visas der, un katrs elements pielāgojas (vertikālās joslas atgriežas pie kompaktām, tikai ar ikonām formām). Noklikšķināšana un turēšana sāk to pašu vilkšanu.
- **Mainiet tās fonu.** Ar dubultu kreiso klikšķi noklikšķiniet uz tās pašas tukšās vietas, lai pārslēgtu joslas fonu no caurspīdīga uz stiklainu uz necaurspīdīgu.
- **Pārvietojiet elementu.** Velciet jebkuru elementu, lai to pārkārtotu vai iemestu citā sadaļā. Pārējie elementi pabīdās malā, lai atbrīvotu vietu tur, kur tas nolaidīsies.

Joslas vidus ir kaste: viss, kas tajā atrodas, paliek centrēts kā viena grupa, un elementi abās tās pusēs karājas pie tās malām. Kamēr velkat elementu, kaste parādās kā kontūra vai kā līnija pāri joslai, kad tā ir tukša, un varat nomest tajā vai blakus tai. Kad nomešana nonāktu kastē, kaste izaug, lai uzņemtu elementu.

Elements, kuru vēlaties tuvumā, bet ne vienmēr redzeslokā, var nonākt teknes atvilktnē: velciet to uz tekni, un atvilktne atveras, lai to uzņemtu. Tas tur sēž aiz lietotņu ikonām, parādās ikreiz, kad parādās atvilktne, un tur savu atvilktni atvērtu, kamēr tā panelis ir atvērts. Velciet to atpakaļ uz joslas, lai to noliktu atpakaļ.

Ja labprātāk izvēlaties no izvēlnes, _Appearance > Menu Bar_ ir novietojums, un _Bar Background_ izvēlas, kā josla tiek zīmēta: _Opaque Bar_, _Glassy Bar_ (caurredzama, ar izplūdinātu to, kas aiz tās) vai _Clear Bar_.

Tām pašām lietām ir komandas, kas ir tas, ko vēlaties [dotfiles](44-dotfiles.md) iestatījumam:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Lai pievienotu vai noņemtu elementu pilnībā, izmantojiet spraudņu komandas. `omarchy plugin list` izdrukā katru elementu, ko čaula pazīst, ar tā id, un tad:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Joslas paslēpšana

`Super + Shift + Space` izslēdz joslu un ieslēdz to atpakaļ. Paneļi un karstie taustiņi turpina darboties, jūs vienkārši iegūstat atpakaļ pikseļus. Tas ir arī izvēlnē zem _Appearance > Menu Bar > Hide Bar_.

## Konfigurācijas fails

Tas viss tiek glabāts `~/.config/omarchy/shell.json`, zem atslēgas `bar`. Šeit ir saīsināta versija:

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

Katrs elements ir viens ieraksts vienā no pieciem izkārtojuma masīviem, un tā iestatījumi atrodas tieši tajā ierakstā. Nav atsevišķa iestatījumu faila un nav `config` apakšobjekta. Pulksteņa `format`, `formatAlt` (uz ko pārslēdz labais klikšķis) un `verticalFormat` visi atrodas tieši tur, uz `{ "id": "omarchy.clock" }`.

`center` ir kaste joslas vidū: viss tajā ir centrēts uz ekrāna kā viena grupa. `centerBegin` un `centerEnd` karājas abās kastes pusēs, un tāpēc pulkstenis paliek precīzi vidū, pat kad laikapstākļi un atjauninājuma nozīmīte nāk un iet. Ievietojiet `center` vairāk nekā vienu elementu, un tie tiek centrēti kopā; atstājiet to tukšu, un `centerBegin` un `centerEnd` satiekas joslas vidū.

Viens noteikums, ko vērts iegaumēt: **tiklīdz jums ir savs `shell.json`, tas ir tas, kas skaitās**. Kamēr neko nepielāgojat, čaula lasa Omarchy noklusējuma failu. Tiklīdz velkat elementu, palaižat `omarchy bar` vai rediģējat failu paši, tas pieder jums. Omarchy neapvieno savus noklusējumus jūsu failā, tāpēc jauni noklusējuma elementi turpmākajos Omarchy izlaidumos jūsu joslā automātiski neparādīsies. `omarchy bar defaults` atjauno piegādāto izkārtojumu ikreiz, kad vēlaties tīru lapu.

Tas pats fails augšējā līmenī, ārpus atslēgas `bar`, glabā arī jūsu dīkstāves laikus. Skatiet sadaļu [dīkstāve](16-toggles-idle-screensaver.md#idle).
