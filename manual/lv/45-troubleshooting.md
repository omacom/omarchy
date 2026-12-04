# Problēmu novēršana

### Es salauzu savu sistēmu ar atjauninājumu!

Vispirms mēģini [atgriezt savu sistēmu](47-system-snapshots.md) uz versiju pirms nesenā atjauninājuma. Ja tas nelīdz, izmanto `omarchy-debug`, lai pastāstītu par savu problēmu #omarchy-help kanālā Discord. Un ja nekas no tā nelīdz, vari pārinstalēt noklusējuma konfigurācijas un pakotnes, izmantojot `omarchy-reinstall`.

### Kāpēc dažas lietotnes manā displejā ir tik lielas?

Omarchy pieņem, ka GTK un X11 lietotnēm tiek izmantots 2x augstas izšķirtspējas displejs, tāpēc tas iestata `GDK_SCALE` uz 2, līdz displeja panelī (`Super + Ctrl + D`) izvēlies mērogu. Ja tev ir 1x displejs un GTK vai X11 lietotnes izskatās pārāk lielas, displeja panelī izvēlies tam 1x vai pievieno `hl.env("GDK_SCALE", "1")` failam `~/.config/hypr/monitors.lua` (un pēc tam restartē visas lietotnes, kas ir pārāk lielas). Skati [rokasgrāmatu par monitoriem](33-monitors.md).

Spotify gadījumā vari izmantot `Ctrl + Minus`, lai samazinātu saskarni (un `Ctrl + Plus`, lai to palielinātu).

### Kāpēc visas manas Super taustiņa kombinācijas pārstāja darboties?

Dažos ASUS ROG un TUF klēpjdatoros `Fn + Super` ir viegli nepamanāma kombinācija, kas pārslēdz programmaparatūras Windows taustiņa bloķēšanu (paredzēta spēlēm, lai nejauši neizietu no spēles). Nekas ekrānā neliecina, ka tas ir noticis. Kamēr bloķēšana ir ieslēgta, Super vispār neko neizdod — tāpēc katra Omarchy kombinācija, kurā izmantots Super, vienkārši pārstāj darboties, un izskatās, ka salūzis ir Hyprland.

Nospied `Fn + Super` vienreiz, pirms sāc rakņāties `~/.config/hypr/`, un, ja tas neatgriež Super, nospied to vēlreiz, lai neatstātu bloķēšanu ieslēgtu. Tā nav Fn-lock, kas maina tikai to, ko dara F taustiņu rinda.

### Mana Wi-Fi, Bluetooth, audio vai skārienpaliktnis vienkārši pārstāja darboties

Pirms restartē datoru, pamēģini restartēt traucējošo apakšsistēmu atsevišķi. Omarchy izvēlnē _Update > Hardware_ ir Wi-Fi, Bluetooth, Audio un Trackpad, un kādas no tām pārlādēšana atrisina lielāko daļu situāciju "pirms piecām minūtēm vēl darbojās" — Bluetooth austiņas, kas negrib atkal savienoties, skārienpaliktnis, kas pēc miega režīma pārstājis reaģēt, skaņa, kas pazuda, atvienojot monitoru.

### Kāpēc mani ārējie skaļruņi neskan?

Droši vien tāpēc, ka tie nav iestatīti kā galvenā izeja. Noklikšķini uz skaļruņa ikonas joslas labajā pusē, un atvērsies skaļuma uznirstošais logs, kur vari izvēlēties izvades ierīci (un arī miksēt katras lietotnes skaļumu).

### Mani klēpjdatora skaļruņi skan nepareizi

Dažos klēpjdatoros Omarchy automātiski piemēro skaļruņu regulēšanu, kas koriģē iebūvēto skaļruņu frekvences reakciju. `omarchy audio tuning status` pasaka, vai tavā datorā kāda ir aktīva, un `omarchy audio tuning off` to izslēdz, ja labāk gribi dzirdēt skaļruņus bez apstrādes.

### Kāpēc nevaru pieteikties vai izmantot sudo ar savu paroli?

Droši vien desmit reizes ierakstīji to nepareizi un tiki bloķēts. Bloķēšana pēc divām minūtēm pati no sevis atceļas. Ja nevari gaidīt un tas notiek bloķēšanas ekrānā, vari nospiest `CTRL + ALT + F2`, lai palaistu jaunu TTY, kur vari pieteikties kā root, pēc tam palaid `faillock --reset --user [your-username]`. Tas atiestatīs bloķēšanu, un viss būs kārtībā.

### Mana parole tiek pieņemta, bet es atgriežos pieteikšanās ekrānā

Salūzis sesijas vides fails var neļaut darbvirsmai palaisties pat tad, ja parole ir pareiza. To īpaši ir vērts pārbaudīt pēc `~/.config/uwsm/env.d/` rediģēšanas.

Nospied `Ctrl + Alt + F2`, piesakies ar savu parasto lietotājvārdu un paroli un apskati pašreizējās sāknēšanas lietotāja žurnālu:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Meklē kļūdu, kurā nosaukts kāds no taviem vides failiem, piemēram, `bad substitution`, tieši pirms paziņojuma, ka env izvades atzīme netika atrasta. Pirms mēģini pieteikties vēlreiz, pārvieto šo failu ārā no `env.d`. Piemēram, ja kļūda nosauc `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM izlaiž failu ar sintakses kļūdu, bet fatāla kļūda, kas parādās tikai, kamēr fails tiek izpildīts, piemēram, `bad substitution`, joprojām var neļaut darbvirsmai palaisties. Sistēmas momentuzņēmuma atgriešana nelabo šos failus, jo `/home` netiek atgriezts.

Kad vari pieteikties, izlabo saglabāto kopiju, pirms pārvieto to atpakaļ. `sh -n` atrod sintakses kļūdas, nepalaižot failu, bet nevar atrast visas kļūdas, kas rodas, kad tas tiek ielādēts. Kamēr testē izmaiņas, turi atvērtu darbojošos termināli.

### Kāpēc neparādās mani 1Password autorizācijas pieprasījumi 1Password SSH Agent / CLI?

Tas var notikt 2 iemeslu dēļ:

Lai parādītos pilnā apstiprinājuma uzvedne, Settings > Advanced > Use Hardware Acceleration jābūt ieslēgtam. _Piezīme: Lai tas sāktu darboties, nepieciešama restartēšana._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Vai arī, ja kopš sāknēšanas neesi palaidis 1Password, pieprasījums neparādīsies.
