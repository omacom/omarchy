# KKK

Lühikesed vastused küsimustele, mida inimesed esimestel nädalatel küsivad, koos lingiga peatükile, kus on kogu lugu. Kui midagi on pigem katki kui teadmata, vaata [tõrkeotsingut](50-troubleshooting.md).

## Esimene päev

### Kuidas avada menüü või käivitada rakendus?

Vajuta `Super + Space`. See avab Omarchy menüü, mis on ühtlasi rakenduste käivitaja: hakka rakenduse nime tippima ja vajuta `Enter`. `Super + Alt + Space` kuvab kõik rakendused ruudustikuna. Vaata [aknaid ja tööruume](08-navigation.md).

### Kuidas akent sulgeda?

`Super + W`. Teisaldamise, suuruse muutmise ja kõige muu kohta vaata [aknaid ja tööruume](08-navigation.md).

### Kuidas kõiki kiirklahve näha?

`Super + K` kuvab kõik peamised ekraanil. Täielikku ülevaadet vaata [kiirklahvidest](10-hotkeys.md).

### Kuidas rakendust installida?

Vali Omarchy menüüs _Installimine > Pakett_ ja tipi selle nimi. Kui seda seal pole, proovi _Installimine > AUR_. Vaata [tarkvara installimist ja eemaldamist](17-other-packages.md).

### Kuidas kogu lisatarkvarast lahti saada?

Kui sa ei taha programme nagu Obsidian või LibreOffice ega muud eelinstallitud kraami, saad selle väga lihtsalt eemaldada:

- **Üks pakett korraga:** käivita _Eemaldamine > Pakett_, et näha kõiki installitud pakette. Vali `Tab` abil kõik, mida soovid eemaldada, seejärel eemalda kõik valitud `Return` abil.
- **Veebirakendused:** kasuta _Eemaldamine > Veebirakendus_, et eemaldada eelinstallitud veebirakendused, mida sa ei taha.
- **Kõik korraga:** käivita _Eemaldamine > Eelinstallitud_, et pühkida kõik eelinstallitud lisad (veebirakendused, TUI-d ja valikulised rakendused) ühe korraga välja. Neid käivitanud kiirklahvid kaovad koos nendega, nii et sulle jääb puhas leht sidumisi, mida saad oma omadega täita jaotises _Seadistamine > Klaviatuur > Klahvisidumised_.

### Kuidas valesti läinud uuendust tagasi võtta?

Käivita uuesti hetktõmmiselt, mille Omarchy enne uuendust tegi. Vaata [süsteemi hetktõmmiseid](48-system-snapshots.md).

### Kuidas parooli muuta?

_Uuendamine > Parool_ Omarchy menüüs muudab korraga su sisselogimisparooli ja kettaparooli. Vaata [turvalisust](49-security.md#changing-your-passwords).

### Kuidas Omarchy't Windowsi kõrval käitada?

Vaata [Windowsiga topeltkäivitust](04-dual-boot-install.md). Et Windows hoopis Omarchy sees käitada, vaata [Windowsi VM-i](24-windows-vm.md).

## Klaviatuur, kell ja piirkond

### Kuidas klaviatuuripaigutuste vahel vahetada?

Vali Omarchy menüüs jaotises _Seadistamine > Klaviatuur > Paigutused_ soovitud paigutused, seejärel vajuta nende vahel liikumiseks `Super + I` ja tagasi liikumiseks `Super + Shift + I`. Ülemine riba kuvab su praegust paigutust, kui sul on neid rohkem kui üks, ja sa saad vahetamiseks ka sellel klõpsata. Vaata [klaviatuuri, hiirt ja puuteplaati](35-keyboard-mouse-trackpad.md).

### Kuidas muuta kella vorming 12-tunniseks?

Paremklõpsa ülemisel ribal kellal, et levinumate vormingute vahel liikuda, sealhulgas 12-tunniste vahel. Vormingu saad määrata ka otse:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

See kuvab pühapäev 10:55 AM.

### Kuidas ajavööndit muuta?

Käivita Omarchy menüüs _Seadistamine > Piirkond > Ajavöönd_ ja vali loendist. Reisides märkab Omarchy, et kohalik aeg on erinev, ja pakub vahetust. Kui ajavöönd on õige, aga kell ise on nihkunud, taaskäivitab _Uuendamine > Aeg_ sinu eest ajasünkroonimise.

## Võrk ja kettad

### Kuidas muuta DNS-i, jagada Wi-Fi-t või kontrollida ühenduse kiirust?

DNS on jaotises _Seadistamine > Võrk > DNS_, _Seadistamine > Võrk > QR Code_ kuvab koodi, mida telefon saab Wi-Fi-ga liitumiseks skannida, ja _Käivita > Kiirustest > Võrk_ mõõdab su ühendust. Vaata [võrku](36-networking.md).

### Kuidas kontrollida, kui kiire mu ketas on?

_Käivita > Kiirustest > Ketas_ mõõdab su ketta reaalajas lugemis- ja kirjutamiskiirust või terminalist `omarchy disk speedtest`.

## Printerid ja kuvarid

### Kuidas printerit lisada?

Printimine on seadistatud ja töötab kohe karbist võttes, aga võrgus olevad printerid ei ilmu iseenesest, nii et lisad igaühe ise:

1. Ava rakenduste ruudustikust (`Super + Alt + Space`) _Prindiseaded_.
2. Vali _Lisa_ ja anna sellele hetk otsimiseks. USB kaudu ühendatud printer ja enamik võrguprintereid leitakse sinu eest.
3. Kui sinu oma loendis pole, vali _Võrguprinter > Internet Printing Protocol (ipp)_ ja sisesta selle aadress. Printeri enda ekraan või selle veebileht ütleb sulle, mis see on, tavaliselt midagi nagu `192.168.1.50`, mille järjekord on `ipp/print`.
4. Vali _Edasi_ ja vali draiver. Kaasaegne printer töötab kõige paremini draiverivaba _IPP Everywhere_ profiiliga ja vanem tahab mudeli enda draiverit.

Paremklõpsa printeril ja vali _Määra vaikeprinteriks_, et valida, kumma poole su rakendused esimesena pöörduvad, ja _Atribuudid_, et määrata paberiformaat, kahepoolne printimine ja kvaliteet.

PDF-faili printimine töötab ilma ühegi printerita.

### Kuidas panna Apple Studio Display kõlarid ja veebikaamera tööle?

Arvaksid, et kõik peaks töötama lihtsalt USB-C ühendades, aga kahjuks nii see pole. Lahendus, mille olen leidnud selle usaldusväärseks toimimiseks, on [WJESOG DisplayPort + USB-A => USB-C kaabli](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) kasutamine. Siis töötavad kõlarid ja veebikaamera suurepäraselt.

Apple kuvarite (nii Studio kui ka XDR) heleduse reguleerimine on sisse ehitatud tavalistele klaviatuuri heledusklahvidele. Vaata [kuvareid](34-monitors.md#apple-displays).

## Failid

### Kuidas muuta, kuhu ekraanipildid või ekraanisalvestised salvestatakse?

Salvestatud ekraanipildid lähevad vaikimisi kausta `~/Pictures/Screenshots`. Teise kataloogi kasutamiseks lisa see faili kaustas `~/.config/uwsm/env.d/` (näiteks `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Sama saad teha ekraanisalvestiste puhul, kasutades muutujat `OMARCHY_SCREENRECORD_DIR`.

Omasnap, ekraanipiltide tööriist, loob oma ekraanipiltide kataloogi automaatselt. Loo ekraanisalvestiste kataloog ise, seejärel taaskäivita Omarchy, et kumbki muudatus jõustuks.
