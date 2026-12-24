# Augšējā josla

Josla gar ekrāna augšpusi ir augšējā josla. Tā rāda jūsu darbvietas, pulksteni un skaņas, tīkla, akumulatora un pārējo stāvokli, un katra ikona uz tās atver paneli, kurā šīs lietas maināt. Tas ir vienīgais darbvirsmas elements, kas vienmēr ir redzams ekrānā, tāpēc ir vērts zināt, ko dara visi tie mazie glifi.

Augšējā josla ir daļa no Omarchy čaulas, vienas programmas, kas zīmē arī izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Tāpēc tā lieliski saskan ar visu pārējo un tāpēc panelis atveras uzreiz, nevis palaiž jaunu lietotni.

## Kas tajā ir pēc noklusējuma

Augšējai joslai ir trīs sadaļas:

- **Kreisajā pusē:** Omarchy logotips (kas atver Omarchy izvēlni) un darbvietu indikatori.
- **Centrā:** statusa [indikatori](#indicators), pulkstenis, Elsewhen (pasaules pulkstenis), laikapstākļi un Omarchy atjauninājuma nozīmīte.
- **Labajā pusē:** sistēmas tekne (ikonas no darbojošām lietotnēm), tastatūras izkārtojums, aģenti, bluetooth, audio, tīkls, displejs un barošana.

![Augšējās joslas kreisā puse: Omarchy logotips un darbvietu numuri](images/top-bar-left.webp)
![Augšējās joslas centrs: statusa indikatori, pulkstenis, pasaules pulkstenis un laikapstākļi](images/top-bar-center.webp)

![Augšējās joslas labā puse: tekne, pēc tam aģenti, bluetooth, audio, displejs, tīkls un barošana](images/top-bar-right.webp)

Dažas no tām parādās tikai tad, kad tām ir ko teikt:

- Tastatūras izkārtojums parādās tikai tad, ja esat konfigurējis vairāk nekā vienu izkārtojumu vai ievades metodi.
- Atjauninājuma nozīmīte parādās tikai tad, kad gaida Omarchy atjauninājums.
- Kameras logrīks parādās labajā pusē, kamēr tiek izmantota jūsu tīmekļa kamera, ar gamma, kontrastu un piesātinājumu tās attēlam.
- Shure MV7+ logrīks parādās labajā pusē, kamēr ir pievienots šis mikrofons.

## Klikšķināšana apkārt

Gandrīz katrs logrīks kaut ko dara ar kreiso, labo un vidējo klikšķi, un vairāki reaģē uz ritināšanu. Šī ir daļa, ko cilvēki palaiž garām: labajā un vidējā pogā slēpjas daudz labu lietu.

| Logrīks | Kreisais | Labais | Vidējais / ritināšana |
| --- | --- | --- | --- |
| Izvēlne | Omarchy izvēlne | Jauns terminālis | — |
| Darbvietas | Fokusēt šo darbvietu šajā monitorā | — | Ritināšana: nākamā/iepriekšējā darbvieta |
| Pulkstenis | Kalendāra uznirstošais logs | Cikliskā kārtībā mainīt etiķetes formātu | Vidējais: laika joslas atlasītājs |
| Pasaules pulkstenis | Pasaules pulksteņa panelis | Atsvaidzināt | Vidējais: atsvaidzināt |
| Laikapstākļi | Prognozes uznirstošais logs | Pilni laikapstākļi kā paziņojums | Vidējais: atsvaidzināt |
| Audio | Audio panelis | Izslēgt skaņu | Vidējais: panelis · ritināšana: skaļums |
| Mikrofons | Izslēgt mikrofona skaņu | — | Vidējais: audio panelis · ritināšana: ievades skaļums |
| Tīkls | Tīkla panelis | — | — |
| Bluetooth | Bluetooth panelis | Pārslēgt radio | — |
| Displejs | Displeja panelis | — | Ritināšana: spilgtums |
| Barošana | Barošanas panelis | Pārslēgt akumulatora procentus | — |
| Multivide | Atskaņot/pauzēt | Vāka attēla uznirstošais logs | Vidējais: nākamais · ritināšana: iepriekšējais/nākamais |
| Aģenti | Aģentu panelis | Palaist savu aģentu | Vidējais: atsvaidzināt patēriņu |
| Tekne | Novietot kursoru, lai atklātu atvilktni | Labais klikšķis uz ševrona, lai pārvaldītu | — |
| Omarchy atjauninājums | Palaist atjauninājumu | — | — |

Ne viss šajā tabulā uzreiz ir uz jūsu augšējās joslas. Multivides logrīks (kas pašlaik skan, ar ritinošu dziesmu un izpildītāju) un mikrofona logrīks abi ir iebūvēti, bet pēc noklusējuma izslēgti. Pievienojiet tos, ja vēlaties, kā aprakstīts sadaļā [joslas pārkārtošana](#rearranging-the-bar).

## Paneļi

Klikšķis uz ikonas augšējā joslā atver paneli, kas ir kārtīgs uznirstošais logs ar slīdņiem, sarakstiem un tastatūras navigāciju, nevis rīka padoms. Katram ir arī karstais taustiņš, tāpēc nekad nav jātēmē uz 16 pikseļu glifu:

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

Bluetooth, Audio, Display un Power ir arī Omarchy izvēlnē sadaļā _Setup > Hardware_, un Wi-Fi sadaļā _Setup > Network_, katrs tik ilgi, kamēr tā ikona ir uz joslas.

Paneļi nav rādījumi. Tajos jūs patiešām darāt lietu:

- **Audio** ir galvenā skaļuma slīdnis, izvades ierīces atlasītājs un mikseris katrai lietotnei, tāpēc varat pieklusināt to vienu pārlūka cilni, neaizskarot visu pārējo.
- **Network** meklē Wi-Fi, rāda signāla stiprumu, izveido savienojumu un ļauj izvēlēties DNS pakalpojumu sniedzēju.
- **Bluetooth** uzskaita jūsu ierīces ar pievienošanu/atvienošanu un akumulatora līmeņiem. Jaunas ierīces sapārošana ir aprakstīta sadaļā [skaņa un Bluetooth](#sound-and-bluetooth).
- **Power** rāda jūsu akumulatora uzlādi, izmēru un veselību, un cik daudz akumulatora patērēja pēdējais miega režīms. Tas attēlo diagrammā pēdējo 24 stundu akumulatora līmeni un laiku pie barošanas (novietojiet kursoru uz stundas, lai redzētu, ko tā patērēja) līdzās jūsu ekrāna ieslēgtajam laikam. Tas arī ierobežo uzlādi, lai saudzētu akumulatoru (ar vienreizēju uzlādi līdz 100% ceļojumiem), un pārslēdz barošanas profilus (tas atceras atsevišķu izvēli akumulatoram un AC).
- **Display** rāda vienu displeju vienā reizē, ar tā spilgtumu, teksta izmēru, mērogu, izšķirtspēju un atsvaidzes intensitāti. Ar vairāk nekā vienu ekrānu karte zemāk rāda tos visus to relatīvajos izmēros: velciet vienu blakus otram, lai tos sakārtotu, ar labo klikšķi noklikšķiniet uz viena, lai to pagrieztu, vai pārslēdziet visu konfigurāciju starp Extend un Mirror. Plašāku informāciju skatiet sadaļā [monitori](34-monitors.md).
- **Clock** atver mēneša režģi ar ISO nedēļu numuriem un pārslēgšanos starp mēnešiem.
- **World clock** saglabā rindu katrai pilsētai, ar tās laikapstākļiem un to, kā sokas tās dienai. Meklēšana atrod gan pilsētas, gan laika joslas, tāpēc Fort Lauderdale ir Fort Lauderdale, nevis New York. Ja rinda augšā nosauc nepareizu pilsētu, noklikšķiniet uz tās un pasakiet, kur atrodaties. Izvēlieties vietu citā laika joslā, un sistēmas pulkstenis pārvietojas arī tur, kas ir ērti ceļojot. Novietojiet kursoru uz pilsētas un noklikšķiniet uz personas pogas, lai pateiktu, kas tur dzīvo: vienkārši vārdi vai `@` GitHub lietotājvārdi, lai pievienotu arī viņu sejas.

Katrs panelis pieņem gan tastatūru, gan peli: bultiņas pārvietojas, `Return` aktivizē, `Tab` pāriet uz blakus paneli un `Esc` aizver.

`Super + Ctrl + 1-9` skaita paneļus no kreisās uz labo labajā sadaļā, izlaižot tekni, jo tai nav sava paneļa. Tāpēc numurs atbilst ikonai, uz kuru jūs norādītu.

### Tailscale un Dropbox

Vēl divi logrīki parādās augšējā joslā tikai tad, kad instalējat atbilstošo pakalpojumu no _Install > Service_, un abi dara vairāk nekā tikai ziņo par statusu. Pašus pakalpojumus skatiet sadaļā [komerciālās lietotnes un pakalpojumi](22-commercial-apps-services.md).

**Tailscale** panelis savieno un atvieno jūsu tailnet (privāto tīklu, ko Tailscale izveido no jūsu ierīcēm), pārslēdzas starp kontiem un izvēlas izejas mezglu, ierīci, caur kuru iziet jūsu interneta trafiks (šajā sarakstā parādās gan jūsu ierīces, gan Mullvad reģioni).

Tas arī pārlūko jūsu ierīces. Ar vienu atlasītu ierīci `s` sūta failus uz to, izmantojot Taildrop, Tailscale failu pārsūtīšanu, kas ir ātrākais veids, kā pārvietot failu uz tālruni vai citu klēpjdatoru. `c` kopē ierīces IP, `n` tās nosaukumu un `d` tās pilno DNS nosaukumu. Katrā ierīces rindā ir arī sūtīšanas poga, ja dodat priekšroku klikšķim. Tas pats no termināļa ir `omarchy tailscale send <machine> [file...]`. Plašāku informāciju skatiet sadaļā [tīklošana](36-networking.md).

**Dropbox** panelis pārvalda pieteikšanos, rāda, cik daudz krātuves esat izmantojis, un uzskaita nesen sinhronizētos failus.

Jebkura pakalpojuma noņemšana arī noņem tā logrīku no augšējās joslas.

## Skaņa un Bluetooth

Divi paneļi aptver visu par to, ko dzirdat un kas dzird jūs: Audio ar `Super + Ctrl + A` un Bluetooth ar `Super + Ctrl + B`. Abi atveras arī no to ikonām augšējā joslā.

### Bluetooth austiņu, skaļruņu, peļu un tastatūru pievienošana

1. Ieslēdziet ierīcē sapārošanas režīmu. Tas parasti ir ilgs pieskāriens tās barošanas vai Bluetooth pogai, līdz mirgo gaisma.
2. Atveriet Bluetooth paneli ar `Super + Ctrl + B`. Tas sāk meklēšanu, tiklīdz atveras. Ja Bluetooth ir izslēgts, vispirms ieslēdziet to panelī.
3. Atrodiet ierīci sadaļā _AVAILABLE_ un nospiediet _Pair_.

Tas arī viss. Ierīce pārvietojas uz augšu uz _CONNECTED_, un turpmāk tā automātiski atjauno savienojumu, kad tiek ieslēgta tuvumā. Kamēr tā ir prom, tā paliek panelī sadaļā _PAIRED_, kur varat to manuāli _Connect_, _Disconnect_ vai _Forget_, lai sāktu no jauna.

Ja pēc austiņu pievienošanas skaņa turpina skanēt no klēpjdatora, izvēlieties tās kā izvadi Audio panelī.

### Skaņas avota un galamērķa izvēle

Audio panelim ir trīs daļas:

- _OUTPUT_ ir skaļums un visas vietas, kur skaņa var nonākt: klēpjdatora skaļruņi, austiņas, monitors caur HDMI, Bluetooth skaļrunis. Noklikšķiniet uz vienas, lai visu nosūtītu tur, ieskaitot to, kas jau skan.
- _INPUT_ dara to pašu mikrofoniem.
- _SOURCES_ uzskaita katru lietotni, kas pašlaik rada skaņu, ar tās pašas skaļumu, tāpēc varat pieklusināt vienu pārlūka cilni vai spēli, neaizskarot pārējo. Tas parādās tikai tad, kamēr kaut kas skan.

Uz tastatūras skaļuma un skaņas izslēgšanas taustiņi dara to, ko sagaidāt, un `Alt` ar skaļuma palielināšanu vai samazināšanu pārvietojas smalkākos soļos. `Shift + Mute` pāriet uz nākamo izvadi, kas ir ātrs veids, kā pārslēgties starp skaļruņiem un austiņām. Mikrofona skaņas izslēgšanas taustiņš izslēdz mikrofona skaņu.

### No termināļa

| Komanda | Ko tā dara |
| --- | --- |
| `omarchy bluetooth status` | Vai Bluetooth ir ieslēgts un kas ir pievienots |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radio, kas tiek atcerēts pēc pārstartēšanas |
| `omarchy bluetooth scan` | Meklēt tuvumā esošas ierīces |
| `omarchy bluetooth pair "AirPods Pro"` | Sapārot, uzticēties un pievienot ierīci pēc nosaukuma vai adreses |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tas pats, ko paneļa pogas |
| `omarchy audio output switch` | Pāriet uz nākamo izvadi |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Skaļums, vai `+1` un `-1` smalkiem soļiem |
| `omarchy audio input mute` | Izslēgt vai ieslēgt mikrofona skaņu |

Ja skaņa vai Bluetooth pārstāj darboties pavisam, skatiet [problēmu novēršana](50-troubleshooting.md).

## Indikatori

Mazais kopums centrā ir indikatoru logrīks. Tie ir statusa glifi režīmiem, ko esat ieslēdzis: netraucēt, nakts apgaismojums, rindā esošs [atgādinājums](13-reminders.md), aktīva ekrāna ierakstīšana un palikt nomodā, kā arī sarkani brīdinājumi, kamēr ir ieslēgts sudo bez paroles vai [pieteikšanās bez paroles](49-security.md#passwordless-login). Tie iedegas, kad režīms ir aktīvs, un citādi paliek malā. Novietojiet kursoru tieši blakus tiem, kur atrastos neaktīvie, un tie izbalē, kļūstot blāvi, tāpēc varat noklikšķināt uz viena, lai to ieslēgtu, nezinot tā karsto taustiņu. Noklikšķinot uz aktīva, tas tiek izslēgts atpakaļ. Vēl viens ir tikai statusam: attāla sesija iedegas sarkanā krāsā, kamēr kāds ir savienots ar šo ierīci caur gliff. Paši režīmi ir aprakstīti sadaļā [pārslēgi](16-toggles-idle-screensaver.md).

Ja dodat priekšroku, lai tie vienmēr būtu redzami, iestatiet `alwaysShow` uz `true` ierakstā `omarchy.indicators` [konfigurācijas failā](#the-config-file). Un, ja jums rūp tikai daži no tiem, uzskaitiet vēlamos `items`: `["Dnd", "Reminder", "NightLight"]`. Jums var būt vairāk nekā viens indikatoru logrīks, tāpēc dažādas sadaļas var rādīt dažādas apakškopas.

## Joslas pārkārtošana

Jums nav jāatver konfigurācijas fails, lai pārvietotu lietas. Jūs to darāt ar peli:

- **Pārvietot joslu.** Satveriet tukšu joslas laukumu ap centru un velciet to uz citu ekrāna malu, un josla pārvietojas tur. Kreisā, labā, augšējā vai apakšējā mala darbojas, un katrs logrīks pielāgojas (vertikālās joslas pāriet uz kompaktām tikai ikonu formām). Klikšķis un turēšana sāk to pašu vilkšanu.
- **Mainīt tās fonu.** Veiciet dubultklikšķi ar kreiso pogu uz tās pašas tukšās vietas, lai cikliskā kārtībā mainītu joslas fonu no caurspīdīga uz stiklainu uz necaurspīdīgu.
- **Pārvietot logrīku.** Velciet jebkuru logrīku, lai to pārkārtotu vai iemestu citā sadaļā. Pārējie logrīki atbīdās, lai atbrīvotu vietu, kur tas nolaidīsies.

Joslas vidus ir kaste: viss, kas tajā atrodas, paliek centrēts kā viena grupa, un logrīki abās tās pusēs karājas no tās malām. Kamēr velkat logrīku, kaste parādās kā kontūra vai kā līnija pāri joslai, kad tā ir tukša, un varat nomest tajā vai blakus tai. Kad nomešana nonāktu kastē, kaste izaug, lai uzņemtu logrīku.

Logrīks, ko vēlaties turēt tuvumā, bet ne vienmēr redzamu, var nonākt teknes atvilktnē: velciet to uz tekni, un atvilktne atveras, lai to uzņemtu. Tas atrodas tur pēc lietotņu ikonām, parādās ikreiz, kad parādās atvilktne, un tur savu atvilktni atvērtu, kamēr tā panelis ir atvērts. Velciet to atpakaļ uz joslas, lai to atgrieztu.

Ja dodat priekšroku izvēlei no izvēlnes, _Appearance > Menu Bar_ ir pozīcija, un _Background_ izvēlas, kā josla tiek zīmēta: _Opaque_, _Glassy_ (caurspīdīgs, ar aizmugurē esošo izpludinātu) vai _Clear_.

Tām pašām lietām ir komandas, kas ir tas, ko vēlaties [dotfiles](44-dotfiles.md) konfigurācijai:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Lai pilnībā pievienotu vai noņemtu logrīku, izmantojiet spraudņu komandas. `omarchy plugin list` izdrukā katru logrīku, ko čaula zina, ar tā id, un pēc tam:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Joslas paslēpšana

`Super + Shift + Space` izslēdz joslu un ieslēdz to atpakaļ. Paneļi un karstie taustiņi turpina darboties, jūs vienkārši atgūstat pikseļus. Tas ir arī izvēlnē sadaļā _Appearance > Menu Bar > Hide_.

## Konfigurācijas fails

Viss tiek glabāts `~/.config/omarchy/shell.json`, zem `bar` atslēgas. Šeit ir saīsināta versija:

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

Katrs logrīks ir viens ieraksts vienā no pieciem izkārtojuma masīviem, un tā iestatījumi atrodas tieši šajā ierakstā. Nav atsevišķa iestatījumu faila un nav `config` apakšobjekta. Pulksteņa `format`, `formatAlt` (uz ko cikliskā kārtībā pārslēdz labais klikšķis) un `verticalFormat` visi atrodas tieši tur uz `{ "id": "omarchy.clock" }`.

`center` ir kaste joslas vidū: viss tajā ir centrēts uz ekrāna kā viena grupa. `centerBegin` un `centerEnd` karājas abās kastes pusēs, un tā pulkstenis paliek precīzi centrā, pat kamēr laikapstākļi un atjauninājuma nozīmīte nāk un iet. Ievietojiet vairāk nekā vienu logrīku `center`, un tie tiek centrēti kopā; atstājiet to tukšu, un `centerBegin` un `centerEnd` satiekas joslas vidū.

Viens noteikums, ko vērts iegaumēt: **kad jums ir savs `shell.json`, tas ir tas, kas skaitās**. Kamēr neko nepielāgojat, čaula lasa Omarchy noklusējuma failu. Tiklīdz velkat logrīku, palaižat `omarchy bar` vai rediģējat failu pats, tas pieder jums. Omarchy neapvieno savus noklusējumus jūsu failā, tāpēc jauni noklusējuma logrīki turpmākajos Omarchy izlaidumos automātiski neparādīsies jūsu joslā. `omarchy bar defaults` atgriež piegādāto izkārtojumu ikreiz, kad vēlaties tīru sākumu.

Tajā pašā failā augšējā līmenī, ārpus `bar` atslēgas, glabājas arī jūsu dīkstāves laiki. Skatiet [dīkstāve](16-toggles-idle-screensaver.md#idle).
