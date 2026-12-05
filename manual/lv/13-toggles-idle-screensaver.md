# Pārslēgi, dīkstāve un ekrānsaudzētājs

Liela daļa no tā, ko maini ikdienā, patiesībā nav iestatījums. Tas ir režīms, ko ieslēdz uz stundu un pēc tam atkal izslēdz: naktsgaisma, kamēr strādā vēlu, netraucēt, kamēr prezentē, palikt nomodā, kamēr kaut ko skaties. Omarchy tos sauc par pārslēgiem, un tie visi darbojas vienādi — karstais taustiņš, izvēlnes ieraksts un komanda — tie visi trāpa vienam un tam pašam slēdzim.

### Pārslēgu izvēlne

`Super + Ctrl + O` atver _Trigger > Toggle_ tieši, vai arī vari tur nokļūt no Omarchy izvēlnes (`Super + Space`). Viss šajā sarakstā ir slēdzis, ko vari pārslēgt, nedomājot par to, kur atrodas tā stāvoklis. Slēdži tam, kā darbvirsma izskatās, atrodas tai blakus, zem _Appearance_.

No termināļa tie paši slēdži ir `omarchy toggle <thing>`. Palaid `omarchy toggle` vienu pašu, lai redzētu visu grupu.

| Pārslēgs | Karstais taustiņš | Komanda |
| ------ | ------ | ------- |
| Naktsgaisma | — | `omarchy toggle nightlight` |
| Apklusināt paziņojumus | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Palikt nomodā (bez dīkstāves bloķēšanas) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Avāriju fiksēšana | — | `omarchy toggle crash-capture` |
| Ekrānsaudzētājs | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) motīva sinhronizācija | — | `omarchy toggle theme sync` |
| Izvēlnes josla | `Super + Shift + Space` | `omarchy toggle bar` |
| Pilnekrāna darbvirsma (bez joslas, bez atstarpēm) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animācijas, aizmiglojums un ēnas | — | `omarchy toggle animations` |
| Skārienpaliktnis | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Skārienekrāns | — | `omarchy device touchscreen` |
| Apturēšana | — | `omarchy toggle suspend` |
| Hibrīdais GPU | — | `omarchy device gpu hybrid` |

Skārienpaliktņa, skārienekrāna un hibrīdā GPU slēdži atrodas zem _Trigger > Hardware_ (`Super + Ctrl + H`), nevis zem Toggle, jo tie parādās tikai tad, kad tev tiešām ir šāda aparatūra. Skārienpaliktņa un skārienekrāna slēdži saglabājas pēc Hyprland pārlādēšanas — atspējotās ierīces nosaukums tiek saglabāts nelielā stāvokļa failā, ko Hyprland nolasa startēšanās laikā, lai to atkal atspējotu.

_Appearance_ glabā izvēlnes joslu un animācijas, kā arī dažas lietas, kas nav `omarchy toggle` komandas, bet darbojas tāpat: akumulatora uzlādes līmeni procentos joslā, darbvietas noklusējuma izkārtojumu un zem _Windows_ — logu atstarpes (`Super + Shift + Backspace`) un 1 loga kvadrātveida malu attiecību (`Super + Ctrl + Backspace`).

Kad Hyprland nav GPU, ar ko zīmēt, un tā vietā renderē ar CPU (llvmpipe), kā Mac datoros, kuru GPU vēl netiek atbalstīts, lielākajā daļā virtuālo mašīnu vai tad, kad grafikas draiveri neizdodas ielādēt, Omarchy šai sesijai izslēdz animācijas, aizmiglojumu un ēnas un reizi par to paziņo ar paziņojumu. _Appearance > Animations On_ tās ieslēdz atpakaļ, un Omarchy to atceras arī vēlākām sesijām.

Lielākā daļa no šiem ir tikai karodziņa fails zem `~/.local/state/omarchy/toggles/`. Ja gribi kādam skriptā atzaroties atkarībā no tā, `omarchy-toggle-enabled` iedod tev izejas kodu, nevis liek tev to meklēt pašam:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Karodziņi ir nosaukti izslēgtā stāvokļa vārdā — `screensaver-off`, `suspend-off`, `bar-off` — tātad to esamība nozīmē, ka funkcija ir atspējota.

### Indikatori joslā

Kad režīms ir ieslēgts, augšējās joslas vidū blakus pulkstenim parādās neliels glifs. Tas ir indikatoru logrīks, un tajā ir ekrāna ierakstīšana, gaidāmie atgādinājumi, naktsgaisma, netraucēt un palikt nomodā, kā arī brīdinājumi, kamēr ieslēgts sudo bez paroles vai pieteikšanās bez paroles, vai kamēr kāds ir pievienojies attālai sesijai.

Neaktīvie indikatori ir paslēpti. Uzturies tieši blakus aktīvajiem, tur, kur atrastos paslēptie, un tie izbalējuši parādīsies, lai vari uzklikšķināt uz kāda un to ieslēgt, nezinot tā karsto taustiņu. Noklikšķinot uz aktīva, tas atkal izslēdzas. Ja labprātāk visu laiku redzētu tos visus, iestati `alwaysShow` uz `true` pie `omarchy.indicators` ieraksta failā `~/.config/omarchy/shell.json` — skaties [augšējo joslu](05-the-top-bar.md), lai uzzinātu, kā tiek konfigurēti joslas logrīki.

### Naktsgaisma

Naktsgaisma sasilda ekrānu līdz 4000K, un, pārslēdzot to vēlreiz, tas atgriežas pie 6500K. Pārslēdz to no pārslēgu izvēlnes (`Super + Ctrl + O`) vai ar `omarchy toggle nightlight`. To darbina hyprsunset, ko pārslēgs palaiž tavā vietā, ja tas vēl nedarbojas.

Pēc noklusējuma hyprsunset ar tavu ekrānu nedara neko. `~/.config/hypr/hyprsunset.conf` tiek piegādāts ar identitātes profilu tieši tāpēc, lai displejs paliktu neskarts, līdz lūgsi siltumu. Ja labprātāk gribi, lai tas pārslēdzas pēc pulksteņa, aizstāj to ar laika profilu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pēc tam palaid hyprsunset pie pieteikšanās, pievienojot `o.launch_on_start("hyprsunset")` failam `~/.config/hypr/autostart.lua`. Pārslēga izmantotais 4000K/6500K pāris ir fiksēts, tātad konfigurācijas fails ir vieta, kur vērsties, ja gribi citu temperatūru.

### Netraucēt

`Super + Ctrl + Alt + ,` apklusina paziņojumus. Kamēr tas ir ieslēgts, neparādīsies nekādi uznirstošie paziņojumi, un pārsvītrotā zvana indikators atrodas joslā, lai atgādinātu, kāpēc darbvirsma ir kļuvusi klusa.

Tomēr nekas netiek pazaudēts. Apklusinātie paziņojumi tiek aizturēti: atliec dažus pēdējos atpakaļ uz ekrāna ar `Super + Shift + Alt + ,`. Skaties [paziņojumus](10-notices.md), lai uzzinātu pārējo.

Trīs veidu ziņojumi joprojām tiek cauri: Omarchy paša apstiprinājuma uznirstošie paziņojumi par kaut ko, ko tikko izdarīji ("Theme changed", "Screenshot saved"), kritiski brīdinājumi, kas nosūtīti no komandrindas, un verifikācijas kodi. Tērzēšanas lietotnes, kas visu atzīmē kā kritisku, lai piespiestu sevi izvirzīt tavā priekšā, tam nekvalificējas.

### Dīkstāve

Omarchy čaulai pieder dīkstāves uzvedība, un laiki ir augstākā līmeņa `idle` bloks failā `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Abi skaitļi ir sekundes, kas skaitītas no brīža, kad pārgāji dīkstāvē — nevis viens no otra. Tātad ar noklusējumiem ekrānsaudzētājs parādās pēc divarpus minūtēm, un bloķēšanas ekrāns pārņem pēc piecām minūtēm, neatkarīgi no tā, vai ekrānsaudzētājs darbojās vai ne. Saglabā failu, un čaula jaunos laikus uztver uzreiz.

Ja noraidi ekrānsaudzētāju pirms bloķēšanas termiņa, tas tiek uzskatīts par aktivitāti un gaidāmā bloķēšana tiek atcelta. Tevi neizbloķēs ārā par to, ka esi uzmetis aci savai mašīnai.

Lai pilnībā pārtrauktu bloķēšanu dīkstāvē, `Super + Ctrl + I` — vai `omarchy toggle idle` — ieslēdz palikšanu nomodā, un joslā parādās kafijas krūzes indikators. Uz to ir jāspiež pirms garas prezentācijas vai būvējuma, ko gribi vērot. Nospied to vēlreiz, lai atgrieztos pie normālā. `omarchy toggle idle status` izdrukā pašreizējo stāvokli kā JSON, ja tev tas vajadzīgs no skripta.

Šis ir par bloķēšanu un ekrānsaudzētāju, nevis par barošanu. Apturēšanai un hibernācijai ir sava iestatīšana sadaļā [sistēmas miegs](36-system-sleep.md).

### Ekrānsaudzētājs

Omarchy ekrānsaudzētājs ir ASCII māksla, kas iet cauri nejaušiem teksta efektiem, viens eksemplārs katram monitoram. Jebkurš taustiņš vai peles kustība no tā iziet.

Vari to palaist pēc pieprasījuma no _System > Screensaver_ (`Super + Esc`), kas to uzspiež pat tad, ja esi izslēdzis dīkstāves ekrānsaudzētāju. Pēc noklusējuma tam nav piesaistīts karstais taustiņš.

`omarchy toggle screensaver` ir tas, kas izslēdz dīkstāves ekrānsaudzētāju, ja labprātāk ietu tieši no darba pie bloķēta stāvokļa. Jebkurš taustiņš, klikšķis, ritināšana vai peles kustība to aizver.

Logo, ko tas zīmē, ir tavs, ko mainīt, zem _Appearance > Branding > Screensaver_. Augšupielādē png vai svg, un Omarchy to pārveidos par ASCII. Skaties [zīmolu](41-branding.md).

### Bloķēšanas ekrāns

`Super + Ctrl + L` bloķē mašīnu. Tas palaiž bloķēšanas ekrānu no Omarchy čaulas, aptumšo displeju, atiestata tastatūras izkārtojumu uz pirmo, lai nerakstītu paroli nepareizā alfabētā, un — ja tas tev darbojas — izejot bloķē 1Password.

Bloķēšanas ekrāns pieņem paroli, un tas pieņems arī pirksta nospiedumu, kad būsi tādu iestatījis. Tas un citi autentifikācijas veidi ir aprakstīti sadaļā [aparatūras autentifikācija](37-hardware-authentication.md).
