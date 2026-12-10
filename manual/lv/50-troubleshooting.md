# Problēmu novēršana

Šī nodaļa ir paredzēta gadījumiem, kad kaut kas ir salūzis. Atrodi savu simptomu zemāk. Jautājumiem par to, kā kaut ko izdarīt, skati [BUJ](51-faq.md).

Ja tavas problēmas šeit nav, terminālī palaid `omarchy debug`. Izvēlies _Augšupielādēt žurnālu_ un kopīgo saiti #omarchy-help kanālā [Discord](https://omarchy.org/discord). Ja esi bezsaistē, izvēlies _Saglabāt pašreizējā direktorijā_ un kopīgo žurnālu, kad atkal esi tiešsaistē.

## Instalēšana un palaišana

### USB atmiņa nestartējas

Pirms startēšanas no atmiņas UEFI iestatījumos (programmaparatūras iestatīšanas ekrānā, ko sauc arī par BIOS) izslēdz **Secure Boot**, bet atstāj **TPM 2.0** ieslēgtu. Instalētājs nevar startēties, ja Secure Boot ir ieslēgts. Kad Omarchy būs instalēts, tu atkal [iestatīsi Secure Boot](49-security.md#secure-boot). Skati [Omarchy instalēšanu](02-getting-started.md).

### Es nevaru ievadīt diska paroli startēšanas laikā

Tu, iespējams, izmanto Bluetooth tastatūru. Startēšanas laikā diska paroli no tādas nevar ievadīt, tāpat kā datorā ar Bluetooth tastatūru nevar ieiet BIOS. Izmanto tastatūru ar kabeli vai 2.4GHz uztvērēju. Skati [Omarchy instalēšanu](02-getting-started.md).

### Windows ir pazudis no sāknēšanas izvēlnes

Palaid `omarchy boot backend`, lai redzētu, kurš sāknēšanas ielādētājs tev ir. Ar `systemd-boot` datora startēšanas laikā turi nospiestu `Space`, lai parādītu izvēlni, un, ja Windows tur nav norādīts, tā vietā izvēlies Windows Boot Manager no sava datora sāknēšanas izvēlnes. Ar `limine` palaid `limine-scan`, lai pievienotu Windows. Skati [divkāršo sāknēšanu](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows prasa BitLocker atkopšanas atslēgu

Tas notiek, kad Windows ar BitLocker tiek startēts no Omarchy sāknēšanas izvēlnes. Tā vietā startē to no sava datora sāknēšanas izvēlnes. Skati [divkāršo sāknēšanu](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot iestatīšana neizdodas vai ziņo par kļūdu

Skati [Secure Boot problēmu novēršanas tabulu](49-security.md#troubleshooting).

## Atjauninājumi

### Atjauninājums salauza manu sistēmu

Atgriezies pie momentuzņēmuma, kas izveidots tieši pirms atjauninājuma: skati [sistēmas momentuzņēmumus](48-system-snapshots.md). Ja tas nepalīdz, palaid `omarchy debug`, izvēlies _Augšupielādēt žurnālu_ un kopīgo saiti #omarchy-help kanālā [Discord](https://omarchy.org/discord). Kā pēdējo līdzekli `omarchy reinstall` atjauno visas noklusējuma pakotnes un konfigurāciju un pārraksta tavas konfigurācijas izmaiņas. Skati [atiestatīšanu uz noklusējumiem](44-dotfiles.md#resetting-to-the-defaults).

## Pieteikšanās

### Mana parole tiek noraidīta pie pieteikšanās vai sudo

Tu, iespējams, to desmit reizes ievadīji nepareizi un tiki bloķēts. Bloķēšana pēc divām minūtēm pati pazūd.

Ja tev ir cits administratora konts, nospied `Ctrl + Alt + F2`, lai tajā pieteiktos teksta konsolē, un palaid `sudo faillock --reset --user <your-username>`. Pretējā gadījumā pagaid, līdz bloķēšana beidzas, pirms mēģini vēlreiz.

### Mana parole tiek pieņemta, bet es atgriežos pieteikšanās ekrānā

Salūzis sesijas vides fails var neļaut darbvirsmai startēties, pat ja tava parole ir pareiza. To īpaši ir vērts pārbaudīt pēc `~/.config/uwsm/env.d/` rediģēšanas.

Nospied `Ctrl + Alt + F2`, piesakies ar savu parasto lietotājvārdu un paroli un pārbaudi pašreizējās sāknēšanas lietotāja žurnālu:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Meklē kļūdu, kas nosauc vienu no taviem vides failiem, piemēram, `bad substitution`, tieši pirms ziņojuma, ka env izvades atzīme netika atrasta. Pirms mēģini pieteikties vēlreiz, pārvieto šo failu ārā no `env.d`. Piemēram, ja kļūda nosauc `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, sesijas pārvaldnieks, kas startē darbvirsmu, izlaiž failu ar sintakses kļūdu, bet fatāla kļūda, kas parādās tikai faila izpildes laikā, piemēram, `bad substitution`, joprojām var neļaut darbvirsmai startēties. Sistēmas momentuzņēmuma atgriešana šos failus nesalabo, jo `/home` netiek atgriezts.

Kad vari pieteikties, izlabo saglabāto kopiju, pirms to pārvieto atpakaļ. `sh -n` notver sintakses kļūdas, failu nepalaižot, bet nevar notvert katru kļūdu, kas rodas, kad tas tiek ielādēts. Pārbaudot izmaiņas, turi atvērtu strādājošu termināli.

### Darbvirsma nestartējas, vai iekārtai tai ir pārāk maz atmiņas

Tiny ir Omarchy bez visa, izņemot logu pārvaldnieku. Tu iegūsti Hyprland ar saviem karstajiem taustiņiem un īstiem logiem, mazu statusa joslu ar darbtelpām, pulksteni un akumulatoru, kā arī mazu palaidēju uz `Super + Space`, kas atver lietotnes un pārstartē vai izslēdz sistēmu. Augšējā josla, paneļi, paziņojumi un animācijas paliek izslēgti.

Tu to gribētu divos gadījumos: kā veidu, kā tikt atpakaļ, kad pilnā darbvirsma neieslēdzas, vai lai darbinātu iekārtu ar ļoti mazu atmiņu (2 GB portatīvo datoru, Raspberry Pi) vai tādu, kurai visa atmiņa jāatdod vienam darbam, piemēram, lokālajam modelim.

Lai iekļūtu vienai sāknēšanai, kad darbvirsma ir salūzusi:

1. Datora startēšanas laikā izsauc sāknēšanas izvēlni. Ar systemd-boot turi nospiestu `Space`. Ar Limine nospied jebkuru taustiņu, tiklīdz tas parādās. (`omarchy boot backend` tev pateica, kurš tev ir, kad viss vēl strādāja; ja nezini, pamēģini abus.)
2. Ar systemd-boot izvēlies _Tiny Omarchy_. Ar Limine Omarchy ierakstā nospied `e` un kodola komandrindas beigās pievieno `omarchy.tiny`.
3. Piesakies, atver termināli un salabo to, kas ir salūzis. Nākamā sāknēšana atkal būs pilnā darbvirsma.

Lai paliktu Tiny, līdz tu pateiksi citādi:

1. Atver System izvēlni (`Super + Escape`), turi nospiestu `Ctrl`, un _Reboot_ pārvēršas par _Reboot into Tiny_. Vai palaid `omarchy system tiny on`.
2. Lai atgrieztos, palaid `omarchy system tiny off`, kas pārstartējas pilnajā darbvirsmā.

`omarchy system tiny status` pasaka, kurā tu esi un kurš būs nākamajā sāknēšanā.

Dažas lietas Tiny režīmā strādā citādi, jo daļas, kas parasti tās dara, nedarbojas:

- Bloķēšana ar `Super + Ctrl + L`, vāka aizvēršana vai suspendēšana tevi izraksta uz pieteikšanās ekrānu. Nekas netiek bloķēts, kad iekārta stāv dīkstāvē, bet portatīvajā datorā ekrāns izslēdzas pēc desmit minūtēm bez rakstīšanas vai rādītāja kustināšanas (ritināšana, klikšķināšana vai pieskaršanās vien neskaitās), un jebkurš taustiņš to atkal ieslēdz. Video un spēles to uztur ieslēgtu.
- Paziņojumu nav.
- Wi-Fi un Bluetooth tiek iestatīti no termināļa: `nmtui` priekš Wi-Fi un `omarchy bluetooth start`, lai ieslēgtu Bluetooth, pirms izmanto `omarchy bluetooth`.
- Visam, kas parasti parādītu paroles uzvedni, tā vietā terminālī vajag `sudo`.
- Tēmas tiek mainītas ar `omarchy theme set`.

## Tastatūra un displejs

### Visas manas Super taustiņu kombinācijas pārstāja strādāt

Dažos ASUS ROG un TUF portatīvajos datoros `Fn + Super` ir viegli nepamanāma kombinācija, kas pārslēdz programmaparatūras Windows taustiņa bloķēšanu (paredzēta spēlēm, lai tu nejauši neizietu no spēles). Nekas ekrānā par to nepaziņo. Kamēr bloķēšana ir ieslēgta, Super neizdod neko, tāpēc katra Omarchy taustiņu kombinācija, kas izmanto Super, vienkārši pārstāj strādāt, un izskatās, ka salūza Hyprland.

Nospied `Fn + Super` vienu reizi, pirms sāc rakņāties pa `~/.config/hypr/`, un, ja tas neatgriež Super, nospied to vēlreiz, lai neatstātu bloķēšanu ieslēgtu. Tas nav Fn-lock, kas maina tikai to, ko dara F taustiņu rinda.

### Dažas lietotnes manā displejā ir milzīgas

GTK un X11 lietotnes sākotnēji tiek zīmētas 2x displejam. Ja esi uz 1x displeja, displeja panelī (`Super + Ctrl + D`) izvēlies tam 1x, pēc tam restartē katru lietotni, kas ir pārāk liela. Skati [monitorus](34-monitors.md#when-some-apps-come-out-oversized).

Spotify gadījumā tu vari izmantot `Ctrl + Minus`, lai samazinātu saskarni (un `Ctrl + Plus`, lai to palielinātu).

## Aparatūra

### Vai visa mana aparatūra strādā?

Terminālī palaid `omarchy rollcall`. Tas pārbauda lietas, kas jaunā vai neparastā aparatūrā mēdz pazust, un katrai norāda izturēts, neizturēts vai izlaists ar iemeslu:

| Pārbaude | Iziet, kad |
| --- | --- |
| `wifi` | Wi-Fi adapteram ir draiveris un NetworkManager to var izmantot |
| `bluetooth` | Bluetooth kontrollerim ir draiveris un tas ir ieslēgts |
| `audio-output` | Skaļruņi vai austiņas sasniedz skaņas sistēmu |
| `audio-input` | Arī iebūvētais mikrofons sasniedz skaņas sistēmu (portatīvajiem datoriem) |
| `panel` | Iebūvētais ekrāns ir pievienots (portatīvajiem datoriem) |
| `backlight` | Iebūvētā ekrāna spilgtumu var iestatīt (portatīvajiem datoriem) |
| `touchpad` | Iebūvētais skārienpaliktnis tiek noteikts (portatīvajiem datoriem) |
| `graphics` | Darbvirsmu zīmē GPU, nevis CPU |
| `battery` | Var nolasīt akumulatora uzlādes līmeni un stāvokli |
| `services` | Neviens sistēmas serviss nav izgāzies |

Aparatūra, kuras tavai iekārtai nav, tiek izlaista, un tāpat arī radio, ko tu pats esi izslēdzis. Aparatūra, kas ir, bet bez strādājoša draivera, ir kļūme.

Nosauc pārbaudes, lai palaistu tikai dažas, piemēram, `omarchy rollcall wifi bluetooth`. Tas neko nemaina un neprasa paroli.

Pārskats izlaiž visu personīgo, piemēram, tīklu nosaukumus, sērijas numurus un tavu lietotājvārdu, tāpēc tu to vari ielīmēt tieši [GitHub problēmziņojumā](https://github.com/omacom/omarchy/issues) vai #omarchy-help Discord.

### Wi-Fi, Bluetooth, audio vai skārienpaliktnis tikko pārstāja strādāt

Pirms pārstartē, mēģini atsevišķi restartēt vainīgo daļu. Omarchy izvēlnē (`Super + Space`) sadaļā _Atjaunināšana > Aparatūra_ ir Wi-Fi, Bluetooth, Audio un Trackpad, un vienas no tām pārlādēšana atrisina lielāko daļu „tas strādāja pirms piecām minūtēm“ situāciju: Bluetooth austiņas, kas nevar atkārtoti pievienoties, skārienpaliktnis, kas pēc suspendēšanas nomira, skaņa, kas pazuda, kad atvienoji monitoru.

### Mani ārējie skaļruņi neskan

Iespējams, tāpēc, ka tie nav iestatīti kā galvenā izvade. Noklikšķini skaļruņa ikonu augšējās joslas labajā pusē, un tiks atvērts skaļuma panelis, kurā vari izvēlēties izvades ierīci (un arī noregulēt katras lietotnes skaļumu atsevišķi).

### Mana portatīvā datora skaļruņi skan ne tā

Dažos portatīvajos datoros Omarchy automātiski piemēro skaļruņu regulēšanu, kas koriģē iebūvēto skaļruņu frekvenču reakciju. `omarchy audio tuning status` pasaka, vai tāda tavā iekārtā ir aktīva, un `omarchy audio tuning off` to izslēdz, ja tu labāk gribi dzirdēt skaļruņus tādus, kādi tie ir.

### Suspendēšana vai hibernācija nestrādā uzticami

Ne visa aparatūra labi guļ. Tu vari paslēpt suspendēšanu ar `omarchy toggle suspend` un noņemt hibernāciju ar `omarchy hibernation remove`. Skati [barošanu, miegu un hibernāciju](37-system-sleep.md).

### Kamera manā Intel Mac neparādās

Tās programmaparatūra tiek lejupielādēta, kad Mac ir bijis tiešsaistē. Skati [FaceTime HD kameru](05-mac-support.md#the-facetime-hd-camera).

## Lietotnes

### 1Password autorizācijas uzvednes SSH aģentam vai CLI neparādās

Ir divi iespējami iemesli:

1. Aparatūras paātrināšana ir izslēgta. Lai parādītos pilnā apstiprināšanas uzvedne, 1Password ir jāieslēdz _Iestatījumi > Papildu > Lietot aparatūras paātrināšanu_. Lai tas sāktu strādāt, ir nepieciešama pārstartēšana.
2. Tu neesi palaidis 1Password kopš sistēmas startēšanas. Palaid to, un uzvednes parādīsies.

![1Password papildu iestatījumi ar atzīmētu opciju Use Hardware Acceleration](images/troubleshooting-1password.webp)
