# Tõrkeotsing

See peatükk on selleks ajaks, kui midagi on katki. Leia altpoolt oma sümptom. „Kuidas teha...“ küsimuste korral vaata [KKK-d](51-faq.md).

Kui sinu probleemi siin pole, käivita terminalis `omarchy debug`. Vali _Upload log_ ja jaga linki #omarchy-help kanalis [Discordis](https://omarchy.org/discord). Kui oled võrguühenduseta, vali _Save in current directory_ ja jaga logi, kui oled taas võrgus.

## Paigaldamine ja käivitamine

### USB-mälupulk ei käivitu

Lülita enne mälupulgalt käivitamist oma UEFI seadetes (püsivara seadistuskuva, mida nimetatakse ka BIOS-iks) **Secure Boot** välja, kuid jäta **TPM 2.0** sisse lülitatuks. Paigaldaja ei saa käivituda, kui Secure Boot on sees. Kui Omarchy on paigaldatud, [seadistad Secure Booti](49-security.md#secure-boot) uuesti. Vaata [Omarchy paigaldamist](02-getting-started.md).

### Ma ei saa käivitamisel ketta parooli sisestada

Tõenäoliselt kasutad Bluetooth-klaviatuuri. Ketta parooli ei saa käivitamisel sellelt sisestada, nagu sa ei saa Bluetooth-klaviatuuri kasutada ka PC BIOS-i sisenemiseks. Kasuta juhtmega või 2.4GHz dongliga klaviatuuri. Vaata [Omarchy paigaldamist](02-getting-started.md).

### Windows on käivitusmenüüst kadunud

Käivita `omarchy boot backend`, et näha, milline alglaadur sul on. Kui sul on `systemd-boot`, hoia menüü kuvamiseks arvuti käivitumise ajal `Space` all ja kui Windowsit loendis pole, vali selle asemel oma arvuti enda käivitusmenüüst Windows Boot Manager. Kui sul on `limine`, käivita Windowsi lisamiseks `limine-scan`. Vaata [topeltkäivitust](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows küsib BitLockeri taastevõtit

See juhtub siis, kui BitLockeriga Windows käivitatakse Omarchy käivitusmenüüst. Käivita see selle asemel oma arvuti enda käivitusmenüüst. Vaata [topeltkäivitust](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Booti seadistamine ebaõnnestub või annab veateate

Vaata [Secure Booti tõrkeotsingu tabelit](49-security.md#troubleshooting).

## Uuendused

### Uuendus rikkus mu süsteemi

Mine tagasi vahetult enne uuendust tehtud hetktõmmisele: vaata [süsteemi hetktõmmiseid](48-system-snapshots.md). Kui see seda ei paranda, käivita `omarchy debug`, vali _Upload log_ ja jaga linki #omarchy-help kanalis [Discordis](https://omarchy.org/discord). Viimase abinõuna taastab `omarchy reinstall` kõik vaikepaketid ja vaikeseadistused ning kirjutab sinu enda seadistusmuudatused üle. Vaata [vaikeseadete taastamist](44-dotfiles.md#resetting-to-the-defaults).

## Sisselogimine

### Minu parool lükatakse sisselogimisel või sudo puhul tagasi

Tõenäoliselt kirjutasid selle kümme korda valesti ja sind lukustati välja. Lukustus kaob iseenesest kahe minuti pärast.

Kui sul on teine administraatorikonto, vajuta tekstikonsoolil sellele sisselogimiseks `Ctrl + Alt + F2` ja käivita `sudo faillock --reset --user <your-username>`. Vastasel juhul oota enne uuesti proovimist, kuni lukustus kaob.

### Minu parool võetakse vastu, kuid naasen sisselogimiskuvale

Katkine seansi keskkonnafail võib takistada töölaua käivitumist isegi siis, kui sinu parool on õige. Seda tasub eriti kontrollida pärast `~/.config/uwsm/env.d/` redigeerimist.

Vajuta `Ctrl + Alt + F2`, logi sisse oma tavalise kasutajanime ja parooliga ning vaata praeguse käivituse kasutajapäevikut:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Otsi viga, mis nimetab ühte sinu keskkonnafailidest, näiteks `bad substitution`, vahetult enne sõnumit, et env-väljundi märki ei leitud. Teisalda see fail enne uuesti sisselogimise proovimist `env.d` seest välja. Näiteks kui viga nimetab faili `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, seansihaldur, mis käivitab töölaua, jätab süntaksiveaga faili vahele, kuid saatuslik viga, mis ilmneb alles faili töötamise ajal, näiteks `bad substitution`, võib siiski takistada töölaua käivitumist. Süsteemi hetktõmmise tagasivõtmine ei paranda neid faile, sest `/home` ei võeta tagasi.

Kui saad sisse logida, paranda salvestatud koopia enne, kui selle tagasi teisaldad. `sh -n` püüab süntaksivead faili käivitamata, kuid ei suuda tabada iga viga, mis selle sisselaadimisel tekib. Hoia muudatuste testimise ajal töötav terminal avatuna.

### Töölaud ei käivitu või masinal on selleks liiga vähe mälu

Tiny on Omarchy, millest on eemaldatud kõik peale aknahalduri. Saad Hyprlandi oma kiirklahvide ja päris akendega, väikese olekuriba tööruumide, kella ja akuga ning väikese käivitaja, mille avad `Super + Space` abil ning mis avab rakendusi ja taaskäivitab või lülitab välja. Ülemine riba, paneelid, teavitused ja animatsioonid jäävad välja lülitatuks.

Seda tahaksid kahel juhul: teena tagasi sisse, kui täistöölaud üles ei tule, või masina käitamiseks, millel on väga vähe mälu (2 GB sülearvuti, Raspberry Pi) või mis peaks kogu oma mälu andma ühele tööle, näiteks kohalikule mudelile.

Üheks käivituseks sisenemiseks, kui töölaud on katki:

1. Too arvuti käivitumisel esile käivitusmenüü. systemd-boot puhul hoia `Space` all. Limine puhul vajuta selle ilmumisel suvalist klahvi. (`omarchy boot backend` ütles sulle, milline sul on, siis kui asjad veel töötasid; kui sa ei tea, proovi mõlemat.)
2. systemd-boot puhul vali _Tiny Omarchy_. Limine puhul vajuta Omarchy kirjel `e` ja lisa kerneli käsurea lõppu `omarchy.tiny`.
3. Logi sisse, ava terminal ja paranda ära, mis katki on. Järgmine käivitus on jälle täistöölaud.

Tiny-režiimi jäämiseks, kuni sa teisiti ütled:

1. Ava System-menüü (`Super + Escape`), hoia `Ctrl` all ja _Reboot_ muutub valikuks _Reboot into Tiny_. Või käivita `omarchy system tiny on`.
2. Tagasi tulemiseks käivita `omarchy system tiny off`, mis taaskäivitub täistöölauale.

`omarchy system tiny status` ütleb sulle, kummas sa oled ja kumba järgmine käivitus olema saab.

Mõned asjad toimivad Tiny-režiimis teisiti, sest neid tavaliselt tegevad osad ei tööta:

- `Super + Ctrl + L` abil lukustamine, kaane sulgemine või unerežiimi minek logib su sisselogimiskuvale välja. Miski ei lukustu, kui masin niisama seisab.
- Teavitusi pole.
- Wi-Fi ja Bluetooth seadistatakse terminalist: Wi-Fi jaoks `nmtui` ja Bluetoothi sisselülitamiseks enne `omarchy bluetooth` kasutamist `omarchy bluetooth start`.
- Kõik, mis tavaliselt parooli küsiks hüpikaknaga, vajab selle asemel terminalis `sudo` kasutamist.
- Teemasid vahetatakse käsuga `omarchy theme set`.

## Klaviatuur ja ekraan

### Kõik mu Super-kiirklahvid lakkasid töötamast

Mõnel ASUS ROG ja TUF sülearvutil on `Fn + Super` kergesti märkamatu klahvikombinatsioon, mis lülitab sisse-välja püsivara Windowsi klahvi lukku (mõeldud mängimiseks, et sa kogemata mängust ei lahkuks). Miski ekraanil ei ütle sulle, et see juhtus. Kui lukk on peal, ei saada Super üldse midagi, nii et iga Omarchy kiirklahv, mis kasutab Superit, lihtsalt lakkab töötamast ja tundub, et Hyprland läks katki.

Vajuta üks kord `Fn + Super`, enne kui hakkad `~/.config/hypr/` kaevama, ja kui see Superit tagasi ei too, vajuta seda uuesti, et sa lukku peale ei jätaks. See ei ole Fn-lukk, mis muudab ainult F-klahvide rea toimimist.

### Mõned rakendused on mu ekraanil tohutud

GTK ja X11 rakendused joonistatakse alguses 2x ekraani jaoks. Kui sul on 1x ekraan, vali sellele ekraanipaneelil (`Super + Ctrl + D`) 1x ja taaskäivita seejärel iga ülemäära suur rakendus. Vaata [monitore](34-monitors.md#when-some-apps-come-out-oversized).

Spotify puhul saad kasutajaliidese vähendamiseks kasutada `Ctrl + Minus` (ja suuremaks tegemiseks `Ctrl + Plus`).

## Riistvara

### Kas kogu mu riistvara töötab?

Käivita terminalis `omarchy rollcall`. See kontrollib asju, mis uuel või ebatavalisel riistvaral kipuvad puudu olema, ja ütleb igaühe kohta õnnestus, ebaõnnestus või jäi vahele koos põhjusega:

| Kontroll | Õnnestub, kui |
| --- | --- |
| `wifi` | Wi-Fi-adapteril on draiver ja NetworkManager saab seda kasutada |
| `bluetooth` | Bluetooth-kontrolleril on draiver ja see on sisse lülitatud |
| `audio-output` | Kõlarid või kõrvaklapid jõuavad helisüsteemi |
| `audio-input` | Sisseehitatud mikrofon samuti (sülearvutid) |
| `panel` | Sisseehitatud ekraan on ühendatud (sülearvutid) |
| `backlight` | Sisseehitatud ekraani heledust saab seadistada (sülearvutid) |
| `touchpad` | Sisseehitatud puuteplaat on tuvastatud (sülearvutid) |
| `graphics` | Töölauda joonistab GPU, mitte CPU |
| `battery` | Aku laetust ja seisundit saab lugeda |
| `services` | Ükski süsteemiteenus ei ole ebaõnnestunud |

Riistvara, mida sinu masinal pole, jäetakse vahele, samuti raadio, mille sa ise välja lülitasid. Riistvara, mis on olemas, kuid millel pole töötavat draiverit, on ebaõnnestumine.

Nimeta kontrollid, et käitada ainult mõnda, näiteks `omarchy rollcall wifi bluetooth`. See ei muuda midagi ega vaja parooli.

Aruanne jätab välja kõik isikliku, näiteks võrkude nimed, seerianumbrid ja sinu kasutajanime, nii et saad selle otse [GitHubi issue'sse](https://github.com/omacom/omarchy/issues) või Discordi #omarchy-help kanalisse kleepida.

### Wi-Fi, Bluetooth, heli või puuteplaat lakkas just töötamast

Enne taaskäivitamist proovi vigast osa eraldi taaskäivitada. Omarchy menüüs (`Super + Space`) olevas _Update > Hardware_ on Wi-Fi, Bluetooth, Audio ja Trackpad ning ühe neist uuesti laadimine lahendab enamiku „see töötas viis minutit tagasi“ olukordadest: Bluetoothi peakomplekt, mis ei ühendu uuesti, puuteplaat, mis pärast unerežiimi surnuks jäi, või heli, mis kadus, kui monitori lahti ühendasid.

### Minu välised kõlarid ei mängi

Tõenäoliselt seetõttu, et need pole seadistatud peamiseks väljundiks. Klõpsa ülemise riba paremas küljes kõlari ikooni ja see avab helitugevuse paneeli, kus saad valida väljundseadme (ja miksida ka rakenduste kaupa helitugevusi).

### Minu sülearvuti kõlarid kõlavad imelikult

Mõnel sülearvutil rakendab Omarchy automaatselt kõlarite häälestust, mis korrigeerib sisseehitatud kõlarite sagedusvastust. `omarchy audio tuning status` ütleb sulle, kas mõni on sinu masinal aktiivne, ja `omarchy audio tuning off` lülitab selle välja, kui eelistad kõlareid toorelt kuulata.

### Unerežiim või talveuni ei tööta usaldusväärselt

Kõik riistvara ei maga hästi. Saad unerežiimi peita käsuga `omarchy toggle suspend` ja talveune eemaldada käsuga `omarchy hibernation remove`. Vaata [toidet, und ja talveund](37-system-sleep.md).

### Minu Intel Maci kaamera ei ilmu

Selle püsivara laaditakse alla, kui Mac on korra võrgus olnud. Vaata [FaceTime HD kaamerat](05-mac-support.md#the-facetime-hd-camera).

## Rakendused

### 1Passwordi autoriseerimisviibad SSH-agendi või CLI jaoks ei ilmu

On kaks võimalikku põhjust:

1. Riistvarakiirendus on välja lülitatud. Et rikkalik kinnitusviip ilmuks, peab 1Passwordis olema sisse lülitatud _Settings > Advanced > Use Hardware Acceleration_. See hakkab tööle alles pärast taaskäivitamist.
2. Sa pole 1Passwordi pärast käivitamist käivitanud. Käivita see ja viibad ilmuvad.

![1Passwordi täpsemad seaded, kus Use Hardware Acceleration on linnukesega märgitud](images/troubleshooting-1password.webp)
