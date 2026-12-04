# Augšējā josla

Sloksne ekrāna augšpusē ir Omarchy josla. Tā nav pieskrūvēta statusa josla, bet daļa no Omarchy čaulas, viena ilgstoši darbojošos Quickshell procesa, kas zīmē arī izvēlni, paziņojumus, OSD uznirstošos logus un bloķēšanas ekrānu. Tāpēc tā perfekti sader ar visu pārējo un panelis atveras nekavējoties, nevis palaiž jaunu lietotni.

Tā ir arī vienīgā darbvirsmas daļa, kas vienmēr ir ekrānā, tāpēc ir vērts zināt, ko visi tie mazie glifi dara.

## Kas tajā ir pēc noklusējuma

Joslai ir trīs sadaļas. Kreisajā pusē atrodas Omarchy logotips (izvēlnes palaidējs) un darbvietu indikatori. Centrā jūs saņemat statusa indikatorus, pulksteni, Elsewhen (pasaules pulksteni), laikapstākļus un Omarchy atjauninājuma nozīmīti. Labajā pusē: sistēmas tekne, tastatūras izkārtojums (kad ir konfigurēts vairāk nekā viens izkārtojums vai ievades metode), aģenti, bluetooth, skaņa, tīkls, displejs un barošana.

Daži no tiem parādās tikai tad, kad tiem ir kas sakāms. Tastatūras izkārtojums parādās tikai tad, ja esat konfigurējis vairāk nekā vienu izkārtojumu vai ievades metodi. Atjauninājuma nozīmīte parādās tikai tad, kad gaida Omarchy atjauninājums. Vēl divi logrīki atrodas labajā pusē un parādās tikai tad, kad tie attiecas: kameras logrīks, kamēr jūsu tīmekļa kamera tiek izmantota, ar gamma, kontrastu un piesātinājumu tās attēlam, un Shure MV7+ logrīks, kamēr šis mikrofons ir pievienots.

## Klikšķināšana apkārt

Gandrīz katrs logrīks kaut ko dara ar kreiso, labo un vidējo klikšķi, un vairāki reaģē uz ritināšanu. Šī ir daļa, ko cilvēki palaiž garām — labā un vidējā poga ir tās vietas, kur slēpjas daudz labā.

| Logrīks | Kreisais | Labais | Vidējais / ritināšana |
| --- | --- | --- | --- |
| Izvēlne | Omarchy izvēlne | Jauns terminālis | — |
| Darbvietas | Fokusēt šo darbvietu šajā monitorā | — | Ritināšana: nākamā/iepriekšējā darbvieta |
| Pulkstenis | Kalendāra uznirstošais logs | Cikliski mainīt etiķetes formātu | Vidējais: laika joslu atlasītājs |
| Pasaules pulkstenis | Pasaules pulksteņa panelis | Atsvaidzināt | Vidējais: atsvaidzināt |
| Laikapstākļi | Prognozes uznirstošais logs | Pilni laikapstākļi kā paziņojums | Vidējais: atsvaidzināt |
| Skaņa | Skaņas panelis | Izslēgt skaņu | Vidējais: panelis · ritināšana: skaļums |
| Mikrofons | Izslēgt mikrofona skaņu | — | Vidējais: skaņas panelis · ritināšana: ievades skaļums |
| Tīkls | Tīkla panelis | — | — |
| Bluetooth | Bluetooth panelis | Pārslēgt radio | — |
| Displejs | Displeja panelis | — | Ritināšana: spilgtums |
| Barošana | Barošanas panelis | Pārslēgt akumulatora procentus | — |
| Multivide | Atskaņot/pauzēt | Vāka attēla uznirstošais logs | Vidējais: nākamais · ritināšana: iepriekšējais/nākamais |
| Aģenti | Aģentu panelis | Palaist savu aģentu | Vidējais: atsvaidzināt lietojumu |
| Tekne | Novietot kursoru, lai atklātu atvilktni | Labais klikšķis uz ševrona, lai pārvaldītu | — |
| Omarchy atjauninājums | Palaist atjauninājumu | — | — |

Ne viss šajā tabulā ir jūsu joslā uzreiz pēc uzstādīšanas. Multivides logrīks (MPRIS tagad atskaņo, ar ritinošu ierakstu un izpildītāju) un mikrofona logrīks abi ir iebūvēti, bet pēc noklusējuma izslēgti — pievienojiet tos, ja vēlaties, kā aprakstīts zemāk.

## Paneļi

Noklikšķinot uz joslas ikonas, atveras panelis, kas ir kārtīgs uznirstošais logs ar slīdņiem, sarakstiem un tastatūras navigāciju, nevis rīka padoms. Katram ir arī karstais taustiņš, tāpēc jums nekad nav jātrāpa 16 pikseļu glifam:

| Karstais taustiņš | Panelis |
| --- | --- |
| `Super + Ctrl + A` | Skaņa |
| `Super + Ctrl + N` | Tīkls |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Displejs |
| `Super + Ctrl + P` | Barošana |
| `Super + Ctrl + Alt + D` | Kalendārs |
| `Super + Ctrl + Alt + E` | Pasaules pulkstenis |
| `Super + Ctrl + X` | Aģenti |
| `Super + Ctrl + 1-9` | Pārslēgt n-to paneli labajā sadaļā |

Paneļi nav tikai rādījumi. Tajos jūs faktiski izdarāt lietu:

- **Skaņa** ir galvenais skaļuma slīdnis, izvades ierīces atlasītājs un mikseris pa lietotnēm, lai jūs varētu pieklusināt to vienu pārlūka cilni, neaizskarot visu pārējo.
- **Tīkls** meklē Wi-Fi, parāda signāla stiprumu, izveido savienojumu un ļauj izvēlēties DNS nodrošinātāju.
- **Bluetooth** uzskaita jūsu ierīces ar savienošanu/atvienošanu un akumulatora līmeņiem.
- **Barošana** parāda jūsu akumulatora uzlādi, izmēru un veselību, attēlo diagrammā pēdējo 24 stundu akumulatora līmeni un laiku pie barošanas (novietojiet kursoru uz stundas, lai redzētu, ko tā patērēja) līdz ar jūsu ekrāna ieslēgtības laiku, parāda, cik daudz akumulatora patērēja pēdējais miega režīms, ierobežo uzlādi, lai saudzētu akumulatoru (ar vienreizēju uzlādi līdz 100% gadījumiem, kad ceļojat), un pārslēdz barošanas profilus (tas atceras atsevišķu izvēli akumulatoram un AC).
- **Displejs** parāda vienu displeju vienā reizē ar tā spilgtumu, teksta izmēru, mērogu, izšķirtspēju un atsvaidzes intensitāti. Ar vairāk nekā vienu ekrānu karte apakšā parāda visus to relatīvajos izmēros: velciet vienu blakus citam, lai tos sakārtotu, ar labo klikšķi noklikšķiniet uz viena, lai to pagrieztu, vai pārslēdziet visu iestatījumu starp Extend un Mirror. Skatiet [monitorus](33-monitors.md), lai uzzinātu dziļāko stāstu.
- **Pulkstenis** atver mēneša režģi ar ISO nedēļu numuriem un mēnešu pārslēgšanu.
- **Pasaules pulkstenis** uztur rindu katrai pilsētai ar tās laikapstākļiem un to, kā sokas tās dienai. Meklēšana atrod arī mazpilsētas, ne tikai laika joslas, tāpēc Fort Lauderdale ir Fort Lauderdale, nevis New York. Ja rinda augšpusē nosauc nepareizu pilsētu, noklikšķiniet uz tās un pasakiet, kur atrodaties; izvēlieties vietu citā laika joslā, un sistēmas pulkstenis arī pārvietojas turp, kas ir ērti, kad ceļojat. Novietojiet kursoru uz pilsētas un noklikšķiniet cilvēka pogu, lai pateiktu, kas tur dzīvo — vienkārši vārdi vai `@` GitHub lietotājvārdi, lai atvestu līdzi arī viņu sejas.

Katrs panelis pieņem gan tastatūru, gan peli: bultiņas pārvieto, Return aktivizē, Tab pārslēdz uz kaimiņu paneli un Escape aizver.

`Super + Ctrl + 1-9` skaita paneļus no kreisās uz labo labajā sadaļā, izlaižot tekni, jo tai nav sava paneļa. Tāpēc numurs atbilst ikonai, uz kuru jūs rādītu.

### Tailscale un Dropbox

Vēl divi logrīki parādās joslā tikai tad, kad instalējat atbilstošo pakalpojumu no **Install → Service**, un abus ir vērts zināt, jo tie dara vairāk nekā ziņo par statusu.

**Tailscale** panelis savieno un atvieno tailnet, pārslēdzas starp kontiem un izvēlas izejas mezglu (gan jūsu pašu iekārtas, gan Mullvad reģioni parādās šajā sarakstā). Tas arī pārlūko jūsu iekārtas — un, kad viena ir atlasīta, `s` sūta failus uz to ar Taildrop, kas ir ātrākais veids, kā pārvietot failu uz jūsu tālruni vai citu klēpjdatoru. `c` kopē iekārtas IP, `n` tās nosaukumu un `d` tās pilno DNS nosaukumu. Uz katras iekārtas rindas ir arī sūtīšanas poga, ja labāk klikšķināt. Tas pats no termināļa ir `omarchy tailscale send <machine> [file...]`.

**Dropbox** panelis apstrādā pieteikšanos, parāda, cik daudz krātuves esat izmantojis, un uzskaita nesen sinhronizētos failus.

Jebkura pakalpojuma noņemšana noņem arī tā logrīku no joslas.

## Indikatori

Mazā kopa centrā ir indikatoru logrīks. Tie ir statusa glifi režīmiem, kurus esat ieslēdzis: netraucēt, nakts gaisma, rindā ievietots [atgādinājums](09-reminders.md), aktīvs ekrāna ieraksts un palikšana nomodā, kā arī sarkani brīdinājumi, kamēr ir ieslēgts passwordless sudo vai [pieteikšanās bez paroles](48-security.md#passwordless-login). Tie iedegas, kad režīms ir aktīvs, un citādi paliek malā — novietojiet kursoru tieši blakus tiem, kur atrastos neaktīvie, lai ielūkotos tajos. Noklikšķinot uz indikatora, tiek pārslēgts šis režīms. Vēl viens ir tikai statusam: attāla sesija iedegas sarkanā krāsā, kamēr kāds ir savienots ar šo iekārtu caur gliff.

Ja jūs labāk vēlētos, lai tie vienmēr būtu redzami, iestatiet logrīkā `alwaysShow` uz `true`. Un, ja jums rūp tikai daži no tiem, uzskaitiet vēlamos `items`: `["Dnd", "Reminder", "NightLight"]`. Jums var būt vairāk nekā viens indikatoru logrīks, tāpēc dažādas sadaļas var rādīt dažādas apakškopas.

## Joslas pārkārtošana

Josla konfigurējas pati. Jums nav jāatver konfigurācijas fails, lai pārvietotu lietas.

Satveriet tukšu joslas laukumu ap centru un velciet to uz citu ekrāna malu, un josla pārvietojas turp — kreisā, labā, augšējā vai apakšējā mala visas darbojas, un katrs logrīks pielāgojas (vertikālās joslas atgriežas pie kompaktām tikai ikonu formām). Klikšķis un turēšana sāk to pašu vilkšanu. Veiciet dubultu kreiso klikšķi uz tās pašas tukšās vietas, lai cikliski mainītu joslas fonu no caurspīdīga uz stiklainu uz necaurspīdīgu. Un velciet jebkuru logrīku, lai to pārkārtotu vai iemestu citā sadaļā; pārējie logrīki pabīdās malā, lai atbrīvotu vietu tur, kur tas nolaidīsies.

Joslas vidus ir kaste: viss, kas tajā atrodas, paliek centrēts kā viena grupa, un logrīki abās tās pusēs karājas pie tās malām. Kamēr velkat logrīku, kaste parādās kā kontūra vai kā līnija pāri joslai, kad tā ir tukša, un jūs varat nomest tajā vai blakus tai. Kad nomešana nonāktu kastē, kaste izaug, lai uzņemtu logrīku.

Logrīku, ko vēlaties turēt tuvumā, bet ne vienmēr redzeslokā, var ievietot teknes atvilktnē: velciet to uz tekni, un atvilktne atveras, lai to uzņemtu. Tas atrodas tur pēc lietotņu ikonām, parādās ikreiz, kad parādās atvilktne, un tur savu atvilktni atvērtu, kamēr tā panelis ir atvērts. Velciet to atpakaļ uz joslas, lai to atgrieztu.

Ja jūs labāk izvēlētos no izvēlnes, **Appearance → Menu Bar** ir pozīcija, un **Bar Background** izvēlas, kā josla tiek zīmēta: **Opaque Bar**, **Glassy Bar** (caurredzama, ar aizmugurē esošā izplūdumu) vai **Clear Bar**.

Tām pašām lietām ir komandas, kas ir tas, ko vēlaties [dotfiles](31-dotfiles.md) iestatījumam:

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

## Joslas slēpšana

`Super + Shift + Space` pārslēdz joslu izslēgtu un atpakaļ ieslēgtu, nenogalinot čaulu — paneļi un karstie taustiņi turpina darboties, jūs vienkārši atgūstat pikseļus. Tas ir arī izvēlnē zem **Appearance → Menu Bar → Hide Bar**.

## Konfigurācijas fails

Viss tiek glabāts `~/.config/omarchy/shell.json` zem `bar` atslēgas. Šeit ir saīsināta versija:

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

Katrs logrīks ir viens ieraksts vienā no pieciem izkārtojuma masīviem, un tā iestatījumi atrodas tieši šajā ierakstā — nav atsevišķa iestatījumu faila un nav `config` apakšobjekta. Pulksteņa `format`, `formatAlt` (uz ko pārslēdz labais klikšķis) un `verticalFormat` visi atrodas tieši tur uz `{ "id": "omarchy.clock" }`.

`center` ir kaste joslas vidū: viss tajā ir centrēts ekrānā kā viena grupa. `centerBegin` un `centerEnd` karājas abās kastes pusēs, un tā pulkstenis paliek precīzi centrā pat tad, kad laikapstākļi un atjauninājuma nozīmīte nāk un iet. Ievietojiet vairāk nekā vienu logrīku `center`, un tie tiek centrēti kopā; atstājiet to tukšu, un `centerBegin` un `centerEnd` satiekas joslas vidū.

Viens noteikums, ko vērts iegaumēt: **kad jums ir savs `shell.json`, tas ir kanonisks**. Kamēr jūs neko nepielāgojat, čaula lasa Omarchy noklusējuma failu. Tiklīdz jūs velkat logrīku, palaižat `omarchy bar` vai rediģējat failu pats, tas pieder jums — nav dziļas sapludināšanas, tāpēc jauni noklusējuma logrīki turpmākajos Omarchy izlaidumos automātiski neparādīsies jūsu joslā. `omarchy bar defaults` atgriež piegādāto izkārtojumu ikreiz, kad vēlaties tīru sākumu.

Tas pats fails glabā arī jūsu dīkstāves laikus augšējā līmenī, ārpus `bar` atslēgas: `idle.screensaver` un `idle.lock`, abi sekundēs kopš jūs kļuvāt dīkstāvē. Tāpēc noklusējuma ekrānsaudzētājs ieslēdzas pie 150 sekundēm un bloķēšana pie 300.
