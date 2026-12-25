# KKK

Lühikesed vastused küsimustele, mida inimesed esimestel nädalatel küsivad, ja link peatükile, kus on kogu lugu. Kui miski on katki, mitte lihtsalt teadmata, vaata [Tõrkeotsing](50-troubleshooting.md).

## Esimene päev

### Kuidas ma avan menüü või käivitan rakenduse?

Vajuta `Super + Space`. See avab Omarchy menüü, mis on ühtlasi rakenduste käivitaja: hakka rakenduse nime tippima ja vajuta `Enter`. `Super + Alt + Space` näitab kõiki rakendusi ruudustikuna. Vaata [aknad ja tööruumid](08-navigation.md).

### Kuidas ma sulgen akna?

`Super + W`. Liigutamise, suuruse muutmise ja ülejäänu kohta vaata [aknad ja tööruumid](08-navigation.md).

### Kuidas ma näen kõiki kiirklahve?

`Super + K` näitab ekraanil kõiki peamisi kiirklahve. Täielikku ülevaadet vaata [kiirklahvid](10-hotkeys.md).

### Kuidas ma installin rakenduse?

Vali Omarchy menüüs _Install > Package_ ja tipi selle nimi. Kui seda seal pole, proovi _Install > AUR_. Vaata [tarkvara installimine ja eemaldamine](17-other-packages.md).

### Kuidas ma saan lahti kogu lisatarkvarast?

Kui sa ei taha selliseid programme nagu Obsidian või LibreOffice ega muud eelinstallitud kraami, saad selle väga lihtsalt eemaldada:

- **Üks pakett korraga:** käivita _Remove > Package_, et näha kõiki installitud pakette. Vali `Tab` abil ükskõik milline, mille soovid eemaldada, ja seejärel eemalda `Return` abil kõik, mille oled valinud.
- **Veebirakendused:** kasuta _Remove > Web App_, et eemaldada ükskõik milline eelinstallitud veebirakendus, mida sa ei taha.
- **Kõik korraga:** käivita _Remove > Preinstalls_, et pühkida kõik eelinstallitud lisad (veebirakendused, TUI-d ja valikulised rakendused) ühe korraga välja. Neid käivitanud kiirklahvid kaovad koos nendega, nii et sulle jääb puhas leht seoseid, mille saad _Setup > Keyboard > Keybindings_ all enda omadega täita.

### Kuidas ma võtan tagasi uuenduse, mis läks valesti?

Käivita uuesti hetktõmmiselt, mille Omarchy tegi enne uuendust. Vaata [süsteemi hetktõmmised](48-system-snapshots.md).

### Kuidas ma muudan oma parooli?

Omarchy menüüs muudab _Update > Password_ koos sinu sisselogimisparooli ja ketta parooli. Vaata [turvalisus](49-security.md#changing-your-passwords).

### Kuidas ma käitan Omarchy't Windowsi kõrval?

Vaata [kaaskäivitus koos Windowsiga](04-dual-boot-install.md). Selle asemel, et käitada Windowsi Omarchy sees, vaata [Windows VM](24-windows-vm.md).

## Klaviatuur, kell ja piirkond

### Kuidas ma vahetan klaviatuuripaigutusi?

Vali Omarchy menüüs _Setup > Keyboard > Layouts_ all soovitud paigutused, seejärel vajuta nende sirvimiseks `Super + I` ja tagasi liikumiseks `Super + Shift + I`. Ülemine riba näitab sinu praegust paigutust, kui sul on neid rohkem kui üks, ja vahetamiseks saad sellel ka klõpsata. Vaata [Klaviatuur, hiir, puuteplaat](35-keyboard-mouse-trackpad.md).

### Kuidas ma muudan kella vormingu 12-tunniseks?

Paremklõpsa ülemisel ribal kella, et sirvida tavalisi vorminguid, sealhulgas 12-tunniseid. Vormingu saad määrata ka otse:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

See kuvab pühapäev 10:55 AM.

### Kuidas ma muudan oma ajavööndit?

Käivita Omarchy menüüs _Setup > Region > Timezone_ ja vali loendist. Kui ajavöönd on õige, kuid kell ise on nihkesse läinud, taaskäivitab _Update > Time_ sinu eest aja sünkroonimise.

## Võrk ja kettad

### Kuidas ma muudan oma DNS-i, jagan oma Wi-Fi-t või kontrollin oma ühenduse kiirust?

DNS on _Setup > Network > DNS_ all, _Setup > Network > QR Code_ näitab koodi, mida telefon saab sinu Wi-Fi-ga liitumiseks skannida, ja _Trigger > Speed Test > Network_ mõõdab sinu ühendust. Vaata [võrgundus](36-networking.md).

### Kuidas ma kontrollin, kui kiire mu ketas on?

_Trigger > Speed Test > Disk_ mõõdab sinu kettal reaalajas lugemis- ja kirjutamiskiirust või terminalist `omarchy disk speedtest`.

## Printerid ja ekraanid

### Kuidas ma lisan printeri?

Printimine on seadistatud ja töötab kohe karbist võttes, kuid võrgus olevad printerid ei ilmu iseenesest, nii et iga printeri lisad sa ise:

1. Ava rakenduste ruudustikust (`Super + Alt + Space`) _Print Settings_.
2. Vali _Add_ ja anna sellele otsimiseks hetk aega. USB kaudu ühendatud printer ja enamik võrguprintereid leitakse sinu eest üles.
3. Kui sinu oma loendis pole, vali _Network Printer > Internet Printing Protocol (ipp)_ ja sisesta selle aadress. Printeri enda ekraan või selle veebileht ütleb sulle, mis see on, tavaliselt midagi sellist nagu `192.168.1.50` järjekorraga `ipp/print`.
4. Vali _Forward_ ja vali draiver. Kaasaegne printer töötab kõige paremini draiverivaba _IPP Everywhere_ profiiliga ja vanem tahab mudeli enda draiverit.

Paremklõpsa printeril ja vali _Set as Default_, et määrata, kumma poole sinu rakendused esimesena pöörduvad, ja _Properties_, et määrata paberi suurus, kahepoolne printimine ja kvaliteet.

PDF-faili printimine töötab ilma ühegi printerita.

### Kuidas ma saan Apple Studio Display kõlarid + veebikaamera tööle?

Arvaksid, et kõik peaks töötama lihtsalt USB-C ühendamisega, kuid kahjuks pole see nii. Lahendus, mille olen leidnud, et see usaldusväärselt tööle saada, on kasutada [WJESOG DisplayPort + USB-A => USB-C kaablit](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Siis töötavad kõlarid ja veebikaamera nagu võluväel.

Apple ekraanide (nii Studio kui ka XDR) heleduse reguleerimine on sisse ehitatud tavalistele klaviatuuri heledusklahvidele. Vaata [monitorid](34-monitors.md#apple-displays).

## Failid

### Kuidas ma muudan, kuhu ekraanipildid või ekraanisalvestused salvestatakse?

Salvestatud ekraanipildid lähevad vaikimisi `~/Pictures/Screenshots`. Teise kataloogi kasutamiseks lisa see faili, mis asub `~/.config/uwsm/env.d/` all (nagu `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Sama saad teha ekraanisalvestuste jaoks, kasutades `OMARCHY_SCREENRECORD_DIR`.

Omasnap, ekraanipiltide tööriist, loob oma ekraanipiltide kataloogi automaatselt. Ekraanisalvestuste kataloogi loo ise ja seejärel taaskäivita Omarchy, et kumbki muudatus jõustuks.
