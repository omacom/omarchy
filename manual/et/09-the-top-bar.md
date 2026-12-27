# Ülemine riba

Ekraani ülaosas olev riba on ülemine riba. See näitab sinu tööruume, kella ning heli, võrgu, aku ja kõige muu olekut ning iga ikoon sellel avab paneeli, kus sa neid asju muudad. See on ainus töölaua osa, mis on alati ekraanil, nii et tasub teada, mida kõik need väikesed märgid teevad.

Ülemine riba on osa Omarchy kestast, ühest programmist, mis joonistab ka menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Seepärast sobitub see kõigega muuga ideaalselt kokku ja seepärast avaneb paneel kohe, selle asemel et käivitada uus rakendus.

## Mis sellel vaikimisi on

Ülemisel ribal on kolm osa:

- **Vasakul:** Omarchy logo (mis avab Omarchy menüü) ja tööruumide näidikud.
- **Keskel:** oleku [näidikud](#indicators), kell, Elsewhen (maailmakell), ilm ja Omarchy värskenduse märk.
- **Paremal:** süsteemisalv (töötavate rakenduste ikoonid), klaviatuuripaigutus, agendid, bluetooth, heli, võrk, ekraan ja toide.

![Ülemise riba vasak pool: Omarchy logo ja tööruumide numbrid](images/top-bar-left.webp)
![Ülemise riba keskosa: olekunäidikud, kell, maailmakell ja ilm](images/top-bar-center.webp)

![Ülemise riba parem pool: salv, seejärel agendid, bluetooth, heli, ekraan, võrk ja toide](images/top-bar-right.webp)

Mõni neist ilmub ainult siis, kui sellel on midagi öelda:

- Klaviatuuripaigutus ilmub ainult siis, kui oled seadistanud rohkem kui ühe paigutuse või sisestusmeetodi.
- Värskendusmärk ilmub ainult siis, kui Omarchy värskendus ootab.
- Paremal ilmub kaameravidin, kuni veebikaamera on kasutusel, koos selle pildi gamma, kontrasti ja küllastusega.
- Paremal ilmub Shure MV7+ vidin, kuni see mikrofon on ühendatud.

## Klõpsamine

Peaaegu iga vidin teeb vasaku, parema ja keskmise klõpsu korral midagi ning mitu reageerib kerimisele. See on osa, millest inimesed mööda vaatavad: parema ja keskmise nupu taga peitub palju head kraami.

| Vidin | Vasak | Parem | Keskmine / kerimine |
| --- | --- | --- | --- |
| Menüü | Omarchy menüü | Uus terminal | — |
| Tööruumid | Fookusta see tööruum sellel monitoril | — | Kerimine: järgmine/eelmine tööruum |
| Kell | Kalendri hüpikaken | Vaheta sildi vormingut tsükliliselt | Keskmine: ajavööndi valija |
| Maailmakell | Maailmakella paneel | Värskenda | Keskmine: värskenda |
| Ilm | Ilmaprognoosi hüpikaken | Täielik ilm teavitusena | Keskmine: värskenda |
| Heli | Helipaneel | Vaigista | Keskmine: paneel · kerimine: helitugevus |
| Mikrofon | Vaigista mikrofon | — | Keskmine: helipaneel · kerimine: sisendi helitugevus |
| Võrk | Võrgupaneel | — | — |
| Bluetooth | Bluetoothi paneel | Lülita raadio sisse/välja | — |
| Ekraan | Ekraanipaneel | — | Kerimine: heledus |
| Toide | Toitepaneel | Lülita aku protsendi näitamine sisse/välja | — |
| Meedia | Esita/peata | Albumipildi hüpikaken | Keskmine: järgmine · kerimine: eelmine/järgmine |
| Agendid | Agentide paneel | Käivita oma agent | Keskmine: värskenda kasutust |
| Salv | Sahtli avamiseks hõlju kohal | Halda paremklõpsuga noolel | — |
| Omarchy värskendus | Käivita värskendus | — | — |

Kõik selles tabelis olev ei ole sinu ülemisel ribal karbist võttes olemas. Meediavidin (mis praegu mängib, koos keriva loo ja esitajaga) ja mikrofonividin on mõlemad sisse ehitatud, kuid vaikimisi välja lülitatud. Lisa need, kui soovid, nagu on kirjeldatud jaotises [riba ümberpaigutamine](#rearranging-the-bar).

## Paneelid

Ülemise riba ikoonil klõpsamine avab paneeli, mis on korralik hüpikaken liugurite, loendite ja klaviatuuriga navigeerimisega, mitte kohtspikker. Igal neist on ka kiirklahv, nii et sa ei pea kunagi sihtima 16-pikslist märki:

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
| `Super + Ctrl + 1-9` | Lülita parempoolses osas sisse/välja n-es paneel |

Bluetooth, heli, ekraan ja toide on ka Omarchy menüüs jaotuses _Seadistus > Riistvara_ ning Wi-Fi jaotuses _Seadistus > Võrk_, igaüks nii kaua, kuni selle ikoon on ribal.

Paneelid ei ole ainult näidikud. Need on kohad, kus sa asja tegelikult teed:

- **Helil** on peamine helitugevuse liugur, väljundseadme valija ja iga rakenduse mikser, nii et saad selle ühe brauserikaardi vaiksemaks keerata, ilma kõike muud puudutamata.
- **Võrk** otsib Wi-Fi-võrke, näitab signaali tugevust, ühendab ja laseb sul DNS-i pakkuja valida.
- **Bluetooth** loetleb sinu seadmed koos ühendamise/lahutamise ja akutasemetega. Uue sidumine on kaetud jaotises [heli ja Bluetooth](#sound-and-bluetooth).
- **Toide** näitab sinu aku laetust, suurust ja tervist ning seda, kui palju akut viimane uni kasutas. See joonistab viimase 24 tunni akutaseme ja toitel oldud aja (hõlju tunni kohal, et näha, mida see kasutas) koos sinu ekraani seesoleku ajaga. See piirab ka laadimist, et akut säästa (ühekordse 100%-ni täislaadimisega reisimise ajaks), ja vahetab toiteprofiile (see jätab aku ja AC jaoks eraldi valiku meelde).
- **Ekraan** näitab üht ekraani korraga koos selle heleduse, teksti suuruse, mastaabi, eraldusvõime ja värskendussagedusega. Rohkem kui ühe ekraani korral näitab all olev kaart neid kõiki nende suhteliste suurustega: lohista üks teise kõrvale nende paigutamiseks, paremklõpsa üht selle pööramiseks või vaheta kogu seadistus režiimide Extend ja Mirror vahel. Vaata lisateabe saamiseks [monitore](34-monitors.md).
- **Kell** avab kuuvõrgustiku ISO nädalanumbrite ja kuude kaupa liikumisega.
- **Maailmakell** hoiab iga linna jaoks üht rida koos selle ilma ja sellega, kuidas selle päev läheb. Otsing leiab nii linnu kui ka ajavööndeid, nii et Fort Lauderdale on Fort Lauderdale, mitte New York. Kui ülaosas olev rida nimetab vale linna, klõpsa sellel ja ütle, kus sa oled. Vali koht teises ajavööndis ja süsteemikell liigub samuti sinna, mis on reisides mugav. Hõlju linna kohal ja klõpsa inimese nuppu, et öelda, kes seal elab: lihtsad nimed või `@` GitHubi kasutajanimed, et nende näod kaasa tuua.

Iga paneel võtab vastu nii klaviatuuri kui ka hiire: nooled liiguvad, `Return` aktiveerib, `Tab` liigub naaberpaneelile ja `Esc` sulgeb.

`Super + Ctrl + 1-9` loendab paneele parempoolses osas vasakult paremale, jättes salve vahele, kuna sellel pole oma paneeli. Nii vastab number ikoonile, millele sa osutaksid.

### Tailscale ja Dropbox

Kaks vidinat ilmuvad ülemisele ribale alles siis, kui paigaldad vastava teenuse jaotisest _Install > Service_, ja mõlemad teevad rohkem kui ainult olekut näitavad. Teenuste endi kohta vaata [kommertsrakendusi ja -teenuseid](22-commercial-apps-services.md).

**Tailscale** paneel ühendab ja lahutab sinu tailneti (privaatvõrgu, mille Tailscale sinu masinatest teeb), vahetab kontode vahel ja valib väljumisõlme, masina, mille kaudu sinu internetiliiklus väljub (selles loendis kuvatakse nii sinu enda masinad kui ka Mullvad piirkonnad).

See sirbib ka sinu masinaid. Kui üks on valitud, saadab `s` sellele Taildropi kaudu faile, mis on Tailscale'i failiedastus ja kiireim viis faili telefoni või teise sülearvutisse teisaldada. `c` kopeerib masina IP, `n` selle nime ja `d` selle täieliku DNS-nime. Igal masina real on ka saatmisnupp, kui eelistad klõpsata. Sama asi terminalist on `omarchy tailscale send <machine> [file...]`. Vaata lisateabe saamiseks [võrgundust](36-networking.md).

**Dropbox** paneel käsitleb sisselogimist, näitab, kui palju salvestusruumi oled kasutanud, ja loetleb hiljuti sünkroonitud faile.

Kummagi teenuse eemaldamine võtab selle vidina ülemiselt ribalt tagasi ära.

## Heli ja Bluetooth

Kaks paneeli katavad kõike selle kohta, mida sa kuuled ja mis sind kuuleb: Heli kiirklahvil `Super + Ctrl + A` ja Bluetooth kiirklahvil `Super + Ctrl + B`. Mõlemad avanevad ka nende ikoonidelt ülemisel ribal.

### Bluetoothi kõrvaklappide, kõlarite, hiirte ja klaviatuuride ühendamine

1. Pane seade sidumisrežiimi. See on tavaliselt pikk vajutus selle toite- või Bluetoothi nupul, kuni tuli vilgub.
2. Ava Bluetoothi paneel kiirklahviga `Super + Ctrl + B`. See skannib kohe, kui avaneb. Kui Bluetooth on välja lülitatud, lülita see paneelil esmalt sisse.
3. Leia seade jaotisest _AVAILABLE_ ja vajuta _Pair_.

See on kõik. Seade liigub üles jaotisesse _CONNECTED_ ja edaspidi ühendab see end ise uuesti, kui see läheduses sisse lülitatakse. See jääb paneelile jaotisesse _PAIRED_, kuni see on eemal, kus saad selle käsitsi _Connect_ ühendada, _Disconnect_ lahutada või _Forget_ unustada, et otsast alustada.

Kui heli tuleb pärast kõrvaklappide ühendamist endiselt sülearvutist, vali need helipaneelil väljundiks.

### Heli väljundi ja sisendi valimine

Helipaneelil on kolm osa:

- _OUTPUT_ puhul on helitugevus ja iga koht, kuhu heli saab minna: sülearvuti kõlarid, kõrvaklapid, HDMI kaudu monitor, Bluetoothi kõlar. Klõpsa üht, et saata kõik sinna, sealhulgas see, mis juba mängib. Müra summutavad AirPodsid näitavad siin ka oma akut ja kolme kuulamisrežiimi: _Noiseless_ blokeerib maailma, _Adaptive_ kohandub sellega ja _Transparent_ laseb selle sisse.
- _INPUT_ teeb sama mikrofonide jaoks.
- _SOURCES_ loetleb iga rakenduse, mis praegu heli teeb, koos selle oma helitugevusega, nii et saad ühe brauserikaardi või mängu vaiksemaks keerata, ilma ülejäänut puudutamata. See ilmub ainult siis, kui midagi mängib.

Klaviatuuril teevad helitugevuse ja vaigistamise klahvid seda, mida ootad, ning `Alt` koos helitugevuse suurendamise või vähendamisega liigub peenemate sammudega. `Shift + Mute` hüppab järgmisele väljundile, mis on kiire viis kõlarite ja kõrvaklappide vahel vahetada. Mikrofoni vaigistamise klahv vaigistab mikrofoni.

### Terminalist

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy bluetooth status` | Kas Bluetooth on sees ja mis on ühendatud |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetoothi raadio, mis jääb taaskäivituste vahel meelde |
| `omarchy bluetooth scan` | Otsi läheduses olevaid seadmeid |
| `omarchy bluetooth pair "AirPods Pro"` | Seo, usalda ja ühenda seade nime või aadressi järgi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama mis paneeli nupud |
| `omarchy audio output switch` | Hüppa järgmisele väljundile |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Helitugevus või `+1` ja `-1` peenemate sammude jaoks |
| `omarchy audio input mute` | Vaigista mikrofon või tühista selle vaigistus |

Kui heli või Bluetooth lakkab üldse töötamast, vaata [tõrkeotsingut](50-troubleshooting.md).

## Näidikud

Keskosas olev väike kobar on näidikute vidin. Need on olekumärgid režiimide jaoks, mille oled sisse lülitanud: ära häiri, öövalgus, järjekorras olev [meeldetuletus](13-reminders.md), aktiivne ekraanisalvestus ja ärkvel püsimine, lisaks punased hoiatused, kuni paroolita sudo või [paroolita sisselogimine](49-security.md#passwordless-login) on sees. Need süttivad, kui režiim on aktiivne, ja püsivad muidu eemal. Hõlju kohe nende kõrval, kus passiivsed istuksid, ja need ilmuvad tuhmilt, nii et saad üht klõpsata selle sisselülitamiseks, ilma selle kiirklahvi teadmata. Aktiivsel klõpsamine lülitab selle tagasi välja. Veel üks on ainult olek: kaugseanss süttib punaselt, kuni keegi on selle masinaga gliffi kaudu ühendatud. Režiimid ise on kaetud jaotises [lülitid](16-toggles-idle-screensaver.md).

Kui eelistad, et need oleksid alati nähtavad, määra `alwaysShow` väärtuseks `true` kirjel `omarchy.indicators` [seadistusfailis](#the-config-file). Ja kui hoolid ainult mõnest neist, loetle soovitud kirjes `items`: `["Dnd", "Reminder", "NightLight"]`. Sul võib olla rohkem kui üks näidikute vidin, nii et erinevad osad saavad näidata erinevaid alamhulki.

## Riba ümberpaigutamine

Sa ei pea asjade liigutamiseks seadistusfaili avama. Sa teed seda hiirega:

- **Liiguta riba.** Haara riba keskosa ümbert tühjast lapist ja lohista see teise ekraaniserva poole ning riba liigub sinna. Vasak, parem, ülemine või alumine serv sobivad kõik ja iga vidin kohandub (vertikaalsed ribad taanduvad kompaktsetele ainult ikoonidega vormidele). Klõps ja all hoidmine alustab sama lohistamist.
- **Muuda selle tausta.** Topelt-vasakklõps samal tühjal kohal vahetab riba tausta tsükliliselt läbipaistvast klaasjaks ja läbipaistmatuks.
- **Liiguta vidinat.** Lohista iga vidinat selle ümberjärjestamiseks või teise ossa viskamiseks. Teised vidinad libisevad laiali, et teha ruumi kohale, kuhu see maandub.

Riba keskosa on kast: mis iganes selles on, jääb ühe rühmana keskele ja selle mõlemal küljel olevad vidinad ripuvad selle servadest. Vidina lohistamise ajal kuvatakse kast kontuurina või joonena üle riba, kui see on tühi, ja sa saad selle sisse või selle kõrvale kukutada. Kui kukutamine maanduks kasti, kasvab kast vidina sissevõtmiseks.

Vidina, mida soovid käepärast, kuid mitte alati nähtaval, saab panna salve sahtlisse: lohista see salvele ja sahtel avaneb selle vastuvõtmiseks. See istub seal rakenduste ikoonide järel, ilmub iga kord, kui sahtel ilmub, ja hoiab oma sahtlit avatuna, kuni selle paneel on üleval. Lohista see ribale tagasi, et see tagasi panna.

Kui eelistad menüüst valida, on jaotises _Appearance > Menu Bar_ asukoht ja _Background_ valib, kuidas riba joonistatakse: _Opaque_, _Glassy_ (läbipaistev, taust hägustatud) või _Clear_.

Samadel asjadel on käsud, mida soovid [dotfiles](44-dotfiles.md) seadistuse jaoks:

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

### Tegumiriba või menüüriba

Veel kolm vidinat on sisse ehitatud ja vaikimisi välja lülitatud riba jaoks, mis töötab nagu riba arvutil, millelt sa tulid. Need kuvatakse riba peal üla- või alaosas.

| Vidin | Mis see on | Lülita sisse |
| --- | --- | --- |
| Akende loend | Tööruumi aknad ikooni ja pealkirja järgi. Klõpsa üht selle fokuseerimiseks või selle minimeerimiseks, milles sa oled; keskmine klõps sulgeb selle | `omarchy plugin enable omarchy.window-list` |
| Menüüriba | Menüüd rakenduse jaoks, milles sa oled, ja selle akende jaoks ning üks süsteemi jaoks, kui Omarchy menüü pole ribal | `omarchy plugin enable omarchy.menu-bar` |
| Ekraani pealkiri | Omarchy versioon ja vaba mälu | `omarchy plugin enable omarchy.screen-title` |

Akende loend ja menüüriba toovad minimeeritud aknad ka tagasi, nii et kui üks neist on sees, saad doki välja lülitada ja ikka minimeerida.

Omarchy menüü võib oma logo kõrval kanda sõna, näiteks Start:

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

Iga vidin on üks kirje ühes viiest paigutusmassiivist ja selle seaded asuvad sellel kirjel sees. Eraldi seadete faili ega `config` alamobjekti pole. Kella `format`, `formatAlt` (millele paremklõps tsükliliselt vahetab) ja `verticalFormat` elavad kõik otse kirjel `{ "id": "omarchy.clock" }`.

`center` on kast riba keskel: kõik selles olev on ekraanil ühe rühmana keskel. `centerBegin` ja `centerEnd` ripuvad kasti kummalgi küljel, mistõttu kell jääb täpselt keskele, isegi kui ilm ja värskendusmärk tulevad ja lähevad. Pane `center` alla rohkem kui üks vidin ja need on koos keskel; jäta see tühjaks ja `centerBegin` ning `centerEnd` kohtuvad riba keskel.

Üks reegel, mis tasub endale selgeks teha: **kui sul on oma `shell.json`, siis see loeb**. Kuni sa midagi ei kohanda, loeb kest Omarchy vaikefaili. Hetkel, kui lohistad vidinat, käivitad `omarchy bar` või muudad faili ise, kuulub see sulle. Omarchy ei ühenda oma vaikeväärtusi sinu faili, nii et tulevaste Omarchy väljalasete uued vaikevidinad ei ilmu sinu ribale automaatselt. `omarchy bar defaults` paneb tarnitud paigutuse tagasi, millal iganes soovid puhast lehte.

Sama fail hoiab ka sinu jõudeoleku ajastusi ülemisel tasemel, väljaspool võtit `bar`. Vaata [jõudeolekut](16-toggles-idle-screensaver.md#idle).
