# Augšējā josla

Josla gar ekrāna augšpusi ir augšējā josla. Tā rāda jūsu darbvietas, pulksteni un skaņas, tīkla, akumulatora un pārējā stāvokli, un katra ikona tajā atver paneli, kurā varat mainīt šīs lietas. Tas ir vienīgais darbvirsmas elements, kas vienmēr ir redzams ekrānā, tāpēc ir vērts zināt, ko dara visas šīs mazās zīmes.

Augšējā josla ir daļa no Omarchy čaulas — vienas programmas, kas zīmē arī izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Tāpēc tā perfekti sader ar visu pārējo un tāpēc panelis atveras uzreiz, nevis startē jaunu lietotni.

## Kas tajā ir pēc noklusējuma

Augšējai joslai ir trīs sadaļas:

- **Kreisajā pusē:** Omarchy logotips (kas atver Omarchy izvēlni) un darbvietu indikatori.
- **Centrā:** statusa [indikatori](#indicators), pulkstenis, Elsewhen (pasaules pulkstenis), laikapstākļi un Omarchy atjauninājuma nozīmīte.
- **Labajā pusē:** sistēmas tekne (palaisto lietotņu ikonas), tastatūras izkārtojums, aģenti, Bluetooth, audio, tīkls, displejs un barošana.

![Augšējās joslas kreisā puse: Omarchy logotips un darbvietu numuri](images/top-bar-left.webp)
![Augšējās joslas centrs: statusa indikatori, pulkstenis, pasaules pulkstenis un laikapstākļi](images/top-bar-center.webp)

![Augšējās joslas labā puse: tekne, pēc tam aģenti, Bluetooth, audio, displejs, tīkls un barošana](images/top-bar-right.webp)

Dažas no tām parādās tikai tad, kad tām ir kas sakāms:

- Tastatūras izkārtojums parādās tikai tad, ja esat konfigurējis vairāk nekā vienu izkārtojumu vai ievades metodi.
- Atjauninājuma nozīmīte parādās tikai tad, kad gaida Omarchy atjauninājums.
- Labajā pusē, kamēr tiek lietota jūsu tīmekļa kamera, parādās kameras logrīks ar tās attēla gamma, kontrastu un piesātinājumu.
- Labajā pusē, kamēr ir pievienots šis mikrofons, parādās Shure MV7+ logrīks.

## Klikšķināšana

Gandrīz katrs logrīks kaut ko dara ar kreiso, labo un vidējo klikšķi, un vairāki reaģē uz ritināšanu. Šī ir daļa, ko cilvēki palaiž garām: pie labās un vidējās pogas slēpjas daudz kā laba.

| Logrīks | Kreisā poga | Labā poga | Vidējā poga / ritināšana |
| --- | --- | --- | --- |
| Izvēlne | Omarchy izvēlne | Jauns terminālis | — |
| Darbvietas | Fokusēt šo darbvietu šajā monitorā | — | Ritināšana: nākamā/iepriekšējā darbvieta |
| Pulkstenis | Kalendāra uznirstošais logs | Cikliski mainīt etiķetes formātu | Vidējā poga: laika joslas izvēlne |
| Pasaules pulkstenis | Pasaules pulksteņa panelis | Atsvaidzināt | Vidējā poga: atsvaidzināt |
| Laikapstākļi | Prognozes uznirstošais logs | Pilni laikapstākļi kā paziņojums | Vidējā poga: atsvaidzināt |
| Audio | Audio panelis | Izslēgt skaņu | Vidējā poga: panelis · ritināšana: skaļums |
| Mikrofons | Izslēgt mikrofona skaņu | — | Vidējā poga: audio panelis · ritināšana: ievades skaļums |
| Tīkls | Tīkla panelis | — | — |
| Bluetooth | Bluetooth panelis | Pārslēgt radio | — |
| Displejs | Displeja panelis | — | Ritināšana: spilgtums |
| Barošana | Barošanas panelis | Pārslēgt akumulatora procentu rādīšanu | — |
| Multivide | Atskaņot/pauzēt | Vāka attēla uznirstošais logs | Vidējā poga: nākamais · ritināšana: iepriekšējais/nākamais |
| Aģenti | Aģentu panelis | Palaist jūsu aģentu | Vidējā poga: atsvaidzināt patēriņu |
| Tekne | Uzkavēties virs tās, lai atklātu atvilktni | Ar labo pogu uz ševrona, lai to pārvaldītu | — |
| Omarchy atjauninājums | Palaist atjauninājumu | — | — |

Ne viss šajā tabulā uzreiz ir jūsu augšējā joslā. Multivides logrīks (kas pašlaik skan, ar ritinošu ierakstu un izpildītāju) un mikrofona logrīks abi ir iebūvēti, bet pēc noklusējuma izslēgti. Pievienojiet tos, ja vēlaties, kā aprakstīts sadaļā par [joslas pārkārtošanu](#rearranging-the-bar).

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

Paneļi nav tikai rādījumi. Tajos jūs patiešām darāt vajadzīgo:

- **Audio** ir galvenā skaļuma slīdnis, izvades ierīces izvēlne un mikseris katrai lietotnei, tāpēc varat pieklusināt to vienu pārlūka cilni, nepieskaroties visam pārējam.
- **Tīkls** meklē Wi-Fi, rāda signāla stiprumu, pievienojas un ļauj izvēlēties DNS pakalpojumu sniedzēju.
- **Bluetooth** uzskaita jūsu ierīces ar pievienošanu/atvienošanu un akumulatora līmeņiem. Jaunas ierīces savienošana pārī ir aprakstīta sadaļā par [skaņu un Bluetooth](#sound-and-bluetooth).
- **Barošana** rāda jūsu akumulatora uzlādi, izmēru un veselību un to, cik daudz akumulatora patērēja pēdējā miega režīma reize. Tā attēlo pēdējo 24 stundu akumulatora līmeni un laiku pie barošanas (uzkavējieties virs stundas, lai redzētu, ko tā patērēja) līdzās jūsu ekrāna ieslēgtajam laikam. Tā arī ierobežo uzlādi, lai saudzētu akumulatoru (ar vienreizēju uzpildīšanu līdz 100% ceļojumiem), un pārslēdz barošanas profilus (tā atceras atsevišķu izvēli akumulatoram un AC).
- **Displejs** vienlaikus rāda vienu displeju ar tā spilgtumu, teksta izmēru, mērogu, izšķirtspēju un atsvaidzes intensitāti. Ja ekrānu ir vairāk nekā viens, karte apakšā rāda visus tos to relatīvajos izmēros: velciet vienu blakus otram, lai tos sakārtotu, ar labo pogu noklikšķiniet uz viena, lai to pagrieztu, vai pārslēdziet visu konfigurāciju starp Extend un Mirror. Vairāk skatiet [monitoros](34-monitors.md).
- **Pulkstenis** atver mēneša režģi ar ISO nedēļu numuriem un mēnešu pārslēgšanu.
- **Pasaules pulkstenis** katrai pilsētai uztur rindu ar tās laikapstākļiem un to, kā sokas tās dienai. Meklēšana atrod gan mazpilsētas, gan laika joslas, tāpēc Fort Lauderdale ir Fort Lauderdale, nevis New York. Ja augšpusē norādīta nepareizā pilsēta, noklikšķiniet uz tās un norādiet, kur atrodaties. Izvēlieties vietu citā laika joslā, un sistēmas pulkstenis pārcelsies arī tur, kas ir ērti ceļojot. Uzkavējieties virs pilsētas un noklikšķiniet uz personas pogas, lai norādītu, kurš tur dzīvo: vienkāršus vārdus vai `@` GitHub pseidonīmus, lai paņemtu līdzi arī viņu sejas.

Katrs panelis pieņem gan tastatūru, gan peli: bultiņas pārvietojas, `Return` aktivizē, `Tab` pāriet uz blakus paneli un `Esc` aizver.

`Super + Ctrl + 1-9` skaita paneļus no kreisās uz labo labajā sadaļā, izlaižot tekni, jo tai nav sava paneļa. Tāpēc numurs atbilst ikonai, uz kuru jūs rādītu.

### Tailscale un Dropbox

Vēl divi logrīki augšējā joslā parādās tikai tad, kad no _Install > Service_ instalējat atbilstošo pakalpojumu, un abi dara vairāk nekā tikai ziņo par statusu. Pašus pakalpojumus skatiet [komerciālajās lietotnēs un pakalpojumos](22-commercial-apps-services.md).

**Tailscale** panelis pievieno un atvieno jūsu tailnet (privāto tīklu, ko Tailscale izveido no jūsu iekārtām), pārslēdzas starp kontiem un izvēlas izejas mezglu — iekārtu, caur kuru iziet jūsu interneta trafiks (šajā sarakstā parādās gan jūsu pašu iekārtas, gan Mullvad reģioni).

Tas arī pārlūko jūsu iekārtas. Kad viena ir atlasīta, `s` sūta tai failus caur Taildrop, Tailscale failu pārsūtīšanu, kas ir ātrākais veids, kā pārvietot failu uz jūsu tālruni vai citu klēpjdatoru. `c` kopē iekārtas IP, `n` tās nosaukumu un `d` tās pilno DNS nosaukumu. Katrā iekārtas rindā ir arī sūtīšanas poga, ja drīzāk klikšķināt. Tas pats no termināļa ir `omarchy tailscale send <machine> [file...]`. Vairāk skatiet [tīklošanā](36-networking.md).

**Dropbox** panelis apstrādā pieteikšanos, rāda, cik daudz krātuves esat izmantojis, un uzskaita nesen sinhronizētos failus.

Noņemot kādu no pakalpojumiem, tā logrīks tiek noņemts no augšējās joslas.

## Skaņa un Bluetooth

Divi paneļi aptver visu par to, ko jūs dzirdat un kas dzird jūs: Audio ar `Super + Ctrl + A` un Bluetooth ar `Super + Ctrl + B`. Abi atveras arī no to ikonām augšējā joslā.

### Bluetooth austiņu, skaļruņu, peļu un tastatūru pievienošana

1. Ieslēdziet ierīci savienošanas pārī režīmā. Parasti tā ir ilga nospiešana uz tās barošanas vai Bluetooth pogas, līdz sāk mirgot gaisma.
2. Atveriet Bluetooth paneli ar `Super + Ctrl + B`. Tiklīdz tas atveras, tas sāk skenēt. Ja Bluetooth ir izslēgts, vispirms ieslēdziet to panelī.
3. Atrodiet ierīci sadaļā _AVAILABLE_ un nospiediet _Pair_.

Tas arī viss. Ierīce pārvietojas uz augšu uz _CONNECTED_, un no tā brīža tā pati atkārtoti pievienojas, kad ir ieslēgta tuvumā. Kamēr tā ir prom, tā paliek panelī sadaļā _PAIRED_, kur varat to manuāli _Connect_, _Disconnect_ vai _Forget_, lai sāktu no jauna.

Ja skaņa pēc austiņu pievienošanas turpina skanēt no klēpjdatora, izvēlieties tās kā izvadi Audio panelī.

### Skaņas izvades un ievades izvēle

Audio panelim ir trīs daļas:

- _OUTPUT_ ir skaļums un visas vietas, kur var nonākt skaņa: klēpjdatora skaļruņi, austiņas, monitors caur HDMI, Bluetooth skaļrunis. Noklikšķiniet uz vienas, lai visu nosūtītu tur, tostarp to, kas jau skan.
- _INPUT_ dara to pašu mikrofoniem.
- _SOURCES_ uzskaita katru lietotni, kas pašlaik rada skaņu, ar tās pašas skaļumu, tāpēc varat pieklusināt vienu pārlūka cilni vai spēli, nepieskaroties pārējam. Tā parādās tikai tad, kamēr kaut kas skan.

Tastatūrā skaļuma un skaņas izslēgšanas taustiņi dara to, ko gaidāt, un `Alt` kopā ar skaļuma palielināšanu vai samazināšanu pārvietojas smalkākos soļos. `Shift + Mute` pāriet uz nākamo izvadi, kas ir ātrs veids, kā pārslēgties starp skaļruņiem un austiņām. Mikrofona skaņas izslēgšanas taustiņš izslēdz mikrofona skaņu.

### No termināļa

| Komanda | Ko tā dara |
| --- | --- |
| `omarchy bluetooth status` | Vai Bluetooth ir ieslēgts un kas ir pievienots |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radio, ko atceras pēc pārstartēšanas |
| `omarchy bluetooth scan` | Meklēt tuvumā esošas ierīces |
| `omarchy bluetooth pair "AirPods Pro"` | Savienot pārī, uzticēties un pievienot ierīci pēc nosaukuma vai adreses |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tas pats, ko paneļa pogas |
| `omarchy audio output switch` | Pāriet uz nākamo izvadi |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Skaļums vai `+1` un `-1` smalkiem soļiem |
| `omarchy audio input mute` | Izslēgt vai ieslēgt mikrofona skaņu |

Ja skaņa vai Bluetooth pārstāj darboties pavisam, skatiet [traucējummeklēšanu](50-troubleshooting.md).

## Indikatori

Mazais kopums centrā ir indikatoru logrīks. Tās ir statusa zīmes režīmiem, ko esat ieslēdzis: netraucēt, nakts gaisma, rindā ievietots [atgādinājums](13-reminders.md), aktīva ekrāna ierakstīšana un palikt nomodā, kā arī sarkani brīdinājumi, kamēr ir ieslēgts passwordless sudo vai [pieteikšanās bez paroles](49-security.md#passwordless-login). Tās iedegas, kad režīms ir aktīvs, un citādi paliek malā. Uzkavējieties tieši blakus tām, kur sēdētu neaktīvās, un tās izgaismojas blāvi, tāpēc varat noklikšķināt uz vienas, lai to ieslēgtu, nezinot tās karsto taustiņu. Noklikšķinot uz aktīvas, tā atkal izslēdzas. Vēl viena ir tikai statusam: attāla sesija iedegas sarkana, kamēr kāds caur gliff ir pievienojies šai iekārtai. Paši režīmi ir aprakstīti [pārslēgos](16-toggles-idle-screensaver.md).

Ja drīzāk vēlaties, lai tie vienmēr būtu redzami, iestatiet `alwaysShow` uz `true` ierakstam `omarchy.indicators` [konfigurācijas failā](#the-config-file). Un, ja jums rūp tikai daži no tiem, uzskaitiet vajadzīgos `items`: `["Dnd", "Reminder", "NightLight"]`. Jums var būt vairāk nekā viens indikatoru logrīks, tāpēc dažādas sadaļas var rādīt dažādas apakškopas.

## Joslas pārkārtošana

Lai pārvietotu lietas, jums nav jāatver konfigurācijas fails. Jūs to darāt ar peli:

- **Pārvietot joslu.** Satveriet tukšu joslas laukumu ap centru un velciet to uz citu ekrāna malu, un josla pārvietosies tur. Kreisā, labā, augšējā vai apakšējā mala — visas darbojas, un katrs logrīks pielāgojas (vertikālās joslas atgriežas pie kompaktām tikai ikonu formām). Noklikšķināšana un turēšana sāk to pašu vilkšanu.
- **Mainīt tās fonu.** Ar kreiso pogu veiciet dubultklikšķi uz tās pašas tukšās vietas, lai cikliski mainītu joslas fonu no caurspīdīga uz stiklainu uz necaurspīdīgu.
- **Pārvietot logrīku.** Velciet jebkuru logrīku, lai to pārkārtotu vai iemestu citā sadaļā. Pārējie logrīki pabīdās malā, lai atbrīvotu vietu tur, kur tas nolīdīs.

Joslas vidus ir kaste: viss, kas tajā atrodas, paliek centrēts kā viena grupa, un logrīki abās tās pusēs karājas pie tās malām. Kamēr velkat logrīku, kaste parādās kā kontūra vai kā līnija pāri joslai, kad tā ir tukša, un jūs varat nomest tajā vai blakus tai. Kad nomešana nolīdītu kastē, kaste izaug, lai uzņemtu logrīku.

Logrīks, ko vēlaties turēt tuvumā, bet ne vienmēr redzeslokā, var nonākt teknes atvilktnē: velciet to uz tekni, un atvilktne atveras, lai to uzņemtu. Tas tur sēž pēc lietotņu ikonām, parādās ikreiz, kad parādās atvilktne, un tur savu atvilktni atvērtu, kamēr tā panelis ir augšā. Velciet to atpakaļ ārā uz joslu, lai to noliktu atpakaļ.

Ja drīzāk izvēlaties no izvēlnes, sadaļā _Appearance > Menu Bar_ ir pozīcija, un _Background_ izvēlas, kā josla tiek zīmēta: _Opaque_, _Glassy_ (caurspīdīga, ar izpludinātu to, kas ir aiz tās) vai _Clear_.

Tām pašām lietām ir komandas, kas ir tas, ko vēlaties [dotfiles](44-dotfiles.md) konfigurācijai:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Lai pilnībā pievienotu vai noņemtu logrīku, lietojiet spraudņu komandas. `omarchy plugin list` izdrukā katru logrīku, ko čaula pazīst, ar tā id, un pēc tam:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Joslas slēpšana

`Super + Shift + Space` izslēdz joslu un ieslēdz to atpakaļ. Paneļi un karstie taustiņi turpina darboties, jūs vienkārši atgūstat pikseļus. Tas ir arī izvēlnē sadaļā _Appearance > Menu Bar > Hide_.

## Konfigurācijas fails

Viss tas tiek glabāts `~/.config/omarchy/shell.json` zem atslēgas `bar`. Šeit ir saīsināta versija:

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

Katrs logrīks ir viens ieraksts vienā no pieciem izkārtojuma masīviem, un tā iestatījumi atrodas tieši šajā ierakstā. Nav atsevišķa iestatījumu faila un nav `config` apakšobjekta. Pulksteņa `format`, `formatAlt` (uz ko pārslēdzas ar labo klikšķi) un `verticalFormat` visi dzīvo tieši tur, uz `{ "id": "omarchy.clock" }`.

`center` ir kaste joslas vidū: viss tajā ir centrēts uz ekrāna kā viena grupa. `centerBegin` un `centerEnd` karājas pie abām kastes pusēm, un tā pulkstenis paliek pašā centrā pat tad, kad laikapstākļi un atjauninājuma nozīmīte nāk un iet. Ievietojiet `center` vairāk nekā vienu logrīku, un tie tiek centrēti kopā; atstājiet to tukšu, un `centerBegin` un `centerEnd` satiekas joslas vidū.

Viens noteikums, ko vērts iegaumēt: **tik līdz jums ir savs `shell.json`, tas ir tas, kas skaitās**. Līdz brīdim, kad kaut ko pielāgojat, čaula lasa Omarchy noklusējuma failu. Tiklīdz velkat logrīku, palaižat `omarchy bar` vai rediģējat failu pats, tas pieder jums. Omarchy neapvieno savus noklusējumus jūsu failā, tāpēc jauni noklusējuma logrīki turpmākajos Omarchy izlaidumos jūsu joslā automātiski neparādīsies. `omarchy bar defaults` jebkurā brīdī, kad vēlaties tīru sākumu, atjauno piegādāto izkārtojumu.

Tas pats fails augstākajā līmenī, ārpus atslēgas `bar`, glabā arī jūsu dīkstāves laikus. Skatiet [dīkstāvi](16-toggles-idle-screensaver.md#idle).
