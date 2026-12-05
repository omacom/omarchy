# Veaotsing

### Rikkusin värskendusega oma süsteemi ära!

Kõigepealt proovi [oma süsteem tagasi pöörata](47-system-snapshots.md) versiooni juurde, mis oli enne hiljutist värskendust. Kui see ei toimi, kasuta `omarchy-debug`, et oma probleemiga Discordi kanalis #omarchy-help abi küsida. Ja kui kõik muu ebaõnnestub, saad vaikekonfiguratsioonid ja -paketid uuesti installida käsuga `omarchy-reinstall`.

### Miks on mõned rakendused minu ekraanil nii suured?

Omarchy eeldab GTK- ja X11-rakenduste jaoks 2x kõrge eraldusvõimega ekraani, seega seab see `GDK_SCALE` väärtuseks 2, kuni valid kuvapaneelil (`Super + Ctrl + D`) skaala. Kui kasutad 1x ekraani ja GTK- või X11-rakendused tulevad välja liiga suurena, vali selle jaoks kuvapaneelil 1x või lisa `hl.env("GDK_SCALE", "1")` faili `~/.config/hypr/monitors.lua` (ja seejärel taaskäivita iga rakendus, mis on liiga suur). Vaata [ekraanide juhendit](33-monitors.md).

Spotify puhul saad kasutajaliidese vähendamiseks kasutada `Ctrl + Minus` (ja suuremaks tegemiseks `Ctrl + Plus`).

### Miks lakkasid kõik minu Super-klahvikombinatsioonid töötamast?

Mõnel ASUS ROG ja TUF sülearvutil on `Fn + Super` kergesti märkamatu klahvikombinatsioon, mis lülitab sisse või välja püsivara Windowsi klahvi lukustuse (mõeldud mängimiseks, et sa kogemata mängust ei lahkuks). Miski ekraanil ei anna sulle teada, et see juhtus. Kui lukustus on sees, ei saada Super üldse midagi — nii et iga Omarchy kombinatsioon, mis kasutab Superit, lihtsalt lakkab töötamast ja tundub, nagu oleks Hyprland katki läinud.

Vajuta üks kord `Fn + Super`, enne kui hakkad `~/.config/hypr/` all tuhnima, ja kui see Superit tagasi ei too, vajuta seda uuesti, et sa lukustust sisse ei jätaks. See ei ole Fn-lukk, mis muudab ainult seda, mida F-klahvide rida teeb.

### Minu Wi-Fi, Bluetooth, heli või puuteplaat lakkas äsja töötamast

Enne taaskäivitamist proovi häiriv alamsüsteem eraldi taaskäivitada. Omarchy menüü jaotises _Värskendus > Riistvara_ on Wi-Fi, Bluetooth, Heli ja Puuteplaat ning ühe neist uuesti laadimine lahendab enamiku „see töötas viis minutit tagasi“ olukordadest — Bluetoothi peakomplekt, mis ei taha uuesti ühenduda, puuteplaat, mis pärast unerežiimi suri, heli, mis kadus, kui ühendasid ekraani lahti.

### Miks minu välised kõlarid ei mängi?

Tõenäoliselt sellepärast, et need ei ole määratud peamiseks väljundiks. Klõpsa riba paremas servas kõlariikoonil ja see avab helitugevuse hüpikakna, kus saad valida väljundseadme (ja reguleerida ka iga rakenduse helitugevust eraldi).

### Minu sülearvuti kõlarid kõlavad imelikult

Mõnel sülearvutil rakendab Omarchy automaatselt kõlarite häälestuse, mis korrigeerib sisseehitatud kõlarite sageduskarakteristikut. `omarchy audio tuning status` ütleb sulle, kas mõni häälestus on sinu masinal aktiivne, ja `omarchy audio tuning off` lülitab selle välja, kui eelistad kõlareid kuulda töötlemata kujul.

### Miks ma ei saa oma parooliga sisse logida ega sudo-t kasutada?

Tõenäoliselt sisestasid selle kümme korda valesti ja sind lukustati välja. Lukustus kaob iseenesest kahe minuti pärast. Kui sa ei taha oodata ja see juhtub lukustuskuval, saad vajutada `CTRL + ALT + F2`, et käivitada uus TTY, kus saad root-kasutajana sisse logida, seejärel käivita `faillock --reset --user [your-username]`. See nullib lukustuse ja võid jätkata.

### Minu parool võetakse vastu, aga ma jõuan tagasi sisselogimisekraanile

Katkine seansi keskkonnafail võib takistada töölaua käivitumist isegi siis, kui parool on õige. Seda tasub eriti kontrollida pärast `~/.config/uwsm/env.d/` redigeerimist.

Vajuta `Ctrl + Alt + F2`, logi sisse oma tavalise kasutajanime ja parooliga ning vaata praeguse käivituse kasutaja logi:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Otsi viga, mis nimetab üht sinu keskkonnafailidest, näiteks `bad substitution`, vahetult enne teadet, et env väljundi märki ei leitud. Liiguta see fail `env.d` seest välja, enne kui proovid uuesti sisse logida. Näiteks kui viga nimetab faili `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM jätab süntaksiveaga faili vahele, kuid saatuslik viga, mis ilmneb alles faili käivitamisel, nagu `bad substitution`, võib ikkagi takistada töölaua käivitumist. Süsteemi hetktõmmise tagasipööramine ei paranda neid faile, sest `/home` ei pöörata tagasi.

Kui saad sisse logida, paranda salvestatud koopia enne selle tagasi liigutamist ära. `sh -n` püüab süntaksivead kinni faili käivitamata, kuid ei suuda tabada iga viga, mis tekib selle sisselugemisel. Hoia muudatusi testides töötav terminal avatuna.

### Miks minu 1Passwordi autoriseerimisviibad 1Password SSH Agent / CLI jaoks ei ilmu?

See võib juhtuda kahel põhjusel:

Selleks, et rikkalik heakskiiduviip ilmuks, peab Seaded > Täpsemad > Kasuta riistvaralist kiirendust olema sisse lülitatud. _Märkus: see hakkab toimima alles pärast taaskäivitamist._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Või kui sa ei ole pärast käivitamist 1Passwordi kordagi avanud, siis viipa ei ilmu.
