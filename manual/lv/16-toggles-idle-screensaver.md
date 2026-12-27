# Pārslēgi, dīkstāve un ekrānsaudzētājs

Liela daļa no tā, ko maini ikdienā, patiesībā nav iestatījums. Tas ir režīms, ko ieslēdz uz stundu un pēc tam atkal izslēdz: nakts gaisma, kad strādā vēlu, netraucēt, kad prezentē, palikt nomodā, kad kaut ko skaties. Omarchy tos sauc par pārslēgiem, un tie visi darbojas vienādi: karstais taustiņš, izvēlnes ieraksts un komanda, un tie visi trāpa vienam un tam pašam slēdzim.

Šajā nodaļā ir arī par to, kas notiek, kad aizej prom: ekrānsaudzētājs, dīkstāves bloķēšana un bloķēšanas ekrāns.

### Pārslēgu izvēlne

`Super + Ctrl + O` atver _Aktivizētājs > Pārslēgs_ tieši, vai arī vari tur nokļūt no Omarchy izvēlnes (`Super + Space`). Slēdži tam, kā darbvirsma izskatās, atrodas tai blakus, sadaļā _Izskats_.

No termināļa tie paši slēdži ir `omarchy toggle <thing>`. Palaid `omarchy toggle` vienu pašu, lai redzētu visu grupu.

| Pārslēgs | Karstais taustiņš | Komanda |
| ------ | ------ | ------- |
| Nakts gaisma | — | `omarchy toggle nightlight` |
| Paziņojumu apklusināšana | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Palikt nomodā (bez dīkstāves bloķēšanas) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Avāriju fiksēšana | — | `omarchy toggle crash-capture` |
| Ekrānsaudzētājs | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) motīva sinhronizācija | — | `omarchy toggle theme sync` |
| Augšējā josla | `Super + Shift + Space` | `omarchy toggle bar` |
| Pilnekrāna darbvirsma (bez joslas, bez atstarpēm) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animācijas, aizmiglojums un ēnas | — | `omarchy toggle animations` |
| Skārienpaliktnis | `Touchpad Toggle` taustiņš | `omarchy device touchpad` |
| Skārienekrāns | — | `omarchy device touchscreen` |
| Apturēšana | — | `omarchy toggle suspend` |
| Hibrīdais GPU | — | `omarchy device gpu hybrid` |

Skārienpaliktņa, skārienekrāna un hibrīdā GPU slēdži atrodas sadaļā _Aktivizētājs > Aparatūra_ (`Super + Ctrl + H`), nevis sadaļā Pārslēgs, jo tie parādās tikai tad, kad tev tiešām ir tāda aparatūra. Skārienpaliktnis vai skārienekrāns, ko izslēdz, paliek izslēgts arī pēc restartēšanas.

_Izskats_ satur augšējo joslu (sadaļā _Izvēlnes josla_) un animācijas, kā arī dažas lietas, kas nav `omarchy toggle` komandas, bet uzvedas tāpat: akumulatora procentus augšējā joslā, darbvietas izkārtojumu pēc noklusējuma un sadaļā _Logi_ — logu atstarpes (`Super + Shift + Backspace`) un 1 loga kvadrātisko malu attiecību (`Super + Ctrl + Backspace`).

Kad darbvirsmai nav GPU, ar ko zīmēt, un tai tā vietā jāzīmē ar CPU, kā Mac datoros, kuru GPU vēl netiek atbalstīts, lielākajā daļā virtuālo mašīnu vai kad grafikas draiveri neizdodas ielādēt, Omarchy šai sesijai izslēdz animācijas, aizmiglojumu un ēnas un vienreiz tev par to paziņo ar paziņojumu. _Izskats > Animācijas ieslēgtas_ tās atgriež atpakaļ, un Omarchy to atceras arī vēlākām sesijām.

Lai pārbaudītu pārslēgu no skripta, izmanto `omarchy toggle enabled`, kas atbild ar savu izejas kodu:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Lielākā daļa pārslēgu ir karoga fails mapē `~/.local/state/omarchy/toggles/`. Karogi ir nosaukti pēc izslēgtā stāvokļa (`screensaver-off`, `suspend-off`, `bar-off`), tāpēc to klātbūtne nozīmē, ka funkcija ir atspējota.

### Indikatori augšējā joslā

Kad režīms ir ieslēgts, augšējās joslas vidū blakus pulkstenim parādās neliela zīme. Noklikšķini uz tās, lai režīmu atkal izslēgtu. Skaties [indikatorus](09-the-top-bar.md#indicators), lai uzzinātu, ko katra no tām nozīmē un kā tās paturēt vienmēr redzamas.

### Nakts gaisma

Nakts gaisma sasilda ekrānu līdz 4000K, un, pārslēdzot to vēlreiz, tā atgriežas pie 6500K. Pārslēdz to no pārslēgu izvēlnes (`Super + Ctrl + O`) vai ar `omarchy toggle nightlight`. To darbina programma hyprsunset, un pārslēgs to palaiž tavā vietā, ja tā vēl nedarbojas.

Pēc noklusējuma ekrāns paliek neskarts, līdz palūdz siltumu. Ja labprātāk gribi, lai tā pārslēdzas pēc pulksteņa, atver _Iestatīšana > Konfigurācija > Hyprsunset_ un aizstāj profilu ar laika profilu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pēc tam palaid hyprsunset piesakoties, pievienojot `o.launch_on_start("hyprsunset")` failam `~/.config/hypr/autostart.lua`. Pārslēga izmantotais 4000K/6500K pāris ir fiksēts, tāpēc _Iestatīšana > Konfigurācija > Hyprsunset_ ir arī vieta, kurp doties, ja gribi citu temperatūru.

### Netraucēt

`Super + Ctrl + Alt + ,` apklusina paziņojumus, un pārsvītrotā zvana indikators atrodas augšējā joslā, kamēr tas ir ieslēgts. Nekas nepazūd: apklusinātie paziņojumi tiek aizturēti, un `Super + Shift + Alt + ,` pēdējos dažus atkal parāda ekrānā. Skaties [paziņojumu apklusināšanu](12-notices.md#silencing-notifications), lai uzzinātu, kas joprojām tiek cauri.

### Dīkstāve

Kad pārstāj lietot datoru, ekrānsaudzētājs sākas pēc divarpus minūtēm un ekrāns bloķējas pēc piecām. Laiki ir augšējā līmeņa `idle` bloks failā `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Abi skaitļi ir sekundes, kas skaitītas no brīža, kad pārgāji dīkstāvē, nevis viens no otra. Tāpēc ar noklusējumiem bloķēšanas ekrāns pārņem pēc piecām minūtēm neatkarīgi no tā, vai ekrānsaudzētājs darbojās. Saglabā failu, un čaula jaunos laikus pārņem uzreiz.

Ja noraidi ekrānsaudzētāju pirms bloķēšanas termiņa, tas skaitās kā aktivitāte un gaidošā bloķēšana tiek atcelta. Tevi neizbloķē ārā par to, ka uzmeti datoram aci.

Lai pilnībā apturētu bloķēšanu dīkstāvē, `Super + Ctrl + I` (vai `omarchy toggle idle`) ieslēdz palikšanu nomodā, un augšējā joslā parādās kafijas tasītes indikators. Tieši tas ir jāspiež pirms garas prezentācijas vai būvējuma, ko gribi noskatīties. Nospied to vēlreiz, lai atgrieztos pie parastā režīma. `omarchy toggle idle status` izdrukā pašreizējo stāvokli kā JSON, ja tas tev vajadzīgs no skripta.

Šeit ir runa par bloķēšanu un ekrānsaudzētāju, nevis par barošanu. Apturēšanai un hibernācijai ir sava iestatīšana sadaļā [sistēmas miegs](37-system-sleep.md).

### Ekrānsaudzētājs

Omarchy ekrānsaudzētājs ir ASCII māksla, kas iet cauri nejaušiem teksta efektiem, pa vienam eksemplāram katram monitoram. Jebkurš taustiņš, klikšķis, ritināšana vai peles kustība to aizver.

Vari to palaist pēc pieprasījuma no _Sistēma > Ekrānsaudzētājs_ (`Super + Esc` atver Sistēmas izvēlni), kas to uzspiež pat tad, ja dīkstāves ekrānsaudzētāju esi izslēdzis. Pēc noklusējuma tam nav sava karstā taustiņa.

`omarchy toggle screensaver` ir tas, kas izslēdz dīkstāves ekrānsaudzētāju, ja labprātāk ietu tieši no darba pie bloķēta ekrāna.

Tā zīmēto logotipu vari mainīt sadaļā _Izskats > Zīmols > Ekrānsaudzētājs_. Augšupielādē png vai svg, un Omarchy to pārveidos par ASCII. Skaties [zīmolu](42-branding.md).

To sauc Terminal Effects, un tas ir noklusējums, bet tas nav vienīgais. Izvēlies _Medusa_ sadaļā _Izskats > Ekrānsaudzētājs_, lai iegūtu caurspīdīgas medūzas, kas peld pretī gaismai tava motīva krāsās. Izvēloties kādu, tas uzreiz tiek parādīts.

_Instalēt_ zem saraksta pievieno kādu no git repozitorija (`omarchy screensaver install <url>`), un _Atjaunināt_ un _Noņemt_ parādās, tiklīdz tev ir kāds paša ekrānsaudzētājs. Vai arī liec savam aģentam izveidot kādu no nulles: palūdz lidojošus tosterus, zvaigžņu lauku vai jebko citu, ko ar prieku atceries, un omarchy-make-screensaver prasme to pārņem no turienes. Ekrānsaudzētājs, ko izveidojis kāds cits, ir kods, kas darbojas tavā datorā, tāpat kā [spraudnis](46-shell-plugins.md), tāpēc instalē tikai no cilvēkiem, kuriem uzticies. Datorā, kam nav GPU, ar ko zīmēt, piemēram, lielākajā daļā virtuālo mašīnu, Omarchy rāda Terminal Effects neatkarīgi no tā, ko izvēlējies.

### Bloķēšanas ekrāns

`Super + Ctrl + L` bloķē datoru. Tas palaiž bloķēšanas ekrānu no Omarchy čaulas, aptumšo displeju, atiestata tastatūras izkārtojumu uz pirmo, lai nerakstītu paroli nepareizā alfabētā, un, ja tas tev darbojas, izejot bloķē 1Password.

Bloķēšanas ekrāns pieņem paroli, un tas pieņems arī pirksta nospiedumu, tiklīdz būsi tādu iestatījis. Tas un citi autentifikācijas veidi ir aprakstīti sadaļā [aparatūras autentifikācija](38-hardware-authentication.md).
