# Ülemine riba

Riba ekraani ülaääres on ülemine riba. See näitab sinu tööruume, kella ning heli, võrgu, aku ja muu olekut ning iga ikoon sellel avab paneeli, kus sa neid asju muudad. See on ainus töölaua osa, mis on alati ekraanil, seega tasub teada, mida kõik need väikesed märgid teevad.

Ülemine riba on osa Omarchy kestast, ühest programmist, mis joonistab ka menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Seepärast sobitub see teemaliselt täiuslikult kõigega muuga ja seepärast avaneb paneel silmapilkselt, selle asemel et käivitada uut rakendust.

## Mis sellel vaikimisi on

Ülemisel ribal on kolm jaotist:

- **Vasakul:** Omarchy logo (mis avab Omarchy menüü) ja tööruumide indikaatorid.
- **Keskel:** oleku[indikaatorid](#indicators), kell, Elsewhen (maailmakell), ilm ja Omarchy värskenduse märk.
- **Paremal:** süsteemisalv (töötavate rakenduste ikoonid), klaviatuuripaigutus, agendid, bluetooth, heli, võrk, ekraan ja toide. Kui mitu inimest [jagavad arvutit](49-security.md#sharing-a-computer), on lõpus ikoon nende vahel vahetamiseks.

![Ülemise riba vasak osa: Omarchy logo ja tööruumide numbrid](images/top-bar-left.webp)
![Ülemise riba keskosa: olekuindikaatorid, kell, maailmakell ja ilm](images/top-bar-center.webp)

![Ülemise riba parem osa: salv, seejärel agendid, bluetooth, heli, ekraan, võrk ja toide](images/top-bar-right.webp)

Mõned neist ilmuvad ainult siis, kui neil on midagi öelda:

- Klaviatuuripaigutus ilmub ainult siis, kui oled seadistanud rohkem kui ühe paigutuse või sisestusviisi.
- Värskenduse märk ilmub ainult siis, kui Omarchy värskendus ootab.
- Kaameravidin ilmub paremale sel ajal, kui sinu veebikaamera on kasutusel, koos selle pildi gamma, kontrasti ja küllastusega.
- Shure MV7+ vidin ilmub paremale sel ajal, kui see mikrofon on ühendatud.

## Klõpsamine

Peaaegu iga vidin teeb midagi vasaku, parema ja keskmise klõpsu korral ning mitu reageerib kerimisele. See on osa, millest inimesed mööda vaatavad: parem ja keskmine nupp on kohad, kuhu on peidetud palju head kraami.

| Vidin | Vasak | Parem | Keskmine / kerimine |
| --- | --- | --- | --- |
| Menüü | Omarchy menüü | Uus terminal | — |
| Tööruumid | Fokuseeri see tööruum sellel monitoril | — | Kerimine: järgmine/eelmine tööruum |
| Kell | Kalendri hüpikaken | Vaheta sildi vormingut järjest | Keskmine: ajavööndi valija |
| Maailmakell | Maailmakella paneel | Värskenda | Keskmine: värskenda |
| Ilm | Ilmaprognoosi hüpikaken | Täielik ilm teavitusena | Keskmine: värskenda |
| Heli | Helipaneel | Vaigista | Keskmine: paneel · kerimine: helitugevus |
| Mikrofon | Vaigista mikrofon | — | Keskmine: helipaneel · kerimine: sisendi helitugevus |
| Võrk | Võrgupaneel | — | — |
| Bluetooth | Bluetoothi paneel | Lülita raadio sisse/välja | — |
| Ekraan | Ekraanipaneel | — | Kerimine: heledus |
| Toide | Toitepaneel | Lülita aku protsendi näitamine sisse/välja | — |
| Meedia | Esita/peata | Kaanepildi hüpikaken | Keskmine: järgmine · kerimine: eelmine/järgmine |
| Agendid | Agentide paneel | Käivita oma agent | Keskmine: värskenda kasutust |
| Salv | Hõlju sahtli näitamiseks | Paremklõps noolel haldamiseks | — |
| Omarchy värskendus | Käivita värskendus | — | — |

Kõik selles tabelis olev ei ole sinu ülemisel ribal karbist võttes olemas. Meediavidin (mis praegu mängib, koos keriva loo ja esitajaga) ja mikrofonividin on mõlemad sisse ehitatud, kuid vaikimisi välja lülitatud. Lisa need, kui soovid, nagu on kirjeldatud jaotises [riba ümberkorraldamine](#rearranging-the-bar).

## Paneelid

Ülemise riba ikoonil klõpsamine avab paneeli, mis on korralik hüpikaken liugurite, loendite ja klaviatuuriga navigeerimisega, mitte kohtspikker. Igal ühel on ka kiirklahv, nii et sa ei pea kunagi sihtima 16-pikslist märki:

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
| `Super + Ctrl + 1-9` | Lülita parempoolse jaotise n-ndat paneeli sisse/välja |

Bluetooth, Heli, Ekraan ja Toide on ka Omarchy menüüs jaotise _Seadistamine > Riistvara_ all ning Wi-Fi jaotise _Seadistamine > Võrk_ all, igaüks nii kaua, kuni selle ikoon on ribal.

Paneelid ei ole näidikud. Need on kohad, kus sa asja tegelikult ära teed:

- **Heli** paneelil on peamine helitugevuse liugur, väljundseadme valija ja iga rakenduse oma mikser, nii et saad keerata selle ühe brauserikaardi vaiksemaks, ilma kõike muud puudutamata.
- **Võrk** otsib Wi-Fi võrke, näitab signaali tugevust, loob ühenduse ja laseb sul valida DNS-i pakkuja.
- **Bluetooth** loetleb sinu seadmed koos ühendamise/lahutamise ja aku tasemetega. Uue sidumist käsitletakse jaotises [heli ja Bluetooth](#sound-and-bluetooth).
- **Toide** näitab sinu aku laetust, mahtuvust ja tervist ning seda, kui palju akut viimane unerežiim kasutas. See joonistab viimase 24 tunni aku taseme ja toitel oldud aja (hõlju tunni kohal, et näha, mida see kasutas) koos sinu ekraani sisselülitatud ajaga. See piirab ka laadimist aku säästmiseks (ühekordse täislaadimisega 100%-ni reisimise ajaks) ja vahetab toiteprofiile (see jätab meelde eraldi valiku aku ja AC jaoks).
- **Ekraan** näitab üht ekraani korraga koos selle heleduse, teksti suuruse, mõõtkava, eraldusvõime ja värskendussagedusega. Rohkem kui ühe ekraani korral näitab all olev kaart neid kõiki nende suhtelistes suurustes: lohista üks teise kõrvale nende korraldamiseks, paremklõpsa ühel selle pööramiseks või vaheta kogu seadistus valikute Extend ja Mirror vahel. Vaata lisateabe saamiseks [monitorid](34-monitors.md).
- **Kell** avab kuuvõrgustiku ISO nädalanumbrite ja kuude kaupa liikumisega.
- **Maailmakell** hoiab iga linna jaoks ühe rea koos selle ilma ja sellega, kuidas selle päev kulgeb. Otsing leiab nii linnu kui ka ajavööndeid, nii et Fort Lauderdale on Fort Lauderdale, mitte New York. Kui ülemine rida nimetab valet linna, klõpsa sellel ja ütle, kus sa oled. Vali koht teises ajavööndis ja süsteemikell liigub ka sinna, mis on reisimisel käepärane. Hõlju linna kohal ja klõpsa inimese nuppu, et öelda, kes seal elab: lihtsad nimed või `@` GitHubi kasutajanimed, et tuua kaasa nende näod.

Iga paneel võtab vastu nii klaviatuuri kui ka hiire: nooled liiguvad, `Return` aktiveerib, `Tab` liigub naaberpaneelile ja `Esc` sulgeb.

`Super + Ctrl + 1-9` loendab paneele parempoolses jaotises vasakult paremale, jättes salve vahele, kuna sellel ei ole oma paneeli. Nii vastab number ikoonile, millele sa osutaksid.

### Tailscale and Dropbox

Veel kaks vidinat ilmuvad ülemisele ribale alles siis, kui installid vastava teenuse jaotisest _Installi > Teenus_, ja mõlemad teevad enamat kui ainult oleku teatamine. Teenuste endi kohta vaata [kommertsrakendused ja -teenused](22-commercial-apps-services.md).

**Tailscale**'i paneel ühendab ja lahutab sinu tailnet'i (privaatvõrgu, mille Tailscale sinu masinatest teeb), vahetab kontode vahel ja valib väljumis­sõlme, masina, mille kaudu sinu internetiliiklus välja läheb (selles loendis ilmuvad nii sinu enda masinad kui ka Mullvadi piirkonnad).

See sirbib ka sinu masinaid. Kui üks on valitud, saadab `s` sellele faile Taildropi kaudu, mis on Tailscale'i failiedastus ja kiireim viis faili telefoni või teise sülearvutisse liigutamiseks. `c` kopeerib masina IP, `n` selle nime ja `d` selle täieliku DNS-nime. Igal masina real on ka saatmisnupp, kui eelistad klõpsata. Sama asi terminalist on `omarchy tailscale send <machine> [file...]`. Vaata lisateabe saamiseks [võrgundus](36-networking.md).

**Dropboxi** paneel tegeleb sisselogimisega, näitab, kui palju salvestusruumi oled kasutanud, ja loetleb hiljuti sünkroonitud faile.

Kummagi teenuse eemaldamine võtab selle vidina ülemiselt ribalt jälle maha.

## Heli ja Bluetooth

Kaks paneeli katavad kõik selle, mida sa kuuled ja mis sind kuuleb: Heli klahvidega `Super + Ctrl + A` ja Bluetooth klahvidega `Super + Ctrl + B`. Mõlemad avanevad ka nende ikoonidest ülemisel ribal.

### Bluetoothi kõrvaklappide, kõlarite, hiirte ja klaviatuuride ühendamine

1. Pane seade sidumisrežiimi. Tavaliselt on see pikk vajutus selle toite- või Bluetoothi nupul, kuni tuli hakkab vilkuma.
2. Ava Bluetoothi paneel klahvidega `Super + Ctrl + B`. See skannib kohe, kui avaneb. Kui Bluetooth on välja lülitatud, lülita see paneelil esmalt sisse.
3. Leia seade jaotise _SAADAVAL_ alt ja vajuta _Seo_.

See on kõik. Seade liigub üles jaotisse _ÜHENDATUD_ ja edaspidi ühendub see ise uuesti, kui see läheduses sisse lülitatakse. See püsib paneelis jaotise _SEOTUD_ all sel ajal, kui see on eemal, kus saad selle käsitsi _Ühendada_, _Lahutada_ või _Unustada_, et otsast alustada.

Kui heli tuleb pärast kõrvaklappide ühendamist endiselt sülearvutist, vali need helipaneelil väljundiks.

### Selle valimine, kust heli välja tuleb ja sisse läheb

Helipaneelil on kolm osa:

- _VÄLJUNDIL_ on helitugevus ja iga koht, kuhu heli saab minna: sülearvuti kõlarid, kõrvaklapid, HDMI kaudu monitor, Bluetoothi kõlar. Klõpsa ühel, et saata kõik sinna, kaasa arvatud see, mis juba mängib. Müra summutavate AirPodside puhul näidatakse siin ka nende akut ja kolme kuulamisrežiimi: _Müratu_ blokeerib maailma välja, _Kohanduv_ kohandub sellega ja _Läbipaistev_ laseb selle sisse.
- _SISEND_ teeb sama mikrofonide jaoks.
- _ALLIKAD_ loetleb iga rakenduse, mis praegu heli teeb, koos selle oma helitugevusega, nii et saad ühe brauserikaardi või mängu vaiksemaks keerata, ilma ülejäänut puudutamata. See ilmub ainult sel ajal, kui midagi mängib.

Klaviatuuril teevad helitugevuse ja vaigistamise klahvid seda, mida ootad, ning `Alt` koos helitugevuse suurendamise või vähendamisega liigub peenemate sammudega. `Shift + Mute` hüppab järgmise väljundi juurde, mis on kiire viis kõlarite ja kõrvaklappide vahel vahetamiseks. Mikrofoni vaigistamise klahv vaigistab mikrofoni.

### Terminalist

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy bluetooth status` | Kas Bluetooth on sisse lülitatud ja mis on ühendatud |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetoothi raadio, mis jääb meelde taaskäivituste vahel |
| `omarchy bluetooth scan` | Otsi lähedalasuvaid seadmeid |
| `omarchy bluetooth pair "AirPods Pro"` | Seo, usalda ja ühenda seade nime või aadressi järgi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama, mis paneeli nupud |
| `omarchy audio output switch` | Hüppa järgmise väljundi juurde |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Helitugevus või `+1` ja `-1` peenemate sammude jaoks |
| `omarchy audio input mute` | Vaigista mikrofon või tühista selle vaigistus |

Kui heli või Bluetooth lakkab üldse töötamast, vaata [tõrkeotsing](50-troubleshooting.md).

## Indikaatorid

Väike kobar keskel on indikaatorite vidin. Need on olekumärgid režiimide jaoks, mille oled sisse lülitanud: ära sega, öövalgus, järjekorras olev [meeldetuletus](13-reminders.md), aktiivne ekraanisalvestus ja ärkvel püsimine, lisaks hoiatused, enamikus teemades punased, sel ajal kui paroolita sudo või [paroolita sisselogimine](49-security.md#passwordless-login) on sisse lülitatud. Need süttivad, kui režiim on aktiivne, ja püsivad muidu eemal. Hõlju täpselt nende kõrval, kus mitteaktiivsed asuksid, ja need ilmuvad tuhmilt, nii et saad ühel klõpsata selle sisselülitamiseks, ilma selle kiirklahvi teadmata. Aktiivsel klõpsamine lülitab selle jälle välja. Veel üks on ainult oleku jaoks: kaugseanss süttib punaselt sel ajal, kui keegi on selle masinaga gliffi kaudu ühendatud. Režiime endid käsitletakse jaotises [lülitid](16-toggles-idle-screensaver.md).

Sel ajal kui [Omarchy Dictation](15-text-extraction-dictation.md) kuulab, ilmub ribale mikrofon. Klõpsa sellel salvestamise peatamiseks ja teksti kleepimiseks.

Kui eelistad, et need oleksid alati nähtavad, määra [konfiguratsioonifailis](#the-config-file) kirje `omarchy.indicators` puhul `alwaysShow` väärtuseks `true`. Ja kui hoolid ainult mõnest neist, loetle soovitud `items` all: `["Dnd", "Reminder", "NightLight"]`. Sul võib olla rohkem kui üks indikaatorite vidin, nii et eri jaotised saavad näidata eri alamhulki.

## Riba ümberkorraldamine

Sa ei pea asjade liigutamiseks konfiguratsioonifaili avama. Sa teed seda hiirega:

- **Liiguta riba.** Haara riba keskel olevast tühjast lapist ja lohista see teise ekraaniääre poole ning riba liigub sinna. Vasak, parem, ülemine ja alumine äär töötavad kõik ning iga vidin kohandub (vertikaalsed ribad langevad tagasi kompaktsetele ainult ikoonidega vormidele). Klõps ja all hoidmine alustab sama lohistamist.
- **Muuda selle tausta.** Topeltvasakklõps samal tühjal kohal laseb riba taustal ringelda läbipaistva, klaasja ja läbipaistmatu vahel.
- **Liiguta vidinat.** Lohista iga vidinat selle ümberkorraldamiseks või viska see teise jaotisse. Teised vidinad libisevad laiali, et teha ruumi kohale, kuhu see maandub.

Riba keskosa on kast: kõik, mis selles on, püsib ühe rühmana keskel ja selle mõlemal küljel olevad vidinad ripuvad selle äärte küljes. Vidina lohistamise ajal näidatakse kasti kontuurina või joonena üle riba, kui see on tühi, ning sa saad selle sisse või selle kõrvale kukutada. Kui kukutamine maanduks kastis, kasvab kast vidina vastuvõtmiseks.

Vidina, mida soovid käepärast, kuid mitte alati nähtaval, saab panna salve sahtlisse: lohista see salvele ja sahtel avaneb selle vastuvõtmiseks. See istub seal rakenduste ikoonide järel, ilmub iga kord, kui sahtel ilmub, ja hoiab oma sahtlit avatuna sel ajal, kui selle paneel on üleval. Lohista see tagasi ribale selle tagasipanekuks.

Kui eelistad menüüst valida, on jaotises _Välimus > Menüüriba_ asukoht ja _Taust_ valib, kuidas riba joonistatakse: _Läbipaistmatu_, _Klaasjas_ (läbinähtav, selle taga olev hägustatud) või _Läbipaistev_.

Samadel asjadel on käsud, mida soovid [dotfiles](44-dotfiles.md) seadistuse jaoks:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidina täielikuks lisamiseks või eemaldamiseks kasuta pluginakäske. `omarchy plugin list` prindib iga vidina, mida kest teab, koos selle id-ga, ja seejärel:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Tegumiriba või menüüriba

Veel kolm vidinat on sisse ehitatud ja vaikimisi välja lülitatud riba jaoks, mis töötab nagu riba arvutil, kust sa tulid. Need näitavad end üla- või alaääres oleval ribal.

| Vidin | Mis see on | Lülita see sisse |
| --- | --- | --- |
| Aknate loend | Tööruumi aknad ikooni ja pealkirja järgi. Klõpsa ühel selle fokuseerimiseks või selle minimeerimiseks, milles oled; keskmine klõps sulgeb selle | `omarchy plugin enable omarchy.window-list` |
| Menüüriba | Menüüd rakenduse jaoks, milles oled, ja selle akende jaoks ning üks süsteemi jaoks, kui Omarchy menüü ei ole ribal | `omarchy plugin enable omarchy.menu-bar` |
| Ekraani pealkiri | Omarchy versioon ja vaba mälu | `omarchy plugin enable omarchy.screen-title` |

Aknate loend ja menüüriba toovad ka minimeeritud aknad tagasi. Ilma kummata tuleb väljalülitatud dokk välja sel ajal, kui aken on minimeeritud.

Omarchy menüü võib kanda oma logo kõrval sõna, nagu Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menüü avaneb ekraani keskel. Selleks, et see avaneks selle asemel oma nupu vastas, nagu start-menüü teeb:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Riba peitmine

`Super + Shift + Space` lülitab riba välja ja tagasi sisse. Paneelid ja kiirklahvid töötavad edasi, saad lihtsalt pikslid tagasi. See on ka menüüs jaotise _Välimus > Menüüriba > Peida_ all.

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

Iga vidin on üks kirje ühes viiest paigutuse massiivist ja selle seaded asuvad sellel kirjel reasiseselt. Eraldi seadete faili ei ole ja `config` alamobjekti ei ole. Kella `format`, `formatAlt` (see, millele paremklõps järjest vahetab) ja `verticalFormat` elavad kõik täpselt seal kirjel `{ "id": "omarchy.clock" }`.

`center` on kast riba keskel: kõik selles olev on ekraanil ühe rühmana keskel. `centerBegin` ja `centerEnd` ripuvad kasti kummalgi küljel, mistõttu kell püsib täpselt keskel ka siis, kui ilm ja värskenduse märk tulevad ja lähevad. Pane `center` alla rohkem kui üks vidin ja need on koos keskel; jäta see tühjaks ja `centerBegin` ning `centerEnd` kohtuvad riba keskel.

Üks reegel, mis tasub endale selgeks teha: **kui sul on oma `shell.json`, siis loeb see**. Kuni sa midagi ei kohanda, loeb kest Omarchy vaikefaili. Hetkel, kui lohistad vidinat, käivitad `omarchy bar` või muudad faili ise, kuulub see sulle. Omarchy ei ühenda oma vaikeväärtusi sinu faili, nii et tulevaste Omarchy väljaannete uued vaikevidinad ei ilmu sinu ribale automaatselt. `omarchy bar defaults` paneb tarnitud paigutuse tagasi iga kord, kui soovid puhtalt lehelt alustada.

Sama fail hoiab ka sinu jõudeaja ajastusi ülemisel tasemel, väljaspool võtit `bar`. Vaata [jõudeaeg](16-toggles-idle-screensaver.md#idle).
