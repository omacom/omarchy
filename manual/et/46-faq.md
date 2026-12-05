# KKK

### Kuidas ma klaviatuuripaigutuste vahel vahetan?

Vali soovitud paigutused Omarchy menüüs jaotisest _Setup > Keyboard > Keyboard Inputs_, seejärel vajuta nende vahel liikumiseks `Super + I` ja tagasi minemiseks `Super + Shift + I`. Kui paigutusi on rohkem kui üks, näitab riba praegust paigutust ja sa saad vahetada ka sellel klõpsates. Lisateavet leiad jaotisest [Klaviatuur, hiir ja puuteplaat](34-keyboard-mouse-trackpad.md).

### Kuidas ma muudan kella vormingu 12-tunniseks?

Paremklõpsa ribal kellal, et liikuda läbi levinud vormingute, sealhulgas 12-tunniste vormingute. Vormingu saad määrata ka otse:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

See kuvab kujul pühapäev 10:55 AM.

### Kuidas ma muudan oma ajavööndit?

Käivita Omarchy menüüs _Setup > Region > Timezone_ ja vali loendist. Kui ajavöönd on õige, kuid kell ise on paigast ära, taaskäivitab _Update > Time_ sinu eest ajasünkroonimise.

### Kuidas ma muudan oma DNS-i, jagan oma Wi-Fi-t või kontrollin ühenduse kiirust?

Need kõik asuvad jaotises [võrgundus](35-networking.md).

### Kuidas ma kontrollin, kui kiire mu ketas on?

_Trigger > Speed Test > Disk Speed Test_ mõõdab sinu ketta reaalajas lugemis- ja kirjutamiskiirust, või terminalis käsk `omarchy disk speedtest`.

### Kuidas ma printeri lisan?

Printimine on seadistatud ja töötab kohe karbist võttes ning iga printeri lisad ise rakenduste käivitajas (`Super + Alt + Space`) asuvast _Print Settings_ alt.

Vali _Add_ ja anna sellele otsimiseks hetk aega: USB kaudu ühendatud printer ja enamik võrguprintereid leitakse sinu eest. Kui sinu oma loendis ei ole, vali _Network Printer > Internet Printing Protocol (ipp)_ ja sisesta selle aadress — printeri enda ekraan või selle veebileht ütleb sulle, mis see on, tavaliselt midagi sellist nagu `192.168.1.50` koos järjekorraga `ipp/print`. _Forward_ pakub seejärel draiverit, kus kaasaegne printer töötab kõige paremini draiverivaba _IPP Everywhere_ profiiliga ja vanem tahab mudeli oma draiverit.

Paremklõpsa printeril ja vali _Set as Default_, et määrata, kumba sinu rakendused esimesena kasutavad, ning _Properties_, et määrata paberiformaat, kahepoolne printimine ja kvaliteet.

Automaatne tuvastamine, kus võrgus olevad printerid ilmuvad ilma lisamata, on ajutiselt välja lülitatud, kuni seda ümber tehakse, mistõttu on ülaltoodud esimene samm automaatse asemel sinu teha. PDF-faili printimine töötab ilma ühegi printerita.

### Kuidas ma muudan, kuhu ekraanipildid või ekraanisalvestused salvestatakse?

Salvestatud ekraanipildid lähevad vaikimisi kausta `~/Pictures/Screenshots`. Teise kausta kasutamiseks lisa see faili kaustas `~/.config/uwsm/env.d/` (näiteks `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Sama saad teha ekraanisalvestuste puhul, kasutades muutujat `OMARCHY_SCREENRECORD_DIR`.

Omasnap loob oma ekraanipiltide kausta automaatselt. Loo ekraanisalvestuste kaust ise, seejärel taaskäivita Omarchy, et kumbki keskkonnamuudatus jõustuks.

### Kuidas ma saan Apple Studio Display kõlarid + veebikaamera tööle?

Arvaksid, et kõik peaks töötama lihtsalt USB C ühendamisega, kuid kahjuks see nii ei ole. Lahendus, mille olen leidnud selle usaldusväärseks tööle saamiseks, on [WJESOG DisplayPort + USB-A => USB-C kaabli](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) kasutamine. Siis töötavad kõlarid ja veebikaamera nagu võluväel.

Pea meeles, et Omarchy's on Apple'i ekraanidele (nii Studio kui ka XDR) sisseehitatud heleduse reguleerimine tavaliste klaviatuuri heledusnuppude abil.

### Kuidas ma kogu lisatarkvarast lahti saan?

Kui sa ei taha selliseid programme nagu Obsidian või LibreOffice või muud eelinstallitud kraami, saad selle väga lihtsalt eemaldada.

Käivita _Remove > Package_, et näha kõiki installitud pakette. Seejärel saad tab-klahviga valida iga paketi, mille soovid eemaldada, ja return-klahviga alustada kõigi valitud pakettide eemaldamist.

Ja sa saad kasutada Omarchy menüüst valikut _Remove > Web App_, et eemaldada mis tahes eelinstallitud veebirakendused, mida sa ei taha.

Või käivita _Remove > Preinstalls_, et pühkida kõik eelinstallitud lisad — veebirakendused, TUI-d ja valikulised rakendused — ühe korraga minema. Neid käivitanud kiirklahvid kaovad koos nendega, nii et sulle jääb puhas leht sidumisi, mille saad täita enda omadega failis `~/.config/hypr/bindings.lua`.

---

Vigade ja katki läinud asjade kohta vaata [tõrkeotsingu jaotist](45-troubleshooting.md).
