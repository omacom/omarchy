# Problēmu novēršana

Šī nodaļa ir paredzēta gadījumiem, kad kaut kas ir sabojājies. Atrodiet savu simptomu zemāk. Jautājumiem “kā man...” skatiet [biežāk uzdotos jautājumus](51-faq.md).

Ja jūsu problēmas šeit nav, terminālī palaidiet `omarchy debug`. Izvēlieties _Upload log_ un kopīgojiet saiti kanālā #omarchy-help [Discord](https://omarchy.org/discord). Ja esat bezsaistē, izvēlieties _Save in current directory_ un kopīgojiet žurnālu, kad atkal būsiet tiešsaistē.

## Instalēšana un palaišana

### USB zibatmiņa nesāknējas

Pirms zibatmiņas sāknēšanas UEFI iestatījumos (programmaparatūras iestatīšanas ekrānā, ko sauc arī par BIOS) izslēdziet **Secure Boot**, bet atstājiet **TPM 2.0** ieslēgtu. Instalētājs nevar startēties, ja Secure Boot ir ieslēgts. Kad Omarchy būs instalēts, jūs atkal [iestatīsiet Secure Boot](49-security.md#secure-boot). Skatiet [Omarchy instalēšana](02-getting-started.md).

### Startēšanas laikā nevaru ievadīt diska paroli

Jūs, iespējams, izmantojat Bluetooth tastatūru. Diska paroli startēšanas laikā no tās ievadīt nevar, tāpat kā datorā nevar izmantot Bluetooth tastatūru, lai atvērtu BIOS. Izmantojiet tastatūru ar kabeli vai ar 2.4GHz adapteri. Skatiet [Omarchy instalēšana](02-getting-started.md).

### Windows ir pazudis no sāknēšanas izvēlnes

Palaidiet `omarchy boot backend`, lai redzētu, kurš sāknēšanas ielādētājs jums ir. Ar `systemd-boot` datora startēšanas laikā turiet nospiestu `Space`, lai parādītu izvēlni, un, ja Windows tur nav norādīts, tā vietā izvēlieties Windows Boot Manager sava datora sāknēšanas izvēlnē. Ar `limine` palaidiet `limine-scan`, lai pievienotu Windows. Skatiet [divkāršā sāknēšana](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows prasa BitLocker atkopšanas atslēgu

Tas notiek, ja Windows ar BitLocker palaiž no Omarchy sāknēšanas izvēlnes. Tā vietā palaidiet to no sava datora sāknēšanas izvēlnes. Skatiet [divkāršā sāknēšana](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot iestatīšana neizdodas vai ziņo par kļūdu

Skatiet [Secure Boot problēmu novēršanas tabulu](49-security.md#troubleshooting).

## Atjauninājumi

### Atjauninājums sabojāja manu sistēmu

Atgriezieties pie momentuzņēmuma, kas izveidots tieši pirms atjauninājuma: skatiet [sistēmas momentuzņēmumi](48-system-snapshots.md). Ja tas nepalīdz, palaidiet `omarchy debug`, izvēlieties _Upload log_ un kopīgojiet saiti kanālā #omarchy-help [Discord](https://omarchy.org/discord). Kā pēdējo līdzekli `omarchy reinstall` atjauno visas noklusējuma pakotnes un konfigurāciju un pārraksta jūsu pašu veiktās konfigurācijas izmaiņas. Skatiet [atiestatīšana uz noklusējumiem](44-dotfiles.md#resetting-to-the-defaults).

## Pieteikšanās

### Mana parole tiek noraidīta pieteikšanās laikā vai ar sudo

Jūs, iespējams, to desmit reižu ievadījāt nepareizi un tikāt izslēgts. Bloķēšana pēc divām minūtēm pati no sevis atceļas.

Ja jums ir cits administratora konts, nospiediet `Ctrl + Alt + F2`, lai pieteiktos tajā teksta konsolē, un palaidiet `sudo faillock --reset --user <your-username>`. Pretējā gadījumā pagaidiet, līdz bloķēšana atceļas, un tikai tad mēģiniet vēlreiz.

### Mana parole tiek pieņemta, bet es atgriežos pieteikšanās ekrānā

Bojāts sesijas vides fails var neļaut darbvirsmai startēties pat tad, ja parole ir pareiza. To ir īpaši vērts pārbaudīt pēc `~/.config/uwsm/env.d/` rediģēšanas.

Nospiediet `Ctrl + Alt + F2`, piesakieties ar savu parasto lietotājvārdu un paroli un apskatiet pašreizējās sāknēšanas lietotāja žurnālu:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Meklējiet kļūdu, kurā nosaukts kāds no jūsu vides failiem, un pārvietojiet šo failu ārā no `env.d`, pirms mēģināt pieteikties vēlreiz. Piemēram, ja kļūdā ir nosaukts `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Nāvējoša kļūda pārrakstīšanas faila izpildes laikā var neļaut darbvirsmai startēties. Sistēmas momentuzņēmuma atgriešana atstāj šos failus mapē `/home` tādus, kādi tie ir.

Kad varat pieteikties, pirms pārvietošanas atpakaļ izlabojiet saglabāto kopiju. `bash -n` atrod sintakses kļūdas, neizpildot failu. Kamēr pārbaudāt izmaiņas, turiet atvērtu darbojošos termināli.

### Darbvirsma nestartējas vai ierīcei tai ir pārāk maz atmiņas

Tiny ir Omarchy, kurā ir noņemts viss, izņemot logu pārvaldnieku. Jūs saņemat Hyprland ar saviem karstajiem taustiņiem un īstiem logiem, mazu statusa joslu ar darbvietām, pulksteni un akumulatoru un mazu palaidēju ar `Super + Space`, kas atver lietotnes un pārstartē vai izslēdz datoru. Augšējā josla, paneļi, paziņojumi un animācijas paliek izslēgtas.

Jums to vajadzēs divos gadījumos: kā veidu, kā tikt atpakaļ, kad pilnā darbvirsma nestartējas, vai lai darbinātu ierīci ar ļoti maz atmiņas (klēpjdatoru ar 2 GB, Raspberry Pi) vai tādu, kurai visa atmiņa jāatdod vienam darbam, piemēram, lokālam modelim.

Lai vienu reizi ieietu, kad darbvirsma ir sabojāta:

1. Datora startēšanas laikā atveriet sāknēšanas izvēlni. Ar systemd-boot turiet nospiestu `Space`. Ar Limine nospiediet jebkuru taustiņu, tiklīdz tā parādās. (`omarchy boot backend` jums pateica, kurš jums ir, kad viss vēl darbojās; ja nezināt, izmēģiniet abus.)
2. Ar systemd-boot izvēlieties _Tiny Omarchy_. Ar Limine Omarchy ierakstā nospiediet `e` un kodola komandrindas beigās pievienojiet `omarchy.tiny`.
3. Piesakieties, atveriet termināli un izlabojiet to, kas ir sabojāts. Nākamā sāknēšana atkal būs pilnā darbvirsma.

Lai paliktu Tiny, līdz jūs pateiksiet citādi:

1. Atveriet System izvēlni (`Super + Escape`), turiet nospiestu `Ctrl`, un _Reboot_ pārvēršas par _Reboot into Tiny_. Vai palaidiet `omarchy system tiny on`.
2. Lai atgrieztos, palaidiet `omarchy system tiny off`, kas pārstartē datoru pilnajā darbvirsmā.

`omarchy system tiny status` parāda, kurā režīmā jūs esat un kurš būs nākamajā sāknēšanā.

Dažas lietas Tiny darbojas citādi, jo daļas, kas parasti tās dara, nedarbojas:

- Bloķēšana ar `Super + Ctrl + L`, vāka aizvēršana vai apturēšana jūs izraksta uz pieteikšanās ekrānu. Nekas nebloķējas, kad ierīce stāv dīkā, bet klēpjdatorā ekrāns izslēdzas pēc desmit minūtēm bez rakstīšanas vai rādītāja kustināšanas (ar ritināšanu, klikšķināšanu vai pieskaršanos vien nepietiek), un jebkurš taustiņš to atkal ieslēdz. Video un spēles to notur ieslēgtu.
- Paziņojumu nav.
- Wi-Fi un Bluetooth iestata no termināļa: `nmtui` priekš Wi-Fi un `omarchy bluetooth start`, lai ieslēgtu Bluetooth, pirms izmantojat `omarchy bluetooth`.
- Visam, kas parasti parādītu paroles uzvedni, tā vietā terminālī ir nepieciešams `sudo`.
- Motīvus maina ar `omarchy theme set`.

## Tastatūra un displejs

### Visi mani Super karstie taustiņi pārstāja darboties

Dažos ASUS ROG un TUF klēpjdatoros `Fn + Super` ir viegli nepamanāma kombinācija, kas pārslēdz programmaparatūras Windows taustiņa bloķēšanu (paredzēta spēlēm, lai jūs nejauši neizietu no spēles). Nekas ekrānā par to nepaziņo. Kamēr bloķēšana ir ieslēgta, Super vispār neko neizdod, tāpēc katrs Omarchy karstais taustiņš, kas izmanto Super, vienkārši pārstāj darboties, un izskatās, ka Hyprland ir sabojājies.

Pirms rakņājaties pa `~/.config/hypr/`, vienu reizi nospiediet `Fn + Super`, un, ja tas neatgriež Super, nospiediet to vēlreiz, lai neatstātu bloķēšanu ieslēgtu. Tā nav Fn bloķēšana, kas maina tikai to, ko dara F taustiņu rinda.

### Dažas lietotnes manā displejā ir milzīgas

GTK un X11 lietotnes sākotnēji tiek zīmētas 2x displejam. Ja jums ir 1x displejs, displeja panelī (`Super + Ctrl + D`) izvēlieties tam 1x un pēc tam restartējiet katru lietotni, kas ir pārāk liela. Skatiet [monitorus](34-monitors.md#when-some-apps-come-out-oversized).

Spotify gadījumā varat izmantot `Ctrl + Minus`, lai samazinātu saskarni (un `Ctrl + Plus`, lai to palielinātu).

## Aparatūra

### Vai visa mana aparatūra darbojas?

Terminālī palaidiet `omarchy rollcall`. Tā pārbauda lietas, kas jaunā vai neparastā aparatūrā parasti mēdz pazust, un katrai ar iemeslu norāda pass, fail vai skip:

| Pārbaude | Nokārto, kad |
| --- | --- |
| `wifi` | Wi-Fi adapterim ir draiveris un NetworkManager to var izmantot |
| `bluetooth` | Bluetooth kontrollerim ir draiveris un tas ir ieslēgts |
| `audio-output` | Skaļruņi vai austiņas sasniedz skaņas sistēmu |
| `audio-input` | Iebūvētais mikrofons arī sasniedz skaņas sistēmu (klēpjdatori) |
| `panel` | Iebūvētais ekrāns ir pievienots (klēpjdatori) |
| `backlight` | Iebūvētā ekrāna spilgtumu var iestatīt (klēpjdatori) |
| `touchpad` | Iebūvētais skārienpaliktnis ir noteikts (klēpjdatori) |
| `graphics` | Darbvirsmu zīmē GPU, nevis CPU |
| `battery` | Var nolasīt akumulatora uzlādi un stāvokli |
| `services` | Neviens sistēmas pakalpojums nav avarējis |

Aparatūra, kuras jūsu ierīcei nav, tiek izlaista, un tāpat tiek izlaists radio, kuru jūs pats esat izslēdzis. Aparatūra, kas ir, bet kurai nav darbojoša draivera, ir neizdošanās.

Norādiet pārbaužu nosaukumus, lai palaistu tikai dažas, piemēram, `omarchy rollcall wifi bluetooth`. Tā neko nemaina un tai nav vajadzīga parole.

Pārskats izlaiž visu personisko, piemēram, tīklu nosaukumus, sērijas numurus un jūsu lietotājvārdu, tāpēc varat to ielīmēt tieši [GitHub problēmas ziņojumā](https://github.com/omacom/omarchy/issues) vai kanālā #omarchy-help Discord.

### Wi-Fi, Bluetooth, audio vai skārienpaliktnis tikko pārstāja darboties

Pirms pārstartēšanas mēģiniet restartēt vainīgo daļu atsevišķi. Omarchy izvēlnē (`Super + Space`) sadaļā _Update > Hardware_ ir Wi-Fi, Bluetooth, Audio un Trackpad, un kādas no tām pārlādēšana atrisina lielāko daļu situāciju “pirms piecām minūtēm tas darbojās”: Bluetooth austiņas, kas vairs nepieslēdzas, skārienpaliktnis, kas pēc apturēšanas pārstāja darboties, skaņa, kas pazuda, kad atvienojāt monitoru.

### Mani ārējie skaļruņi nespēlē

Iespējams, tāpēc, ka tie nav iestatīti kā galvenā izvade. Noklikšķiniet uz skaļruņa ikonas augšējās joslas labajā pusē, un tā atvērs skaļuma paneli, kurā varat izvēlēties izvades ierīci (un arī miksēt katras lietotnes skaļumu).

### Mana klēpjdatora skaļruņi skan ne tā, kā vajag

Dažos klēpjdatoros Omarchy automātiski piemēro skaļruņu regulējumu, kas koriģē iebūvēto skaļruņu frekvences reakciju. `omarchy audio tuning status` parāda, vai tāds jūsu ierīcē ir aktīvs, un `omarchy audio tuning off` to izslēdz, ja vēlaties skaļruņus dzirdēt neapstrādātus.

### Apturēšana vai hibernācija nedarbojas uzticami

Ne visa aparatūra labi guļ. Apturēšanu varat paslēpt ar `omarchy toggle suspend` un hibernāciju noņemt ar `omarchy hibernation remove`. Skatiet [barošana, miegs un hibernācija](37-system-sleep.md).

### Kamera manā Intel Mac neparādās

Tās programmaparatūra tiek lejupielādēta, tiklīdz Mac ir bijis tiešsaistē. Skatiet [FaceTime HD kameru](05-mac-support.md#the-facetime-hd-camera).

## Lietotnes

### 1Password autorizācijas uzvednes SSH aģentam vai CLI neparādās

Ir divi iespējami iemesli:

1. Aparatūras paātrināšana ir izslēgta. Lai parādītos pilnā apstiprināšanas uzvedne, 1Password ir jāieslēdz _Settings > Advanced > Use Hardware Acceleration_. Lai tas sāktu darboties, ir nepieciešama pārstartēšana.
2. Jūs neesat palaidis 1Password kopš datora sāknēšanas. Palaidiet to, un uzvednes parādīsies.

![1Password papildu iestatījumi ar atzīmētu Use Hardware Acceleration](images/troubleshooting-1password.webp)
