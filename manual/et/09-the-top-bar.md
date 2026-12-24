# Ülemine riba

Riba ekraani ülemises servas on ülemine riba. See näitab sinu tööruume, kella ning heli, võrgu, aku ja kõige muu olekut, ning iga ikoon sellel avab paneeli, kus sa neid asju muudad. See on ainus töölaua osa, mis on alati ekraanil, seega tasub teada, mida kõik need väikesed märgid teevad.

Ülemine riba on osa Omarchy kestast, ühestainsast programmist, mis joonistab ka menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Seepärast sobitub see täiuslikult kõige muuga ja seepärast avaneb paneel kohe, selle asemel et käivitada uus rakendus.

## Mis sellel vaikimisi on

Ülemisel ribal on kolm osa:

- **Vasakul:** Omarchy logo (mis avab Omarchy menüü) ja tööruumide indikaatorid.
- **Keskel:** oleku [indikaatorid](#indicators), kell, Elsewhen (maailmakell), ilm ja Omarchy värskenduse märk.
- **Paremal:** süsteemisalv (töötavate rakenduste ikoonid), klaviatuuripaigutus, agendid, bluetooth, heli, võrk, ekraan ja toide.

![Ülemise riba vasak pool: Omarchy logo ja tööruumide numbrid](images/top-bar-left.webp)
![Ülemise riba keskosa: olekuindikaatorid, kell, maailmakell ja ilm](images/top-bar-center.webp)

![Ülemise riba parem pool: salv, seejärel agendid, bluetooth, heli, ekraan, võrk ja toide](images/top-bar-right.webp)

Mõni neist ilmub ainult siis, kui tal on midagi öelda:

- Klaviatuuripaigutus ilmub ainult siis, kui oled seadistanud rohkem kui ühe paigutuse või sisestusmeetodi.
- Värskenduse märk ilmub ainult siis, kui Omarchy värskendus ootab.
- Paremal ilmub kaamera vidin, kuni veebikaamera on kasutusel, koos selle pildi gamma, kontrasti ja küllastusega.
- Paremal ilmub Shure MV7+ vidin, kuni see mikrofon on ühendatud.

## Klõpsamine

Peaaegu iga vidin teeb midagi vasaku, parema ja keskmise klõpsuga ning mitu neist reageerib kerimisele. See on osa, millest inimesed mööda vaatavad: parema ja keskmise nupu taga peitub palju head kraami.

| Vidin | Vasak | Parem | Keskmine / kerimine |
| --- | --- | --- | --- |
| Menüü | Omarchy menüü | Uus terminal | — |
| Tööruumid | Fookus sellele tööruumile sellel monitoril | — | Kerimine: järgmine/eelmine tööruum |
| Kell | Kalendri hüpikaken | Vaheta sildi vormingut järjest | Keskmine: ajavööndi valija |
| Maailmakell | Maailmakella paneel | Värskenda | Keskmine: värskenda |
| Ilm | Ilmaprognoosi hüpikaken | Täielik ilm teavitusena | Keskmine: värskenda |
| Heli | Heli paneel | Vaigista | Keskmine: paneel · kerimine: helitugevus |
| Mikrofon | Vaigista mikrofon | — | Keskmine: heli paneel · kerimine: sisendi helitugevus |
| Võrk | Võrgu paneel | — | — |
| Bluetooth | Bluetooth paneel | Lülita raadio ümber | — |
| Ekraan | Ekraani paneel | — | Kerimine: heledus |
| Toide | Toite paneel | Lülita aku protsent ümber | — |
| Meedia | Esita/peata | Kaane pildi hüpikaken | Keskmine: järgmine · kerimine: eelmine/järgmine |
| Agendid | Agentide paneel | Käivita oma agent | Keskmine: värskenda kasutust |
| Salv | Hõlju, et sahtel paljastada | Paremklõps noolel haldamiseks | — |
| Omarchy värskendus | Käivita värskendus | — | — |

Kõik selles tabelis ei ole sinu ülemisel ribal karbist välja võttes. Meedia vidin (mis praegu mängib, koos keriva loo ja esitajaga) ja mikrofoni vidin on mõlemad sisse ehitatud, kuid vaikimisi välja lülitatud. Lisa need, kui soovid, nagu on kirjeldatud jaotises [riba ümberpaigutamine](#rearranging-the-bar).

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
| `Super + Ctrl + 1-9` | Lülita parema osa n-ndat paneeli ümber |

Paneelid ei ole näidikud. Need on kohad, kus sa asja tegelikult teed:

- **Heli** paneelil on peamine helitugevuse liugur, väljundseadme valija ja rakendusepõhine mikser, nii et saad keerata maha selle ühe brauserikaardi, puudutamata kõike muud.
- **Võrk** otsib Wi-Fi võrke, näitab signaali tugevust, loob ühenduse ja laseb sul valida DNS-i pakkuja.
- **Bluetooth** loetleb sinu seadmed koos ühendamise/ühenduse katkestamise ja aku tasemetega. Uue seadme sidumine on kaetud jaotises [heli ja Bluetooth](#sound-and-bluetooth).
- **Toide** näitab sinu aku laetust, suurust ja tervist ning seda, kui palju akut viimane unerežiim kasutas. See joonistab viimase 24 tunni aku taseme ja toitel oldud aja graafiku (hõlju tunni kohal, et näha, mida see kasutas) koos sinu ekraani seesoleku ajaga. See piirab ka laadimist aku säästmiseks (ühekordse 100%-ni täislaadimisega reisimise ajaks) ja vahetab toiteprofiile (see jätab meelde eraldi valiku aku ja AC jaoks).
- **Ekraan** näitab üht ekraani korraga koos selle heleduse, teksti suuruse, skaala, eraldusvõime ja värskendussagedusega. Rohkem kui ühe ekraaniga näitab all olev kaart neid kõiki nende suhtelistes suurustes: lohista üks teise kõrvale nende paigutamiseks, paremklõpsa ühel selle pööramiseks või vaheta kogu seadistus Extend ja Mirror vahel. Vaata lisaks [monitorid](34-monitors.md).
- **Kell** avab kuuvõrgustiku ISO nädalanumbrite ja kuude vahetamisega.
- **Maailmakell** hoiab rida iga linna kohta koos selle ilma ja sellega, kuidas selle päev läheb. Otsing leiab nii linnu kui ka ajavööndeid, nii et Fort Lauderdale on Fort Lauderdale, mitte New York. Kui ülemisel real on vale linn, klõpsa sellel ja ütle, kus sa oled. Vali koht teises ajavööndis ja süsteemi kell liigub ka sinna, mis on reisimisel käepärane. Hõlju linna kohal ja klõpsa isiku nuppu, et öelda, kes seal elab: lihtsad nimed või `@` GitHub kasutajanimed, et tuua kaasa nende näod.

Iga paneel võtab vastu nii klaviatuuri kui ka hiire: nooled liiguvad, `Return` aktiveerib, `Tab` liigub naaberpaneelile ja `Esc` sulgeb.

`Super + Ctrl + 1-9` loendab paneele vasakult paremale paremas osas, jättes salve vahele, kuna sellel pole oma paneeli. Nii vastab number ikoonile, millele sa osutaksid.

### Tailscale ja Dropbox

Kaks vidinat ilmuvad ülemisele ribale ainult siis, kui installid vastava teenuse _Install > Service_ kaudu, ja mõlemad teevad enamat kui oleku teatamine. Teenuste endi kohta vaata [kommertsrakendused ja -teenused](22-commercial-apps-services.md).

**Tailscale** paneel ühendab ja katkestab sinu tailneti (privaatvõrgu, mille Tailscale sinu masinatest teeb), vahetab kontosid ja valib väljundsolme, masina, mille kaudu sinu internetiliiklus väljub (sinu enda masinad ja Mullvad piirkonnad ilmuvad mõlemad sellesse loendisse).

See sirvib ka sinu masinaid. Kui üks on valitud, `s` saadab sellele faile Taildropi kaudu, Tailscale failiedastuse kaudu, mis on kiireim viis faili telefoni või teise sülearvutisse liigutamiseks. `c` kopeerib masina IP, `n` selle nime ja `d` selle täieliku DNS-i nime. Igal masina real on ka saatmisnupp, kui eelistad klõpsata. Sama asi terminalist on `omarchy tailscale send <machine> [file...]`. Vaata lisaks [võrgundus](36-networking.md).

**Dropbox** paneel tegeleb sisselogimisega, näitab, kui palju salvestusruumi oled kasutanud, ja loetleb hiljuti sünkroonitud faile.

Kummagi teenuse eemaldamine võtab selle vidina ülemiselt ribalt tagasi maha.

## Heli ja Bluetooth

Kaks paneeli katavad kõike selle kohta, mida sa kuuled ja mis sind kuuleb: Heli `Super + Ctrl + A` peal ja Bluetooth `Super + Ctrl + B` peal. Mõlemad avanevad ka nende ikoonidelt ülemisel ribal.

### Bluetooth kõrvaklappide, kõlarite, hiirte ja klaviatuuride ühendamine

1. Pane seade sidumisrežiimi. Tavaliselt on see pika vajutusega selle toite- või Bluetooth nupul, kuni tuli hakkab vilkuma.
2. Ava Bluetooth paneel `Super + Ctrl + B` abil. See otsib kohe, kui avaneb. Kui Bluetooth on välja lülitatud, lülita see paneelil esmalt sisse.
3. Leia seade _AVAILABLE_ alt ja vajuta _Pair_.

See on kõik. Seade liigub üles _CONNECTED_ alla ja edaspidi ühendab see ennast ise uuesti, kui see läheduses sisse lülitatakse. See püsib paneelil _PAIRED_ all, kuni see on eemal, kus saad selle käsitsi _Connect_ abil ühendada, _Disconnect_ abil lahti ühendada või _Forget_ abil unustada, et otsast alustada.

Kui heli tuleb pärast kõrvaklappide ühendamist endiselt sülearvutist, vali need Heli paneelil väljundiks.

### Heli väljundi ja sisendi valimine

Heli paneelil on kolm osa:

- _OUTPUT_ sisaldab helitugevust ja iga kohta, kuhu heli võib minna: sülearvuti kõlarid, kõrvaklapid, monitor HDMI kaudu, Bluetooth kõlar. Klõpsa ühel, et saata kõik sinna, sealhulgas see, mis juba mängib.
- _INPUT_ teeb sama mikrofonide jaoks.
- _SOURCES_ loetleb iga rakenduse, mis praegu heli teeb, oma helitugevusega, nii et saad keerata maha ühe brauserikaardi või mängu, puudutamata ülejäänut. See ilmub ainult siis, kuni midagi mängib.

Klaviatuuril teevad helitugevuse ja vaigistamise klahvid seda, mida ootad, ning `Alt` koos helitugevuse suurendamise või vähendamisega liigub peenemate sammudega. `Shift + Mute` hüppab järgmisele väljundile, mis on kiire viis kõlarite ja kõrvaklappide vahel vahetamiseks. Mikrofoni vaigistamise klahv vaigistab mikrofoni.

### Terminalist

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy bluetooth status` | Kas Bluetooth on sees ja mis on ühendatud |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth raadio, mis jääb meelde taaskäivituste vahel |
| `omarchy bluetooth scan` | Otsi läheduses olevaid seadmeid |
| `omarchy bluetooth pair "AirPods Pro"` | Seo, usalda ja ühenda seade nime või aadressi järgi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama, mis paneeli nupud |
| `omarchy audio output switch` | Hüppa järgmisele väljundile |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Helitugevus või `+1` ja `-1` peenete sammude jaoks |
| `omarchy audio input mute` | Vaigista mikrofon või tühista selle vaigistus |

Kui heli või Bluetooth lakkab üldse töötamast, vaata [tõrkeotsing](50-troubleshooting.md).

## Indikaatorid

Väike kobar keskel on indikaatorite vidin. Need on olekumärgid režiimide jaoks, mille oled sisse lülitanud: ära sega, öövalgus, järjekorras [meeldetuletus](13-reminders.md), aktiivne ekraanisalvestus ja ärkvel püsimine, pluss punased hoiatused, kuni paroolita sudo või [paroolita sisselogimine](49-security.md#passwordless-login) on sees. Need süttivad, kui režiim on aktiivne, ja püsivad muidu eemal. Hõlju täpselt nende kõrval, kus passiivsed asuksid, ja need ilmuvad tuhmunult, nii et saad ühel klõpsata selle sisselülitamiseks, teadmata selle kiirklahvi. Aktiivsel klõpsamine lülitab selle tagasi välja. Veel üks on ainult olek: kaugseanss süttib punaselt, kuni keegi on selle masinaga gliff kaudu ühendatud. Režiimid ise on kaetud jaotises [lülitid](16-toggles-idle-screensaver.md).

Kui eelistad, et need oleksid alati nähtavad, sea `alwaysShow` väärtuseks `true` `omarchy.indicators` kirjel [seadistusfailis](#the-config-file). Ja kui hoolid ainult mõnest neist, loetle need, mida soovid, `items` all: `["Dnd", "Reminder", "NightLight"]`. Sul võib olla rohkem kui üks indikaatorite vidin, nii et eri osad saavad näidata eri alamhulki.

## Riba ümberpaigutamine

Sa ei pea asjade liigutamiseks seadistusfaili avama. Sa teed seda hiirega:

- **Liiguta riba.** Haara riba tühjast lapist keskkoha ümber ja lohista seda teise ekraaniserva poole, ja riba liigub sinna. Vasak, parem, ülemine või alumine kõik töötavad ja iga vidin kohaneb (vertikaalsed ribad langevad tagasi kompaktsetele ainult ikoonidega vormidele). Klõps ja all hoidmine alustab sama lohistamist.
- **Muuda selle tausta.** Topelt-vasakklõps samal tühjal kohal, et riba tausta järjest vahetada läbipaistvast klaasjaks läbipaistmatuks.
- **Liiguta vidinat.** Lohista iga vidinat selle ümberjärjestamiseks või teise ossa viskamiseks. Teised vidinad libisevad laiali, et teha ruumi kohta, kuhu see maandub.

Riba keskosa on kast: mis iganes selles on, püsib ühe rühmana keskel, ja vidinad selle mõlemal küljel ripuvad selle servadest. Kuni vidinat lohistad, näidatakse kasti kontuurina või joonena üle riba, kui see on tühi, ja saad selle sisse või selle kõrvale kukutada. Kui kukutamine maanduks kasti, kasvab kast vidina sisse võtmiseks.

Vidin, mida soovid lähedal hoida, kuid mitte alati silma all, võib minna salve sahtlisse: lohista see salvele ja sahtel avaneb selle vastuvõtmiseks. See istub seal rakenduste ikoonide järel, ilmub alati, kui sahtel ilmub, ja hoiab oma sahtli avatuna, kuni selle paneel on üleval. Lohista see tagasi ribale, et see tagasi panna.

Kui eelistad menüüst valida, _Appearance > Menu Bar_ sisaldab asendit ja _Background_ valib, kuidas riba joonistatakse: _Opaque_, _Glassy_ (läbipaistev, taga olev hägustatud) või _Clear_.

Samadel asjadel on käsud, mis on see, mida soovid [dotfiles](44-dotfiles.md) seadistuse jaoks:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidina täielikuks lisamiseks või eemaldamiseks kasuta pistikprogrammi käske. `omarchy plugin list` prindib iga vidina, mida kest teab, koos selle id-ga, ja seejärel:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Riba peitmine

`Super + Shift + Space` lülitab riba välja ja tagasi sisse. Paneelid ja kiirklahvid töötavad endiselt, saad lihtsalt pikslid tagasi. See on ka menüüs _Appearance > Menu Bar > Hide_ all.

## Seadistusfail

Kõik see on salvestatud `~/.config/omarchy/shell.json` faili `bar` võtme alla. Siin on kärbitud versioon:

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

Iga vidin on üks kirje ühes viiest paigutuse massiivist ja selle seaded asuvad sellel kirjel sees. Eraldi seadete faili pole ja `config` alamobjekti pole. Kella `format`, `formatAlt` (millele paremklõps järjest vahetab) ja `verticalFormat` elavad kõik otse seal `{ "id": "omarchy.clock" }` peal.

`center` on kast riba keskel: kõik selles on ekraanil ühe rühmana keskel. `centerBegin` ja `centerEnd` ripuvad kasti mõlemal küljel, mis on viis, kuidas kell püsib täpselt keskel isegi siis, kui ilm ja värskenduse märk tulevad ja lähevad. Pane `center` sisse rohkem kui üks vidin ja need on koos keskel; jäta see tühjaks ja `centerBegin` ja `centerEnd` kohtuvad riba keskel.

Üks reegel tasub sisemiseks muuta: **kui sul on oma `shell.json`, siis see loeb**. Kuni sa midagi ei kohanda, loeb kest Omarchy vaikefaili. Hetkel, kui lohistad vidinat, käivitad `omarchy bar` või muudad faili ise, kuulub see sulle. Omarchy ei ühenda oma vaikeseadeid sinu faili, nii et tulevaste Omarchy väljalasete uued vaikimisi vidinad ei ilmu sinu ribale automaatselt. `omarchy bar defaults` paneb tarnitud paigutuse tagasi iga kord, kui soovid puhast lehte.

Sama fail hoiab ka sinu jõudeoleku ajastusi ülemisel tasemel, väljaspool `bar` võtit. Vaata [jõudeolek](16-toggles-idle-screensaver.md#idle).
