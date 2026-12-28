# Augšējā josla

Josla gar ekrāna augšu ir augšējā josla. Tā rāda tavas darbavietas, pulksteni un skaņas, tīkla, akumulatora un pārējo lietu stāvokli, un katra ikona tajā atver paneli, kurā tu šīs lietas maini. Tas ir vienīgais darbvirsmas elements, kas vienmēr ir redzams ekrānā, tāpēc ir vērts zināt, ko visas šīs mazās zīmes dara.

Augšējā josla ir daļa no Omarchy čaulas — vienas programmas, kas zīmē arī izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Tāpēc tā perfekti sader ar visu pārējo pēc tēmas un tāpēc panelis atveras uzreiz, nevis palaiž jaunu lietotni.

## Kas tajā ir pēc noklusējuma

Augšējai joslai ir trīs sadaļas:

- **Kreisajā pusē:** Omarchy logotips (kas atver Omarchy izvēlni) un darbavietu indikatori.
- **Centrā:** statusa [indikatori](#indicators), pulkstenis, Elsewhen (pasaules pulkstenis), laikapstākļi un Omarchy atjauninājuma nozīmīte.
- **Labajā pusē:** sistēmas paplāte (ikonas no darbojošām lietotnēm), tastatūras izkārtojums, aģenti, bluetooth, audio, tīkls, displejs un barošana.

![Augšējās joslas kreisā puse: Omarchy logotips un darbavietu numuri](images/top-bar-left.webp)
![Augšējās joslas centrs: statusa indikatori, pulkstenis, pasaules pulkstenis un laikapstākļi](images/top-bar-center.webp)

![Augšējās joslas labā puse: paplāte, tad aģenti, bluetooth, audio, displejs, tīkls un barošana](images/top-bar-right.webp)

Dažas no tām parādās tikai tad, kad tām ir ko teikt:

- Tastatūras izkārtojums parādās tikai tad, ja esi konfigurējis vairāk nekā vienu izkārtojumu vai ievades metodi.
- Atjauninājuma nozīmīte parādās tikai tad, kad gaida Omarchy atjauninājums.
- Kameras logrīks parādās labajā pusē, kamēr tiek lietota tava tīmekļa kamera, ar gamma, kontrastu un piesātinājumu tās attēlam.
- Shure MV7+ logrīks parādās labajā pusē, kamēr šis mikrofons ir pieslēgts.

## Klikšķināšana

Gandrīz katrs logrīks kaut ko dara ar kreiso, labo un vidējo klikšķi, un vairāki reaģē uz ritināšanu. Šī ir daļa, ko cilvēki palaiž garām: labajā un vidējā pogā slēpjas daudz labu lietu.

| Logrīks | Kreisais | Labais | Vidējais / ritināšana |
| --- | --- | --- | --- |
| Izvēlne | Omarchy izvēlne | Jauns terminālis | — |
| Darbavietas | Fokusē to darbavietu šajā monitorā | — | Ritināšana: nākamā/iepriekšējā darbavieta |
| Pulkstenis | Kalendāra uznirstošais logs | Cikliski pārslēdz etiķetes formātu | Vidējais: laika joslas izvēlne |
| Pasaules pulkstenis | Pasaules pulksteņa panelis | Atsvaidzināt | Vidējais: atsvaidzināt |
| Laikapstākļi | Prognozes uznirstošais logs | Pilni laikapstākļi kā paziņojums | Vidējais: atsvaidzināt |
| Audio | Audio panelis | Izslēgt skaņu | Vidējais: panelis · ritināšana: skaļums |
| Mikrofons | Izslēgt mikrofonu | — | Vidējais: audio panelis · ritināšana: ievades skaļums |
| Tīkls | Tīkla panelis | — | — |
| Bluetooth | Bluetooth panelis | Pārslēgt radio | — |
| Displejs | Displeja panelis | — | Ritināšana: spilgtums |
| Barošana | Barošanas panelis | Pārslēgt akumulatora procentu rādīšanu | — |
| Multivide | Atskaņot/pauzēt | Vāciņa attēla uznirstošais logs | Vidējais: nākamais · ritināšana: iepriekšējais/nākamais |
| Aģenti | Aģentu panelis | Palaist tavu aģentu | Vidējais: atsvaidzināt lietojumu |
| Paplāte | Uzkavējies ar kursoru, lai atklātu atvilktni | Ar labo klikšķi uz bultiņas, lai pārvaldītu | — |
| Omarchy atjauninājums | Palaist atjauninājumu | — | — |

Ne viss šajā tabulā pēc noklusējuma ir tavā augšējā joslā. Multivides logrīks (kas pašlaik skan, ar ritinošu dziesmu un izpildītāju) un mikrofona logrīks abi ir iebūvēti, bet pēc noklusējuma izslēgti. Pievieno tos, ja tos vēlies, kā aprakstīts sadaļā [joslas pārkārtošana](#rearranging-the-bar).

## Paneļi

Noklikšķinot uz ikonas augšējā joslā, atveras panelis, kas ir kārtīgs uznirstošais logs ar slīdņiem, sarakstiem un tastatūras navigāciju, nevis rīka padoms. Katram ir arī karstais taustiņš, tāpēc tev nekad nav jātēmē uz 16 pikseļu zīmi:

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

Bluetooth, Audio, Display un Power ir arī Omarchy izvēlnē zem _Setup > Hardware_, un Wi-Fi zem _Setup > Network_, katrs tik ilgi, kamēr tā ikona ir joslā.

Paneļi nav tikai rādījumi. Tajos tu patiešām izdari lietu:

- **Audio** ir galvenā skaļuma slīdnis, izvades ierīces izvēlne un katras lietotnes mikseris, tāpēc vari pieklusināt tieši to vienu pārlūka cilni, neaiztiekot visu pārējo.
- **Network** meklē Wi-Fi, rāda signāla stiprumu, savienojas un ļauj tev izvēlēties DNS nodrošinātāju.
- **Bluetooth** uzskaita tavas ierīces ar savienošanu/atvienošanu un akumulatora līmeņiem. Jaunas ierīces savienošana pārī ir aprakstīta sadaļā [skaņa un Bluetooth](#sound-and-bluetooth).
- **Power** rāda tava akumulatora uzlādi, izmēru un veselību un to, cik daudz akumulatora patērēja pēdējais miegs. Tas attēlo diagrammā pēdējo 24 stundu akumulatora līmeni un laiku pie barošanas (uzkavējies ar kursoru uz stundas, lai redzētu, ko tā patērēja) līdzās tavam ekrāna ieslēgtības laikam. Tas arī ierobežo uzlādi, lai saudzētu akumulatoru (ar vienreizēju uzpildīšanu līdz 100% gadījumiem, kad ceļo), un pārslēdz barošanas profilus (tas atceras atsevišķu izvēli akumulatoram un AC).
- **Display** rāda vienu displeju vienā reizē ar tā spilgtumu, teksta izmēru, mērogu, izšķirtspēju un atsvaidzes intensitāti. Ar vairāk nekā vienu ekrānu karte zemāk rāda tos visus to relatīvajos izmēros: velc vienu blakus otram, lai tos sakārtotu, ar labo klikšķi uz viena to pagriez, vai pārslēdz visu iestatījumu starp Extend un Mirror. Skaties [monitorus](34-monitors.md), lai uzzinātu vairāk.
- **Clock** atver mēneša režģi ar ISO nedēļu numuriem un mēnešu pārslēgšanu.
- **World clock** tur rindā katru pilsētu ar tās laikapstākļiem un to, kā sokas tās dienai. Meklēšana atrod pilsētas, kā arī laika joslas, tāpēc Fort Lauderdale ir Fort Lauderdale, nevis New York. Ja rinda augšā nosauc nepareizu pilsētu, noklikšķini uz tās un pasaki, kur tu esi. Izvēlies vietu citā laika joslā, un sistēmas pulkstenis arī pārvietojas turp, kas ir ērti, kad ceļo. Uzkavējies ar kursoru uz pilsētas un noklikšķini uz personas pogas, lai pateiktu, kas tur dzīvo: vienkāršus vārdus vai `@` GitHub segvārdus, lai paņemtu līdzi arī viņu sejas.

Katrs panelis pieņem tastatūru, kā arī peli: bultiņas pārvieto, `Return` aktivizē, `Tab` pāriet uz kaimiņu paneli un `Esc` aizver.

`Super + Ctrl + 1-9` skaita paneļus no kreisās uz labo labajā sadaļā, izlaižot paplāti, jo tai nav sava paneļa. Tāpēc numurs atbilst ikonai, uz kuru tu norādītu.

### Tailscale un Dropbox

Vēl divi logrīki parādās augšējā joslā tikai tad, kad tu instalē atbilstošo pakalpojumu no _Install > Service_, un abi dara vairāk nekā tikai ziņo statusu. Skaties [komerciālās lietotnes un pakalpojumus](22-commercial-apps-services.md) par pašiem pakalpojumiem.

**Tailscale** panelis savieno un atvieno tavu tailnet (privāto tīklu, ko Tailscale izveido no tavām iekārtām), pārslēdzas starp kontiem un izvēlas izejas mezglu — iekārtu, caur kuru iziet tava interneta datplūsma (šajā sarakstā parādās gan tavas paša iekārtas, gan Mullvad reģioni).

Tas arī pārlūko tavas iekārtas. Kad viena ir izvēlēta, `s` sūta failus uz to caur Taildrop, Tailscale failu pārsūtīšanu, kas ir ātrākais veids, kā pārvietot failu uz tavu tālruni vai citu klēpjdatoru. `c` kopē iekārtas IP, `n` tās nosaukumu un `d` tās pilno DNS nosaukumu. Katrā iekārtas rindā ir arī sūtīšanas poga, ja tu drīzāk klikšķinātu. Tas pats no termināļa ir `omarchy tailscale send <machine> [file...]`. Skaties [tīklošanu](36-networking.md), lai uzzinātu vairāk.

**Dropbox** panelis kārto pieteikšanos, rāda, cik daudz krātuves tu esi izlietojis, un uzskaita nesen sinhronizētos failus.

Jebkura pakalpojuma noņemšana noņem tā logrīku atpakaļ no augšējās joslas.

## Skaņa un Bluetooth

Divi paneļi aptver visu par to, ko tu dzirdi un kas dzird tevi: Audio ar `Super + Ctrl + A` un Bluetooth ar `Super + Ctrl + B`. Abi atveras arī no to ikonām augšējā joslā.

### Bluetooth austiņu, skaļruņu, peļu un tastatūru savienošana

1. Ieslēdz ierīci savienošanas pārī režīmā. Parasti tā ir ilga nospiešana uz tās barošanas vai Bluetooth pogas, līdz mirgo gaisma.
2. Atver Bluetooth paneli ar `Super + Ctrl + B`. Tas meklē, tiklīdz tas atveras. Ja Bluetooth ir izslēgts, vispirms ieslēdz to panelī.
3. Atrodi ierīci zem _AVAILABLE_ un nospied _Pair_.

Tas ir viss. Ierīce pārvietojas uz augšu uz _CONNECTED_, un no tā brīža tā pati savienojas no jauna, kad tā ir ieslēgta tuvumā. Tā paliek panelī zem _PAIRED_, kamēr tā ir prom, kur tu vari to _Connect_ ar roku, _Disconnect_ to vai _Forget_ to, lai sāktu no jauna.

Ja skaņa turpina nākt no klēpjdatora pēc austiņu savienošanās, izvēlies tās kā izvadi Audio panelī.

### Kur skaņa nāk ārā un kur tā iet iekšā — izvēle

Audio panelim ir trīs daļas:

- _OUTPUT_ ir skaļums un katra vieta, kur skaņa var iet: klēpjdatora skaļruņi, austiņas, monitors caur HDMI, Bluetooth skaļrunis. Noklikšķini uz vienas, lai sūtītu visu turp, ieskaitot to, kas jau skan. AirPods ar trokšņu slāpēšanu šeit rāda arī savu akumulatoru un trīs klausīšanās režīmus: _Noiseless_ nobloķē pasauli, _Adaptive_ pielāgojas tai un _Transparent_ ielaiž to iekšā.
- _INPUT_ dara to pašu mikrofoniem.
- _SOURCES_ uzskaita katru lietotni, kas pašlaik rada skaņu, ar savu skaļumu, tāpēc vari pieklusināt vienu pārlūka cilni vai spēli, neaiztiekot pārējo. Tas parādās tikai tad, kamēr kaut kas skan.

Uz tastatūras skaļuma un skaņas izslēgšanas taustiņi dara to, ko tu gaidītu, un `Alt` ar skaļuma palielināšanu vai samazināšanu pārvietojas smalkākos soļos. `Shift + Mute` pāriet uz nākamo izvadi, kas ir ātrais veids, kā pārslēgties starp skaļruņiem un austiņām. Mikrofona skaņas izslēgšanas taustiņš izslēdz mikrofonu.

### No termināļa

| Komanda | Ko tā dara |
| --- | --- |
| `omarchy bluetooth status` | Vai Bluetooth ir ieslēgts un kas ir savienots |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radio, ko atceras pēc pārstartēšanas |
| `omarchy bluetooth scan` | Meklēt tuvumā esošas ierīces |
| `omarchy bluetooth pair "AirPods Pro"` | Savienot pārī, uzticēties un savienot ierīci pēc nosaukuma vai adreses |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tas pats, ko paneļa pogas |
| `omarchy audio output switch` | Pāriet uz nākamo izvadi |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Skaļums vai `+1` un `-1` smalkiem soļiem |
| `omarchy audio input mute` | Izslēgt vai ieslēgt mikrofonu |

Ja skaņa vai Bluetooth pārstāj darboties pavisam, skaties [problēmu novēršanu](50-troubleshooting.md).

## Indikatori

Mazā kopa centrā ir indikatoru logrīks. Tās ir statusa zīmes režīmiem, kurus tu esi ieslēdzis: netraucēt, nakts gaisma, rindā esošs [atgādinājums](13-reminders.md), aktīva ekrāna ierakstīšana un palikšana nomodā, plus sarkani brīdinājumi, kamēr ir ieslēgts sudo bez paroles vai [pieteikšanās bez paroles](49-security.md#passwordless-login). Tās iedegas, kad režīms ir aktīvs, un citādi paliek malā. Uzkavējies ar kursoru tieši blakus tām, kur sēdētu neaktīvās, un tās parādās aptumšotas, tāpēc vari noklikšķināt uz vienas, lai to ieslēgtu, nezinot tās karsto taustiņu. Noklikšķinot uz aktīvas, to atkal izslēdz. Vēl viena ir tikai statusam: attāla sesija iedegas sarkanā, kamēr kāds ir savienojies ar šo iekārtu caur gliff. Paši režīmi ir aprakstīti [pārslēgos](16-toggles-idle-screensaver.md).

Kamēr [Omarchy Dictation](15-text-extraction-dictation.md) klausās, joslā parādās mikrofons. Noklikšķini uz tā, lai apturētu ierakstīšanu un ielīmētu tekstu.

Ja tu drīzāk gribētu, lai tās vienmēr būtu redzamas, iestati `alwaysShow` uz `true` ierakstā `omarchy.indicators` [konfigurācijas failā](#the-config-file). Un ja tev rūp tikai dažas no tām, uzskaiti tās, kuras vēlies, `items`: `["Dnd", "Reminder", "NightLight"]`. Tev var būt vairāk nekā viens indikatoru logrīks, tāpēc dažādas sadaļas var rādīt dažādas apakškopas.

## Joslas pārkārtošana

Tev nav jāatver konfigurācijas fails, lai pārvietotu lietas. Tu to dari ar peli:

- **Pārvieto joslu.** Satver tukšu joslas gabalu ap centru un velc to uz citu ekrāna malu, un josla pārvietojas turp. Kreisā, labā, augšējā vai apakšējā mala visas darbojas, un katrs logrīks pielāgojas (vertikālas joslas atgriežas pie kompaktām tikai ikonu formām). Noklikšķināšana un turēšana sāk to pašu vilkšanu.
- **Maini tās fonu.** Ar dubultu kreiso klikšķi uz tās pašas tukšās vietas cikliski pārslēdz joslas fonu no caurspīdīga uz stiklainu uz necaurspīdīgu.
- **Pārvieto logrīku.** Velc jebkuru logrīku, lai to pārkārtotu vai iemestu citā sadaļā. Pārējie logrīki pabīdās malā, lai atbrīvotu vietu, kur tas nolaidīsies.

Joslas vidus ir kaste: viss, kas tajā ir, paliek centrēts kā viena grupa, un logrīki abās tās pusēs karājas no tās malām. Kamēr tu velc logrīku, kaste rādās kā kontūra vai kā līnija pāri joslai, kad tā ir tukša, un tu vari nomest tajā vai blakus tai. Kad nomešana nolaistos kastē, kaste izaug, lai uzņemtu logrīku.

Logrīks, kuru tu vēlies tuvumā, bet ne vienmēr redzamībā, var iet paplātes atvilktnē: velc to uz paplāti, un atvilktne atveras, lai to uzņemtu. Tas sēž tur pēc lietotņu ikonām, parādās ikreiz, kad parādās atvilktne, un tur savu atvilktni atvērtu, kamēr tā panelis ir augšā. Velc to atpakaļ ārā uz joslu, lai to noliktu atpakaļ.

Ja tu drīzāk izvēlētos no izvēlnes, _Appearance > Menu Bar_ ir pozīcija, un _Background_ izvēlas, kā josla tiek zīmēta: _Opaque_, _Glassy_ (caurspīdīga, ar to, kas aiz tās, aizmiglotu) vai _Clear_.

Tām pašām lietām ir komandas, kas ir tas, ko tu vēlies [dotfiles](44-dotfiles.md) iestatījumam:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Lai pievienotu vai noņemtu logrīku pavisam, lieto spraudņu komandas. `omarchy plugin list` izdrukā katru logrīku, ko čaula zina, ar tā id, un tad:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Uzdevumjosla vai izvēlņu josla

Vēl trīs logrīki ir iebūvēti un pēc noklusējuma izslēgti — joslai, kas darbojas kā tā, kas bija datorā, no kura tu atnāci. Tie rādās joslā gar augšu vai apakšu.

| Logrīks | Kas tas ir | Kā to ieslēgt |
| --- | --- | --- |
| Logu saraksts | Darbavietas logi pēc ikonas un virsraksta. Noklikšķini uz viena, lai to fokusētu vai minimizētu to, kurā tu esi; vidējais klikšķis to aizver | `omarchy plugin enable omarchy.window-list` |
| Izvēlņu josla | Izvēlnes lietotnei, kurā tu esi, un tās logiem un viena sistēmai, kad Omarchy izvēlne nav joslā | `omarchy plugin enable omarchy.menu-bar` |
| Ekrāna virsraksts | Omarchy versija un brīvā atmiņa | `omarchy plugin enable omarchy.screen-title` |

Logu saraksts un izvēlņu josla arī atgriež minimizētos logus. Bez neviena no tiem izslēgts doks iznāk ārā, kamēr logs ir minimizēts.

Omarchy izvēlne var nest vārdu blakus savam logotipam, piemēram, Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Joslas slēpšana

`Super + Shift + Space` pārslēdz joslu izslēgtu un atkal ieslēgtu. Paneļi un karstie taustiņi turpina darboties, tu vienkārši iegūsti pikseļus atpakaļ. Tas ir arī izvēlnē zem _Appearance > Menu Bar > Hide_.

## Konfigurācijas fails

Viss tas tiek glabāts `~/.config/omarchy/shell.json` zem `bar` atslēgas. Šeit ir saīsināta versija:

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

Katrs logrīks ir viens ieraksts vienā no pieciem izkārtojuma masīviem, un tā iestatījumi sēž iekļauti šajā ierakstā. Nav atsevišķa iestatījumu faila un nav `config` apakšobjekta. Pulksteņa `format`, `formatAlt` (uz ko labais klikšķis pārslēdz cikliski) un `verticalFormat` visi dzīvo tieši tur uz `{ "id": "omarchy.clock" }`.

`center` ir kaste joslas vidū: viss tajā ir centrēts ekrānā kā viena grupa. `centerBegin` un `centerEnd` karājas abās kastes pusēs, kas ir tas, kā pulkstenis paliek pavisam centrā, pat kamēr laikapstākļi un atjauninājuma nozīmīte nāk un iet. Ieliec vairāk nekā vienu logrīku `center`, un tie ir centrēti kopā; atstāj to tukšu, un `centerBegin` un `centerEnd` satiekas joslas vidū.

Viens noteikums, ko ir vērts iegaumēt: **kad tev ir savs `shell.json`, tas ir tas, kas skaitās**. Līdz tu kaut ko pielāgo, čaula lasa Omarchy noklusējuma failu. Tiklīdz tu velc logrīku, palaiž `omarchy bar` vai pats rediģē failu, tas pieder tev. Omarchy neapvieno savus noklusējumus tavā failā, tāpēc jauni noklusējuma logrīki turpmākajos Omarchy izlaidumos automātiski neparādīsies tavā joslā. `omarchy bar defaults` noliek piegādāto izkārtojumu atpakaļ ikreiz, kad tu vēlies tīru sākumu.

Tas pats fails augšējā līmenī, ārpus `bar` atslēgas, glabā arī tavus dīkstāves laikus. Skaties [dīkstāvi](16-toggles-idle-screensaver.md#idle).
