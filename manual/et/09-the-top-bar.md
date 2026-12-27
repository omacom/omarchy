# Ülemine riba

Ekraani ülaosas kulgev riba on ülemine riba. See näitab sinu tööruume, kella ning heli, võrgu, aku ja muu olekut, ning iga ikoon sellel avab paneeli, kus sa neid asju muudad. See on ainus töölaua osa, mis on alati ekraanil, seega tasub teada, mida kõik need väikesed märgid teevad.

Ülemine riba on osa Omarchy kestast, ühest programmist, mis joonistab ka menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Seepärast sobitub see kõigega muuga ideaalselt kokku ja seepärast avaneb paneel silmapilkselt, uut rakendust käivitamata.

## Mis seal vaikimisi on

Ülemisel ribal on kolm osa:

- **Vasakul:** Omarchy logo (mis avab Omarchy menüü) ja tööruumide näidikud.
- **Keskel:** oleku[näidikud](#indicators), kell, Elsewhen (maailmakell), ilm ja Omarchy värskenduse märk.
- **Paremal:** süsteemisalv (töötavate rakenduste ikoonid), klaviatuuripaigutus, agendid, bluetooth, heli, võrk, ekraan ja toide.

![Ülariba vasak pool: Omarchy logo ja tööruumide numbrid](images/top-bar-left.webp)
![Ülariba keskosa: olekunäidikud, kell, maailmakell ja ilm](images/top-bar-center.webp)

![Ülariba parem pool: salv, seejärel agendid, bluetooth, heli, ekraan, võrk ja toide](images/top-bar-right.webp)

Mõni neist ilmub ainult siis, kui tal on midagi öelda:

- Klaviatuuripaigutus ilmub ainult siis, kui sul on seadistatud rohkem kui üks paigutus või sisestusmeetod.
- Värskenduse märk ilmub ainult siis, kui Omarchy värskendus ootab.
- Paremal ilmub kaamera vidin, kuni veebikaamera on kasutusel, koos selle pildi gamma, kontrasti ja küllastusega.
- Paremal ilmub Shure MV7+ vidin, kuni see mikrofon on ühendatud.

## Klõpsamine

Peaaegu iga vidin teeb midagi vasaku, parema ja keskmise klõpsuga ning mitu reageerib kerimisele. See on osa, millest inimesed mööda vaatavad: parema ja keskmise nupu taga peitub palju head kraami.

| Vidin | Vasak klõps | Parem klõps | Keskmine klõps / kerimine |
| --- | --- | --- | --- |
| Menüü | Omarchy menüü | Uus terminal | — |
| Tööruumid | Fokuseeri see tööruum sellel kuvaril | — | Kerimine: järgmine/eelmine tööruum |
| Kell | Kalendri hüpikaken | Vaheta sildi vormingut | Keskmine: ajavööndi valija |
| Maailmakell | Maailmakella paneel | Värskenda | Keskmine: värskenda |
| Ilm | Ilmaprognoosi hüpikaken | Täielik ilm teavitusena | Keskmine: värskenda |
| Heli | Helipaneel | Vaigista | Keskmine: paneel · kerimine: helitugevus |
| Mikrofon | Vaigista mikrofon | — | Keskmine: helipaneel · kerimine: sisendi helitugevus |
| Võrk | Võrgupaneel | — | — |
| Bluetooth | Bluetoothi paneel | Lülita raadio sisse/välja | — |
| Ekraan | Ekraanipaneel | — | Kerimine: heledus |
| Toide | Toitepaneel | Lülita aku protsendi näit sisse/välja | — |
| Meedia | Esita/peata | Kaanepildi hüpikaken | Keskmine: järgmine · kerimine: eelmine/järgmine |
| Agendid | Agentide paneel | Käivita oma agent | Keskmine: värskenda kasutusandmeid |
| Salv | Hõlju sahtli näitamiseks | Parem klõps noolel haldamiseks | — |
| Omarchy värskendus | Käivita värskendus | — | — |

Kõik selles tabelis pole sinu ülemisel ribal kohe olemas. Meediavidin (mis parajasti mängib, koos keriva loo ja esitajaga) ja mikrofonividin on mõlemad sisse ehitatud, kuid vaikimisi välja lülitatud. Lisa need, kui soovid, nagu on kirjeldatud jaotises [riba ümberkorraldamine](#rearranging-the-bar).

## Paneelid

Ülemisel ribal ikoonil klõpsamine avab paneeli, mis on korralik hüpikaken liugurite, loendite ja klaviatuuriga navigeerimisega, mitte kohtspikker. Igal neist on ka kiirklahv, nii et sa ei pea kunagi 16-pikslise märgi pihta sihtima:

| Kiirklahv | Paneel |
| --- | --- |
| `Super + Ctrl + A` | Heli |
| `Super + Ctrl + N` | Võrk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Ekraan |
| `Super + Ctrl + P` | Toide |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Maailmakell |
| `Super + Ctrl + X` | Agendid |
| `Super + Ctrl + 1-9` | Lülita parema osa n-ndat paneeli |

Bluetooth, Heli, Ekraan ja Toide on ka Omarchy menüüs jaotuses _Setup > Hardware_ ning Wi-Fi jaotuses _Setup > Network_, igaüks nii kaua, kuni selle ikoon on ribal.

Paneelid pole näidikud. Need on kohad, kus sa asja päriselt teed:

- **Heli** sisaldab peamist helitugevuse liugurit, väljundseadme valijat ja rakendusepõhist mikserit, nii et saad selle ühe brauserikaardi vaiksemaks keerata kõike muud puudutamata.
- **Võrk** otsib Wi-Fi võrke, näitab signaali tugevust, loob ühenduse ja laseb sul DNS pakkuja valida.
- **Bluetooth** loetleb sinu seadmed koos ühendamise/lahutamise ja akutasemetega. Uue seadme sidumist käsitletakse jaotises [heli ja Bluetooth](#sound-and-bluetooth).
- **Toide** näitab sinu aku laetust, mahtuvust ja tervist ning seda, kui palju akut viimane unerežiim kasutas. See joonistab viimase 24 tunni akutaseme ja võrgutoitel oldud aja (hõlju tunni kohal, et näha, mida see kasutas) koos sinu ekraani seesoleku ajaga. See piirab ka laadimist aku säästmiseks (ühekordse 100%-ni täislaadimisega reisimise ajaks) ja vahetab toiteprofiile (see jätab aku ja AC jaoks eraldi valiku meelde).
- **Ekraan** näitab üht kuvarit korraga koos selle heleduse, teksti suuruse, skaala, eraldusvõime ja värskendussagedusega. Rohkem kui ühe ekraani korral näitab all olev kaart neid kõiki suhtelistes suurustes: lohista üks teise kõrvale nende paigutamiseks, tee ühel parem klõps selle pööramiseks või vaheta kogu seadistus režiimide Extend ja Mirror vahel. Vaata lisaks [kuvarid](34-monitors.md).
- **Kell** avab kuuvõrgustiku ISO nädalanumbrite ja kuude kaupa liikumisega.
- **Maailmakell** hoiab iga linna jaoks rida koos selle ilma ja sellega, kuidas selle päev kulgeb. Otsing leiab nii väikelinnu kui ka ajavööndeid, nii et Fort Lauderdale on Fort Lauderdale, mitte New York. Kui ülemine rida nimetab vale linna, klõpsa sellel ja ütle, kus sa oled. Vali koht teises ajavööndis ja süsteemikell liigub samuti sinna, mis on reisimisel käepärane. Hõlju linna kohal ja klõpsa inimese nuppu, et öelda, kes seal elab: lihtsad nimed või `@` GitHubi kasutajanimed, et nende näod kaasa tuua.

Iga paneel võtab vastu nii klaviatuuri kui ka hiirt: nooled liiguvad, `Return` aktiveerib, `Tab` liigub naaberpaneelile ja `Esc` sulgeb.

`Super + Ctrl + 1-9` loendab paneele paremas osas vasakult paremale, jättes salve vahele, kuna sellel pole oma paneeli. Nii vastab number ikoonile, millele sa osutaksid.

### Tailscale ja Dropbox

Veel kaks vidinat ilmuvad ülemisele ribale alles siis, kui installid vastava teenuse jaotisest _Install > Service_, ja mõlemad teevad enamat kui olekut näitavad. Teenuste endi kohta vaata [kommertsrakendused ja teenused](22-commercial-apps-services.md).

**Tailscale** paneel ühendab ja lahutab sinu tailneti (privaatvõrgu, mille Tailscale sinu masinatest teeb), vahetab kontosid ja valib väljund­sõlme, masina, mille kaudu sinu internetiliiklus väljub (selles loendis ilmuvad nii sinu enda masinad kui ka Mullvad piirkonnad).

See sirbib ka sinu masinaid. Kui üks on valitud, saadab `s` sellele faile Taildropi kaudu, Tailscale'i failiedastuse kaudu, mis on kiireim viis faili telefoni või teise sülearvutisse liigutamiseks. `c` kopeerib masina IP, `n` selle nime ja `d` selle täieliku DNS nime. Igal masina real on ka saatmisnupp, kui eelistad klõpsata. Sama asi terminalist on `omarchy tailscale send <machine> [file...]`. Vaata lisaks [võrk](36-networking.md).

**Dropbox** paneel tegeleb sisselogimisega, näitab, kui palju salvestusruumi oled kasutanud, ja loetleb hiljuti sünkroonitud faile.

Kummagi teenuse eemaldamine võtab selle vidina ülemiselt ribalt tagasi maha.

## Heli ja Bluetooth

Kaks paneeli katavad kõik, mis puudutab seda, mida sa kuuled ja mis sind kuuleb: Heli klahviga `Super + Ctrl + A` ja Bluetooth klahviga `Super + Ctrl + B`. Mõlemad avanevad ka nende ikoonidelt ülemisel ribal.

### Bluetooth-kõrvaklappide, kõlarite, hiirte ja klaviatuuride ühendamine

1. Pane seade sidumisrežiimi. Tavaliselt on see pika vajutusega selle toite- või Bluetooth nupul, kuni tuli vilgub.
2. Ava Bluetoothi paneel klahviga `Super + Ctrl + B`. See skannib kohe avamisel. Kui Bluetooth on väljas, lülita see kõigepealt paneelil sisse.
3. Leia seade jaotuse _AVAILABLE_ alt ja vajuta _Pair_.

See on kõik. Seade liigub üles jaotusse _CONNECTED_ ja edaspidi ühendub see ise uuesti, kui see läheduses sisse lülitatakse. Eemal olles püsib see paneelil jaotuses _PAIRED_, kus saad selle käsitsi _Connect_ ühendada, _Disconnect_ lahutada või _Forget_ unustada, et otsast alustada.

Kui heli tuleb pärast kõrvaklappide ühendamist endiselt sülearvutist, vali need Helipaneelil väljundiks.

### Heli väljundi ja sisendi valimine

Helipaneelil on kolm osa:

- _OUTPUT_ sisaldab helitugevust ja iga kohta, kuhu heli saab minna: sülearvuti kõlarid, kõrvaklapid, kuvar HDMI kaudu, Bluetooth kõlar. Klõpsa ühel, et saata kõik sinna, sealhulgas see, mis juba mängib. Mürasummutusega AirPods näitavad siin ka oma akut ja kolme kuulamisrežiimi: _Noiseless_ blokeerib maailma välja, _Adaptive_ kohandub sellega ja _Transparent_ laseb selle sisse.
- _INPUT_ teeb sama mikrofonidega.
- _SOURCES_ loetleb iga rakenduse, mis parajasti heli teeb, koos selle oma helitugevusega, nii et saad ühe brauserikaardi või mängu vaiksemaks keerata ülejäänut puudutamata. See ilmub ainult siis, kui midagi mängib.

Klaviatuuril teevad helitugevuse ja vaigistamise klahvid seda, mida ootad, ning `Alt` koos helitugevuse suurendamise või vähendamisega liigub peenemate sammudega. `Shift + Mute` hüppab järgmisele väljundile, mis on kiire viis kõlarite ja kõrvaklappide vahel vahetamiseks. Mikrofoni vaigistamise klahv vaigistab mikrofoni.

### Terminalist

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy bluetooth status` | Kas Bluetooth on sees ja mis on ühendatud |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth raadio, mis jääb taaskäivituste vahel meelde |
| `omarchy bluetooth scan` | Otsi läheduses olevaid seadmeid |
| `omarchy bluetooth pair "AirPods Pro"` | Seo, usalda ja ühenda seade nime või aadressi järgi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama mis paneeli nupud |
| `omarchy audio output switch` | Hüppa järgmisele väljundile |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Helitugevus või `+1` ja `-1` peenemate sammude jaoks |
| `omarchy audio input mute` | Vaigista mikrofon või tühista selle vaigistus |

Kui heli või Bluetooth lakkab üldse töötamast, vaata [tõrkeotsing](50-troubleshooting.md).

## Näidikud

Väike kobar keskel on näidikute vidin. Need on olekumärgid režiimidele, mille oled sisse lülitanud: mitte segada, öövalgus, järjekorras olev [meeldetuletus](13-reminders.md), aktiivne ekraanisalvestus ja ärkvel püsimine, pluss punased hoiatused, kuni paroolita sudo või [paroolita sisselogimine](49-security.md#passwordless-login) on sees. Need süttivad, kui režiim on aktiivne, ja püsivad muidu eemal. Hõlju kohe nende kõrval, kus passiivsed asuksid, ja need tuhmuvad sisse, nii et saad ühel klõpsata selle sisselülitamiseks selle kiirklahvi teadmata. Aktiivsel klõpsamine lülitab selle tagasi välja. Veel üks on ainult oleku jaoks: kaugseanss süttib punaselt, kuni keegi on selle masinaga gliff kaudu ühendatud. Režiime endid käsitletakse jaotises [lülitid](16-toggles-idle-screensaver.md).

Kuni [Omarchy Dictation](15-text-extraction-dictation.md) kuulab, ilmub ribale mikrofon. Klõpsa sellel salvestamise peatamiseks ja teksti kleepimiseks.

Kui eelistad, et need oleksid alati nähtavad, määra `omarchy.indicators` kirjel [seadistusfailis](#the-config-file) `alwaysShow` väärtuseks `true`. Ja kui hoolid ainult mõnest neist, loetle soovitud kirjes `items`: `["Dnd", "Reminder", "NightLight"]`. Sul võib olla rohkem kui üks näidikute vidin, nii et eri osad saavad näidata eri alamhulki.

## Riba ümberkorraldamine

Asjade liigutamiseks ei pea sa seadistusfaili avama. Sa teed seda hiirega:

- **Riba liigutamine.** Haara ribal keskosa ümber olevast tühjast lapist ja lohista see teise ekraaniserva poole ning riba liigub sinna. Vasak, parem, ülemine või alumine serv töötab kõik ning iga vidin kohandub (vertikaalsed ribad langevad tagasi kompaktsetele ainult ikooniga vormidele). Klõps ja hoidmine alustab sama lohistamist.
- **Selle tausta muutmine.** Tee samal tühjal kohal topeltvasakklõps riba tausta vahetamiseks läbipaistvast klaasjaks ja läbipaistmatuks.
- **Vidina liigutamine.** Lohista iga vidinat selle ümberjärjestamiseks või teise ossa viskamiseks. Teised vidinad libisevad laiali, et teha ruumi kohta, kuhu see maandub.

Riba keskosa on kast: mis iganes seal on, püsib ühe rühmana keskel ja selle mõlemal küljel olevad vidinad ripuvad selle servadest. Vidina lohistamise ajal näidatakse kasti kontuurina või, kui see on tühi, joonena üle riba, ning sa saad selle sisse või kõrvale kukutada. Kui kukutamine maanduks kasti, kasvab kast vidina sissevõtmiseks.

Vidin, mida tahad käepärast, kuid mitte alati nähtaval, võib minna salve sahtlisse: lohista see salvele ja sahtel avaneb selle vastuvõtmiseks. See istub seal rakenduste ikoonide järel, ilmub alati, kui sahtel ilmub, ja hoiab oma sahtlit avatuna, kuni selle paneel on üleval. Lohista see tagasi ribale selle tagasipanemiseks.

Kui eelistad menüüst valida, on jaotuses _Appearance > Menu Bar_ asukoht ja _Background_ valib, kuidas riba joonistatakse: _Opaque_, _Glassy_ (läbipaistev, taga olev hägustatud) või _Clear_.

Samadel asjadel on käsud, mida sa tahad [dotfiles](44-dotfiles.md) seadistuse jaoks:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidina täielikuks lisamiseks või eemaldamiseks kasuta plugina käske. `omarchy plugin list` prindib iga vidina, mida kest teab, koos selle id-ga, ja seejärel:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Tegumiriba või menüüriba

Veel kolm vidinat on sisse ehitatud ja vaikimisi väljas, riba jaoks, mis töötab nagu see arvutil, millelt sa tulid. Need näitavad end üla- või alaosas kulgeval ribal.

| Vidin | Mis see on | Kuidas sisse lülitada |
| --- | --- | --- |
| Akende loend | Tööruumi aknad ikooni ja pealkirja järgi. Klõpsa ühel selle fokuseerimiseks või selle minimeerimiseks, milles sa oled; keskmine klõps sulgeb selle | `omarchy plugin enable omarchy.window-list` |
| Menüüriba | Menüüd rakenduse jaoks, milles sa oled, ja selle akende jaoks ning üks süsteemi jaoks, kui Omarchy menüü pole ribal | `omarchy plugin enable omarchy.menu-bar` |
| Ekraani pealkiri | Omarchy versioon ja vaba mälu | `omarchy plugin enable omarchy.screen-title` |

Akende loend ja menüüriba toovad minimeeritud aknad ka tagasi. Ilma kummata tuleb väljalülitatud dokk välja, kuni aken on minimeeritud.

Omarchy menüü võib oma logo kõrval sõna kanda, näiteks Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Riba peitmine

`Super + Shift + Space` lülitab riba välja ja tagasi sisse. Paneelid ja kiirklahvid töötavad edasi, sa saad lihtsalt pikslid tagasi. See on ka menüüs jaotuses _Appearance > Menu Bar > Hide_.

## Seadistusfail

Kõik see on salvestatud faili `~/.config/omarchy/shell.json` võtme `bar` alla. Siin on kärbitud versioon:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Iga vidin on üks kirje ühes viiest paigutusmassiivist ja selle seaded asuvad sellel kirjel samal real. Eraldi seadete faili pole ja `config` alamobjekti pole. Kella `format`, `formatAlt` (millele parem klõps vahetab) ja `verticalFormat` elavad kõik otse seal kirjel `{ "id": "omarchy.clock" }`.

`center` on riba keskel olev kast: kõik sealne on ekraanil ühe rühmana keskel. `centerBegin` ja `centerEnd` ripuvad kasti mõlemal küljel, mistõttu kell püsib täpselt keskel ka siis, kui ilm ja värskenduse märk tulevad ja lähevad. Pane `center` alla rohkem kui üks vidin ja need on koos keskel; jäta see tühjaks ja `centerBegin` ning `centerEnd` kohtuvad riba keskel.

Üks reegel, mis tasub endale selgeks teha: **kui sul on oma `shell.json`, siis see loeb**. Kuni sa midagi ei kohanda, loeb kest Omarchy vaikefaili. Hetkel, kui lohistad vidinat, käivitad `omarchy bar` või muudad faili ise, kuulub see sulle. Omarchy ei ühenda oma vaikesätteid sinu faili, nii et tulevaste Omarchy väljalasete uued vaikimisi vidinad ei ilmu sinu ribale automaatselt. `omarchy bar defaults` paneb tarnitud paigutuse tagasi alati, kui tahad puhast lehte.

Samasse faili on salvestatud ka sinu jõudeoleku ajad ülemisel tasemel, väljaspool võtit `bar`. Vaata [jõudeolek](16-toggles-idle-screensaver.md#idle).
