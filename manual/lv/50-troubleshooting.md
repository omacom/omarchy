# Problēmu novēršana

Šī nodaļa ir paredzēta gadījumiem, kad kaut kas ir salūzis. Atrodiet savu simptomu zemāk. Jautājumiem “kā man…” skatiet [BUJ](51-faq.md).

Ja jūsu problēmas šeit nav, terminālī palaidiet `omarchy debug`. Izvēlieties _Upload log_ un kopīgojiet saiti #omarchy-help kanālā [Discord](https://omarchy.org/discord). Ja esat bezsaistē, izvēlieties _Save in current directory_ un kopīgojiet žurnālu, kad atkal būsiet tiešsaistē.

## Instalēšana un palaišana

### USB zibatmiņa neielādējas

Pirms ielādes no zibatmiņas UEFI iestatījumos (programmaparatūras iestatīšanas ekrānā, ko sauc arī par BIOS) izslēdziet **Secure Boot**, bet atstājiet **TPM 2.0** ieslēgtu. Instalētājs nevar startēt, ja Secure Boot ir ieslēgts. Kad Omarchy būs instalēts, jūs atkal [iestatīsiet Secure Boot](49-security.md#secure-boot). Skatiet [Omarchy instalēšana](02-getting-started.md).

### Es nevaru ievadīt diska paroli startēšanas laikā

Visticamāk, izmantojat Bluetooth tastatūru. Diska paroli startēšanas laikā ar to ievadīt nevar, tāpat kā ar Bluetooth tastatūru nevar ieiet BIOS datorā. Izmantojiet tastatūru ar kabeli vai 2.4GHz uztvērēju. Skatiet [Omarchy instalēšana](02-getting-started.md).

### Windows ir pazudis no sāknēšanas izvēlnes

Palaidiet `omarchy boot backend`, lai redzētu, kurš sāknēšanas ielādētājs jums ir. Ar `systemd-boot` datora startēšanas laikā turiet nospiestu `Space`, lai parādītu izvēlni, un, ja Windows tur nav norādīts, tā vietā izvēlieties Windows Boot Manager sava datora sāknēšanas izvēlnē. Ar `limine` palaidiet `limine-scan`, lai pievienotu Windows. Skatiet [duālo sāknēšanu](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows prasa BitLocker atkopšanas atslēgu

Tas notiek, ja Windows ar BitLocker tiek startēts no Omarchy sāknēšanas izvēlnes. Tā vietā startējiet to no sava datora sāknēšanas izvēlnes. Skatiet [duālo sāknēšanu](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot iestatīšana neizdodas vai ziņo par kļūdu

Skatiet [Secure Boot problēmu novēršanas tabulu](49-security.md#troubleshooting).

## Atjauninājumi

### Atjauninājums salauza manu sistēmu

Atgriezieties pie momentuzņēmuma, kas izveidots tieši pirms atjauninājuma: skatiet [sistēmas momentuzņēmumus](48-system-snapshots.md). Ja tas nepalīdz, palaidiet `omarchy debug`, izvēlieties _Upload log_ un kopīgojiet saiti #omarchy-help kanālā [Discord](https://omarchy.org/discord). Kā pēdējo līdzekli `omarchy reinstall` atjauno visas noklusējuma pakotnes un konfigurāciju un pārraksta jūsu konfigurācijas izmaiņas. Skatiet [atiestatīšanu uz noklusējumiem](44-dotfiles.md#resetting-to-the-defaults).

## Pieteikšanās

### Mana parole tiek noraidīta pie pieteikšanās vai sudo

Visticamāk, jūs to desmit reižu ievadījāt nepareizi un tikāt bloķēts. Bloķēšana pēc divām minūtēm pati automātiski beidzas.

Ja jums ir cits administratora konts, nospiediet `Ctrl + Alt + F2`, lai tajā pieteiktos teksta konsolē, un palaidiet `sudo faillock --reset --user <your-username>`. Pretējā gadījumā pagaidiet, līdz bloķēšana beidzas, un tikai tad mēģiniet vēlreiz.

### Mana parole tiek pieņemta, bet es atgriežos pieteikšanās ekrānā

Salauzts sesijas vides fails var neļaut darbvirsmai startēt pat tad, ja parole ir pareiza. To īpaši vērts pārbaudīt pēc `~/.config/uwsm/env.d/` rediģēšanas.

Nospiediet `Ctrl + Alt + F2`, piesakieties ar savu parasto lietotājvārdu un paroli un pārbaudiet pašreizējās sāknēšanas lietotāja žurnālu:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Meklējiet kļūdu, kurā nosaukts kāds no jūsu vides failiem, piemēram, `bad substitution`, tieši pirms ziņojuma, ka env izvades atzīme nav atrasta. Pirms mēģināt pieteikties vēlreiz, pārvietojiet šo failu ārpus `env.d`. Piemēram, ja kļūdā nosaukts `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, sesiju pārvaldnieks, kas startē darbvirsmu, izlaiž failu ar sintakses kļūdu, bet fatāla kļūda, kas parādās tikai faila izpildes laikā, piemēram, `bad substitution`, joprojām var neļaut darbvirsmai startēt. Sistēmas momentuzņēmuma atgriešana šos failus nesalabo, jo `/home` netiek atgriezts.

Kad varat pieteikties, pirms pārvietošanas atpakaļ izlabojiet saglabāto kopiju. `sh -n` atrod sintakses kļūdas, failu neizpildot, bet nevar atrast katru kļūdu, kas rodas, kad fails tiek ielādēts. Izmaiņu testēšanas laikā turiet atvērtu darbojošos termināli.

### Darbvirsma nestartē vai datoram tai ir pārāk maz atmiņas

Tiny ir Omarchy, kuram atņemts viss, izņemot logu pārvaldnieku. Jūs saņemat Hyprland ar saviem karstajiem taustiņiem un īstiem logiem, mazu statusa joslu ar darbvietām, pulksteni un akumulatoru, kā arī mazu palaidēju uz `Super + Space`, kas atver lietotnes un pārstartē vai izslēdz datoru. Augšējā josla, paneļi, paziņojumi un animācijas paliek izslēgtas.

Jūs to vēlētos divos gadījumos: kā veidu, kā atgriezties, kad pilnā darbvirsma neieslēdzas, vai lai darbinātu datoru ar ļoti mazu atmiņu (2 GB klēpjdatoru, Raspberry Pi) vai tādu, kuram visa atmiņa jāatdod vienam darbam, piemēram, lokālam modelim.

Lai vienai sāknēšanai ieietu, kad darbvirsma ir salauzta:

1. Datora startēšanas laikā izsauciet sāknēšanas izvēlni. Ar systemd-boot turiet nospiestu `Space`. Ar Limine nospiediet jebkuru taustiņu, tiklīdz tā parādās. (`omarchy boot backend` jums pateica, kurš jums ir, toreiz, kad viss darbojās; ja nezināt, izmēģiniet abus.)
2. Ar systemd-boot izvēlieties _Tiny Omarchy_. Ar Limine Omarchy ierakstā nospiediet `e` un kodola komandrindas beigās pievienojiet `omarchy.tiny`.
3. Piesakieties, atveriet termināli un salabojiet to, kas ir salūzis. Nākamā sāknēšana atkal būs pilnā darbvirsma.

Lai paliktu Tiny, līdz jūs pateiksiet citādi:

1. Atveriet System izvēlni (`Super + Escape`), turiet nospiestu `Ctrl`, un _Reboot_ pārvēršas par _Reboot into Tiny_. Vai palaidiet `omarchy system tiny on`.
2. Lai atgrieztos, palaidiet `omarchy system tiny off`, kas pārstartē pilnajā darbvirsmā.

`omarchy system tiny status` pasaka, kurā jūs pašlaik esat un kurš būs nākamajā sāknēšanā.

Dažas lietas Tiny darbojas citādi, jo daļas, kas parasti tās dara, nedarbojas:

- Bloķēšana ar `Super + Ctrl + L`, vāka aizvēršana vai apturēšana izraksta jūs uz pieteikšanās ekrānu. Nekas netiek bloķēts, kad dators stāv dīkstāvē.
- Paziņojumu nav.
- Wi-Fi un Bluetooth tiek iestatīti no termināļa: `nmtui` Wi-Fi un `omarchy bluetooth start`, lai ieslēgtu Bluetooth, pirms izmantojat `omarchy bluetooth`.
- Visam, kas parasti parādītu paroles uzvedni, tā vietā terminālī nepieciešams `sudo`.
- Tēmas tiek mainītas ar `omarchy theme set`.

## Tastatūra un displejs

### Visi mani Super karstie taustiņi pārstāja darboties

Dažos ASUS ROG un TUF klēpjdatoros `Fn + Super` ir viegli nepamanāma kombinācija, kas pārslēdz programmaparatūras Windows taustiņa bloķēšanu (paredzēta spēlēm, lai jūs nejauši neizietu no spēles). Nekas ekrānā par to nepaziņo. Kamēr bloķēšana ir ieslēgta, Super neizdod neko, tāpēc katrs Omarchy karstais taustiņš, kas izmanto Super, vienkārši pārstāj darboties, un izskatās, ka Hyprland ir salūzis.

Nospiediet `Fn + Super` vienreiz, pirms rakņājaties pa `~/.config/hypr/`, un, ja tas neatgriež Super, nospiediet to vēlreiz, lai neatstātu bloķēšanu ieslēgtu. Tā nav Fn-lock, kas maina tikai to, ko dara F taustiņu rinda.

### Dažas lietotnes manā displejā ir milzīgas

GTK un X11 lietotnes sākumā tiek zīmētas 2x displejam. Ja izmantojat 1x displeju, displeja panelī (`Super + Ctrl + D`) tam izvēlieties 1x, pēc tam pārstartējiet katru lietotni, kas ir pārāk liela. Skatiet [monitorus](34-monitors.md#when-some-apps-come-out-oversized).

Spotify varat izmantot `Ctrl + Minus`, lai samazinātu saskarni (un `Ctrl + Plus`, lai to palielinātu).

## Aparatūra

### Vai visa mana aparatūra darbojas?

Terminālī palaidiet `omarchy rollcall`. Tas pārbauda lietas, kuru jaunā vai neparastā aparatūrā mēdz pietrūkt, un katrai pasaka pass, fail vai skip ar iemeslu:

| Pārbaude | Izpildās, kad |
| --- | --- |
| `wifi` | Wi-Fi adapteram ir draiveris un NetworkManager to var izmantot |
| `bluetooth` | Bluetooth kontrollerim ir draiveris un tas ir ieslēgts |
| `audio-output` | Skaļruņi vai austiņas sasniedz skaņas sistēmu |
| `audio-input` | Iebūvētais mikrofons arī (klēpjdatoros) |
| `panel` | Iebūvētais ekrāns ir pievienots (klēpjdatoros) |
| `backlight` | Iebūvētā ekrāna spilgtumu var iestatīt (klēpjdatoros) |
| `touchpad` | Iebūvētais skārienpaliktnis ir noteikts (klēpjdatoros) |
| `graphics` | Darbvirsmu zīmē GPU, nevis CPU |
| `battery` | Var nolasīt akumulatora uzlādi un veselību |
| `services` | Neviens sistēmas pakalpojums nav avarējis |

Aparatūra, kuras jūsu datoram nav, tiek izlaista, tāpat arī radio, ko pats esat izslēdzis. Aparatūra, kas ir klāt bez darbojoša draivera, ir neveiksme.

Nosauciet pārbaudes, lai palaistu tikai dažas, piemēram, `omarchy rollcall wifi bluetooth`. Tas neko nemaina un neprasa paroli.

Pārskatā nav nekā personiska, piemēram, tīklu nosaukumu, sērijas numuru un jūsu lietotājvārda, tāpēc to varat ielīmēt tieši [GitHub issue](https://github.com/omacom/omarchy/issues) vai #omarchy-help kanālā Discord.

### Wi-Fi, Bluetooth, audio vai skārienpaliktnis vienkārši pārstāja darboties

Pirms pārstartēšanas mēģiniet pārstartēt attiecīgo daļu atsevišķi. _Update > Hardware_ Omarchy izvēlnē (`Super + Space`) ir Wi-Fi, Bluetooth, Audio un Trackpad, un kādas no tām pārlādēšana atrisina lielāko daļu situāciju “pirms piecām minūtēm tas darbojās”: Bluetooth austiņas, kas negrib atkal pievienoties, skārienpaliktnis, kas pēc apturēšanas nomira, skaņa, kas pazuda, kad atvienojāt monitoru.

### Mani ārējie skaļruņi neskan

Visticamāk, tāpēc, ka tie nav iestatīti kā galvenā izvade. Noklikšķiniet uz skaļruņa ikonas augšējās joslas labajā pusē, un atvērsies skaļuma panelis, kurā varat izvēlēties izvades ierīci (un arī miksēt katras lietotnes skaļumus).

### Mani klēpjdatora skaļruņi skan dīvaini

Dažos klēpjdatoros Omarchy automātiski piemēro skaļruņu noskaņojumu, kas koriģē iebūvēto skaļruņu frekvenču reakciju. `omarchy audio tuning status` pasaka, vai kāds jūsu datorā ir aktīvs, un `omarchy audio tuning off` to izslēdz, ja drīzāk vēlaties dzirdēt skaļruņus neapstrādātus.

### Apturēšana vai hibernācija nedarbojas uzticami

Ne visa aparatūra guļ labi. Apturēšanu varat paslēpt ar `omarchy toggle suspend` un hibernāciju noņemt ar `omarchy hibernation remove`. Skatiet [barošanu, miegu un hibernāciju](37-system-sleep.md).

### Mana Intel Mac kamera neparādās

Tās programmaparatūra tiek lejupielādēta, tiklīdz Mac ir bijis tiešsaistē. Skatiet [FaceTime HD kameru](05-mac-support.md#the-facetime-hd-camera).

## Lietotnes

### 1Password autorizācijas uzvednes SSH aģentam vai CLI neparādās

Tam ir divi iespējamie iemesli:

1. Aparatūras paātrināšana ir izslēgta. Lai parādītos bagātīgā apstiprinājuma uzvedne, 1Password sadaļā _Settings > Advanced > Use Hardware Acceleration_ jābūt ieslēgtai. Lai tā sāktu darboties, nepieciešama pārstartēšana.
2. Kopš sāknēšanas neesat palaidis 1Password. Startējiet to, un uzvednes parādīsies.

![1Password papildu iestatījumi ar atzīmētu Use Hardware Acceleration](images/troubleshooting-1password.webp)
