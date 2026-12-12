# Veaotsing

See peatükk on selleks puhuks, kui midagi on katki. Leia oma sümptom altpoolt. „Kuidas ma ...?“ tüüpi küsimuste puhul vaata [KKK-d](51-faq.md).

Kui sinu probleemi siin ei ole, käivita terminalis `omarchy debug`. Vali _Laadi logi üles_ ja jaga linki kanalis #omarchy-help [Discordis](https://omarchy.org/discord). Kui oled võrguühenduseta, vali _Salvesta praegusesse kausta_ ja jaga logi siis, kui oled taas võrgus.

## Installimine ja käivitamine

### USB-mälupulk ei käivitu

Enne pulga käivitamist lülita UEFI seadetes (püsivara seadistuskuval, mida nimetatakse ka BIOS-iks) **Secure Boot** välja, kuid jäta **TPM 2.0** sisse. Installer ei saa käivituda, kui Secure Boot on sees. Kui Omarchy on installitud, [seadistad Secure Booti](49-security.md#secure-boot) uuesti. Vaata [Omarchy installimine](02-getting-started.md).

### Ma ei saa käivitamisel kettaparooli sisestada

Tõenäoliselt kasutad Bluetoothi klaviatuuri. Kettaparooli ei saa käivitamisel sellega sisestada, nagu ei saa Bluetoothi klaviatuuriga ka PC-s BIOS-i siseneda. Kasuta juhtmega klaviatuuri või 2.4GHz dongliga klaviatuuri. Vaata [Omarchy installimine](02-getting-started.md).

### Windows on alglaadimismenüüst kadunud

Käivita `omarchy boot backend`, et näha, milline alglaadur sul on. Kui sul on `systemd-boot`, hoia arvuti käivitumise ajal `Space` all, et menüüd kuvada, ja kui Windowsit loendis ei ole, vali selle asemel oma arvuti enda alglaadimismenüüst Windows Boot Manager. Kui sul on `limine`, käivita Windowsi lisamiseks `limine-scan`. Vaata [topeltalglaadimist](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows küsib BitLockeri taastevõtit

See juhtub siis, kui BitLockeriga Windows käivitatakse Omarchy alglaadimismenüüst. Käivita see selle asemel oma arvuti enda alglaadimismenüüst. Vaata [topeltalglaadimist](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Booti seadistamine ebaõnnestub või annab vea

Vaata [Secure Booti veaotsingu tabelit](49-security.md#troubleshooting).

## Uuendused

### Uuendus rikkus mu süsteemi ära

Naase hetktõmmise juurde, mis tehti vahetult enne uuendust: vaata [süsteemi hetktõmmiseid](48-system-snapshots.md). Kui see ei aita, käivita `omarchy debug`, vali _Laadi logi üles_ ja jaga linki kanalis #omarchy-help [Discordis](https://omarchy.org/discord). Viimase abinõuna paneb `omarchy reinstall` tagasi kõik vaikepaketid ja -seadistused ning kirjutab sinu enda seadistusmuudatused üle. Vaata [vaikeseadetele lähtestamist](44-dotfiles.md#resetting-to-the-defaults).

## Sisselogimine

### Mu parool lükatakse sisselogimisel või sudo puhul tagasi

Tõenäoliselt sisestasid selle kümme korda valesti ja sind lukustati välja. Lukustus kaob iseenesest kahe minuti pärast.

Kui sul on teine administraatorikonto, vajuta sellele tekstikonsoolis sisselogimiseks `Ctrl + Alt + F2` ja käivita `sudo faillock --reset --user <your-username>`. Vastasel juhul oota, kuni lukustus kaob, enne kui uuesti proovid.

### Mu parool võetakse vastu, kuid mind viiakse tagasi sisselogimiskuvale

Katkine seansikeskkonna fail võib takistada töölaua käivitumist isegi siis, kui parool on õige. Seda tasub eriti kontrollida pärast `~/.config/uwsm/env.d/` redigeerimist.

Vajuta `Ctrl + Alt + F2`, logi oma tavalise kasutajanime ja parooliga sisse ning vaata praeguse käivituse kasutajapäevikut:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Otsi viga, mis nimetab üht sinu keskkonnafailidest, näiteks `bad substitution`, vahetult enne teadet, et env väljundi märki ei leitud. Enne uuesti sisselogimise proovimist vii see fail kaustast `env.d` välja. Näiteks kui viga nimetab faili `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, seansihaldur, mis käivitab töölaua, jätab süntaksiveaga faili vahele, kuid saatuslik viga, mis ilmneb alles faili töötamise ajal, nagu `bad substitution`, võib ikkagi takistada töölaua käivitumist. Süsteemi hetktõmmise juurde naasmine ei paranda neid faile, sest `/home` ei taastata.

Kui saad sisse logida, paranda salvestatud koopia enne selle tagasi viimist. `sh -n` püüab süntaksivead faili käivitamata, kuid ei suuda tabada kõiki vigu, mis tekivad faili sisse lugemisel. Hoia muudatusi testides töötav terminal lahti.

### Töölaud ei käivitu või on masinal selle jaoks liiga vähe mälu

Tiny on Omarchy, millest on kõik peale aknahalduri ära võetud. Saad Hyprlandi oma kiirklahvide ja päris akendega, väikese olekuriba tööalade, kella ja akuga ning väikese käivitaja klahvikombinatsioonil `Super + Space`, mis avab rakendusi ja taaskäivitab või lülitab masina välja. Ülemine riba, paneelid, märguanded ja animatsioonid jäävad välja lülitatuks.

Seda on vaja kahel juhul: teena tagasi sisse, kui täistöölaud üles ei tule, või masina käitamiseks, millel on väga vähe mälu (2 GB sülearvuti, Raspberry Pi) või mis peaks kogu oma mälu ühele tööle andma, näiteks kohalikule mudelile.

Üheks käivituseks sissepääsemiseks, kui töölaud on katki:

1. Too arvuti käivitumisel alglaadimismenüü esile. systemd-booti puhul hoia `Space` all. Limine'i puhul vajuta selle ilmumise hetkel suvalist klahvi. (`omarchy boot backend` ütles sulle, kumb sul on, juba siis, kui kõik veel töötas; kui sa ei tea, proovi mõlemat.)
2. systemd-booti puhul vali _Tiny Omarchy_. Limine'i puhul vajuta Omarchy kirje peal `e` ja lisa kerneli käsurea lõppu `omarchy.tiny`.
3. Logi sisse, ava terminal ja paranda ära, mis katki on. Järgmine käivitus on jälle täistöölaud.

Tiny režiimis püsimiseks, kuni sa teisiti ütled:

1. Ava Süsteemi menüü (`Super + Escape`), hoia `Ctrl` all ja valik _Taaskäivita_ muutub valikuks _Taaskäivita Tiny režiimi_. Või käivita `omarchy system tiny on`.
2. Tagasitulekuks käivita `omarchy system tiny off`, mis taaskäivitab täistöölaua režiimi.

`omarchy system tiny status` ütleb sulle, kummas sa oled ja kummas järgmine käivitus tuleb.

Tiny režiimis töötavad mõned asjad teisiti, sest osad, mis neid tavaliselt teevad, ei tööta:

- `Super + Ctrl + L` abil lukustamine, kaane sulgemine või peatamine logib su sisselogimiskuvale välja. Masina jõude seismisel miski ei lukustu, kuid sülearvutil lülitub ekraan kümne minuti järel ilma tippimise või osuti liigutamiseta välja (ainult kerimine, klõpsamine või puudutamine ei loe) ja suvaline klahv lülitab selle tagasi sisse. Videod ja mängud hoiavad seda sees.
- Märguandeid ei ole.
- Wi-Fi ja Bluetooth seatakse terminalist: `nmtui` Wi-Fi jaoks ning Bluetoothi sisselülitamiseks enne `omarchy bluetooth` kasutamist `omarchy bluetooth start`.
- Kõik, mis muidu parooliakna esile tooks, vajab selle asemel terminalis `sudo` kasutamist.
- Teemad vahetatakse käsuga `omarchy theme set`.

## Klaviatuur ja ekraan

### Kõik mu Super-kiirklahvid lakkasid töötamast

Mõnel ASUS ROG ja TUF sülearvutil on `Fn + Super` kergesti märkamatu klahvikombinatsioon, mis lülitab püsivara Windowsi klahvi lukku (mõeldud mängimiseks, et sa kogemata mängust välja ei läheks). Miski ekraanil ei ütle sulle, et see juhtus. Kuni lukk on sees, ei anna Super üldse midagi välja, nii et iga Omarchy kiirklahv, mis Superit kasutab, lihtsalt lakkab töötamast ja tundub, et Hyprland läks katki.

Vajuta üks kord `Fn + Super`, enne kui hakkad kaustas `~/.config/hypr/` kaevama, ja kui see Superit tagasi ei too, vajuta seda uuesti, et sa lukku sisse ei jätaks. See ei ole Fn-lukk, mis muudab ainult seda, mida F-klahvide rida teeb.

### Mõned rakendused on mu ekraanil tohutud

GTK ja X11 rakendused käivituvad alguses 2x ekraani jaoks joonistatuna. Kui oled 1x ekraanil, vali ekraanipaneelil (`Super + Ctrl + D`) selle jaoks 1x ja käivita seejärel iga liiga suur rakendus uuesti. Vaata [monitore](34-monitors.md#when-some-apps-come-out-oversized).

Spotify puhul saad kasutajaliidese vähendamiseks kasutada kombinatsiooni `Ctrl + Minus` (ja suurendamiseks `Ctrl + Plus`).

## Riistvara

### Kas kogu mu riistvara töötab?

Käivita terminalis `omarchy rollcall`. See kontrollib asju, mis uuel või ebatavalisel riistvaral kipuvad puudu olema, ja ütleb igaühe kohta, kas see õnnestus, ebaõnnestus või jäeti vahele, koos põhjusega:

| Kontroll | Õnnestub, kui |
| --- | --- |
| `wifi` | Wi-Fi adapteril on draiver ja NetworkManager saab seda kasutada |
| `bluetooth` | Bluetoothi kontrolleril on draiver ja see on sisse lülitatud |
| `audio-output` | Kõlarid või kõrvaklapid jõuavad helisüsteemi |
| `audio-input` | Ka sisseehitatud mikrofon (sülearvutid) |
| `panel` | Sisseehitatud ekraan on ühendatud (sülearvutid) |
| `backlight` | Sisseehitatud ekraani heledust saab seada (sülearvutid) |
| `touchpad` | Sisseehitatud puuteplaat tuvastatakse (sülearvutid) |
| `graphics` | Töölauda joonistab GPU, mitte CPU |
| `battery` | Aku laetust ja seisundit saab lugeda |
| `services` | Ükski süsteemiteenus ei ole ebaõnnestunud |

Riistvara, mida sinu masinal ei ole, jäetakse vahele, samuti raadio, mille sa ise välja lülitasid. Riistvara, mis on olemas, kuid millel ei ole töötavat draiverit, loetakse ebaõnnestumiseks.

Nimeta kontrollid, et käitada ainult mõnda, näiteks `omarchy rollcall wifi bluetooth`. See ei muuda midagi ega vaja parooli.

Aruanne jätab välja kõik isikliku, nagu võrkude nimed, seerianumbrid ja sinu kasutajanime, nii et saad selle otse [GitHubi probleemi](https://github.com/omacom/omarchy/issues) või Discordi kanalisse #omarchy-help kleepida.

### Wi-Fi, Bluetooth, heli või puuteplaat lakkas äkitselt töötamast

Enne taaskäivitamist proovi rikkis osa eraldi taaskäivitada. Omarchy menüüs (`Super + Space`) on jaotises _Uuendamine > Riistvara_ Wi-Fi, Bluetooth, Heli ja Puuteplaat ning ühe neist uuesti laadimine lahendab enamiku „see töötas viis minutit tagasi“ olukordi: Bluetoothi peakomplekt, mis ei ühendu uuesti, puuteplaat, mis pärast peatamist suri, heli, mis kadus monitori lahtiühendamisel.

### Mu välised kõlarid ei mängi

Tõenäoliselt sellepärast, et need ei ole peamise väljundina seatud. Klõpsa ülemise riba paremas servas kõlari ikoonil ja see avab helitugevuse paneeli, kus saad väljundseadet valida (ja ka rakendusepõhiseid helitugevusi miksida).

### Mu sülearvuti kõlarid kõlavad valesti

Mõnel sülearvutil rakendab Omarchy automaatselt kõlarite häälestuse, mis korrigeerib sisseehitatud kõlarite sageduskarakteristikut. `omarchy audio tuning status` ütleb sulle, kas sinu masinal on üks aktiivne, ja `omarchy audio tuning off` lülitab selle välja, kui eelistad kuulda kõlareid töötlemata kujul.

### Peatamine või talveuni ei tööta usaldusväärselt

Mitte kogu riistvara ei maga hästi. Sa saad peatamise peita käsuga `omarchy toggle suspend` ja talveune eemaldada käsuga `omarchy hibernation remove`. Vaata [toide, uni ja talveuni](37-system-sleep.md).

### Minu Intel Maci kaamera ei ilmu

Selle püsivara laaditakse alla, kui Mac on korra võrgus olnud. Vaata [FaceTime HD kaamerat](05-mac-support.md#the-facetime-hd-camera).

## Rakendused

### 1Passwordi SSH-agendi või CLI autoriseerimisaknad ei ilmu

Sellel on kaks võimalikku põhjust:

1. Riistvaraline kiirendus on välja lülitatud. Rikkaliku kinnitusakna ilmumiseks peab 1Passwordis olema sisse lülitatud valik _Seaded > Täpsem > Kasuta riistvaralist kiirendust_. See hakkab tööle alles pärast taaskäivitamist.
2. Sa ei ole pärast käivitamist 1Passwordi käivitanud. Käivita see ja aknad ilmuvad.

![1Passwordi täpsemad seaded, kus riistvaralise kiirenduse kasutamine on linnukesega märgitud](images/troubleshooting-1password.webp)
