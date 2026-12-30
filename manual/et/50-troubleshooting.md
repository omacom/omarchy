# Veaotsing

See peatükk on selleks, kui midagi on katki. Leia oma sümptom altpoolt. Küsimuste „kuidas teha...“ puhul vaata [KKK-d](51-faq.md).

Kui sinu probleemi siin pole, käivita terminalis `omarchy debug`. Vali _Laadi logi üles_ ja jaga linki kanalis #omarchy-help [Discordis](https://omarchy.org/discord). Kui oled võrguühenduseta, vali _Salvesta praegusesse kataloogi_ ja jaga logi, kui oled taas võrgus.

## Paigaldamine ja käivitumine

### USB-pulk ei käivitu

Lülita oma UEFI seadetes (püsivara seadistuskuval, mida nimetatakse ka BIOS-iks) enne pulga käivitamist **Secure Boot** välja, kuid jäta **TPM 2.0** sisse. Paigaldaja ei saa Secure Boot sisselülitatuna käivituda. Saad [Secure Booti uuesti seadistada](49-security.md#secure-boot), kui Omarchy on paigaldatud. Vaata [Omarchy paigaldamine](02-getting-started.md).

### Ma ei saa käivitamisel kettaparooli sisestada

Tõenäoliselt kasutad Bluetoothi klaviatuuri. Kettaparooli ei saa käivitamisel sellega sisestada, nagu sa ei saa Bluetoothi klaviatuuri kasutada PC-s BIOS-i sisenemiseks. Kasuta kaabliga või 2.4GHz dongliga klaviatuuri. Vaata [Omarchy paigaldamine](02-getting-started.md).

### Windows on alglaadimismenüüst kadunud

Käivita `omarchy boot backend`, et näha, milline alglaadur sul on. `systemd-boot` korral hoia arvuti käivitumisel `Space` all, et menüüd näidata, ja kui Windowsit loendis pole, vali selle asemel oma arvuti enda alglaadimismenüüst Windows Boot Manager. `limine` korral käivita Windowsi lisamiseks `limine-scan`. Vaata [kahekordset alglaadimist](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows küsib BitLockeri taastevõtit

See juhtub, kui BitLockeriga Windows käivitatakse Omarchy alglaadimismenüüst. Käivita see selle asemel oma arvuti enda alglaadimismenüüst. Vaata [kahekordset alglaadimist](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Booti seadistamine ebaõnnestub või annab vea

Vaata [Secure Booti veaotsingu tabelit](49-security.md#troubleshooting).

## Värskendused

### Värskendus lõhkus mu süsteemi

Mine tagasi vahetult enne värskendust tehtud hetktõmmisele: vaata [süsteemi hetktõmmised](48-system-snapshots.md). Kui see ei aita, käivita `omarchy debug`, vali _Laadi logi üles_ ja jaga linki kanalis #omarchy-help [Discordis](https://omarchy.org/discord). Viimase abinõuna paneb `omarchy reinstall` tagasi iga vaikepaketi ja konfiguratsiooni ning kirjutab sinu enda konfiguratsioonimuudatused üle. Vaata [vaikeseadete taastamine](44-dotfiles.md#resetting-to-the-defaults).

## Sisselogimine

### Mu parooli lükatakse sisselogimisel või sudo puhul tagasi

Tõenäoliselt sisestasid selle kümme korda valesti ja sind lukustati välja. Lukustus kaob iseenesest kahe minuti pärast.

Kui sul on teine administraatorikonto, vajuta sellele tekstikonsoolis sisselogimiseks `Ctrl + Alt + F2` ja käivita `sudo faillock --reset --user <your-username>`. Muul juhul oota enne uuesti proovimist, kuni lukustus kaob.

### Mu parool võetakse vastu, kuid mind suunatakse tagasi sisselogimiskuvale

Katkine seansikeskkonna fail võib takistada töölaua käivitumist isegi siis, kui sinu parool on õige. Seda tasub eriti kontrollida pärast `~/.config/uwsm/env.d/` muutmist.

Vajuta `Ctrl + Alt + F2`, logi oma tavalise kasutajanime ja parooliga sisse ning vaata praeguse alglaadimise kasutajapäevikut:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Otsi viga, mis nimetab ühte sinu keskkonnafailidest, ja liiguta see fail enne uuesti sisselogimist `env.d` seest välja. Näiteks kui viga nimetab faili `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Saatuslik viga ülekirjutuse töötamise ajal võib takistada töölaua käivitumist. Süsteemi hetktõmmisele tagasiminek jätab need failid `/home` kaustas nii, nagu nad on.

Kui saad sisse logida, paranda salvestatud koopia enne selle tagasi liigutamist. `bash -n` tabab süntaksivead faili käivitamata. Hoia muudatuste katsetamise ajal töötav terminal lahti.

### Töölaud ei käivitu või masinal on selle jaoks liiga vähe mälu

Tiny on Omarchy, kust on ära võetud kõik peale aknahalduri. Saad Hyprlandi oma kiirklahvide ja päris akendega, väikese olekuriba tööruumide, kella ja akuga ning väikese käivitaja `Super + Space` peal, mis avab rakendusi ja taaskäivitab või lülitab välja. Ülemine riba, paneelid, teavitused ja animatsioonid jäävad välja lülitatuks.

Sa tahaksid seda kahel juhul: viisina tagasi sisse pääseda, kui täistöölaud ei tule üles, või masina käitamiseks, millel on väga vähe mälu (2 GB sülearvuti, Raspberry Pi) või mis peaks andma kogu oma mälu ühele tööle, näiteks kohalikule mudelile.

Üheks alglaadimiseks sissepääsemiseks, kui töölaud on katki:

1. Too arvuti käivitumisel üles alglaadimismenüü. systemd-boot korral hoia `Space` all. Limine korral vajuta kohe selle ilmumisel suvalist klahvi. (`omarchy boot backend` ütles sulle, kumba sul on, tagasi siis, kui asjad veel töötasid; kui sa ei tea, proovi mõlemat.)
2. systemd-boot korral vali _Tiny Omarchy_. Limine korral vajuta Omarchy kirje peal `e` ja lisa tuuma käsurea lõppu `omarchy.tiny`.
3. Logi sisse, ava terminal ja paranda see, mis on katki. Järgmine alglaadimine on taas täistöölaud.

Tinys püsimiseks, kuni sa teisiti ütled:

1. Ava Süsteemi menüü (`Super + Escape`), hoia `Ctrl` all ja _Taaskäivita_ muutub valikuks _Taaskäivita Tinysse_. Või käivita `omarchy system tiny on`.
2. Tagasitulekuks käivita `omarchy system tiny off`, mis taaskäivitab täistöölauale.

`omarchy system tiny status` ütleb sulle, kummas sa oled ja kumba järgmine alglaadimine tuleb.

Mõned asjad töötavad Tinys teisiti, sest osad, mis neid tavaliselt teevad, ei tööta:

- `Super + Ctrl + L` abil lukustamine, kaane sulgemine või peatamine logib su sisselogimiskuvale välja. Midagi ei lukustu, kui masin jõude seisab, kuid sülearvutil lülitub ekraan välja kümne minuti pärast ilma tippimise või kursori liigutamiseta (kerimine, klõpsamine või puudutamine üksi ei loe) ja suvaline klahv lülitab selle tagasi sisse. Videod ja mängud hoiavad selle sees.
- Teavitusi pole.
- Wi-Fi ja Bluetooth seadistatakse terminalist: Wi-Fi jaoks `nmtui` ja Bluetoothi sisselülitamiseks enne `omarchy bluetooth` kasutamist `omarchy bluetooth start`.
- Kõik, mis hüppaks üles parooliviibaga, vajab selle asemel terminalis `sudo` käsku.
- Teemasid muudetakse käsuga `omarchy theme set`.

## Klaviatuur ja ekraan

### Kõik mu Superi kiirklahvid lakkasid töötamast

Mõnedel ASUS ROG ja TUF sülearvutitel on `Fn + Super` kergesti märkamatu klahvikombinatsioon, mis lülitab püsivara Windowsi klahvi lukku (mõeldud mängimiseks, et sa kogemata mängust ei lahkuks). Miski ekraanil ei ütle sulle, et see juhtus. Kui lukk on peal, ei saada Super üldse midagi, nii et iga Superi kasutav Omarchy kiirklahv lihtsalt lakkab töötamast ja tundub, et Hyprland läks katki.

Vajuta üks kord `Fn + Super`, enne kui hakkad `~/.config/hypr/` kaustas kaevama, ja kui see Superit tagasi ei too, vajuta seda uuesti, et sa lukku peale ei jätaks. See ei ole Fn-lukk, mis muudab ainult seda, mida F-klahvide rida teeb.

### Mõned rakendused on mu ekraanil liiga suured või liiga väikesed

GTK ja X11 rakendused jagavad üht mõõtkava kõigi ekraanide peal. Kui ühendatud on mitu ekraani, võivad rakendused tihedamal ekraanil väikesed paista. Kui rakendused on ülemõõdulised, kontrolli `GDK_SCALE` ülekirjutust failis `~/.config/hypr/monitors.lua`. Vali ekraanipaneelil (`Super + Ctrl + D`) oma ekraanile mõõtkava ja taaskäivita mõjutatud rakendused. Vaata [monitorid](34-monitors.md#when-some-apps-come-out-oversized).

Spotify puhul saad kasutajaliidese kahandamiseks kasutada `Ctrl + Minus` (ja selle suuremaks tegemiseks `Ctrl + Plus`).

## Riistvara

### Kas kogu mu riistvara töötab?

Käivita terminalis `omarchy rollcall`. See kontrollib asju, mis kipuvad uuel või ebatavalisel riistvaral puudu olema, ja ütleb igaühe kohta läbi, läbi kukkunud või vahele jäetud koos põhjusega:

| Kontroll | Läbib, kui |
| --- | --- |
| `wifi` | Wi-Fi adapteril on draiver ja NetworkManager saab seda kasutada |
| `bluetooth` | Bluetoothi kontrolleril on draiver ja see on sisse lülitatud |
| `audio-output` | Kõlarid või kõrvaklapid jõuavad helisüsteemini |
| `audio-input` | Sisseehitatud mikrofon jõuab samuti (sülearvutid) |
| `panel` | Sisseehitatud ekraan on ühendatud (sülearvutid) |
| `backlight` | Sisseehitatud ekraani heledust saab seada (sülearvutid) |
| `touchpad` | Sisseehitatud puuteplaat tuvastatakse (sülearvutid) |
| `graphics` | Töölauda joonistab GPU, mitte CPU |
| `battery` | Aku laetust ja tervist saab lugeda |
| `services` | Ükski süsteemiteenus pole läbi kukkunud |

Riistvara, mida sinu masinal pole, jäetakse vahele, ja samuti raadio, mille sa ise välja lülitasid. Riistvara, mis on olemas ilma töötava draiverita, on läbikukkumine.

Nimeta kontrollid, et käitada ainult mõnda, näiteks `omarchy rollcall wifi bluetooth`. See ei muuda midagi ega vaja parooli.

Aruanne jätab välja kõik isikliku, nagu võrkude nimed, seerianumbrid ja sinu kasutajanime, nii et saad selle otse [GitHubi probleemipostitusse](https://github.com/omacom/omarchy/issues) või Discordi kanalisse #omarchy-help kleepida.

### Wi-Fi, Bluetooth, heli või puuteplaat lakkas äsja töötamast

Enne taaskäivitamist proovi rikkuvat osa omaette taaskäivitada. Omarchy menüüs (`Super + Space`) on jaotises _Värskenda > Riistvara_ valikud Wi-Fi, Bluetooth, Heli ja Puuteplaat ning ühe neist uuesti laadimine klaarib enamiku olukordadest „see töötas viis minutit tagasi“: Bluetoothi peakomplekt, mis ei ühendu uuesti, puuteplaat, mis läks pärast peatamist surnuks, heli, mis kadus, kui ühendasid monitori lahti.

### Mu väliskõlarid ei mängi

Tõenäoliselt sellepärast, et neid pole seatud peamiseks väljundiks. Klõpsa ülemise riba paremal küljel kõlariikoonil ja see avab helitugevuse paneeli, kus saad valida väljundseadme (ja miksida ka rakendusepõhiseid helitugevusi).

### Mu sülearvuti kõlarid kõlavad valesti

Mõnedel sülearvutitel rakendab Omarchy automaatselt kõlarite häälestuse, mis korrigeerib sisseehitatud kõlarite sageduskarakteristikut. `omarchy audio tuning status` ütleb sulle, kas sinu masinal on üks aktiivne, ja `omarchy audio tuning off` lülitab selle välja, kui eelistad kõlareid toorelt kuulata.

### Peatamine või talveuni ei tööta usaldusväärselt

Kogu riistvara ei maga hästi. Saad peatamise peita käsuga `omarchy toggle suspend` ja talveune eemaldada käsuga `omarchy hibernation remove`. Vaata [toide, uni ja talveuni](37-system-sleep.md).

### Mu Intel Maci kaamera ei ilmu nähtavale

Selle püsivara laaditakse alla, kui Mac on olnud võrgus. Vaata [FaceTime HD kaamerat](05-mac-support.md#the-facetime-hd-camera).

## Rakendused

### SSH-agendi või CLI jaoks mõeldud 1Passwordi autoriseerimisviibad ei ilmu

Sellel on kaks võimalikku põhjust:

1. Riistvarakiirendus on välja lülitatud. Et rikkalik heakskiiduviip ilmuks, peab 1Passwordis olema sisse lülitatud _Seaded > Täpsemad > Kasuta riistvarakiirendust_. See vajab toimima hakkamiseks taaskäivitamist.
2. Sa pole pärast käivitumist 1Passwordi käivitanud. Käivita see ja viibad ilmuvad.

![1Passwordi täpsemad seaded, kus valik Kasuta riistvarakiirendust on tähistatud](images/troubleshooting-1password.webp)
