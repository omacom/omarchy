# Pārslēgi, dīkstāve un ekrānsaudzētājs

Liela daļa no tā, ko ikdienā maini, patiesībā nav iestatījums. Tas ir režīms, ko ieslēdz uz stundu un pēc tam atkal izslēdz: nakts apgaismojums, kamēr strādā vēlu, netraucēt, kamēr prezentē, palikt nomodā, kamēr kaut ko skaties. Omarchy tos sauc par pārslēgiem, un tie visi darbojas vienādi: karstais taustiņš, izvēlnes ieraksts un komanda — visi trāpa vienam un tam pašam slēdzim.

Šajā nodaļā ir arī par to, kas notiek, kad aizej prom: ekrānsaudzētājs, bloķēšana dīkstāvē un bloķēšanas ekrāns.

### Pārslēgu izvēlne

`Super + Ctrl + O` atver _Trigger > Toggle_ tieši, vai arī vari tur nonākt no Omarchy izvēlnes (`Super + Space`). Slēdži tam, kā darbvirsma izskatās, atrodas tai blakus, zem _Appearance_.

No termināļa tie paši slēdži ir `omarchy toggle <thing>`. Palaid `omarchy toggle` vienu pašu, lai redzētu visu grupu.

| Pārslēgs | Karstais taustiņš | Komanda |
| ------ | ------ | ------- |
| Nakts apgaismojums | — | `omarchy toggle nightlight` |
| Apklusināt paziņojumus | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Palikt nomodā (bez bloķēšanas dīkstāvē) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Avāriju tveršana | — | `omarchy toggle crash-capture` |
| Ekrānsaudzētājs | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) motīva sinhronizācija | — | `omarchy toggle theme sync` |
| Augšējā josla | `Super + Shift + Space` | `omarchy toggle bar` |
| Pilnekrāna darbvirsma (bez joslas, bez atstarpēm) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animācijas, aizmiglojums un ēnas | — | `omarchy toggle animations` |
| Skārienpaliktnis | `Touchpad Toggle` taustiņš | `omarchy device touchpad` |
| Skārienekrāns | — | `omarchy device touchscreen` |
| Apturēšana | — | `omarchy toggle suspend` |
| Hibrīdais GPU | — | `omarchy device gpu hybrid` |

Skārienpaliktņa, skārienekrāna un hibrīdā GPU slēdži atrodas zem _Trigger > Hardware_ (`Super + Ctrl + H`), nevis zem Toggle, jo tie parādās tikai tad, kad tev tiešām ir tāda aparatūra. Skārienpaliktnis vai skārienekrāns, ko izslēdz, paliek izslēgts arī pēc restartēšanas.

_Appearance_ satur augšējo joslu (zem _Menu Bar_) un animācijas, kā arī dažas lietas, kas nav `omarchy toggle` komandas, bet uzvedas tāpat: akumulatora procentus augšējā joslā, noklusējuma darbvietas izkārtojumu un zem _Windows_ — logu atstarpes (`Super + Shift + Backspace`) un 1 loga kvadrātveida malu attiecību (`Super + Ctrl + Backspace`).

Kad darbvirsmai nav GPU, ar ko zīmēt, un tai jāzīmē ar CPU, kā Mac datoros, kuru GPU vēl netiek atbalstīts, lielākajā daļā virtuālo mašīnu vai kad grafikas draiveris neielādējas, Omarchy izslēdz animācijas, aizmiglojumu un ēnas tai sesijai un pasaka tev to vienreiz ar paziņojumu. _Appearance > Animations On_ tos atgriež atpakaļ, un Omarchy to atceras arī vēlākām sesijām.

Lai pārbaudītu pārslēgu no skripta, izmanto `omarchy toggle enabled`, kas atbild ar savu izejas kodu:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Lielākā daļa pārslēgu ir karodziņa fails zem `~/.local/state/omarchy/toggles/`. Karodziņi ir nosaukti izslēgtajam stāvoklim (`screensaver-off`, `suspend-off`, `bar-off`), tāpēc to klātbūtne nozīmē, ka funkcija ir atspējota.

### Rādītāji augšējā joslā

Kad režīms ir ieslēgts, augšējās joslas vidū blakus pulkstenim parādās maza zīmīte. Noklikšķini uz tās, lai režīmu atkal izslēgtu. Skat. [rādītāji](09-the-top-bar.md#indicators), lai uzzinātu, ko katra nozīmē un kā tos turēt vienmēr redzamus.

### Nakts apgaismojums

Nakts apgaismojums sasilda ekrānu līdz 4000K, un, pārslēdzot to vēlreiz, atgriež atpakaļ uz 6500K. Pārslēdz to no pārslēgu izvēlnes (`Super + Ctrl + O`) vai ar `omarchy toggle nightlight`. To darbina programma hyprsunset, un pārslēgs to palaiž tavā vietā, ja tā vēl nedarbojas.

Pēc noklusējuma ekrāns paliek neskarts, līdz palūdz siltumu. Ja labāk vēlies, lai tas pārslēdzas pēc pulksteņa, atver _Setup > Config > Hyprsunset_ un aizstāj profilu ar laika profilu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pēc tam palaid hyprsunset piesakoties, pievienojot `o.launch_on_start("hyprsunset")` failam `~/.config/hypr/autostart.lua`. Pārslēga izmantotais 4000K/6500K pāris ir fiksēts, tāpēc _Setup > Config > Hyprsunset_ ir arī vieta, kurp doties, ja vēlies citu temperatūru.

### Netraucēt

`Super + Ctrl + Alt + ,` apklusina paziņojumus, un pārsvītrotā zvana rādītājs atrodas augšējā joslā, kamēr tas ir ieslēgts. Nekas nepazūd: apklusinātie paziņojumi tiek aizturēti, un `Super + Shift + Alt + ,` pēdējos dažus atkal parāda ekrānā. Skat. [paziņojumu apklusināšana](12-notices.md#silencing-notifications), lai uzzinātu, kas tomēr iziet cauri.

### Dīkstāve

Kad pārstāj lietot datoru, ekrānsaudzētājs ieslēdzas pēc divarpus minūtēm, un ekrāns bloķējas pēc piecām. Laiki ir augstākā līmeņa `idle` bloks failā `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Abi skaitļi ir sekundes, skaitītas no brīža, kad iestājās dīkstāve, nevis viens no otra. Tāpēc ar noklusējumiem bloķēšanas ekrāns pārņem pēc piecām minūtēm, neatkarīgi no tā, vai ekrānsaudzētājs darbojās. Saglabā failu, un apvalks jaunos laikus uztver uzreiz.

Ja atmet ekrānsaudzētāju pirms bloķēšanas termiņa, tas skaitās kā aktivitāte, un gaidošā bloķēšana tiek atcelta. Tev nebloķēsies tikai tāpēc, ka uzmeti datoram aci.

Lai pilnībā apturētu bloķēšanu dīkstāvē, `Super + Ctrl + I` (vai `omarchy toggle idle`) ieslēdz palikšanu nomodā, un augšējā joslā parādās kafijas krūzes rādītājs. Tieši to spied pirms garas prezentācijas vai būvējuma, ko vēlies noskatīties. Nospied to vēlreiz, lai atgrieztos pie parastā režīma. `omarchy toggle idle status` izdrukā pašreizējo stāvokli kā JSON, ja tev tas vajadzīgs no skripta.

Šis ir par bloķēšanu un ekrānsaudzētāju, nevis par barošanu. Apturēšanai un hibernācijai ir sava iestatīšana sadaļā [sistēmas miegs](37-system-sleep.md).

### Ekrānsaudzētājs

Omarchy ekrānsaudzētājs ir ASCII māksla, kas iet cauri nejaušiem teksta efektiem, pa vienam eksemplāram katram monitoram. Jebkurš taustiņš, klikšķis, ritināšana vai peles kustība to aizver.

To vari palaist pēc pieprasījuma no _System > Screensaver_ (`Super + Esc` atver System izvēlni), un tas to piespiedu kārtā parāda pat tad, ja dīkstāves ekrānsaudzētāju esi izslēdzis. Pēc noklusējuma tam nav sava karstā taustiņa.

`omarchy toggle screensaver` ir tas, kas izslēdz dīkstāves ekrānsaudzētāju, ja labāk gribi no darba uzreiz nonākt bloķētā stāvoklī.

Logo, ko tas zīmē, drīksti mainīt zem _Appearance > Branding > Screensaver_. Augšupielādē png vai svg, un Omarchy to pārvērš ASCII. Skat. [zīmolvedība](42-branding.md).

Tas saucas Terminal Effects, un tas ir noklusējums, bet tas nav vienīgais. Izvēlies _Medusa_ zem _Appearance > Screensaver_, lai redzētu caurspīdīgas medūzas, kas peld pretī gaismai, tava motīva krāsās. Izvēloties kādu, tas uzreiz parādās.

_Install_ zem saraksta pievieno kādu no git repozitorija (`omarchy screensaver install <url>`), un _Update_ un _Remove_ parādās, tiklīdz tev ir kāds savējais. Vai palūdz savam aģentam uztaisīt vienu no nulles: palūdz lidojošus tosterus, zvaigžņu lauku vai jebko citu, ko siltā atmiņā atceries, un omarchy-make-screensaver prasme to turpina no turienes. Cita cilvēka taisīts ekrānsaudzētājs ir kods, kas darbojas tavā datorā, tāpat kā [spraudnis](46-shell-plugins.md), tāpēc instalē tikai no cilvēkiem, kuriem uzticies. Datorā bez GPU, ar ko zīmēt, kā lielākajā daļā virtuālo mašīnu, Omarchy rāda Terminal Effects neatkarīgi no tā, ko izvēlējies.

### Bloķēšanas ekrāns

`Super + Ctrl + L` bloķē datoru. Tas palaiž bloķēšanas ekrānu no Omarchy apvalka, aptumšo displeju, atiestata tastatūras izkārtojumu uz pirmo, lai nerakstītu paroli nepareizā alfabētā, un, ja tev tas darbojas, izejot bloķē arī 1Password.

Bloķēšanas ekrāns pieņem paroli, un tas pieņems arī pirksta nospiedumu, tiklīdz tādu būsi iestatījis. Tas un citi autentificēšanās veidi ir aprakstīti sadaļā [aparatūras autentifikācija](38-hardware-authentication.md).

`omarchy lock screen layout` izvēlas, kā tas izskatās: `field` — tikai paroles lauks, `clock` — liels pulkstenis virs tā, `corner` — mazs pulkstenis stūrī vai `splash` — tas pats ekrāns, kas atbloķē tavu disku. `omarchy lock screen blur off` atstāj fona attēlu asu, un `omarchy-shell lock preview` parāda rezultātu bez bloķēšanas. Daži motīvi atnes savu bloķēšanas ekrānu, un tavējais atgriežas, kad pārslēdzies uz nākamo motīvu. Ja virs tā izvēlies citu izskatu, `omarchy lock screen layout theme` atgriež motīva izskatu.
