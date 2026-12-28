# Ülemine riba

Ekraani ülaosas kulgev riba on ülemine riba. See näitab sinu tööalasid, kella ning heli, võrgu, aku ja kõige muu olekut ning iga ikoon sellel avab paneeli, kus sa neid asju muudad. See on ainus töölaua osa, mis on alati ekraanil, seega tasub teada, mida kõik need väikesed märgid teevad.

Ülemine riba on osa Omarchy kestast, ühest programmist, mis joonistab ka menüü, teatised, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Seepärast sobitub see täiuslikult kõige muuga ja seepärast avaneb paneel silmapilkselt, uut rakendust käivitamata.

## Mis sellel vaikimisi on

Ülemisel ribal on kolm jaotist:

- **Vasakul:** Omarchy logo (mis avab Omarchy menüü) ja tööalade näidikud.
- **Keskel:** oleku[näidikud](#indicators), kell, Elsewhen (maailmakell), ilm ja Omarchy värskenduse märk.
- **Paremal:** süsteemisalv (töötavate rakenduste ikoonid), klaviatuuripaigutus, agendid, Bluetooth, heli, võrk, ekraan ja toide.

![Ülemise riba vasak osa: Omarchy logo ja tööalade numbrid](images/top-bar-left.webp)
![Ülemise riba keskosa: olekunäidikud, kell, maailmakell ja ilm](images/top-bar-center.webp)

![Ülemise riba parem osa: salv, seejärel agendid, Bluetooth, heli, ekraan, võrk ja toide](images/top-bar-right.webp)

Mõned neist ilmuvad ainult siis, kui neil on midagi öelda:

- Klaviatuuripaigutus ilmub ainult siis, kui oled seadistanud rohkem kui ühe paigutuse või sisestusmeetodi.
- Värskenduse märk ilmub ainult siis, kui Omarchy värskendus ootab.
- Paremal ilmub kaamera vidin, kuni sinu veebikaamera on kasutusel, koos selle pildi gamma, kontrasti ja küllastusega.
- Paremal ilmub Shure MV7+ vidin, kuni see mikrofon on ühendatud.

## Klõpsamine

Peaaegu iga vidin teeb midagi vasaku, parema ja keskmise klõpsu peale ning mitu neist reageerib kerimisele. See on osa, millest inimesed mööda vaatavad: parema ja keskmise nupu taga peitub palju head kraami.

| Vidin | Vasak klõps | Parem klõps | Keskmine / kerimine |
| --- | --- | --- | --- |
| Menüü | Omarchy menüü | Uus terminal | — |
| Tööalad | Keskendu sellele tööalale sellel monitoril | — | Kerimine: järgmine/eelmine tööala |
| Kell | Kalendri hüpikaken | Vaheta sildi vormingut järgmisele | Keskmine: ajavööndi valija |
| Maailmakell | Maailmakella paneel | Värskenda | Keskmine: värskenda |
| Ilm | Ilmaprognoosi hüpikaken | Täielik ilm teatisena | Keskmine: värskenda |
| Heli | Heli paneel | Vaigista | Keskmine: paneel · kerimine: helitugevus |
| Mikrofon | Vaigista mikrofon | — | Keskmine: heli paneel · kerimine: sisendi helitugevus |
| Võrk | Võrgupaneel | — | — |
| Bluetooth | Bluetoothi paneel | Lülita raadio sisse/välja | — |
| Ekraan | Ekraani paneel | — | Kerimine: heledus |
| Toide | Toitepaneel | Lülita aku protsendi näitamine sisse/välja | — |
| Meedia | Esita/peata | Kaanepildi hüpikaken | Keskmine: järgmine · kerimine: eelmine/järgmine |
| Agendid | Agentide paneel | Käivita oma agent | Keskmine: värskenda kasutust |
| Salv | Hõlju, et sahtel nähtavale tuua | Paremklõps noolel, et hallata | — |
| Omarchy värskendus | Käivita värskendus | — | — |

Kõik selles tabelis pole sinu ülemisel ribal karbist võttes olemas. Meediavidin (mis parasjagu mängib, koos keriva loo ja esitajaga) ja mikrofonividin on mõlemad sisse ehitatud, kuid vaikimisi väljas. Lisa need, kui soovid, nagu on kirjeldatud jaotises [riba ümberpaigutamine](#rearranging-the-bar).

## Paneelid

Ülemisel ribal ikoonil klõpsamine avab paneeli, mis on korralik hüpikaken liugurite, loendite ja klaviatuuriga navigeerimisega, mitte kohtspikker. Igal neist on ka kiirklahv, nii et sa ei pea kunagi sihtima 16-pikslilist märki:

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
| `Super + Ctrl + 1-9` | Lülita parema jaotise n-ndat paneeli |

Bluetooth, Audio, Display ja Power on ka Omarchy menüüs jaotises _Setup > Hardware_ ning Wi-Fi jaotises _Setup > Network_, igaüks nii kaua, kuni selle ikoon on ribal.

Paneelid pole näidikud. Need on kohad, kus sa asja tegelikult teed:

- **Audio** sisaldab peamist helitugevuse liugurit, väljundseadme valijat ja rakendusepõhist mikserit, nii et saad keerata selle ühe brauserikaardi vaiksemaks, puudutamata kõike muud.
- **Network** otsib Wi-Fi võrke, näitab signaali tugevust, ühendab ning laseb sul valida DNS-i pakkuja.
- **Bluetooth** loetleb sinu seadmed koos ühendamise/lahutamise ja aku tasemetega. Uue sidumine on kaetud jaotises [heli ja Bluetooth](#sound-and-bluetooth).
- **Power** näitab sinu aku laetust, mahtuvust ja tervist ning seda, kui palju akut viimane unerežiim kasutas. See kaardistab viimase 24 tunni aku taseme ja toitel oldud aja (hõlju tunni kohal, et näha, mida see kasutas) koos sinu ekraani seesoleku ajaga. See piirab ka laadimist aku säästmiseks (ühekordse 100%-ni täislaadimisega reisimise ajaks) ja vahetab toiteprofiile (see jätab meelde eraldi valiku aku ja vahelduvvoolu jaoks).
- **Display** näitab üht ekraani korraga koos selle heleduse, teksti suuruse, mõõtkava, eraldusvõime ja värskendussagedusega. Rohkem kui ühe ekraaniga näitab allolev kaart neid kõiki nende suhtelistes suurustes: lohista üks teise kõrvale nende paigutamiseks, tee ühel paremklõps selle pööramiseks või vaheta kogu seadistus režiimide Extend ja Mirror vahel. Vaata lisateabe saamiseks [monitorid](34-monitors.md).
- **Clock** avab kuuvõrgustiku ISO nädalanumbrite ja kuude kaupa liikumisega.
- **World clock** hoiab rida iga linna kohta koos selle ilma ja sellega, kuidas selle päev kulgeb. Otsing leiab linnakesi sama hästi kui ajavööndeid, nii et Fort Lauderdale on Fort Lauderdale, mitte New York. Kui ülaosas olev rida nimetab vale linna, klõpsa sellel ja ütle, kus sa oled. Vali koht teises ajavööndis ja süsteemikell liigub sinna kaasa, mis on reisimisel käepärane. Hõlju linna kohal ja klõpsa inimese nuppu, et öelda, kes seal elab: lihtsad nimed või `@` GitHubi kasutajanimed, et tuua kaasa nende näod.

Iga paneel võtab vastu nii klaviatuuri kui ka hiire: nooled liiguvad, `Return` aktiveerib, `Tab` liigub naaberpaneelile ja `Esc` sulgeb.

`Super + Ctrl + 1-9` loendab paneele parempoolses jaotises vasakult paremale, jättes salve vahele, kuna sellel pole oma paneeli. Nii vastab number ikoonile, millele sa osutaksid.

### Tailscale ja Dropbox

Kaks vidinat ilmuvad ülemisele ribale alles siis, kui paigaldad vastava teenuse jaotisest _Install > Service_, ja mõlemad teevad enamat kui teatavad olekust. Teenuste endi kohta vaata [kommertsrakendused ja -teenused](22-commercial-apps-services.md).

**Tailscale** paneel ühendab ja lahutab sinu tailneti (privaatvõrgu, mille Tailscale sinu masinatest teeb), vahetab kontode vahel ja valib väljund-sõlme, masina, mille kaudu sinu internetiliiklus väljub (sinu enda masinad ja Mullvad piirkonnad ilmuvad mõlemad sellesse loendisse).

See sirutab ka sinu masinaid. Kui üks on valitud, saadab `s` sellele faile Taildropi kaudu, Tailscale'i failiedastuse kaudu, mis on kiireim viis faili oma telefoni või teise sülearvutisse teisaldamiseks. `c` kopeerib masina IP, `n` selle nime ja `d` selle täieliku DNS-nime. Igal masina real on ka saatmisnupp, kui eelistad klõpsata. Sama asi terminalist on `omarchy tailscale send <machine> [file...]`. Vaata lisateabe saamiseks [võrgundus](36-networking.md).

**Dropbox** paneel tegeleb sisselogimisega, näitab, kui palju salvestusruumi oled kasutanud, ja loetleb hiljuti sünkroonitud faile.

Kummagi teenuse eemaldamine võtab selle vidina ülemiselt ribalt tagasi maha.

## Heli ja Bluetooth

Kaks paneeli katavad kõike selle kohta, mida sa kuuled ja mis sind kuuleb: Audio klahviga `Super + Ctrl + A` ja Bluetooth klahviga `Super + Ctrl + B`. Mõlemad avanevad ka nende ikoonidelt ülemisel ribal.

### Bluetoothi kõrvaklappide, kõlarite, hiirte ja klaviatuuride ühendamine

1. Pane seade sidumisrežiimi. See on tavaliselt pikk vajutus selle toite- või Bluetoothi nupul, kuni tuli vilgub.
2. Ava Bluetoothi paneel klahviga `Super + Ctrl + B`. See skannib kohe, kui see avaneb. Kui Bluetooth on väljas, lülita see esmalt paneelil sisse.
3. Leia seade jaotise _AVAILABLE_ alt ja vajuta _Pair_.

See on kõik. Seade liigub üles jaotisesse _CONNECTED_ ja edaspidi ühendab see end ise uuesti, kui see läheduses sisse lülitatakse. See püsib paneelil jaotise _PAIRED_ all, kuni see on eemal, kus saad selle käsitsi _Connect_ abil ühendada, _Disconnect_ abil lahutada või _Forget_ abil unustada, et otsast alustada.

Kui heli tuleb pärast kõrvaklappide ühendamist endiselt sülearvutist, vali need Audio paneelil väljundiks.

### Heli väljundi ja sisendi valimine

Audio paneelil on kolm osa:

- _OUTPUT_ sisaldab helitugevust ja iga kohta, kuhu heli saab minna: sülearvuti kõlarid, kõrvaklapid, HDMI kaudu monitor, Bluetoothi kõlar. Klõpsa ühel, et saata kõik sinna, kaasa arvatud see, mis juba mängib. Mürasummutusega AirPods näitavad siin ka oma akut ja kolme kuulamisrežiimi: _Noiseless_ blokeerib maailma välja, _Adaptive_ kohandub sellega ja _Transparent_ laseb selle sisse.
- _INPUT_ teeb sama mikrofonide puhul.
- _SOURCES_ loetleb iga rakenduse, mis parasjagu heli teeb, koos oma helitugevusega, nii et saad keerata ühe brauserikaardi või mängu vaiksemaks, puudutamata ülejäänut. See ilmub ainult siis, kuni midagi mängib.

Klaviatuuril teevad helitugevuse ja vaigistamise klahvid seda, mida ootad, ning `Alt` koos helitugevuse suurendamise või vähendamisega liigub peenemate sammudega. `Shift + Mute` hüppab järgmisele väljundile, mis on kiire viis kõlarite ja kõrvaklappide vahel vahetamiseks. Mikrofoni vaigistamise klahv vaigistab mikrofoni.

### Terminalist

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy bluetooth status` | Kas Bluetooth on sees ja mis on ühendatud |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetoothi raadio, mis jääb meelde taaskäivituste vahel |
| `omarchy bluetooth scan` | Otsi lähedalasuvaid seadmeid |
| `omarchy bluetooth pair "AirPods Pro"` | Seo, usalda ja ühenda seade nime või aadressi järgi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama, mis paneeli nupud |
| `omarchy audio output switch` | Hüppa järgmisele väljundile |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Helitugevus või `+1` ja `-1` peenemate sammude jaoks |
| `omarchy audio input mute` | Vaigista mikrofon või tühista selle vaigistus |

Kui heli või Bluetooth lakkab üldse töötamast, vaata [tõrkeotsing](50-troubleshooting.md).

## Näidikud

Väike kobar keskel on näidikute vidin. Need on olekumärgid režiimide jaoks, mille oled sisse lülitanud: ära sega, öövalgus, järjekorras olev [meeldetuletus](13-reminders.md), aktiivne ekraanisalvestus ja ärkvel püsimine, pluss hoiatused, enamikus teemades punased, kuni paroolita sudo või [paroolita sisselogimine](49-security.md#passwordless-login) on sees. Need süttivad, kui režiim on aktiivne, ja püsivad muidu eemal. Hõlju kohe nende kõrval, kus passiivsed istuksid, ja need tuhmuvad sisse hämardatult, nii et saad ühel klõpsata selle sisselülitamiseks, teadmata selle kiirklahvi. Aktiivsel klõpsamine lülitab selle tagasi välja. Veel üks on ainult oleku jaoks: kaugseanss süttib punaselt, kuni keegi on selle masinaga gliffi kaudu ühendatud. Režiimid ise on kaetud jaotises [lülitid](16-toggles-idle-screensaver.md).

Kuni [Omarchy Dictation](15-text-extraction-dictation.md) kuulab, ilmub ribale mikrofon. Klõpsa sellel salvestamise peatamiseks ja teksti kleepimiseks.

Kui eelistad, et need oleksid alati nähtavad, määra `alwaysShow` väärtuseks `true` kirjel `omarchy.indicators` [konfiguratsioonifailis](#the-config-file). Ja kui hoolid ainult mõnest neist, loetle soovitud kirjes `items`: `["Dnd", "Reminder", "NightLight"]`. Sul võib olla rohkem kui üks näidikute vidin, nii et erinevad jaotised saavad näidata erinevaid alamhulki.

## Riba ümberpaigutamine

Asjade teisaldamiseks ei pea sa konfiguratsioonifaili avama. Sa teed seda hiirega:

- **Liiguta riba.** Haara riba tühjast lapist keskkoha ümber ja lohista see teise ekraaniserva poole ning riba liigub sinna. Vasak, parem, ülemine või alumine serv sobivad kõik ja iga vidin kohandub (vertikaalsed ribad langevad tagasi kompaktsetele ainult ikoonidega vormidele). Klõps-ja-hoia alustab sama lohistamist.
- **Muuda selle tausta.** Tee samal tühjal kohal topeltvasakklõps riba tausta vahetamiseks läbipaistvast klaasjaks ja läbipaistmatuks.
- **Liiguta vidinat.** Lohista iga vidinat selle ümberjärjestamiseks või teise jaotisse viskamiseks. Teised vidinad libisevad laiali, et teha ruumi sinna, kuhu see maandub.

Riba keskosa on kast: mis iganes selles on, püsib ühe rühmana keskel ja vidinad selle kummalgi küljel ripuvad selle servadest. Kuni vidinat lohistad, kuvatakse kast kontuurina või joonena üle riba, kui see on tühi, ja sa saad selle sisse või selle kõrvale kukutada. Kui kukutamine maanduks kasti, kasvab kast vidina vastuvõtmiseks.

Vidin, mida soovid käepärast, kuid mitte alati nähtaval, võib minna salve sahtlisse: lohista see salve peale ja sahtel avaneb selle vastuvõtmiseks. See istub seal rakenduste ikoonide järel, ilmub iga kord, kui sahtel ilmub, ja hoiab oma sahtli lahti, kuni selle paneel on üleval. Lohista see ribale tagasi selle tagasipanemiseks.

Kui eelistad menüüst valida, on _Appearance > Menu Bar_ all asukoht ja _Background_ valib, kuidas riba joonistatakse: _Opaque_, _Glassy_ (läbipaistev, taga olev hägustatud) või _Clear_.

Samatel asjadel on käsud, mida sa soovid [dotfiles](44-dotfiles.md) seadistuse jaoks:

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

Veel kolm vidinat on sisse ehitatud ja vaikimisi väljas riba jaoks, mis töötab nagu see arvutil, millelt sa tulid. Need kuvatakse üla- või alaosas oleval ribal.

| Vidin | Mis see on | Lülita see sisse |
| --- | --- | --- |
| Akende loend | Tööala aknad ikooni ja pealkirja järgi. Klõpsa ühel sellele keskendumiseks või selle minimeerimiseks, milles sa oled; keskmine klõps sulgeb selle | `omarchy plugin enable omarchy.window-list` |
| Menüüriba | Menüüd rakenduse jaoks, milles sa oled, ja selle akende jaoks ning üks süsteemi jaoks, kui Omarchy menüü pole ribal | `omarchy plugin enable omarchy.menu-bar` |
| Ekraani pealkiri | Omarchy versioon ja vaba mälu | `omarchy plugin enable omarchy.screen-title` |

Akende loend ja menüüriba toovad minimeeritud aknad ka tagasi. Ilma kummatagi tuleb väljas olev dokk välja, kuni aken on minimeeritud.

Omarchy menüü võib kanda oma logo kõrval sõna, näiteks Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menüü avaneb ekraani keskel. Et see avaneks selle nupu vastu, nagu start-menüü teeb:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Riba peitmine

`Super + Shift + Space` lülitab riba välja ja tagasi sisse. Paneelid ja kiirklahvid töötavad edasi, sa saad lihtsalt pikslid tagasi. See on ka menüüs jaotises _Appearance > Menu Bar > Hide_.

## Konfiguratsioonifail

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

Iga vidin on üks kirje ühes viiest paigutuse massiivist ja selle sätted asuvad sellel kirjel samal real. Eraldi sätete faili pole ja alamobjekti `config` pole. Kella `format`, `formatAlt` (millele paremklõps vahetab) ja `verticalFormat` elavad kõik sealsamas kirjel `{ "id": "omarchy.clock" }`.

`center` on kast riba keskel: kõik selles on ekraanil ühe rühmana keskel. `centerBegin` ja `centerEnd` ripuvad kasti kummalgi küljel, mis on viis, kuidas kell püsib täpselt keskel, isegi kui ilm ja värskenduse märk tulevad ja lähevad. Pane rohkem kui üks vidin kirjele `center` ja need on koos keskel; jäta see tühjaks ja `centerBegin` ning `centerEnd` kohtuvad riba keskel.

Üks reegel, mis tasub endasse juurutada: **kui sul on oma `shell.json`, siis see loeb**. Kuni sa midagi ei kohanda, loeb kest Omarchy vaikefaili. Sel hetkel, kui lohistad vidinat, käivitad `omarchy bar` või muudad faili ise, kuulub see sulle. Omarchy ei ühenda oma vaikeväärtusi sinu faili, nii et uued vaikevidinad tulevastes Omarchy väljaannetes ei ilmu sinu ribale automaatselt. `omarchy bar defaults` paneb tarnitud paigutuse tagasi iga kord, kui soovid puhast lehte.

Sama fail hoiab ka sinu jõudeoleku ajastusi ülemisel tasemel, väljaspool võtit `bar`. Vaata [jõudeolek](16-toggles-idle-screensaver.md#idle).
