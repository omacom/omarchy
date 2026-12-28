# Pārslēgi, dīkstāve un ekrānsaudzētājs

Daudz kas no tā, ko maināt ikdienā, īsti nav iestatījums. Tas ir režīms, ko ieslēdzat uz stundu un pēc tam atkal izslēdzat: nakts gaisma, kamēr strādājat vēlu, netraucēt, kamēr prezentējat, palikt nomodā, kamēr kaut ko skatāties. Omarchy tos sauc par pārslēgiem, un tie visi darbojas vienādi: īsinājumtaustiņš, izvēlnes ieraksts un komanda — visi trāpa vienam un tam pašam slēdzim.

Šajā nodaļā apskatīts arī tas, kas notiek, kad aizejat prom: ekrānsaudzētājs, dīkstāves bloķēšana un bloķēšanas ekrāns.

### Pārslēgu izvēlne

`Super + Ctrl + O` atver _Trigger > Toggle_ tieši, vai arī varat turp aiziet no Omarchy izvēlnes (`Super + Space`). Slēdži tam, kā darbvirsma izskatās, atrodas tai blakus sadaļā _Appearance_.

No termināļa tie paši slēdži ir `omarchy toggle <thing>`. Palaidiet `omarchy toggle` atsevišķi, lai redzētu visu grupu.

| Pārslēgs | Īsinājumtaustiņš | Komanda |
| ------ | ------ | ------- |
| Nakts gaisma | — | `omarchy toggle nightlight` |
| Apklusināt paziņojumus | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Palikt nomodā (bez dīkstāves bloķēšanas) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Avāriju uztveršana | — | `omarchy toggle crash-capture` |
| Ekrānsaudzētājs | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) tēmas sinhronizācija | — | `omarchy toggle theme sync` |
| Augšējā josla | `Super + Shift + Space` | `omarchy toggle bar` |
| Pilnekrāna darbvirsma (bez joslas, bez atstarpēm) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animācijas, izplūdums un ēnas | — | `omarchy toggle animations` |
| Skārienpaliktnis | `Touchpad Toggle` taustiņš | `omarchy device touchpad` |
| Skārienekrāns | — | `omarchy device touchscreen` |
| Apturēšana | — | `omarchy toggle suspend` |
| Hibrīdais GPU | — | `omarchy device gpu hybrid` |

Skārienpaliktņa, skārienekrāna un hibrīdā GPU slēdži atrodas sadaļā _Trigger > Hardware_ (`Super + Ctrl + H`), nevis sadaļā Toggle, jo tie parādās tikai tad, kad jums tiešām ir šāda aparatūra. Skārienpaliktnis vai skārienekrāns, ko izslēdzat, paliek izslēgts arī pēc restartēšanas.

_Appearance_ sadaļā ir augšējā josla (sadaļā _Menu Bar_) un animācijas, kā arī dažas lietas, kas nav `omarchy toggle` komandas, bet darbojas tāpat: akumulatora procentuālais līmenis augšējā joslā, noklusējuma darbvietu izkārtojums un sadaļā _Windows_ — logu atstarpes (`Super + Shift + Backspace`) un 1 loga kvadrātiskā malu attiecība (`Super + Ctrl + Backspace`).

Kad darbvirsmai nav GPU, ar ko zīmēt, un tai jāzīmē ar CPU, piemēram, Mac datoros, kuru GPU vēl netiek atbalstīts, lielākajā daļā virtuālo mašīnu vai kad grafikas draiveris neielādējas, Omarchy šai sesijai izslēdz animācijas, izplūdumu un ēnas un vienreiz par to paziņo ar paziņojumu. _Appearance > Animations On_ tos ieslēdz atpakaļ, un Omarchy to atceras arī vēlākām sesijām.

Lai skriptā pārbaudītu pārslēgu, izmantojiet `omarchy toggle enabled`, kas atbild ar savu izejas kodu:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Lielākā daļa pārslēgu ir karodziņa fails sadaļā `~/.local/state/omarchy/toggles/`. Karodziņi ir nosaukti izslēgtā stāvokļa vārdā (`screensaver-off`, `suspend-off`, `bar-off`), tāpēc to klātbūtne nozīmē, ka funkcija ir atspējota.

### Indikatori augšējā joslā

Kad režīms ir ieslēgts, augšējās joslas vidū blakus pulkstenim parādās maza zīme. Noklikšķiniet uz tās, lai režīmu atkal izslēgtu. Skatiet [indikatori](09-the-top-bar.md#indicators), lai uzzinātu, ko katra no tām nozīmē un kā tās turēt vienmēr redzamas.

### Nakts gaisma

Nakts gaisma sasilda ekrānu līdz 4000K, un, to pārslēdzot vēlreiz, tas atgriežas pie 6500K. Pārslēdziet to no pārslēgu izvēlnes (`Super + Ctrl + O`) vai ar `omarchy toggle nightlight`. To darbina programma hyprsunset, un pārslēgs to palaiž jūsu vietā, ja tā vēl nedarbojas.

Pēc noklusējuma ekrāns paliek neskarts, līdz lūdzat siltumu. Ja vēlaties, lai tas pārslēgtos pēc pulksteņa, atveriet _Setup > Config > Hyprsunset_ un aizstājiet profilu ar laika profilu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pēc tam palaidiet hyprsunset pie pieteikšanās, pievienojot `o.launch_on_start("hyprsunset")` failam `~/.config/hypr/autostart.lua`. Pārslēga izmantotais 4000K/6500K pāris ir fiksēts, tāpēc _Setup > Config > Hyprsunset_ ir arī vieta, kurp doties, ja vēlaties citu temperatūru.

### Netraucēt

`Super + Ctrl + Alt + ,` apklusina paziņojumus, un pārsvītrotā zvana indikators atrodas augšējā joslā, kamēr tas ir ieslēgts. Nekas nepazūd: apklusinātie paziņojumi tiek aizturēti, un `Super + Shift + Alt + ,` pēdējos dažus atkal parāda ekrānā. Skatiet [paziņojumu apklusināšana](12-notices.md#silencing-notifications), lai uzzinātu, kas joprojām tiek cauri.

### Dīkstāve

Kad pārtraucat lietot datoru, ekrānsaudzētājs sākas pēc divarpus minūtēm un ekrāns bloķējas pēc piecām. Laiki ir augšējā līmeņa `idle` bloks failā `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Abi skaitļi ir sekundes, ko skaita no brīža, kad iestājās dīkstāve, nevis vienu no otra. Tāpēc ar noklusējuma vērtībām bloķēšanas ekrāns pārņem pēc piecām minūtēm neatkarīgi no tā, vai ekrānsaudzētājs darbojās. Saglabājiet failu, un čaula jaunos laikus pārņem uzreiz.

Ja ekrānsaudzētāju noraidāt pirms bloķēšanas termiņa, tas tiek uzskatīts par aktivitāti un gaidošā bloķēšana tiek atcelta. Jūs netiksiet bloķēts tikai tāpēc, ka uzmetāt skatienu savam datoram.

Lai pilnībā pārtrauktu bloķēšanu dīkstāvē, `Super + Ctrl + I` (vai `omarchy toggle idle`) ieslēdz palikšanu nomodā, un augšējā joslā parādās kafijas tases indikators. Tas ir tas, ko nospiest pirms garas prezentācijas vai būvējuma, ko vēlaties noskatīties. Nospiediet to vēlreiz, lai atgrieztos pie ierastā. `omarchy toggle idle status` izdrukā pašreizējo stāvokli kā JSON, ja tas jums nepieciešams no skripta.

Šeit runa ir par bloķēšanu un ekrānsaudzētāju, nevis par enerģiju. Apturēšanai un hibernācijai ir sava iestatīšana sadaļā [sistēmas miegs](37-system-sleep.md).

### Ekrānsaudzētājs

Omarchy ekrānsaudzētājs ir ASCII māksla, kas iet caur nejaušiem teksta efektiem, pa vienam eksemplāram katram monitoram. Jebkurš taustiņš, klikšķis, ritināšana vai peles kustība to aizver.

To varat palaist pēc pieprasījuma no _System > Screensaver_ (`Super + Esc` atver System izvēlni), kas to piespiedu kārtā parāda pat tad, ja dīkstāves ekrānsaudzētāju esat izslēdzis. Pēc noklusējuma tam nav sava īsinājumtaustiņa.

`omarchy toggle screensaver` ir tas, kas izslēdz dīkstāves ekrānsaudzētāju, ja vēlaties doties tieši no darba pie bloķēta ekrāna.

Logotips, ko tas zīmē, ir jūsu maināmais sadaļā _Appearance > Branding > Screensaver_. Augšupielādējiet png vai svg, un Omarchy to pārveidos par ASCII. Skatiet [zīmola veidošana](42-branding.md).

To sauc par Terminal Effects, un tas ir noklusējuma variants, bet tas nav vienīgais. Izvēlieties _Medusa_ sadaļā _Appearance > Screensaver_, lai redzētu caurspīdīgas medūzas, kas peld gaismas virzienā, jūsu tēmas krāsās. Izvēloties kādu, tas uzreiz tiek parādīts.

_Install_ zem saraksta pievieno vienu no git repozitorija (`omarchy screensaver install <url>`), un _Update_ un _Remove_ parādās, kad jums ir kāds savējais. Vai arī lieciet savam aģentam izveidot vienu no nulles: palūdziet lidojošus tosterus, zvaigžņu lauku vai jebko, ko ar prieku atceraties, un omarchy-make-screensaver prasme to paveiks no turienes. Ekrānsaudzētājs, ko izveidojis kāds cits, ir kods, kas darbojas jūsu datorā, tāpat kā [spraudnis](46-shell-plugins.md), tāpēc instalējiet tikai no cilvēkiem, kuriem uzticaties. Datorā bez GPU, ar ko zīmēt, piemēram, lielākajā daļā virtuālo mašīnu, Omarchy rāda Terminal Effects neatkarīgi no tā, ko izvēlējāties.

### Bloķēšanas ekrāns

`Super + Ctrl + L` bloķē datoru. Tas palaiž bloķēšanas ekrānu no Omarchy čaulas, aptumšo displeju, atiestata tastatūras izkārtojumu uz pirmo, lai jūs nerakstītu paroli nepareizā alfabētā, un, ja tas jums darbojas, pa ceļam bloķē 1Password.

Bloķēšanas ekrāns pieņem paroli, un tas pieņems arī pirksta nospiedumu, kad būsiet tādu iestatījis. Tas un citi autentifikācijas veidi ir apskatīti sadaļā [aparatūras autentifikācija](38-hardware-authentication.md).

`omarchy lock screen layout` izvēlas, kā tas izskatās: `field` tikai paroles laukam, `clock` lielam pulkstenim virs tā, `corner` mazam pulkstenim stūrī vai `splash` tam pašam ekrānam, kas atbloķē jūsu disku. `omarchy lock screen blur off` atstāj fona tapeti asu, un `omarchy-shell lock preview` parāda rezultātu bez bloķēšanas. Dažām tēmām ir savs bloķēšanas ekrāns, un jūsu ekrāns atgriežas, kad pārslēdzaties uz nākamo tēmu.
