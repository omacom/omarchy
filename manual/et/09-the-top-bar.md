# Ülemine riba

Ekraani ülaserva pidi jooksev riba on ülemine riba. See näitab sinu tööruume, kella ning heli, võrgu, aku ja kõige muu olekut ning iga ikoon sellel avab paneeli, kus sa neid asju muudad. See on ainus töölaua osa, mis on alati ekraanil, seega tasub teada, mida kõik need väikesed glüüfid teevad.

Ülemine riba on osa Omarchy shellist, ühest programmist, mis joonistab ka menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Seepärast sobitub see kõigega muuga ideaalselt kokku ja seepärast avaneb paneel silmapilkselt, selle asemel et käivitada uus rakendus.

## Mis sellel vaikimisi on

Ülemisel ribal on kolm osa:

- **Vasak:** Omarchy logo (mis avab Omarchy menüü) ja tööruumide indikaatorid.
- **Keskel:** oleku[indikaatorid](#indicators), kell, Elsewhen (maailmakell), ilm ja Omarchy värskenduse märk.
- **Parem:** süsteemisalv (töötavate rakenduste ikoonid), klaviatuuripaigutus, agendid, bluetooth, heli, võrk, ekraan ja toide.

![Ülemise riba vasak pool: Omarchy logo ja tööruumide numbrid](images/top-bar-left.webp)
![Ülemise riba keskosa: olekuindikaatorid, kell, maailmakell ja ilm](images/top-bar-center.webp)

![Ülemise riba parem pool: salv, seejärel agendid, bluetooth, heli, ekraan, võrk ja toide](images/top-bar-right.webp)

Mõni neist ilmub ainult siis, kui tal on midagi öelda:

- Klaviatuuripaigutus ilmub ainult siis, kui oled seadistanud rohkem kui ühe paigutuse või sisestusmeetodi.
- Värskenduse märk ilmub ainult siis, kui Omarchy värskendus ootab.
- Paremal ilmub kaameravidin sel ajal, kui sinu veebikaamera on kasutusel, koos selle pildi gamma, kontrasti ja küllastusega.
- Paremal ilmub Shure MV7+ vidin sel ajal, kui see mikrofon on ühendatud.

## Klõpsamine

Peaaegu iga vidin teeb midagi vasaku, parema ja keskmise klõpsuga ning mitu neist reageerib kerimisele. See on osa, millest inimesed mööda vaatavad: parema ja keskmise nupu taga peitub palju head kraami.

| Vidin | Vasak | Parem | Keskmine / kerimine |
| --- | --- | --- | --- |
| Menüü | Omarchy menüü | Uus terminal | — |
| Tööruumid | Fokuseeri see tööruum sellel monitoril | — | Kerimine: järgmine/eelmine tööruum |
| Kell | Kalendri hüpikaken | Vaheta sildi vormingut tsükliliselt | Keskmine: ajavööndi valija |
| Maailmakell | Maailmakella paneel | Värskenda | Keskmine: värskenda |
| Ilm | Ilmaennustuse hüpikaken | Täielik ilm teavitusena | Keskmine: värskenda |
| Heli | Heli paneel | Vaigista | Keskmine: paneel · kerimine: helitugevus |
| Mikrofon | Vaigista mikrofon | — | Keskmine: heli paneel · kerimine: sisendi helitugevus |
| Võrk | Võrgu paneel | — | — |
| Bluetooth | Bluetoothi paneel | Lülita raadio sisse/välja | — |
| Ekraan | Ekraani paneel | — | Kerimine: heledus |
| Toide | Toite paneel | Lülita aku protsent sisse/välja | — |
| Meedia | Esita/peata | Kaanepildi hüpikaken | Keskmine: järgmine · kerimine: eelmine/järgmine |
| Agendid | Agentide paneel | Käivita oma agent | Keskmine: värskenda kasutust |
| Salv | Hõlju sahtli näitamiseks | Paremklõps noolel haldamiseks | — |
| Omarchy värskendus | Käivita värskendus | — | — |

Kõik selles tabelis pole sinu ülemisel ribal karbist välja võttes olemas. Meediavidin (mis praegu mängib, koos keriva loo ja esitajaga) ja mikrofonividin on mõlemad sisse ehitatud, kuid vaikimisi väljas. Lisa need, kui soovid, nagu on kirjeldatud jaotises [riba ümberkorraldamine](#rearranging-the-bar).

## Paneelid

Ülemisel ribal ikoonil klõpsamine avab paneeli, mis on korralik hüpikaken liugurite, loendite ja klaviatuuriga navigeerimisega, mitte kohtspikker. Igal neist on ka kiirklahv, nii et sa ei pea kunagi sihtima 16-pikslist glüüfi:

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

Bluetooth, Audio, Display ja Power on ka Omarchy menüüs jaotises _Setup > Hardware_ ning Wi-Fi jaotises _Setup > Network_, igaüks nii kaua, kuni selle ikoon on ribal.

Paneelid pole näidikud. Need on kohad, kus sa asja päriselt teed:

- **Heli** paneelil on peamine helitugevuse liugur, väljundseadme valija ja rakendusepõhine mikser, nii et saad selle ühe brauserikaardi vaiksemaks keerata, ilma kõike muud puudutamata.
- **Võrk** otsib Wi-Fi võrke, näitab signaali tugevust, loob ühenduse ja laseb sul DNS pakkuja valida.
- **Bluetooth** loetleb sinu seadmed koos ühendamise/ühenduse katkestamise ja aku tasemetega. Uue sidumine on kaetud jaotises [heli ja Bluetooth](#sound-and-bluetooth).
- **Toide** näitab sinu aku laetust, suurust ja tervist ning seda, kui palju akut viimane uni kasutas. See joonistab viimase 24 tunni aku taseme ja toitel oldud aja graafiku (hõlju tunni kohal, et näha, mida see kasutas) koos sinu ekraani sees oldud ajaga. See piirab ka laadimist aku säästmiseks (ühekordse 100%-ni täislaadimisega reisimise ajaks) ja vahetab toiteprofiile (see jätab meelde eraldi valiku aku ja AC jaoks).
- **Ekraan** näitab üht ekraani korraga koos selle heleduse, teksti suuruse, skaala, eraldusvõime ja värskendussagedusega. Rohkem kui ühe ekraani korral näitab all olev kaart neid kõiki nende suhtelistes suurustes: lohista üks teise kõrvale nende paigutamiseks, paremklõpsa ühel selle pööramiseks või vaheta kogu seadistus Extend ja Mirror vahel. Vaata lisaks [monitorid](34-monitors.md).
- **Kell** avab kuuvõrgustiku ISO nädalanumbrite ja kuude kaupa liikumisega.
- **Maailmakell** hoiab iga linna jaoks üht rida koos selle ilma ja sellega, kuidas selle päev läheb. Otsing leiab nii linnu kui ka ajavööndeid, nii et Fort Lauderdale on Fort Lauderdale, mitte New York. Kui ülemisel real on vale linn, klõpsa sellel ja ütle, kus sa oled. Vali koht teises ajavööndis ja süsteemikell liigub ka sinna, mis on reisides mugav. Hõlju linna kohal ja klõpsa isiku nuppu, et öelda, kes seal elab: lihtsad nimed või `@` GitHub kasutajanimed, et tuua kaasa nende näod.

Iga paneel võtab nii klaviatuuri kui ka hiirt: nooled liiguvad, `Return` aktiveerib, `Tab` liigub naaberpaneelile ja `Esc` sulgeb.

`Super + Ctrl + 1-9` loendab paneele vasakult paremale paremas osas, jättes salve vahele, kuna sellel pole oma paneeli. Nii vastab number ikoonile, millele sa osutaksid.

### Tailscale ja Dropbox

Veel kaks vidinat ilmuvad ülemisele ribale alles siis, kui installid vastava teenuse jaotisest _Install > Service_ ja mõlemad teevad enamat kui oleku raporteerimine. Teenuste endi kohta vaata [kaubanduslikud rakendused ja teenused](22-commercial-apps-services.md).

**Tailscale** paneel ühendab ja katkestab ühenduse sinu tailnetiga (privaatvõrk, mille Tailscale sinu masinatest teeb), vahetab kontode vahel ja valib väljumisõlme, masina, mille kaudu sinu internetiliiklus välja läheb (selles loendis ilmuvad nii sinu enda masinad kui ka Mullvad piirkonnad).

See sir vib ka sinu masinaid. Kui üks on valitud, saadab `s` sellele faile Taildropi, Tailscale failiedastuse kaudu, mis on kiireim viis faili telefoni või teise sülearvutisse liigutamiseks. `c` kopeerib masina IP, `n` selle nime ja `d` selle täieliku DNS nime. Igal masina real on ka saatmisnupp, kui eelistad klõpsata. Sama asi terminalist on `omarchy tailscale send <machine> [file...]`. Vaata lisaks [võrgundus](36-networking.md).

**Dropbox** paneel tegeleb sisselogimisega, näitab, kui palju salvestusruumi oled kasutanud, ja loetleb hiljuti sünkroonitud faile.

Kummagi teenuse eemaldamine võtab selle vidina ülemiselt ribalt tagasi maha.

## Heli ja Bluetooth

Kaks paneeli katavad kõike selle kohta, mida sa kuuled ja mis sind kuuleb: Heli klahviga `Super + Ctrl + A` ja Bluetooth klahviga `Super + Ctrl + B`. Mõlemad avanevad ka nende ikoonidelt ülemisel ribal.

### Bluetooth-kõrvaklappide, kõlarite, hiirte ja klaviatuuride ühendamine

1. Pane seade sidumisrežiimi. See on tavaliselt pikk vajutus selle toite- või Bluetooth nupul, kuni tuli vilgub.
2. Ava Bluetoothi paneel klahviga `Super + Ctrl + B`. See skannib kohe, kui see avaneb. Kui Bluetooth on väljas, lülita see kõigepealt paneelil sisse.
3. Leia seade jaotises _AVAILABLE_ ja vajuta _Pair_.

See on kõik. Seade liigub üles jaotisse _CONNECTED_ ja edaspidi ühendab see ennast ise uuesti, kui see läheduses sisse lülitatakse. See püsib paneelil jaotises _PAIRED_, kui see on eemal, kus saad selle käsitsi _Connect_ ühendada, _Disconnect_ lahti ühendada või _Forget_ unustada, et otsast alustada.

Kui heli tuleb pärast kõrvaklappide ühendamist endiselt sülearvutist, vali need Heli paneelil väljundiks.

### Selle valimine, kust heli tuleb ja kuhu läheb

Heli paneelil on kolm osa:

- _OUTPUT_ paneelil on helitugevus ja iga koht, kuhu heli saab minna: sülearvuti kõlarid, kõrvaklapid, monitor HDMI kaudu, Bluetooth kõlar. Klõpsa ühel, et saata kõik sinna, kaasa arvatud see, mis juba mängib. Mürasummutusega AirPods näitavad siin ka oma akut ja kolme kuulamisrežiimi: _Noiseless_ blokeerib maailma välja, _Adaptive_ kohandub sellega ja _Transparent_ laseb selle sisse.
- _INPUT_ teeb sama mikrofonide jaoks.
- _SOURCES_ loetleb iga rakenduse, mis praegu heli teeb, koos oma helitugevusega, nii et saad ühe brauserikaardi või mängu vaiksemaks keerata, ilma ülejäänut puudutamata. See ilmub ainult sel ajal, kui midagi mängib.

Klaviatuuril teevad helitugevuse ja vaigistamise klahvid seda, mida ootad, ning `Alt` koos helitugevuse suurendamise või vähendamisega liigub peenemate sammudega. `Shift + Mute` hüppab järgmisele väljundile, mis on kiire viis kõlarite ja kõrvaklappide vahel vahetamiseks. Mikrofoni vaigistamise klahv vaigistab mikrofoni.

### Terminalist

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy bluetooth status` | Kas Bluetooth on sees ja mis on ühendatud |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetoothi raadio, mis jääb meelde taaskäivituste vahel |
| `omarchy bluetooth scan` | Otsi läheduses olevaid seadmeid |
| `omarchy bluetooth pair "AirPods Pro"` | Seo, usalda ja ühenda seade nime või aadressi järgi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama mis paneeli nupud |
| `omarchy audio output switch` | Hüppa järgmisele väljundile |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Helitugevus või `+1` ja `-1` peenemate sammude jaoks |
| `omarchy audio input mute` | Vaigista mikrofon või tühista selle vaigistus |

Kui heli või Bluetooth lakkab üldse töötamast, vaata [tõrkeotsing](50-troubleshooting.md).

## Indikaatorid

Väike kobar keskel on indikaatorite vidin. Need on olekuglüüfid režiimide jaoks, mille oled sisse lülitanud: ära sega, öövalgus, järjekorras olev [meeldetuletus](13-reminders.md), aktiivne ekraanisalvestus ja püsi ärkvel, lisaks hoiatused, enamikus teemades punased, sel ajal kui paroolita sudo või [paroolita sisselogimine](49-security.md#passwordless-login) on sees. Need süttivad, kui režiim on aktiivne, ja püsivad muidu eemal. Hõlju kohe nende kõrval, kus mitteaktiivsed istuksid, ja need ilmuvad tuhmilt, nii et saad ühel klõpsata selle sisselülitamiseks, ilma selle kiirklahvi teadmata. Aktiivsel klõpsamine lülitab selle tagasi välja. Veel üks on ainult olek: kaugseanss süttib punaselt sel ajal, kui keegi on selle masinaga gliff kaudu ühendatud. Režiimid ise on kaetud jaotises [lülitid](16-toggles-idle-screensaver.md).

Sel ajal, kui [Omarchy Dictation](15-text-extraction-dictation.md) kuulab, ilmub ribale mikrofon. Klõpsa sellel salvestamise peatamiseks ja teksti kleepimiseks.

Kui eelistad, et need oleksid alati nähtavad, määra `alwaysShow` väärtuseks `true` kirjel `omarchy.indicators` [konfiguratsioonifailis](#the-config-file). Ja kui hoolid ainult mõnest neist, loetle soovitud kirjes `items`: `["Dnd", "Reminder", "NightLight"]`. Sul võib olla rohkem kui üks indikaatorite vidin, nii et eri osad saavad näidata eri alamhulki.

## Riba ümberkorraldamine

Sa ei pea asjade liigutamiseks konfiguratsioonifaili avama. Sa teed seda hiirega:

- **Liiguta riba.** Haara tühjast lapist riba keskosa ümber ja lohista see teise ekraaniserva poole ning riba liigub sinna. Vasak, parem, ülemine või alumine toimivad kõik ja iga vidin kohandub (vertikaalsed ribad langevad tagasi kompaktsetele ainult ikoonidega vormidele). Klõps ja all hoidmine alustab sama lohistamist.
- **Muuda selle tausta.** Tee topeltvasakklõps samal tühjal ruumil riba tausta tsükliliseks vahetamiseks läbipaistvast klaasjaks ja läbipaistmatuks.
- **Liiguta vidinat.** Lohista iga vidinat selle ümberjärjestamiseks või teise ossa viskamiseks. Teised vidinad libisevad lahku, et teha ruumi sinna, kuhu see maandub.

Riba keskosa on kast: mis iganes selles on, püsib ühe rühmana keskel ja selle mõlemal küljel olevad vidinad ripuvad selle servadelt. Vidina lohistamise ajal kuvatakse kast kontuurina või joonena üle riba, kui see on tühi, ja sa saad selle sisse või selle kõrvale kukutada. Kui kukutamine maanduks kastis, kasvab kast vidina sissevõtmiseks.

Vidin, mida tahad käepärast, kuid mitte alati nähtaval, võib minna salve sahtlisse: lohista see salvele ja sahtel avaneb selle vastuvõtmiseks. See istub seal pärast rakenduste ikoone, ilmub iga kord, kui sahtel ilmub, ja hoiab oma sahtlit avatuna sel ajal, kui selle paneel on üleval. Lohista see tagasi ribale selle tagasipanekuks.

Kui eelistad menüüst valida, on jaotises _Appearance > Menu Bar_ asukoht ja _Background_ valib, kuidas riba joonistatakse: _Opaque_, _Glassy_ (läbipaistev, taga olev hägustatud) või _Clear_.

Samatel asjadel on käsud, mida sa tahad [dotfiles](44-dotfiles.md) seadistuse jaoks:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidina täielikuks lisamiseks või eemaldamiseks kasuta plugina käske. `omarchy plugin list` prindib iga vidina, mida shell teab, koos selle id-ga ja seejärel:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Tegumiriba või menüüriba

Veel kolm vidinat on sisse ehitatud ja vaikimisi väljas riba jaoks, mis töötab nagu riba arvutil, millelt sa tulid. Need kuvatakse üla- või alaosa pidi jooksval ribal.

| Vidin | Mis see on | Lülita see sisse |
| --- | --- | --- |
| Akende loend | Tööruumi aknad ikooni ja pealkirja järgi. Klõpsa ühel selle fokuseerimiseks või selle minimeerimiseks, milles sa oled; keskmine klõps sulgeb selle | `omarchy plugin enable omarchy.window-list` |
| Menüüriba | Menüüd rakenduse jaoks, milles sa oled, ja selle akende jaoks ning üks süsteemi jaoks, kui Omarchy menüü pole ribal | `omarchy plugin enable omarchy.menu-bar` |
| Ekraani pealkiri | Omarchy versioon ja vaba mälu | `omarchy plugin enable omarchy.screen-title` |

Akende loend ja menüüriba toovad ka minimeeritud aknad tagasi. Ilma kummatagi tuleb väljas olev dokk välja sel ajal, kui aken on minimeeritud.

Omarchy menüü võib oma logo kõrval kanda sõna, näiteks Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Riba peitmine

`Super + Shift + Space` lülitab riba välja ja tagasi sisse. Paneelid ja kiirklahvid töötavad edasi, sa saad lihtsalt pikslid tagasi. See on ka menüüs jaotises _Appearance > Menu Bar > Hide_.

## Konfiguratsioonifail

Kõik see on salvestatud faili `~/.config/omarchy/shell.json` võtme `bar` all. Siin on kärbitud versioon:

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

Iga vidin on üks kirje ühes viiest paigutuse massiivist ja selle seaded istuvad sellel kirjel reasiseselt. Eraldi seadete faili pole ja `config` alamobjekti pole. Kella `format`, `formatAlt` (millele paremklõps tsükliliselt vahetab) ja `verticalFormat` elavad kõik otse seal kirjel `{ "id": "omarchy.clock" }`.

`center` on kast riba keskel: kõik selles on ekraanil ühe rühmana keskel. `centerBegin` ja `centerEnd` ripuvad kasti kummaltki küljelt, mistõttu kell püsib täpselt keskel ka siis, kui ilm ja värskenduse märk tulevad ja lähevad. Pane `center` sisse rohkem kui üks vidin ja need on koos keskel; jäta see tühjaks ja `centerBegin` ning `centerEnd` kohtuvad riba keskel.

Üks reegel, mis tasub endasse kinnistada: **kui sul on oma `shell.json`, siis see on see, mis loeb**. Kuni sa midagi ei kohanda, loeb shell Omarchy vaikefaili. Hetkel, kui lohistad vidinat, käivitad `omarchy bar` või muudad faili ise, kuulub see sulle. Omarchy ei ühenda oma vaikeväärtusi sinu faili, nii et uued vaikimisi vidinad tulevastes Omarchy väljaannetes ei ilmu sinu ribale automaatselt. `omarchy bar defaults` paneb tarnitud paigutuse tagasi iga kord, kui tahad puhast lehte.

Sama fail hoiab ka sinu jõudeoleku ajastusi ülemisel tasemel, väljaspool võtit `bar`. Vaata [jõudeolek](16-toggles-idle-screensaver.md#idle).
