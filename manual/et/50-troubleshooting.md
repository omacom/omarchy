# Veaotsing

See peatükk on selleks puhuks, kui midagi on katki. Leia altpoolt oma sümptom. „Kuidas ma ...?“ küsimuste puhul vaata [KKK-d](51-faq.md).

Kui sinu probleemi siin ei ole, käivita terminalis `omarchy debug`. Vali _Laadi logi üles_ ja jaga linki kanalis #omarchy-help [Discordis](https://omarchy.org/discord). Kui oled võrguühenduseta, vali _Salvesta praegusesse kataloogi_ ja jaga logi, kui oled taas võrgus.

## Installimine ja käivitamine

### USB-mälupulk ei käivitu

Lülita enne mälupulga käivitamist UEFI seadetes (püsivara seadistuskuval, mida nimetatakse ka BIOS-iks) **Secure Boot** välja, kuid jäta **TPM 2.0** sisse. Installer ei saa Secure Boot sisselülitatuna käivituda. Pärast Omarchy installimist [seadistad Secure Boot uuesti](49-security.md#secure-boot). Vaata [Omarchy installimine](02-getting-started.md).

### Ma ei saa käivitamisel kettaparooli sisestada

Sa kasutad tõenäoliselt Bluetooth-klaviatuuri. Kettaparooli ei saa käivitamisel Bluetooth-klaviatuurilt sisestada, nii nagu sa ei saa Bluetooth-klaviatuuri kasutada ka PC-s BIOS-i sisenemiseks. Kasuta kaabliga klaviatuuri või 2.4GHz dongliga klaviatuuri. Vaata [Omarchy installimine](02-getting-started.md).

### Windows on alglaadimismenüüst kadunud

Käivita `omarchy boot backend`, et näha, milline alglaadur sul on. `systemd-boot` puhul hoia menüü kuvamiseks arvuti käivitumise ajal `Space` all ja kui Windowsit loendis ei ole, vali selle asemel oma arvuti enda alglaadimismenüüst Windows Boot Manager. `limine` puhul käivita Windowsi lisamiseks `limine-scan`. Vaata [kahekordne käivitus](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows küsib BitLockeri taastevõtit

See juhtub siis, kui BitLockeriga Windows käivitatakse Omarchy alglaadimismenüüst. Käivita see selle asemel oma arvuti enda alglaadimismenüüst. Vaata [kahekordne käivitus](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Booti seadistamine ebaõnnestub või annab vea

Vaata [Secure Booti veaotsingu tabelit](49-security.md#troubleshooting).

## Uuendused

### Uuendus rikkus mu süsteemi ära

Mine tagasi vahetult enne uuendust tehtud hetktõmmise juurde: vaata [süsteemi hetktõmmised](48-system-snapshots.md). Kui see ei aita, käivita `omarchy debug`, vali _Laadi logi üles_ ja jaga linki kanalis #omarchy-help [Discordis](https://omarchy.org/discord). Viimase abinõuna paneb `omarchy reinstall` tagasi kõik vaikepaketid ja -seadistused ning kirjutab sinu enda seadistusmuudatused üle. Vaata [vaikeseadete taastamine](44-dotfiles.md#resetting-to-the-defaults).

## Sisselogimine

### Mu parooli ei võeta sisselogimisel või sudo puhul vastu

Tõenäoliselt sisestasid selle kümme korda valesti ja sind lukustati välja. Lukustus kaob iseenesest kahe minuti pärast.

Kui sul on teine administraatorikonto, vajuta tekstikonsoolil sellesse sisselogimiseks `Ctrl + Alt + F2` ja käivita `sudo faillock --reset --user <your-username>`. Muul juhul oota enne uuesti proovimist, kuni lukustus kaob.

### Mu parool võetakse vastu, kuid mind viiakse tagasi sisselogimiskuvale

Katkine seansi keskkonnafail võib takistada töölaua käivitumist isegi siis, kui sinu parool on õige. Seda tasub eriti kontrollida pärast `~/.config/uwsm/env.d/` muutmist.

Vajuta `Ctrl + Alt + F2`, logi oma tavalise kasutajanime ja parooliga sisse ning vaata praeguse käivituse kasutajapäevikut:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Otsi viga, mis nimetab ühte sinu keskkonnafailidest, ja vii see fail enne uuesti sisselogimise proovimist `env.d` alt ära. Näiteks kui viga nimetab faili `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Ümberkirjutuse käivitumisel tekkiv saatuslik viga võib takistada töölaua käivitumist. Süsteemi hetktõmmise juurde tagasipöördumine jätab need failid `/home` kaustas nii, nagu nad on.

Kui saad sisse logida, paranda salvestatud koopia enne selle tagasi viimist. `bash -n` püüab süntaksivead kinni ilma faili käivitamata. Hoia muudatuste katsetamise ajal töötav terminal avatuna.

### Töölaud ei käivitu või on masinal selle jaoks liiga vähe mälu

Tiny on Omarchy, millelt on ära võetud kõik peale aknahalduri. Saad Hyprlandi oma kiirklahvide ja päris akendega, väikese olekuriba tööruumide, kella ja akuga ning väikese käiviti klahvikombinatsioonil `Super + Space`, mis avab rakendusi ja taaskäivitab või lülitab välja. Ülemine riba, paneelid, märguanded ja animatsioonid jäävad välja lülitatuks.

Sa tahaksid seda kahel juhul: teena tagasi sisse, kui täistöölaud üles ei tule, või masina käitamiseks, millel on väga vähe mälu (2 GB sülearvuti, Raspberry Pi) või mis peaks andma kogu oma mälu ühele tööle, näiteks kohalikule mudelile.

Üheks käivituseks sisse saamiseks, kui töölaud on katki:

1. Too arvuti käivitumisel alglaadimismenüü esile. systemd-boot puhul hoia `Space` all. Limine puhul vajuta selle ilmumise ajal kohe ükskõik millist klahvi. (`omarchy boot backend` ütles sulle, kumb sul on, tagasi siis, kui kõik töötas; kui sa ei tea, proovi mõlemat.)
2. systemd-boot puhul vali _Tiny Omarchy_. Limine puhul vajuta Omarchy kirjel `e` ja lisa kerneli käsurea lõppu `omarchy.tiny`.
3. Logi sisse, ava terminal ja paranda see, mis on katki. Järgmine käivitus on jälle täistöölaud.

Et jääda Tinysse, kuni sa teisiti ütled:

1. Ava Süsteemi menüü (`Super + Escape`), hoia `Ctrl` all ja _Taaskäivita_ muutub valikuks _Taaskäivita Tinysse_. Või käivita `omarchy system tiny on`.
2. Tagasi tulemiseks käivita `omarchy system tiny off`, mis taaskäivitab täistöölauda.

`omarchy system tiny status` ütleb sulle, kummas sa oled ja kumb tuleb järgmisel käivitusel.

Mõned asjad töötavad Tinys teisiti, sest osad, mis neid tavaliselt teevad, ei tööta:

- Klahvikombinatsiooniga `Super + Ctrl + L` lukustamine, kaane sulgemine või uinak logib su sisselogimiskuvale välja. Midagi ei lukustu, kui masin seisab jõude, kuid sülearvutil lülitub ekraan pärast kümmet minutit ilma tippimise või osuti liigutamiseta välja (ainult kerimine, klõpsamine või puutumine ei loe) ja iga klahv lülitab selle tagasi sisse. Videod ja mängud hoiavad selle sees.
- Märguandeid ei ole.
- Wi-Fi ja Bluetooth seadistatakse terminalist: Wi-Fi jaoks `nmtui` ja Bluetoothi sisselülitamiseks enne `omarchy bluetooth` kasutamist `omarchy bluetooth start`.
- Kõik, mis avaks parooliviiba, vajab selle asemel terminalis käsku `sudo`.
- Teemasid muudetakse käsuga `omarchy theme set`.

## Klaviatuur ja ekraan

### Kõik mu Super kiirklahvid lakkasid töötamast

Mõnel ASUS ROG ja TUF sülearvutil on `Fn + Super` kergesti märkamatu klahvikombinatsioon, mis lülitab püsivara Windowsi klahvi lukku (mõeldud mängimiseks, et sa kogemata mängust ei lahkuks). Miski ekraanil ei ütle sulle, et see juhtus. Kui lukk on peal, ei väljasta Super üldse midagi, nii et iga Omarchy kiirklahv, mis kasutab Superit, lihtsalt lakkab töötamast ja tundub, et Hyprland läks katki.

Vajuta üks kord `Fn + Super`, enne kui hakkad `~/.config/hypr/` kaustas kaevama, ja kui see Superit tagasi ei too, vajuta seda uuesti, et sa lukku peale ei jätaks. See ei ole Fn-lukk, mis muudab ainult seda, mida F-klahvide rida teeb.

### Mõned rakendused on mu ekraanil tohutud

GTK ja X11 rakendused joonistatakse alguses 2x ekraani jaoks. Kui oled 1x ekraanil, vali selle jaoks ekraanipaneelil (`Super + Ctrl + D`) 1x ja taaskäivita seejärel iga liiga suur rakendus. Vaata [monitorid](34-monitors.md#when-some-apps-come-out-oversized).

Spotify puhul saad kasutajaliidese vähendamiseks kasutada klahvikombinatsiooni `Ctrl + Minus` (ja selle suurendamiseks `Ctrl + Plus`).

## Riistvara

### Kas kogu mu riistvara töötab?

Käivita terminalis `omarchy rollcall`. See kontrollib asju, mis kipuvad uuel või ebatavalisel riistvaral puudu olema, ja ütleb igaühe kohta läbitud, ebaõnnestunud või vahele jäetud koos põhjusega:

| Kontroll | Läbib, kui |
| --- | --- |
| `wifi` | Wi-Fi adapteril on draiver ja NetworkManager saab seda kasutada |
| `bluetooth` | Bluetoothi kontrolleril on draiver ja see on sisse lülitatud |
| `audio-output` | Kõlarid või kõrvaklapid jõuavad helisüsteemini |
| `audio-input` | Sisseehitatud mikrofon jõuab samuti (sülearvutid) |
| `panel` | Sisseehitatud ekraan on ühendatud (sülearvutid) |
| `backlight` | Sisseehitatud ekraani heledust saab seadistada (sülearvutid) |
| `touchpad` | Sisseehitatud puuteplaat tuvastatakse (sülearvutid) |
| `graphics` | Töölauda joonistab GPU, mitte CPU |
| `battery` | Aku laetust ja seisundit saab lugeda |
| `services` | Ükski süsteemiteenus ei ole ebaõnnestunud |

Riistvara, mida sinu masinal ei ole, jäetakse vahele, ja samuti jäetakse vahele raadio, mille sa ise välja lülitasid. Riistvara, mis on olemas, kuid millel ei ole töötavat draiverit, on ebaõnnestumine.

Nimeta kontrollid, et käitada ainult mõnda, näiteks `omarchy rollcall wifi bluetooth`. See ei muuda midagi ega vaja parooli.

Aruanne jätab välja kõik isikliku, näiteks võrkude nimed, seerianumbrid ja sinu kasutajanime, nii et saad selle otse [GitHubi veateatesse](https://github.com/omacom/omarchy/issues) või Discordi kanalisse #omarchy-help kleepida.

### Wi-Fi, Bluetooth, heli või puuteplaat lakkas äsja töötamast

Enne taaskäivitamist proovi rikkuv osa eraldi taaskäivitada. Omarchy menüüs (`Super + Space`) oleval valikul _Uuendus > Riistvara_ on Wi-Fi, Bluetooth, Heli ja Puuteplaat ning ühe neist uuesti laadimine lahendab enamiku olukordadest „see töötas viis minutit tagasi“: Bluetoothi peakomplekt, mis ei ühendu uuesti, puuteplaat, mis pärast uinakut suri, heli, mis kadus, kui sa monitori lahti ühendasid.

### Mu väliskõlarid ei mängi

Tõenäoliselt sellepärast, et need ei ole peamise väljundina seadistatud. Klõpsa ülemise riba paremal küljel kõlari ikoonil ja see avab helitugevuse paneeli, kus saad väljundseadme valida (ja ka rakenduste helitugevusi eraldi segada).

### Mu sülearvuti kõlarid kõlavad valesti

Mõnel sülearvutil rakendab Omarchy automaatselt kõlarite häälestuse, mis parandab sisseehitatud kõlarite sageduskarakteristikut. `omarchy audio tuning status` ütleb sulle, kas sinu masinal on mõni aktiivne, ja `omarchy audio tuning off` lülitab selle välja, kui eelistad kõlareid toorelt kuulata.

### Uinak või talveuni ei tööta usaldusväärselt

Kõik riistvara ei maga hästi. Saad uinaku käsuga `omarchy toggle suspend` peita ja talveune käsuga `omarchy hibernation remove` eemaldada. Vaata [toide, uni ja talveuni](37-system-sleep.md).

### Mu Intel Maci kaamera ei ilmu

Selle püsivara laaditakse alla siis, kui Mac on olnud võrgus. Vaata [FaceTime HD kaamera](05-mac-support.md#the-facetime-hd-camera).

## Rakendused

### 1Passwordi autoriseerimisviibad SSH agendi või CLI jaoks ei ilmu

Sellel on kaks võimalikku põhjust:

1. Riistvarakiirendus on välja lülitatud. Et rikkalik kinnitusviip ilmuks, peab 1Passwordis olema sisse lülitatud _Seaded > Täpsemad > Kasuta riistvarakiirendust_. See hakkab tööle alles pärast taaskäivitamist.
2. Sa ei ole pärast käivitamist 1Passwordi käivitanud. Käivita see ja viibad ilmuvad.

![1Passwordi täpsemad seaded, kus Kasuta riistvarakiirendust on märgitud](images/troubleshooting-1password.webp)
