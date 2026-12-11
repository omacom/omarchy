# Pārslēgi, dīkstāve un ekrānsaudzētājs

Liela daļa no tā, ko ikdienā maini, patiesībā nav iestatījums. Tas ir režīms, ko ieslēdz uz stundu un pēc tam atkal izslēdz: nakts gaisma, kad strādā vēlu, netraucēt, kad prezentē, palikt nomodā, kad kaut ko skaties. Omarchy tos sauc par pārslēgiem, un tie visi darbojas vienādi: karstais taustiņš, izvēlnes ieraksts un komanda — visi trāpa vienam un tam pašam slēdzim.

Šajā nodaļā apskatīts arī tas, kas notiek, kad tu atkāpies no datora: ekrānsaudzētājs, dīkstāves bloķēšana un bloķēšanas ekrāns.

### Pārslēgu izvēlne

`Super + Ctrl + O` tieši atver _Trigger > Toggle_, vai arī vari tur nokļūt no Omarchy izvēlnes (`Super + Space`). Slēdži tam, kā izskatās darbvirsma, atrodas tai blakus, sadaļā _Appearance_.

No termināļa tie paši slēdži ir `omarchy toggle <thing>`. Palaid `omarchy toggle` atsevišķi, lai redzētu visu grupu.

| Pārslēgs | Karstais taustiņš | Komanda |
| ------ | ------ | ------- |
| Nakts gaisma | — | `omarchy toggle nightlight` |
| Klusināt paziņojumus | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Palikt nomodā (bez dīkstāves bloķēšanas) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Avārijas datu tveršana | — | `omarchy toggle crash-capture` |
| Ekrānsaudzētājs | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) motīva sinhronizācija | — | `omarchy toggle theme sync` |
| Augšējā josla | `Super + Shift + Space` | `omarchy toggle bar` |
| Pilnekrāna darbvirsma (bez joslas, bez atstarpēm) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animācijas, izplūdums un ēnas | — | `omarchy toggle animations` |
| Skārienpanelis | `Touchpad Toggle` key | `omarchy device touchpad` |
| Skārienekrāns | — | `omarchy device touchscreen` |
| Apturēšana | — | `omarchy toggle suspend` |
| Hibrīdais GPU | — | `omarchy device gpu hybrid` |

Skārienpaneļa, skārienekrāna un hibrīdā GPU slēdži atrodas sadaļā _Trigger > Hardware_ (`Super + Ctrl + H`), nevis sadaļā Toggle, jo tie parādās tikai tad, kad tev tiešām ir attiecīgā aparatūra. Izslēgts skārienpanelis vai skārienekrāns paliek izslēgts arī pēc restartēšanas.

_Appearance_ sadaļā ir augšējā josla (sadaļā _Menu Bar_) un animācijas, kā arī dažas lietas, kas nav `omarchy toggle` komandas, bet uzvedas tāpat: akumulatora uzlādes līmenis procentos augšējā joslā, noklusējuma darbvietas izkārtojums un sadaļā _Windows_ — logu atstarpes (`Super + Shift + Backspace`) un 1 loga kvadrātiskā malu attiecība (`Super + Ctrl + Backspace`).

Kad darbvirsmai nav GPU, ar ko zīmēt, un tai tā vietā jāzīmē ar CPU, piemēram, Mac datoros, kuru GPU vēl netiek atbalstīts, lielākajā daļā virtuālo mašīnu vai kad neizdodas ielādēt grafikas draiveri, Omarchy šai sesijai izslēdz animācijas, izplūdumu un ēnas un vienreiz par to paziņo ar paziņojumu. _Appearance > Animations On_ tos ieslēdz atpakaļ, un Omarchy to atceras arī vēlākām sesijām.

Lai pārbaudītu pārslēgu no skripta, izmanto `omarchy toggle enabled`, kas atbild ar savu izejas kodu:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Lielākā daļa pārslēgu ir karodziņa fails mapē `~/.local/state/omarchy/toggles/`. Karodziņi ir nosaukti izslēgtā stāvokļa vārdā (`screensaver-off`, `suspend-off`, `bar-off`), tāpēc to klātbūtne nozīmē, ka funkcija ir atspējota.

### Indikatori augšējā joslā

Kad režīms ir ieslēgts, augšējās joslas vidū blakus pulkstenim parādās mazs glifs. Noklikšķini uz tā, lai režīmu atkal izslēgtu. Skaties [indikatorus](09-the-top-bar.md#indicators), ko katrs no tiem nozīmē un kā tos paturēt vienmēr redzamus.

### Nakts gaisma

Nakts gaisma sasilda ekrānu līdz 4000K, un, pārslēdzot to vēlreiz, tā atgriežas pie 6500K. Pārslēdz to no pārslēgu izvēlnes (`Super + Ctrl + O`) vai ar `omarchy toggle nightlight`. To darbina programma hyprsunset, ko pārslēgs palaiž tavā vietā, ja tā vēl nedarbojas.

Pēc noklusējuma ekrāns paliek neskarts, līdz tu palūdz siltumu. Ja labāk vēlies, lai tas pārslēdzas pēc pulksteņa, atver _Setup > Config > Hyprsunset_ un aizstāj profilu ar laika profilu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pēc tam palaid hyprsunset pie pieteikšanās, pievienojot `o.launch_on_start("hyprsunset")` failam `~/.config/hypr/autostart.lua`. Pārslēga izmantotais 4000K/6500K pāris ir fiksēts, tāpēc _Setup > Config > Hyprsunset_ ir arī vieta, kurp doties, ja vēlies citu temperatūru.

### Netraucēt

`Super + Ctrl + Alt + ,` klusina paziņojumus, un pārsvītrotā zvana indikators atrodas augšējā joslā, kamēr tas ir ieslēgts. Nekas nepazūd: klusinātie paziņojumi tiek aizturēti, un `Super + Shift + Alt + ,` pēdējos dažus atkal parāda ekrānā. Skaties [paziņojumu klusināšanu](12-notices.md#silencing-notifications), lai uzzinātu, kas joprojām iziet cauri.

### Dīkstāve

Kad tu pārstāj lietot datoru, ekrānsaudzētājs startē pēc divarpus minūtēm, un ekrāns bloķējas pēc piecām. Laiki ir augstākā līmeņa `idle` bloks failā `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Abi skaitļi ir sekundes, kas skaitītas no brīža, kad tu nonāci dīkstāvē, nevis viens no otra. Tāpēc ar noklusējumiem bloķēšanas ekrāns pārņem pēc piecām minūtēm neatkarīgi no tā, vai ekrānsaudzētājs darbojās. Saglabā failu, un čaula jaunos laikus uztver uzreiz.

Ja tu noraidi ekrānsaudzētāju pirms bloķēšanas termiņa, tas skaitās kā aktivitāte, un gaidošā bloķēšana tiek atcelta. Tevi nebloķēs par to, ka esi uzmetis aci savam datoram.

Lai pilnībā pārtrauktu bloķēšanu dīkstāvē, `Super + Ctrl + I` (vai `omarchy toggle idle`) ieslēdz palikšanu nomodā, un augšējā joslā parādās kafijas tases indikators. Tas ir tas, ko nospiest pirms garas prezentācijas vai būvējuma, kam vēlies sekot līdzi. Nospied to vēlreiz, lai atgrieztos pie normālā režīma. `omarchy toggle idle status` izdrukā pašreizējo stāvokli kā JSON, ja tev tas vajadzīgs no skripta.

Šeit ir runa par bloķēšanu un ekrānsaudzētāju, nevis par barošanu. Apturēšanai un hibernācijai ir sava iestatīšana sadaļā [sistēmas miegs](37-system-sleep.md).

### Ekrānsaudzētājs

Omarchy ekrānsaudzētājs ir ASCII māksla, kas iet cauri nejaušiem teksta efektiem, viena instance katram monitoram. Jebkurš taustiņš, klikšķis, ritināšana vai peles kustība to aizver.

Tu vari to palaist pēc pieprasījuma no _System > Screensaver_ (`Super + Esc` atver System izvēlni), kas to piespiedu kārtā parāda pat tad, ja esi izslēdzis dīkstāves ekrānsaudzētāju. Pēc noklusējuma tam nav sava karstā taustiņa.

`omarchy toggle screensaver` ir tas, kas izslēdz dīkstāves ekrānsaudzētāju, ja tu labāk vēlies no darba uzreiz pāriet uz bloķētu stāvokli.

Logotips, ko tas zīmē, ir tavs maināmais, sadaļā _Appearance > Branding > Screensaver_. Augšupielādē png vai svg, un Omarchy to pārvērš par ASCII. Skaties [zīmolvedību](42-branding.md).

### Bloķēšanas ekrāns

`Super + Ctrl + L` bloķē datoru. Tas palaiž bloķēšanas ekrānu no Omarchy čaulas, aptumšo displeju, atiestata tastatūras izkārtojumu uz pirmo, lai tu nerakstītu paroli nepareizā alfabētā, un, ja tev tas darbojas, izejot bloķē 1Password.

Bloķēšanas ekrāns pieņem paroli, un tas pieņems arī pirksta nospiedumu, kad būsi tādu iestatījis. Tas un citi autentifikācijas veidi ir apskatīti sadaļā [aparatūras autentifikācija](38-hardware-authentication.md).
