# Augšējā josla

Josla gar ekrāna augšmalu ir Omarchy josla. Tā nav pieskrūvēta statusa josla, bet gan daļa no Omarchy čaulas — tā viena ilgi strādājošā Quickshell procesa, kas zīmē arī izvēlni, paziņojumus, OSD uznirstošos logus un bloķēšanas ekrānu. Tieši tāpēc tā perfekti sader ar visu pārējo un panelis atveras acumirklī, nevis palaiž jaunu lietotni.

Tā ir arī vienīgā darbvirsmas daļa, kas vienmēr ir uz ekrāna, tāpēc ir vērts zināt, ko visas tās mazās zīmes dara.

## Kas tajā ir pēc noklusējuma

Joslai ir trīs sadaļas. Kreisajā pusē atrodas Omarchy logo (izvēlnes palaidējs) un darbvietu indikatori. Vidū ir statusa indikatori, pulkstenis, Elsewhen (pasaules pulkstenis), laikapstākļi un Omarchy atjauninājuma nozīmīte. Labajā pusē: sistēmas tekne, tastatūras izkārtojums (kad ir konfigurēts vairāk nekā viens izkārtojums vai ievades metode), aģenti, bluetooth, tīkls, audio, displejs un barošana.

Daži no tiem parādās tikai tad, kad tiem ir ko teikt. Tastatūras izkārtojums parādās tikai tad, ja esi konfigurējis vairāk nekā vienu izkārtojumu vai ievades metodi. Atjauninājuma nozīmīte parādās tikai tad, kad gaida kāds Omarchy atjauninājums.

## Klikšķināšana

Gandrīz katrs logrīks kaut ko dara ar kreiso, labo un vidējo klikšķi, un vairāki reaģē uz ritināšanu. Šī ir daļa, ko cilvēki palaiž garām — labajā un vidējā pogā slēpjas daudz kā laba.

| Logrīks | Kreisais | Labais | Vidējais / ritināšana |
| --- | --- | --- | --- |
| Izvēlne | Omarchy izvēlne | Jauns terminālis | — |
| Darbvietas | Fokusēt šo darbvietu šajā monitorā | — | Ritināšana: nākamā/iepriekšējā darbvieta |
| Pulkstenis | Kalendāra uznirstošais logs | Cikliski mainīt etiķetes formātu | Vidējais: laika joslu izvēle |
| Pasaules pulkstenis | Pasaules pulksteņa panelis | Atsvaidzināt | Vidējais: atsvaidzināt |
| Laikapstākļi | Prognozes uznirstošais logs | Pilni laikapstākļi kā paziņojums | Vidējais: atsvaidzināt |
| Audio | Audio panelis | Izslēgt skaņu | Vidējais: panelis · ritināšana: skaļums |
| Mikrofons | Izslēgt mikrofonu | — | Vidējais: audio panelis · ritināšana: ievades skaļums |
| Tīkls | Tīkla panelis | — | — |
| Bluetooth | Bluetooth panelis | Pārslēgt radio | — |
| Displejs | Displeja panelis | — | Ritināšana: spilgtums |
| Barošana | Barošanas panelis | Pārslēgt akumulatora procentus | — |
| Multivide | Atskaņot/pauzēt | Vāka attēla uznirstošais logs | Vidējais: nākamais · ritināšana: iepriekšējais/nākamais |
| Aģenti | Aģentu panelis | Palaist savu aģentu | Vidējais: atsvaidzināt lietojumu |
| Tekne | Virzīt, lai atklātu atvilktni | Labais klikšķis uz ševrona, lai pārvaldītu | — |
| Omarchy atjauninājums | Palaist atjaunināšanu | — | — |

Ne viss šajā tabulā uzreiz ir tavā joslā. Multivides logrīks (MPRIS tagad atskaņotais, ar ritinošu celiņu un izpildītāju) un mikrofona logrīks ir abi iebūvēti, bet pēc noklusējuma izslēgti — pievieno tos, ja vēlies, kā aprakstīts zemāk.

## Paneļi

Noklikšķinot uz joslas ikonas, atveras panelis, kas ir kārtīgs uznirstošais logs ar slīdņiem, sarakstiem un tastatūras navigāciju, nevis padoma balons. Katram ir arī karstais taustiņš, tāpēc nekad nav jātēmē uz 16 pikseļu zīmi:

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

Paneļi nav tikai rādījumi. Tajos tu patiešām dari lietu:

- **Audio** ir galvenā skaļuma slīdnis, izvades ierīces izvēle un mikseris katrai lietotnei, tāpēc vari pieklusināt to vienu pārlūka cilni, neaiztiekot visu pārējo.
- **Tīkls** meklē Wi-Fi, rāda signāla stiprumu, izveido savienojumu un ļauj izvēlēties DNS pakalpojumu sniedzēju.
- **Bluetooth** uzskaita tavas ierīces ar savienošanu/atvienošanu un akumulatora līmeņiem.
- **Barošana** rāda akumulatora statistiku, attēlo diagrammā pēdējās 24 stundas ar akumulatora līmeni un laiku pie barošanas (virzi pār stundu, lai redzētu, ko tā patērēja) līdzās tavam ekrāna ieslēgšanas laikam, ierobežo uzlādi, lai saudzētu akumulatoru, pārslēdz barošanas profilus (tas atceras atsevišķu izvēli akumulatoram un AC) un izdrukā nedaudz sistēmas informācijas.
- **Displejs** satur spilgtuma slīdni, teksta izmēru, monitora mērogošanas priekšiestatījumus un — kad tev ir vairāk nekā viens ekrāns — vadību katram monitoram atsevišķi. Skaties [monitors](33-monitors.md), lai uzzinātu dziļāko stāstu.
- **Pulkstenis** atver mēneša režģi ar ISO nedēļu numuriem un mēnešu pārslēgšanu.
- **Pasaules pulkstenis** tur vienu rindu katrai pilsētai, ar tās laikapstākļiem un to, kā sokas tās dienai. Meklēšana atrod arī pilsētiņas, ne tikai laika joslas, tāpēc Fort Lauderdale ir Fort Lauderdale, nevis New York. Ja rinda augšā nosauc nepareizo pilsētu, noklikšķini uz tās un pasaki, kur tu esi; izvēlies vietu citā laika joslā, un arī sistēmas pulkstenis pārceļas turp, kas ir ērti ceļojot. Virzi pār pilsētu un noklikšķini uz personas pogas, lai pateiktu, kurš tur dzīvo — vienkārši vārdi vai `@` GitHub lietotājvārdi, lai viņu sejas nāktu līdzi.

Katrs panelis pieņem gan tastatūru, gan peli: bultiņas pārvietojas, Return aktivizē, Tab pārlec uz kaimiņu paneli un Escape aizver.

`Super + Ctrl + 1-9` skaita paneļus no kreisās uz labo labajā sadaļā, izlaižot tekni, jo tai nav sava paneļa. Tāpēc numurs atbilst ikonai, uz kuru tu parādītu.

### Tailscale un Dropbox

Vēl divi logrīki parādās joslā tikai tad, kad no **Instalēšana → Pakalpojums** instalē atbilstošo pakalpojumu, un abus ir vērts zināt, jo tie dara vairāk nekā tikai ziņo statusu.

**Tailscale** panelis savieno un atvieno tailnet, pārslēdzas starp kontiem un izvēlas izejas mezglu (tajā sarakstā parādās gan tavas pašas mašīnas, gan Mullvad reģioni). Tas arī pārlūko tavas mašīnas — un kad viena ir izvēlēta, `s` nosūta tai failus caur Taildrop, kas ir ātrākais veids, kā pārvietot failu uz savu tālruni vai citu klēpjdatoru. `c` kopē mašīnas IP, `n` tās nosaukumu un `d` tās pilno DNS nosaukumu. Uz katras mašīnas rindas ir arī sūtīšanas poga, ja labāk klikšķini. Tas pats no termināļa ir `omarchy tailscale send <machine> [file...]`.

**Dropbox** panelis kārto pieteikšanos, rāda, cik daudz krātuves esi izmantojis, un uzskaita nesen sinhronizētos failus.

Jebkura pakalpojuma noņemšana paņem tā logrīku atpakaļ nost no joslas.

## Indikatori

Tā mazā grupa vidū ir indikatoru logrīks. Tās ir statusa zīmes režīmiem, ko esi ieslēdzis: netraucēt, nakts gaisma, rindā ielikts [atgādinājums](09-reminders.md), aktīva ekrāna ierakstīšana un palikt nomodā, plus brīdinājumi, kamēr ir ieslēgts sudo bez paroles vai kāds ir savienots ar attālo sesiju. Tie iedegas, kad režīms ir aktīvs, un citādi paliek malā — virzi tieši blakus tiem, kur atrastos neaktīvie, lai palūrētu uz tiem. Noklikšķinot uz indikatora, tas pārslēdz attiecīgo režīmu. Vēl viens ir tikai statusam: attālā sesija deg sarkana, kamēr kāds ir savienots ar šo mašīnu caur gliff.

Ja vēlies, lai tie vienmēr būtu redzami, iestati logrīkam `alwaysShow` uz `true`. Un ja tev rūp tikai daži no tiem, uzskaiti vēlamos `items`: `["Dnd", "Reminder", "NightLight"]`. Tev var būt vairāk nekā viens indikatoru logrīks, tāpēc dažādas sadaļas var rādīt dažādas apakškopas.

## Joslas pārkārtošana

Josla konfigurējas pati. Tev nav jāatver konfigurācijas fails, lai kaut ko pārvietotu.

Satver tukšu joslas laukumu ap vidu un velc to uz citu ekrāna malu, un josla pārceļas turp — der kreisā, labā, augšējā vai apakšējā mala, un katrs logrīks pielāgojas (vertikālas joslas pāriet uz kompaktām tikai-ikonu formām). Noklikšķināšana un turēšana sāk to pašu vilkšanu. Veic dubultklikšķi ar kreiso pogu uz tās pašas tukšās vietas, lai cikliski mainītu joslas fonu no caurspīdīga uz stiklainu uz necaurspīdīgu. Un velc jebkuru logrīku, lai to pārkārtotu vai iemestu citā sadaļā; pārējie logrīki pastumjas malā, lai atbrīvotu vietu tur, kur tas nolaidīsies.

Joslas vidus ir kaste: viss, kas tajā ir, paliek centrēts kā viena grupa, un logrīki abās tās pusēs karājas pie tās malām. Kamēr velc logrīku, kaste rādās kā kontūra vai kā līnija pāri joslai, kad tā ir tukša, un tu vari nomest tajā vai tai blakus. Kad nomešana nonāktu kastē, kaste izaug, lai uzņemtu logrīku.

Logrīku, ko vēlies tuvumā, bet ne vienmēr redzeslokā, var ielikt teknes atvilktnē: velc to uz tekni, un atvilktne atveras, lai to uzņemtu. Tas tur sēž aiz lietotņu ikonām, parādās ikreiz, kad parādās atvilktne, un tur savu atvilktni atvērtu, kamēr ir augšā tā panelis. Velc to atpakaļ ārā uz joslu, lai to noliktu atpakaļ.

Ja labāk izvēlies no izvēlnes, **Izskats → Izvēlņu josla** satur novietojumu, un **Joslas fons** izvēlas, kā josla tiek zīmēta: **Necaurspīdīga josla**, **Stiklaina josla** (caurredzama, ar izpludinātu to, kas ir aiz tās) vai **Caurspīdīga josla**.

Tām pašām lietām ir komandas, kas ir tieši tas, ko vēlies [dotfiles](31-dotfiles.md) iestatījumam:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Lai pilnībā pievienotu vai noņemtu logrīku, izmanto spraudņu komandas. `omarchy plugin list` izdrukā katru logrīku, ko čaula pazīst, ar tā id, un tad:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Joslas paslēpšana

`Super + Shift + Space` pārslēdz joslu nost un atpakaļ, nenogalinot čaulu — paneļi un karstie taustiņi turpina darboties, tu tikai atgūsti pikseļus. Tas ir arī izvēlnē zem **Izskats → Izvēlņu josla → Paslēpt joslu**.

## Konfigurācijas fails

Viss tas tiek glabāts `~/.config/omarchy/shell.json`, zem `bar` atslēgas. Lūk, apcirsta versija:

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

Katrs logrīks ir viens ieraksts vienā no pieciem izkārtojuma masīviem, un tā iestatījumi atrodas tieši tajā ierakstā — nav atsevišķa iestatījumu faila un nav `config` apakšobjekta. Pulksteņa `format`, `formatAlt` (uz ko labais klikšķis cikliski pārslēdz) un `verticalFormat` visi dzīvo tieši tur uz `{ "id": "omarchy.clock" }`.

`center` ir kaste joslas vidū: viss tajā ir centrēts uz ekrāna kā viena grupa. `centerBegin` un `centerEnd` karājas abās kastes pusēs, un tā pulkstenis paliek pašā vidū arī tad, kad laikapstākļi un atjauninājuma nozīmīte nāk un iet. Ieliec `center` vairāk nekā vienu logrīku, un tie būs centrēti kopā; atstāj to tukšu, un `centerBegin` un `centerEnd` satiekas joslas vidū.

Viens noteikums, ko vērts iegaumēt: **kad tev ir savs `shell.json`, tas ir kanoniskais**. Kamēr neko nepielāgo, čaula lasa Omarchy noklusējuma failu. Tiklīdz tu pavilc kādu logrīku, palaiž `omarchy bar` vai pats rediģē failu, tas pieder tev — nav dziļās sapludināšanas, tāpēc jauni noklusējuma logrīki nākamajos Omarchy izlaidumos uz tavas joslas automātiski neparādīsies. `omarchy bar defaults` noliek piegādāto izkārtojumu atpakaļ, kad vien vēlies tīru lapu.

Tas pats fails augšējā līmenī, ārpus `bar` atslēgas, glabā arī tavus tukšgaitas laikus: `idle.screensaver` un `idle.lock`, abus sekundēs kopš tu paliki tukšgaitā. Tāpēc noklusējuma ekrānsaudzētājs ieslēdzas pie 150 sekundēm un bloķēšana pie 300.
