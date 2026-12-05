# KKK

Lühikesed vastused küsimustele, mida inimesed esimestel nädalatel küsivad, koos lingiga peatükile, kus on kogu lugu. Kui midagi on pigem katki kui teadmata, vaata [Tõrkeotsing](50-troubleshooting.md).

## Esimene päev

### Kuidas ma avan menüü või käivitan rakenduse?

Vajuta `Super + Space`. See avab Omarchy menüü, mis on ühtlasi rakenduste käivitaja: hakka lihtsalt rakenduse nime tippima ja vajuta `Enter`. `Super + Alt + Space` näitab kõiki rakendusi ruudustikuna. Vaata [aknad ja tööruumid](08-navigation.md).

### Kuidas ma sulgen akna?

`Super + W`. Liigutamise, suuruse muutmise ja kõige muu kohta vaata [aknad ja tööruumid](08-navigation.md).

### Kuidas ma näen kõiki kiirklahve?

`Super + K` näitab kõiki peamisi ekraanil. Täielikku ülevaadet vaata [kiirklahvid](10-hotkeys.md).

### Kuidas ma installin rakenduse?

Vali Omarchy menüüs _Install > Package_ ja tipi selle nimi. Kui seda seal ei ole, proovi _Install > AUR_. Vaata [tarkvara installimine ja eemaldamine](17-other-packages.md).

### Kuidas ma saan kogu lisatarkvarast lahti?

Kui sa ei taha programme nagu Obsidian või LibreOffice või muud eelinstallitud kraami, saad neist väga lihtsalt lahti:

- **Üks pakett korraga:** käivita _Remove > Package_, et näha iga installitud paketti. Vali iga pakett, mille soovid eemaldada, klahviga `Tab`, seejärel eemalda kõik valitud klahviga `Return`.
- **Veebirakendused:** kasuta _Remove > Web App_, et eemaldada ükskõik milline eelinstallitud veebirakendus, mida sa ei taha.
- **Kõik korraga:** käivita _Remove > Preinstalls_, et pühkida kõik eelinstallitud lisad (veebirakendused, TUI-d ja valikulised rakendused) ühe korraga välja. Kiirklahvid, mis neid käivitasid, kaovad koos nendega, nii et sulle jääb puhas leht seoseid, mille saad täita enda omadega jaotises _Setup > Keyboard > Keybindings_.

### Kuidas ma võtan tagasi uuenduse, mis läks valesti?

Käivita uuesti hetktõmmiselt, mille Omarchy enne uuendust tegi. Vaata [süsteemi hetktõmmised](48-system-snapshots.md).

### Kuidas ma muudan oma parooli?

_Update > Password_ Omarchy menüüs muudab koos sinu sisselogimisparooli ja ketta parooli. Vaata [turvalisus](49-security.md#changing-your-passwords).

### Kuidas ma käitan Omarchyt Windowsi kõrval?

Vaata [kahesüsteemne käivitus koos Windowsiga](04-dual-boot-install.md). Et käitada Windowsi hoopis Omarchy sees, vaata [Windows VM](24-windows-vm.md).

## Klaviatuur, kell ja piirkond

### Kuidas ma vahetan klaviatuuripaigutuste vahel?

Vali soovitud paigutused Omarchy menüüs jaotises _Setup > Keyboard > Keyboard Inputs_, seejärel vajuta nende vahel liikumiseks `Super + I` ja tagasi minemiseks `Super + Shift + I`. Ülemine riba näitab sinu praegust paigutust, kui sul on neid rohkem kui üks, ja sa saad vahetamiseks ka sellel klõpsata. Vaata [Klaviatuur, hiir, puuteplaat](35-keyboard-mouse-trackpad.md).

### Kuidas ma muudan kella vormingu 12-tunniseks?

Paremklõpsa ülemisel ribal kellal, et liikuda läbi levinumate vormingute, sealhulgas 12-tunniste. Vormingu saad määrata ka otse:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

See kuvab pühapäev 10:55 AM.

### Kuidas ma muudan oma ajavööndit?

Käivita Omarchy menüüs _Setup > Region > Timezone_ ja vali loendist. Kui ajavöönd on õige, aga kell ise on paigast ära triivinud, taaskäivitab _Update > Time_ sinu eest ajasünkroonimise.

## Võrk ja kettad

### Kuidas ma muudan oma DNS-i, jagan oma Wi-Fi-t või kontrollin ühenduse kiirust?

DNS on jaotises _Setup > Network > DNS_, _Setup > Network > QR Code_ näitab koodi, mida telefon saab Wi-Fi-ga liitumiseks skannida, ja _Trigger > Speed Test > Network Speed Test_ mõõdab sinu ühendust. Vaata [võrk](36-networking.md).

### Kuidas ma kontrollin, kui kiire mu ketas on?

_Trigger > Speed Test > Disk Speed Test_ mõõdab sinu ketta reaalajas lugemis- ja kirjutamiskiirust või terminalist `omarchy disk speedtest`.

## Printerid ja ekraanid

### Kuidas ma lisan printeri?

Printimine on seadistatud ja töötab kohe karbist võttes, aga võrgus olevad printerid ei ilmu iseenesest, nii et igaühe lisad sa ise:

1. Ava rakenduste ruudustikust (`Super + Alt + Space`) _Print Settings_.
2. Vali _Add_ ja anna sellele hetk otsimiseks. USB kaudu ühendatud printer ja enamik võrguprintereid leitakse sinu eest üles.
3. Kui sinu oma loendis ei ole, vali _Network Printer > Internet Printing Protocol (ipp)_ ja sisesta selle aadress. Printeri enda ekraan või selle veebileht ütleb sulle, mis see on, tavaliselt midagi sellist nagu `192.168.1.50` järjekorraga `ipp/print`.
4. Vali _Forward_ ja vali draiver. Kaasaegne printer töötab kõige paremini draiverivabal profiilil _IPP Everywhere_ ja vanem tahab mudeli enda draiverit.

Paremklõpsa printeril ja vali _Set as Default_, et valida, kumma poole sinu rakendused esimesena pöörduvad, ning _Properties_, et määrata paberi suurus, kahepoolne printimine ja kvaliteet.

PDF-faili printimine töötab ilma ühegi printerita.

### Kuidas ma saan Apple Studio Display kõlarid + veebikaamera tööle?

Arvaksid, et kõik peaks toimima lihtsalt USB-C ühendamisega, aga kahjuks nii ei ole. Lahendus, mille mina olen leidnud selle usaldusväärseks tööle saamiseks, on kasutada [the WJESOG DisplayPort + USB-A => USB-C cable](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Siis töötavad kõlarid ja veebikaamera nagu võluväel.

Apple ekraanide (nii Studio kui ka XDR) heleduse juhtimine on sisse ehitatud tavalistele klaviatuuri heledusklahvidele. Vaata [monitorid](34-monitors.md#apple-displays).

## Failid

### Kuidas ma muudan, kuhu ekraanipildid või ekraanisalvestised salvestatakse?

Salvestatud ekraanipildid lähevad vaikimisi kausta `~/Pictures/Screenshots`. Teise kataloogi kasutamiseks lisa see faili `~/.config/uwsm/env.d/` alla (näiteks `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Sama saad teha ekraanisalvestiste puhul, kasutades `OMARCHY_SCREENRECORD_DIR`.

Omasnap, ekraanipiltide tööriist, loob oma ekraanipiltide kataloogi automaatselt. Loo ekraanisalvestiste kataloog ise, seejärel taaskäivita Omarchy, et kumbki muudatus jõustuks.
