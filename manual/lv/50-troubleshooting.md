# Problēmu novēršana

Šī nodaļa ir paredzēta gadījumiem, kad kaut kas ir salūzis. Atrodi savu simptomu zemāk. Par jautājumiem “how do I...” skat. [BUJ](51-faq.md).

Ja tavas problēmas šeit nav, palaid terminālī `omarchy debug`. Izvēlies _Upload log_ un kopīgo saiti #omarchy-help kanālā [Discord](https://omarchy.org/discord). Ja esi bezsaistē, izvēlies _Save in current directory_ un kopīgo žurnālu, kad atkal būsi tiešsaistē.

## Instalēšana un palaišana

### USB zibatmiņa nepalaižas

Pirms zibatmiņas palaišanas izslēdz **Secure Boot** savos UEFI iestatījumos (aparātprogrammatūras iestatīšanas ekrānā, ko sauc arī par BIOS), bet atstāj **TPM 2.0** ieslēgtu. Instalētājs nevar startēt, ja Secure Boot ir ieslēgts. Tu [iestatīsi Secure Boot no jauna](49-security.md#secure-boot), kad Omarchy būs instalēts. Skat. [Omarchy instalēšana](02-getting-started.md).

### Es nevaru ievadīt diska paroli palaišanas laikā

Tu, iespējams, izmanto Bluetooth tastatūru. Diska paroli palaišanas laikā no tādas ievadīt nevar, tāpat kā PC datorā ar Bluetooth tastatūru nevar ieiet BIOS. Izmanto tastatūru ar kabeli vai 2.4GHz uztvērēju. Skat. [Omarchy instalēšana](02-getting-started.md).

### Windows ir pazudis no palaišanas izvēlnes

Palaid `omarchy boot backend`, lai redzētu, kurš palaišanas ielādētājs tev ir. Ja tev ir `systemd-boot`, datoram startējot turi `Space`, lai parādītu izvēlni, un, ja Windows tur nav norādīts, tā vietā izvēlies Windows Boot Manager no sava datora pašas palaišanas izvēlnes. Ja tev ir `limine`, palaid `limine-scan`, lai pievienotu Windows. Skat. [divkāršo palaišanu](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows prasa BitLocker atkopšanas atslēgu

Tā notiek, kad Windows ar BitLocker tiek palaists no Omarchy palaišanas izvēlnes. Tā vietā palaid to no sava datora pašas palaišanas izvēlnes. Skat. [divkāršo palaišanu](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot iestatīšana neizdodas vai ziņo par kļūdu

Skat. [Secure Boot problēmu novēršanas tabulu](49-security.md#troubleshooting).

## Atjauninājumi

### Atjauninājums salauza manu sistēmu

Atgriezies pie momentuzņēmuma, kas izveidots tieši pirms atjauninājuma: skat. [sistēmas momentuzņēmumus](48-system-snapshots.md). Ja tas nelīdz, palaid `omarchy debug`, izvēlies _Upload log_ un kopīgo saiti #omarchy-help kanālā [Discord](https://omarchy.org/discord). Kā pēdējo līdzekli `omarchy reinstall` atjauno visas noklusējuma pakotnes un konfigurāciju un pārraksta tavas paša konfigurācijas izmaiņas. Skat. [atiestatīšanu uz noklusējumiem](44-dotfiles.md#resetting-to-the-defaults).

## Pieteikšanās

### Mana parole tiek noraidīta pie pieteikšanās vai sudo

Tu to, iespējams, ievadīji nepareizi desmit reizes un tiki nobloķēts. Bloķēšana pati no sevis beidzas pēc divām minūtēm.

Ja tev ir cits administratora konts, nospied `Ctrl + Alt + F2`, lai pieteiktos tajā teksta konsolē, un palaid `sudo faillock --reset --user <your-username>`. Citādi pagaidi, līdz bloķēšana beidzas, pirms mēģini vēlreiz.

### Mana parole tiek pieņemta, bet es atgriežos pieteikšanās ekrānā

Salūzis sesijas vides fails var neļaut darbvirsmai startēt pat tad, ja tava parole ir pareiza. To īpaši vērts pārbaudīt pēc `~/.config/uwsm/env.d/` rediģēšanas.

Nospied `Ctrl + Alt + F2`, piesakies ar savu parasto lietotājvārdu un paroli un pārbaudi pašreizējās palaišanas lietotāja žurnālu:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Meklē kļūdu, kas nosauc kādu no taviem vides failiem, un pārvieto šo failu ārā no `env.d`, pirms mēģini pieteikties vēlreiz. Piemēram, ja kļūda nosauc `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Nāvējoša kļūda, kamēr darbojas pārrakstīšana, var neļaut darbvirsmai startēt. Sistēmas momentuzņēmuma atgriešana atstāj šos failus `/home` mapē tādus, kādi tie ir.

Kad vari pieteikties, salabo saglabāto kopiju, pirms pārvieto to atpakaļ. `bash -n` atrod sintakses kļūdas, failu nedarbinot. Testējot izmaiņas, turi atvērtu darbojošos termināli.

### Darbvirsma nepalaižas, vai datoram tai ir pārāk maz atmiņas

Tiny ir Omarchy, kurā ir atņemts viss, izņemot logu pārvaldnieku. Tu saņem Hyprland ar saviem karstajiem taustiņiem un īstiem logiem, mazu statusa joslu ar darba vietām, pulksteni un akumulatoru, kā arī mazu palaišanas programmu uz `Super + Space`, kas atver lietotnes un pārstartē vai izslēdz datoru. Augšējā josla, paneļi, paziņojumi un animācijas paliek izslēgti.

Tu to vēlēsies divos gadījumos: kā ceļu atpakaļ, kad pilnā darbvirsma nepalaižas, vai lai darbinātu datoru ar ļoti mazu atmiņu (2 GB klēpjdatoru, Raspberry Pi) vai tādu, kuram visa atmiņa jāatdod vienam darbam, piemēram, lokālam modelim.

Lai tiktu iekšā uz vienu palaišanu, kad darbvirsma ir salūzusi:

1. Datoram startējot atver palaišanas izvēlni. Ja tev ir systemd-boot, turi `Space`. Ja tev ir Limine, nospied jebkuru taustiņu, tiklīdz tā parādās. (`omarchy boot backend` tev pateica, kurš tev ir, atpakaļ laikā, kad viss darbojās; ja nezini, pamēģini abus.)
2. Ja tev ir systemd-boot, izvēlies _Tiny Omarchy_. Ja tev ir Limine, uz Omarchy ieraksta nospied `e` un kodola komandrindas beigās pievieno `omarchy.tiny`.
3. Piesakies, atver termināli un salabo to, kas ir salūzis. Nākamā palaišana atkal būs pilnā darbvirsma.

Lai paliktu Tiny, līdz tu pateiksi ko citu:

1. Atver System izvēlni (`Super + Escape`), turi `Ctrl`, un _Reboot_ pārvēršas par _Reboot into Tiny_. Vai palaid `omarchy system tiny on`.
2. Lai atgrieztos, palaid `omarchy system tiny off`, kas pārstartē pilnajā darbvirsmā.

`omarchy system tiny status` pasaka, kurā režīmā tu esi un kurš būs nākamajā palaišanā.

Dažas lietas Tiny darbojas citādi, jo daļas, kas tās parasti dara, nedarbojas:

- Aizslēgšana ar `Super + Ctrl + L`, vāka aizvēršana vai apturēšana izraksta tevi uz pieteikšanās ekrānu. Nekas neaizslēdzas, kad dators stāv dīkā, bet klēpjdatorā ekrāns izslēdzas pēc desmit minūtēm bez rakstīšanas vai rādītāja kustināšanas (ar ritināšanu, klikšķināšanu vai pieskaršanos vien nepietiek), un jebkurš taustiņš to atkal ieslēdz. Video un spēles to notur ieslēgtu.
- Paziņojumu nav.
- Wi-Fi un Bluetooth iestata no termināļa: `nmtui` Wi-Fi un `omarchy bluetooth start`, lai ieslēgtu Bluetooth pirms lieto `omarchy bluetooth`.
- Visam, kas parasti parādītu paroles uzvedni, tā vietā terminālī vajag `sudo`.
- Tēmas maina ar `omarchy theme set`.

## Tastatūra un displejs

### Visi mani Super karstie taustiņi pārstāja darboties

Dažos ASUS ROG un TUF klēpjdatoros `Fn + Super` ir viegli nepamanāma kombinācija, kas pārslēdz aparātprogrammatūras Windows taustiņa bloķēšanu (paredzēta spēlēm, lai nejauši neizietu no spēles). Nekas ekrānā par to nepaziņo. Kamēr bloķēšana ir ieslēgta, Super vispār neko neizvada, tāpēc katrs Omarchy karstais taustiņš, kas izmanto Super, vienkārši pārstāj darboties, un izskatās, ka Hyprland ir salūzis.

Nospied `Fn + Super` vienu reizi, pirms sāc rakties `~/.config/hypr/`, un, ja tas neatgriež Super, nospied to vēlreiz, lai neatstātu bloķēšanu ieslēgtu. Tā nav Fn-lock, kas maina tikai to, ko dara F taustiņu rinda.

### Dažas lietotnes manā displejā ir pārāk lielas vai pārāk mazas

GTK un X11 lietotnēm visos displejos ir viena kopīga mērogošana. Kad ir pievienoti vairāki ekrāni, lietotnes blīvākajā ekrānā var izskatīties mazas. Ja lietotnes ir pārāk lielas, pārbaudi, vai `~/.config/hypr/monitors.lua` nav `GDK_SCALE` pārrakstīšanas. Izvēlies savam displejam mērogu displeja panelī (`Super + Ctrl + D`) un pārstartē skartās lietotnes. Skat. [monitorus](34-monitors.md#when-some-apps-come-out-oversized).

Spotify gadījumā ar `Ctrl + Minus` vari samazināt UI (un ar `Ctrl + Plus` to palielināt).

## Aparatūra

### Vai visa mana aparatūra darbojas?

Palaid terminālī `omarchy rollcall`. Tas pārbauda lietas, kuru jaunā vai neparastā aparatūrā mēdz pietrūkt, un par katru pasaka pass, fail vai skip ar iemeslu:

| Pārbaude | Iziet, kad |
| --- | --- |
| `wifi` | Wi-Fi adapterim ir draiveris un NetworkManager to var izmantot |
| `bluetooth` | Bluetooth kontrollerim ir draiveris un tas ir ieslēgts |
| `audio-output` | Skaļruņi vai austiņas sasniedz skaņas sistēmu |
| `audio-input` | Arī iebūvētais mikrofons to sasniedz (klēpjdatori) |
| `panel` | Iebūvētais ekrāns ir pievienots (klēpjdatori) |
| `backlight` | Iebūvētā ekrāna spilgtumu var iestatīt (klēpjdatori) |
| `touchpad` | Iebūvētais skārienpaliktnis tiek noteikts (klēpjdatori) |
| `graphics` | Darbvirsmu zīmē GPU, nevis CPU |
| `battery` | Akumulatora uzlādi un veselību var nolasīt |
| `services` | Neviens sistēmas pakalpojums nav izgāzies |

Aparatūru, kuras tavam datoram nav, izlaiž, tāpat kā radio, ko pats esi izslēdzis. Aparatūra, kas ir, bet kurai nav darbojoša draivera, ir kļūme.

Nosauc pārbaudes, lai palaistu tikai dažas, piemēram, `omarchy rollcall wifi bluetooth`. Tas neko nemaina un tam nevajag paroli.

Pārskatā nav nekā personiska, piemēram, tīklu nosaukumu, sērijas numuru un tava lietotājvārda, tāpēc vari to ielīmēt tieši [GitHub problēmas ziņojumā](https://github.com/omacom/omarchy/issues) vai #omarchy-help kanālā Discord.

### Wi-Fi, Bluetooth, audio vai skārienpaliktnis tikko pārstāja darboties

Pirms pārstartē, mēģini pārstartēt vainīgo daļu atsevišķi. Omarchy izvēlnē (`Super + Space`) sadaļā _Update > Hardware_ ir Wi-Fi, Bluetooth, Audio un Trackpad, un vienas no tām pārlādēšana atrisina lielāko daļu situāciju “it worked five minutes ago”: Bluetooth austiņas, kas nepievienojas no jauna, skārienpaliktnis, kas pēc apturēšanas nomira, skaņa, kas pazuda, kad atvienoji monitoru.

### Mani ārējie skaļruņi neskan

Iespējams, tāpēc, ka tie nav iestatīti kā galvenā izeja. Noklikšķini uz skaļruņa ikonas augšējās joslas labajā pusē, un tas atvērs skaļuma paneli, kur vari izvēlēties izejas ierīci (un arī miksēt katras lietotnes skaļumu).

### Mana klēpjdatora skaļruņi skan nepareizi

Dažos klēpjdatoros Omarchy automātiski piemēro skaļruņu regulējumu, kas koriģē iebūvēto skaļruņu frekvences reakciju. `omarchy audio tuning status` pasaka, vai tavā datorā tāds ir aktīvs, un `omarchy audio tuning off` to izslēdz, ja labāk gribi dzirdēt skaļruņus neapstrādātus.

### Apturēšana vai hibernācija nedarbojas uzticami

Ne visa aparatūra guļ labi. Apturēšanu vari paslēpt ar `omarchy toggle suspend` un hibernāciju noņemt ar `omarchy hibernation remove`. Skat. [barošanu, miegu un hibernāciju](37-system-sleep.md).

### Kamera manā Intel Mac neparādās

Tās aparātprogrammatūru lejupielādē, tiklīdz Mac ir bijis tiešsaistē. Skat. [FaceTime HD kameru](05-mac-support.md#the-facetime-hd-camera).

## Lietotnes

### 1Password autorizācijas uzvednes SSH aģentam vai CLI neparādās

Ir divi iespējamie iemesli:

1. Aparatūras paātrināšana ir izslēgta. Lai parādītos bagātīgā apstiprinājuma uzvedne, 1Password ir jābūt ieslēgtai opcijai _Settings > Advanced > Use Hardware Acceleration_. Lai tā sāktu darboties, nepieciešama pārstartēšana.
2. Kopš palaišanas neesi palaidis 1Password. Palaid to, un uzvednes parādīsies.

![1Password papildu iestatījumi ar atzīmētu Use Hardware Acceleration](images/troubleshooting-1password.webp)
