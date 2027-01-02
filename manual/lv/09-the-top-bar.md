# Augšējā josla

Josla gar ekrāna augšpusi ir augšējā josla. Tā rāda jūsu darbvietas, pulksteni un skaņas, tīkla, akumulatora un pārējo stāvokli, un katra ikona uz tās atver paneli, kurā šīs lietas maināt. Tas ir vienīgais darbvirsmas elements, kas vienmēr ir redzams ekrānā, tāpēc ir vērts zināt, ko visas šīs mazās zīmes dara.

Augšējā josla ir daļa no Omarchy čaulas, vienīgās programmas, kas zīmē arī izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Tāpēc tā perfekti sader ar visu pārējo un tāpēc panelis atveras uzreiz, nevis palaiž jaunu lietotni.

## Kas tajā ir pēc noklusējuma

Augšējai joslai ir trīs sadaļas:

- **Pa kreisi:** Omarchy logotips (kas atver Omarchy izvēlni) un darbvietu indikatori.
- **Centrā:** statusa [indikatori](#indicators), pulkstenis, Elsewhen (pasaules pulkstenis), laikapstākļi un Omarchy atjauninājuma nozīmīte.
- **Pa labi:** sistēmas tekne (ikonas no darbojošām lietotnēm), tastatūras izkārtojums, aģenti, bluetooth, audio, tīkls, displejs un barošana. Kad vairāki cilvēki [koplieto datoru](49-security.md#sharing-a-computer), beigās ir ikona pārslēgšanai starp viņiem.

![Augšējās joslas kreisā puse: Omarchy logotips un darbvietu numuri](images/top-bar-left.webp)
![Augšējās joslas centrs: statusa indikatori, pulkstenis, pasaules pulkstenis un laikapstākļi](images/top-bar-center.webp)

![Augšējās joslas labā puse: tekne, pēc tam aģenti, bluetooth, audio, displejs, tīkls un barošana](images/top-bar-right.webp)

Daži no tiem parādās tikai tad, kad tiem ir ko teikt:

- Tastatūras izkārtojums parādās tikai tad, ja esat konfigurējis vairāk nekā vienu izkārtojumu vai ievades metodi.
- Atjauninājuma nozīmīte parādās tikai tad, kad gaida Omarchy atjauninājums.
- Kamēr tiek lietota jūsu tīmekļa kamera, pa labi parādās kameras logrīks ar tās attēla gamma, kontrastu un piesātinājumu.
- Shure MV7+ logrīks parādās pa labi, kamēr ir pievienots šis mikrofons.

## Klikšķināšana

Gandrīz katrs logrīks kaut ko dara ar kreiso, labo un vidējo klikšķi, un vairāki reaģē uz ritināšanu. Šī ir daļa, ko cilvēki palaiž garām: labajā un vidējā pogā slēpjas daudz kā laba.

| Logrīks | Kreisais | Labais | Vidējais / ritināšana |
| --- | --- | --- | --- |
| Izvēlne | Omarchy izvēlne | Jauns terminālis | — |
| Darbvietas | Fokusēt šo darbvietu šajā monitorā | — | Ritināšana: nākamā/iepriekšējā darbvieta |
| Pulkstenis | Kalendāra uznirstošais logs | Cikliski pārslēgt etiķetes formātu | Vidējais: laika joslas atlasītājs |
| Pasaules pulkstenis | Pasaules pulksteņa panelis | Atsvaidzināt | Vidējais: atsvaidzināt |
| Laikapstākļi | Prognozes uznirstošais logs | Pilni laikapstākļi kā paziņojums | Vidējais: atsvaidzināt |
| Audio | Audio panelis | Izslēgt skaņu | Vidējais: panelis · ritināšana: skaļums |
| Mikrofons | Izslēgt mikrofonu | — | Vidējais: audio panelis · ritināšana: ievades skaļums |
| Tīkls | Tīkla panelis | — | — |
| Bluetooth | Bluetooth panelis | Pārslēgt radio | — |
| Displejs | Displeja panelis | — | Ritināšana: spilgtums |
| Barošana | Barošanas panelis | Pārslēgt akumulatora procentus | — |
| Multivide | Atskaņot/pauzēt | Vāka attēla uznirstošais logs | Vidējais: nākamais · ritināšana: iepriekšējais/nākamais |
| Aģenti | Aģentu panelis | Palaist savu aģentu | Vidējais: atsvaidzināt patēriņu |
| Tekne | Novietot kursoru, lai atklātu atvilktni | Labais klikšķis uz ševrona, lai pārvaldītu | — |
| Omarchy atjauninājums | Palaist atjauninājumu | — | — |

Ne viss šajā tabulā jūsu augšējā joslā ir jau no sākuma. Multivides logrīks (kas pašlaik spēlē, ar ritinošu dziesmu un izpildītāju) un mikrofona logrīks abi ir iebūvēti, bet pēc noklusējuma izslēgti. Pievienojiet tos, ja vēlaties, kā aprakstīts sadaļā [joslas pārkārtošana](#rearranging-the-bar).

## Paneļi

Noklikšķinot uz ikonas augšējā joslā, atveras panelis, kas ir kārtīgs uznirstošais logs ar slīdņiem, sarakstiem un tastatūras navigāciju, nevis rīka padoms. Katram ir arī karstais taustiņš, tāpēc jums nekad nav jātēmē uz 16 pikseļu zīmi:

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

Bluetooth, Audio, Displejs un Barošana ir arī Omarchy izvēlnē sadaļā _Iestatīšana > Aparatūra_, un Wi-Fi sadaļā _Iestatīšana > Tīkls_, katrs tik ilgi, kamēr tā ikona ir joslā.

Paneļi nav tikai rādījumi. Tajos jūs patiešām darāt lietu:

- **Audio** ir galvenā skaļuma slīdnis, izvades ierīces atlasītājs un mikseris katrai lietotnei, tāpēc varat pagriezt klusāk tieši šo vienu pārlūka cilni, nepieskaroties visam pārējam.
- **Tīkls** meklē Wi-Fi, rāda signāla stiprumu, izveido savienojumu un ļauj izvēlēties DNS nodrošinātāju.
- **Bluetooth** uzskaita jūsu ierīces ar pievienošanu/atvienošanu un akumulatora līmeņiem. Jaunas ierīces savienošana pārī ir aprakstīta sadaļā [skaņa un Bluetooth](#sound-and-bluetooth).
- **Barošana** rāda jūsu akumulatora uzlādi, izmēru un veselību, un cik daudz akumulatora patērēja pēdējā miega reize. Tā attēlo pēdējo 24 stundu akumulatora līmeni un laiku pie barošanas (novietojiet kursoru uz stundas, lai redzētu, ko tā patērēja) līdzās jūsu ekrāna ieslēgšanas laikam. Tā arī ierobežo uzlādi, lai taupītu akumulatoru (ar vienreizēju uzlādi līdz 100% ceļojumiem), un pārslēdz barošanas profilus (tā atceras atsevišķu izvēli akumulatoram un AC).
- **Displejs** rāda vienu displeju vienā reizē ar tā spilgtumu, teksta izmēru, mērogu, izšķirtspēju un atsvaidzes intensitāti. Ar vairāk nekā vienu ekrānu karte zemāk rāda tos visus to relatīvajos izmēros: velciet vienu blakus otram, lai tos sakārtotu, ar labo klikšķi noklikšķiniet uz viena, lai to pagrieztu, vai pārslēdziet visu iestatījumu starp Extend un Mirror. Plašāk skatiet [monitorus](34-monitors.md).
- **Pulkstenis** atver mēneša režģi ar ISO nedēļu numuriem un mēnešu pārslēgšanu.
- **Pasaules pulkstenis** katrai pilsētai saglabā rindu ar tās laikapstākļiem un to, kā paiet tās diena. Meklēšana atrod pilsētas, kā arī laika joslas, tāpēc Fort Lauderdale ir Fort Lauderdale, nevis New York. Ja augšējā rinda nosauc nepareizu pilsētu, noklikšķiniet uz tās un pasakiet, kur atrodaties. Izvēlieties vietu citā laika joslā, un arī sistēmas pulkstenis pārvietojas turp, kas ir ērti, kad ceļojat. Novietojiet kursoru uz pilsētas un noklikšķiniet uz personas pogas, lai pateiktu, kas tur dzīvo: vienkārši vārdi vai `@` GitHub lietotājvārdi, lai atvestu līdzi arī viņu sejas.

Katrs panelis pieņem tastatūru, kā arī peli: bultiņas pārvieto, `Return` aktivizē, `Tab` pāriet uz blakus paneli un `Esc` aizver.

`Super + Ctrl + 1-9` skaita paneļus no kreisās uz labo labajā sadaļā, izlaižot tekni, jo tai nav sava paneļa. Tāpēc numurs atbilst ikonai, uz kuru jūs rādītu.

### Tailscale un Dropbox

Vēl divi logrīki parādās augšējā joslā tikai tad, kad instalējat atbilstošo pakalpojumu no _Instalēt > Pakalpojums_, un abi dara vairāk nekā tikai ziņo par statusu. Pašus pakalpojumus skatiet sadaļā [komerciālās lietotnes un pakalpojumi](22-commercial-apps-services.md).

**Tailscale** panelis pievieno un atvieno jūsu tailnet (privāto tīklu, ko Tailscale izveido no jūsu mašīnām), pārslēdzas starp kontiem un izvēlas izejas mezglu, mašīnu, caur kuru jūsu interneta trafiks iziet (šajā sarakstā parādās gan jūsu pašu mašīnas, gan Mullvad reģioni).

Tas arī pārlūko jūsu mašīnas. Kad viena ir atlasīta, `s` nosūta failus uz to caur Taildrop, Tailscale failu pārsūtīšanu, kas ir ātrākais veids, kā pārvietot failu uz jūsu tālruni vai citu klēpjdatoru. `c` kopē mašīnas IP, `n` tās nosaukumu un `d` tās pilno DNS nosaukumu. Katrā mašīnas rindā ir arī nosūtīšanas poga, ja drīzāk klikšķinātu. Tas pats no termināļa ir `omarchy tailscale send <machine> [file...]`. Plašāk skatiet [tīklošanu](36-networking.md).

**Dropbox** panelis apstrādā pieteikšanos, rāda, cik daudz krātuves esat izmantojis, un uzskaita nesen sinhronizētos failus.

Jebkura pakalpojuma noņemšana noņem arī tā logrīku no augšējās joslas.

## Skaņa un Bluetooth

Divi paneļi aptver visu par to, ko jūs dzirdat un kas dzird jūs: Audio ar `Super + Ctrl + A` un Bluetooth ar `Super + Ctrl + B`. Abi atveras arī no to ikonām augšējā joslā.

### Bluetooth austiņu, skaļruņu, peļu un tastatūru pievienošana

1. Ieslēdziet ierīcē savienošanas pārī režīmu. Parasti tas ir ilgs spiediens uz tās barošanas vai Bluetooth pogas, līdz mirgo gaisma.
2. Atveriet Bluetooth paneli ar `Super + Ctrl + B`. Tas sāk meklēt, tiklīdz atveras. Ja Bluetooth ir izslēgts, vispirms ieslēdziet to panelī.
3. Atrodiet ierīci sadaļā _PIEJAMS_ un nospiediet _Savienot pārī_.

Tas ir viss. Ierīce pārvietojas augšup uz _PIEVIENOTS_, un no tā brīža tā pati atkal pievienojas, kad ir ieslēgta tuvumā. Kamēr tā ir prom, tā paliek panelī sadaļā _SAVIENOTAS PĀRĪ_, kur varat to _Pievienot_ ar roku, _Atvienot_ vai _Aizmirst_, lai sāktu no jauna.

Ja skaņa pēc austiņu pievienošanas turpina nākt no klēpjdatora, izvēlieties tās kā izvadi Audio panelī.

### Skaņas izvades un ievades izvēle

Audio panelim ir trīs daļas:

- _IZVADE_ ir skaļums un katra vieta, kur skaņa var iet: klēpjdatora skaļruņi, austiņas, monitors caur HDMI, Bluetooth skaļrunis. Noklikšķiniet uz vienas, lai nosūtītu visu turp, ieskaitot to, kas jau spēlē. AirPods ar trokšņu slāpēšanu šeit rāda arī savu akumulatoru un trīs klausīšanās režīmus: _Noiseless_ nobloķē pasauli, _Adaptive_ tai pielāgojas un _Transparent_ to ielaiž.
- _IEVADE_ dara to pašu mikrofoniem.
- _AVOTI_ uzskaita katru lietotni, kas pašlaik rada skaņu, ar savu skaļumu, tāpēc varat pagriezt klusāk vienu pārlūka cilni vai spēli, nepieskaroties pārējam. Tā parādās tikai tad, kamēr kaut kas spēlē.

Uz tastatūras skaļuma un skaņas izslēgšanas taustiņi dara to, ko gaidītu, un `Alt` ar skaļuma palielināšanu vai samazināšanu pārvietojas smalkākos soļos. `Shift + Mute` pāriet uz nākamo izvadi, kas ir ātrais veids, kā pārslēgties starp skaļruņiem un austiņām. Mikrofona skaņas izslēgšanas taustiņš izslēdz mikrofonu.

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
| `omarchy audio input mute` | Izslēgt vai ieslēgt mikrofona skaņu |

Ja skaņa vai Bluetooth pārstāj darboties pavisam, skatiet [problēmu novēršanu](50-troubleshooting.md).

## Indikatori

Mazais kopums centrā ir indikatoru logrīks. Tās ir statusa zīmes režīmiem, ko esat ieslēdzis: netraucēt, nakts gaisma, rindā ievietots [atgādinājums](13-reminders.md), aktīva ekrāna ierakstīšana un palikšana nomodā, plus brīdinājumi, vairumā motīvu sarkani, kamēr ir ieslēgta sudo bez paroles vai [pieteikšanās bez paroles](49-security.md#passwordless-login). Tie iedegas, kad režīms ir aktīvs, un citādi paliek malā. Novietojiet kursoru tieši blakus tiem, kur sēdētu neaktīvie, un tie parādās izbalējuši un aptumšoti, tāpēc varat noklikšķināt uz viena, lai to ieslēgtu, nezinot tā karsto taustiņu. Noklikšķinot uz aktīva, tas tiek izslēgts atpakaļ. Vēl viens ir tikai statusam: attāla sesija iedegas sarkana, kamēr kāds ir pievienojies šai mašīnai caur gliff. Paši režīmi ir aprakstīti sadaļā [pārslēgi](16-toggles-idle-screensaver.md).

Kamēr [Omarchy Dictation](15-text-extraction-dictation.md) klausās, joslā parādās mikrofons. Noklikšķiniet uz tā, lai apturētu ierakstīšanu un ielīmētu tekstu.

Ja drīzāk vēlaties, lai tie vienmēr būtu redzami, iestatiet `alwaysShow` uz `true` ierakstā `omarchy.indicators` [konfigurācijas failā](#the-config-file). Un, ja jums rūp tikai daži no tiem, uzskaitiet vēlamos sadaļā `items`: `["Dnd", "Reminder", "NightLight"]`. Jums var būt vairāk nekā viens indikatoru logrīks, tāpēc dažādas sadaļas var rādīt dažādas apakškopas.

## Joslas pārkārtošana

Jums nav jāatver konfigurācijas fails, lai pārvietotu lietas. Jūs to darāt ar peli:

- **Pārvietot joslu.** Satveriet tukšu joslas laukumu ap centru un velciet to uz citu ekrāna malu, un josla pārvietojas turp. Kreisā, labā, augšējā vai apakšējā mala visas darbojas, un katrs logrīks pielāgojas (vertikālas joslas atgriežas pie kompaktām tikai ikonu formām). Klikšķis un turēšana sāk to pašu vilkšanu.
- **Mainīt tās fonu.** Veiciet dubultu kreiso klikšķi uz tās pašas tukšās vietas, lai cikliski pārslēgtu joslas fonu no caurspīdīga uz stiklainu uz necaurspīdīgu.
- **Pārvietot logrīku.** Velciet jebkuru logrīku, lai to pārkārtotu vai iemestu citā sadaļā. Pārējie logrīki paslīd malā, lai atbrīvotu vietu, kur tas nolaidīsies.

Joslas vidus ir kaste: viss, kas tajā ir, paliek centrēts kā viena grupa, un logrīki abās tās pusēs karājas no tās malām. Kamēr velkat logrīku, kaste parādās kā kontūra vai kā līnija pāri joslai, kad tā ir tukša, un varat nomest tajā vai blakus tai. Kad nomešana nolaistos kastē, kaste izaug, lai uzņemtu logrīku.

Logrīks, ko vēlaties turēt tuvumā, bet ne vienmēr redzeslokā, var iet teknes atvilktnē: velciet to uz tekni, un atvilktne atveras, lai to uzņemtu. Tas tur sēž pēc lietotņu ikonām, parādās ikreiz, kad parādās atvilktne, un tur savu atvilktni atvērtu, kamēr tā panelis ir augšā. Velciet to atpakaļ ārā uz joslu, lai to atgrieztu.

Ja drīzāk izvēlētos no izvēlnes, _Izskats > Izvēlnes josla_ ir pozīcija, un _Fons_ izvēlas, kā josla tiek zīmēta: _Necaurspīdīgs_, _Stiklains_ (caurspīdīgs, ar aizmugurē esošo izpludinātu) vai _Caurspīdīgs_.

Tām pašām lietām ir komandas, kas ir tas, ko vēlaties [dotfiles](44-dotfiles.md) iestatījumam:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Lai pievienotu vai noņemtu logrīku pavisam, izmantojiet spraudņu komandas. `omarchy plugin list` izdrukā katru logrīku, ko čaula zina, ar tā id, un pēc tam:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Uzdevumjosla vai izvēlnes josla

Vēl trīs logrīki ir iebūvēti un pēc noklusējuma izslēgti joslai, kas darbojas kā tā, kas bija datorā, no kura nācāt. Tie parādās joslā gar augšpusi vai apakšpusi.

| Logrīks | Kas tas ir | Ieslēgt to |
| --- | --- | --- |
| Logu saraksts | Darbvietas logi pēc ikonas un virsraksta. Noklikšķiniet uz viena, lai to fokusētu vai minimizētu to, kurā atrodaties; vidējais klikšķis to aizver | `omarchy plugin enable omarchy.window-list` |
| Izvēlnes josla | Izvēlnes lietotnei, kurā atrodaties, un tās logiem, un viena sistēmai, kad Omarchy izvēlne nav joslā | `omarchy plugin enable omarchy.menu-bar` |
| Ekrāna virsraksts | Omarchy versija un brīvā atmiņa | `omarchy plugin enable omarchy.screen-title` |

Logu saraksts un izvēlnes josla arī atgriež minimizētus logus. Bez neviena no tiem doks, kas ir izslēgts, iznāk, kamēr logs ir minimizēts.

Omarchy izvēlne blakus savam logotipam var nest vārdu, piemēram, Start:

```bash
omarchy bar set omarchy.menu label Start
```

Izvēlne atveras ekrāna vidū. Lai tā tā vietā atvērtos pret savu pogu, kā to dara sākuma izvēlne:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Joslas slēpšana

`Super + Shift + Space` izslēdz joslu un ieslēdz to atpakaļ. Paneļi un karstie taustiņi turpina darboties, jūs vienkārši atgūstat pikseļus. Tas ir arī izvēlnē sadaļā _Izskats > Izvēlnes josla > Slēpt_.

## Konfigurācijas fails

Viss tas tiek glabāts `~/.config/omarchy/shell.json` ar atslēgu `bar`. Šeit ir saīsināta versija:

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

Katrs logrīks ir viens ieraksts vienā no pieciem izkārtojuma masīviem, un tā iestatījumi sēž rindā uz šī ieraksta. Nav atsevišķa iestatījumu faila un nav `config` apakšobjekta. Pulksteņa `format`, `formatAlt` (uz ko pārslēdz labais klikšķis cikliski) un `verticalFormat` visi dzīvo tieši tur uz `{ "id": "omarchy.clock" }`.

`center` ir kaste joslas vidū: viss tajā ir centrēts uz ekrāna kā viena grupa. `centerBegin` un `centerEnd` karājas kastes abās pusēs, un tā pulkstenis paliek pavisam centrā pat tad, kad laikapstākļi un atjauninājuma nozīmīte nāk un iet. Ievietojiet vairāk nekā vienu logrīku sadaļā `center`, un tie tiek centrēti kopā; atstājiet to tukšu, un `centerBegin` un `centerEnd` satiekas joslas vidū.

Viens noteikums, ko vērts iegaumēt: **kad jums ir savs `shell.json`, tas ir tas, kas skaitās**. Līdz jūs kaut ko pielāgojat, čaula lasa Omarchy noklusējuma failu. Tiklīdz velkat logrīku, palaižat `omarchy bar` vai rediģējat failu pats, tas pieder jums. Omarchy neapvieno savus noklusējumus jūsu failā, tāpēc jauni noklusējuma logrīki turpmākajos Omarchy izlaidumos jūsu joslā automātiski neparādīsies. `omarchy bar defaults` atgriež piegādāto izkārtojumu ikreiz, kad vēlaties tīru sākumu.

Tas pats fails augstākajā līmenī, ārpus atslēgas `bar`, glabā arī jūsu dīkstāves laikus. Skatiet [dīkstāvi](16-toggles-idle-screensaver.md#idle).
