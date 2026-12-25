# Ülemine riba

Ekraani ülaosas kulgev riba on ülemine riba. See näitab su tööruume, kella ning heli, võrgu, aku ja muu olekut ning iga ikoon sellel avab paneeli, kus sa neid asju muudad. See on ainus osa töölaust, mis on alati ekraanil, nii et tasub teada, mida kõik need väikesed märgid teevad.

Ülemine riba on osa Omarchy kestast, ühest programmist, mis joonistab ka menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Seepärast sobitub see kõigega muuga ideaalselt kokku ja seepärast avaneb paneel kohe, selle asemel et käivitada uut rakendust.

## Mis sellel vaikimisi on

Ülemisel ribal on kolm osa:

- **Vasakul:** Omarchy logo (mis avab Omarchy menüü) ja tööruumide näidikud.
- **Keskel:** oleku[näidikud](#indicators), kell, Elsewhen (maailmakell), ilm ja Omarchy värskenduse märk.
- **Paremal:** süsteemisalv (töötavate rakenduste ikoonid), klaviatuuripaigutus, agendid, bluetooth, heli, võrk, ekraan ja toide.

![Ülemise riba vasak pool: Omarchy logo ja tööruumide numbrid](images/top-bar-left.webp)
![Ülemise riba keskosa: olekunäidikud, kell, maailmakell ja ilm](images/top-bar-center.webp)

![Ülemise riba parem pool: salv, seejärel agendid, bluetooth, heli, ekraan, võrk ja toide](images/top-bar-right.webp)

Mõni neist ilmub ainult siis, kui tal on midagi öelda:

- Klaviatuuripaigutus ilmub ainult siis, kui oled seadistanud rohkem kui ühe paigutuse või sisestusmeetodi.
- Värskenduse märk ilmub ainult siis, kui Omarchy värskendus ootab.
- Kaamera vidin ilmub paremale, kuni su veebikaamera on kasutusel, koos selle pildi gamma, kontrasti ja küllastusega.
- Shure MV7+ vidin ilmub paremale, kuni see mikrofon on ühendatud.

## Klõpsamine

Peaaegu iga vidin teeb midagi vasaku, parema ja keskmise klõpsuga ning mitu reageerib kerimisele. See on osa, millest inimesed mööda vaatavad: parema ja keskmise nupu taga peitub palju head kraami.

| Vidin | Vasak | Parem | Keskmine / kerimine |
| --- | --- | --- | --- |
| Menüü | Omarchy menüü | Uus terminal | — |
| Tööruumid | Fokuseeri see tööruum sellel monitoril | — | Kerimine: järgmine/eelmine tööruum |
| Kell | Kalendri hüpikaken | Vaheta sildi vormingut | Keskmine: ajavööndi valija |
| Maailmakell | Maailmakella paneel | Värskenda | Keskmine: värskenda |
| Ilm | Ilmaprognoosi hüpikaken | Täielik ilm teavitusena | Keskmine: värskenda |
| Heli | Heli paneel | Vaigista | Keskmine: paneel · kerimine: helitugevus |
| Mikrofon | Vaigista mikrofon | — | Keskmine: heli paneel · kerimine: sisendi helitugevus |
| Võrk | Võrgu paneel | — | — |
| Bluetooth | Bluetoothi paneel | Lülita raadio sisse/välja | — |
| Ekraan | Ekraani paneel | — | Kerimine: heledus |
| Toide | Toite paneel | Näita/peida aku protsenti | — |
| Meedia | Esita/peata | Kaanepildi hüpikaken | Keskmine: järgmine · kerimine: eelmine/järgmine |
| Agendid | Agentide paneel | Käivita oma agent | Keskmine: värskenda kasutust |
| Salv | Hõlju sahtli näitamiseks | Paremklõps noolekesel haldamiseks | — |
| Omarchy värskendus | Käivita värskendus | — | — |

Kõik selles tabelis pole su ülemisel ribal karbist võttes olemas. Meedia vidin (mis parasjagu mängib, koos keriva loo ja esitajaga) ja mikrofoni vidin on mõlemad sisse ehitatud, aga vaikimisi välja lülitatud. Lisa need, kui soovid, nagu kirjeldatud jaotises [riba ümberkorraldamine](#rearranging-the-bar).

## Paneelid

Ülemisel ribal ikoonil klõpsamine avab paneeli, mis on korralik hüpikaken liugurite, loendite ja klaviatuuriga navigeerimisega, mitte lihtsalt kohtspikker. Igal ühel on ka kiirklahv, nii et sa ei pea kunagi sihtima 16-pikslist märki:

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

Bluetooth, Heli, Ekraan ja Toide on ka Omarchy menüüs jaotises _Seadistus > Riistvara_ ning Wi-Fi jaotises _Seadistus > Võrk_, igaüks nii kaua, kuni selle ikoon on ribal.

Paneelid pole näidikud. Need on kohad, kus sa asja päriselt teed:

- **Heli** paneelil on peamine helitugevuse liugur, väljundseadme valija ja iga rakenduse mikser, nii et saad keerata maha selle ühe brauseri vahekaardi, ilma kõike muud puudutamata.
- **Võrk** otsib Wi-Fi võrke, näitab signaali tugevust, ühendab ja laseb sul valida DNS pakkuja.
- **Bluetooth** loetleb su seadmed koos ühendamise/lahtiühendamise ja aku tasemetega. Uue seadme sidumine on kaetud jaotises [heli ja Bluetooth](#sound-and-bluetooth).
- **Toide** näitab su aku laetust, mahtuvust ja tervist ning kui palju akut viimane unerežiim kasutas. See joonistab viimase 24 tunni aku taseme ja vooluvõrgus oldud aja (hõlju tunni kohal, et näha, mida see kasutas) koos su ekraani sees oldud ajaga. See piirab ka laadimist aku säästmiseks (ühekordse täislaadimisega 100%-ni reisimise ajaks) ja vahetab toiteprofiile (see jätab meelde eraldi valiku aku ja AC jaoks).
- **Ekraan** näitab üht ekraani korraga koos selle heleduse, teksti suuruse, mastaabi, eraldusvõime ja värskendussagedusega. Rohkem kui ühe ekraani korral näitab all olev kaart neid kõiki nende suhtelistes suurustes: lohista üks teise kõrvale nende paigutamiseks, tee ühel paremklõps selle pööramiseks või vaheta kogu seadistus režiimide Laienda ja Peegelda vahel. Vaata lisaks [monitorid](34-monitors.md).
- **Kell** avab kuuvõrgustiku ISO nädalanumbrite ja kuude kaupa liikumisega.
- **Maailmakell** hoiab iga linna jaoks üht rida koos selle ilma ja sellega, kuidas selle päev läheb. Otsing leiab nii linnu kui ka ajavööndeid, nii et Fort Lauderdale on Fort Lauderdale ega ole New York. Kui ülemisel real on vale linn, klõpsa sellel ja ütle, kus sa oled. Vali koht teises ajavööndis ja süsteemi kell liigub ka sinna, mis on reisimisel käepärane. Hõlju linna kohal ja klõpsa inimese nuppu, et öelda, kes seal elab: lihtsalt nimed või `@` GitHubi kasutajanimed, et tuua kaasa ka nende näod.

Iga paneel võtab vastu nii klaviatuuri kui ka hiire: nooled liiguvad, `Return` aktiveerib, `Tab` liigub naaberpaneelile ja `Esc` sulgeb.

`Super + Ctrl + 1-9` loendab paneele vasakult paremale paremas osas, jättes salve vahele, kuna sellel pole oma paneeli. Nii vastab number ikoonile, millele sa osutaksid.

### Tailscale ja Dropbox

Kaks vidinat veel ilmuvad ülemisele ribale ainult siis, kui installid vastava teenuse jaotisest _Installi > Teenus_, ja mõlemad teevad enamat kui lihtsalt olekut näitavad. Teenuste endi kohta vaata [kommertsrakendused ja -teenused](22-commercial-apps-services.md).

**Tailscale**'i paneel ühendab su tailnet'i (privaatvõrgu, mille Tailscale su masinatest teeb) ja ühendab selle lahti, vahetab kontosid ja valib väljundisõlme, masina, mille kaudu su internetiliiklus väljub (selles loendis ilmuvad nii su oma masinad kui ka Mullvad piirkonnad).

See sirbib ka su masinaid. Kui üks on valitud, saadab `s` sellele faile Taildropi kaudu, Tailscale'i failiedastuse kaudu, mis on kiireim viis faili telefoni või teise sülearvutisse liigutamiseks. `c` kopeerib masina IP, `n` selle nime ja `d` selle täieliku DNS nime. Igal masina real on ka saatmisnupp, kui eelistad klõpsata. Sama asi terminalist on `omarchy tailscale send <machine> [file...]`. Vaata lisaks [võrgundus](36-networking.md).

**Dropbox**i paneel tegeleb sisselogimisega, näitab, kui palju salvestusruumi oled kasutanud, ja loetleb hiljuti sünkroonitud faile.

Kummagi teenuse eemaldamine võtab selle vidina ülemiselt ribalt tagasi maha.

## Heli ja Bluetooth

Kaks paneeli katavad kõike selle kohta, mida sa kuuled ja mis sind kuuleb: Heli klahviga `Super + Ctrl + A` ja Bluetooth klahviga `Super + Ctrl + B`. Mõlemad avanevad ka nende ikoonidelt ülemisel ribal.

### Bluetoothi kõrvaklappide, kõlarite, hiirte ja klaviatuuride ühendamine

1. Pane seade sidumisrežiimi. See on tavaliselt pikk vajutus selle toite- või Bluetoothi nupul, kuni tuli vilgub.
2. Ava Bluetoothi paneel klahviga `Super + Ctrl + B`. See otsib kohe, kui avaneb. Kui Bluetooth on väljas, lülita see paneelil esmalt sisse.
3. Leia seade jaotise _SAADAVAL_ alt ja vajuta _Seo_.

Ongi kõik. Seade liigub üles jaotisse _ÜHENDATUD_ ja edaspidi ühendub see ise uuesti, kui see läheduses sisse lülitatakse. See jääb paneelile jaotise _SEOTUD_ alla, kui see on eemal, kus saad selle käsitsi _Ühenda_, selle _Ühenda lahti_ või selle _Unusta_, et otsast alustada.

Kui heli tuleb pärast kõrvaklappide ühendamist endiselt sülearvutist, vali need Heli paneelil väljundiks.

### Selle valimine, kust heli välja tuleb ja sisse läheb

Heli paneelil on kolm osa:

- _VÄLJUND_ all on helitugevus ja iga koht, kuhu heli saab minna: sülearvuti kõlarid, kõrvaklapid, monitor HDMI kaudu, Bluetoothi kõlar. Klõpsa ühel, et saata kõik sinna, kaasa arvatud see, mis juba mängib.
- _SISEND_ teeb sama mikrofonide jaoks.
- _ALLIKAD_ loetleb iga rakenduse, mis parasjagu heli teeb, koos selle oma helitugevusega, nii et saad maha keerata ühe brauseri vahekaardi või mängu, ilma ülejäänut puudutamata. See ilmub ainult siis, kui midagi mängib.

Klaviatuuril teevad helitugevuse ja vaigistuse klahvid seda, mida ootad, ning `Alt` koos helitugevuse suurendamise või vähendamisega liigub peenemate sammudega. `Shift + Mute` hüppab järgmisele väljundile, mis on kiire viis kõlarite ja kõrvaklappide vahel vahetamiseks. Mikrofoni vaigistuse klahv vaigistab mikrofoni.

### Terminalist

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy bluetooth status` | Kas Bluetooth on sees ja mis on ühendatud |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetoothi raadio, mis jääb meelde taaskäivituste vahel |
| `omarchy bluetooth scan` | Otsi lähedalasuvaid seadmeid |
| `omarchy bluetooth pair "AirPods Pro"` | Seo, usalda ja ühenda seade nime või aadressi järgi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama mis paneeli nupud |
| `omarchy audio output switch` | Hüppa järgmisele väljundile |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Helitugevus või `+1` ja `-1` peenemate sammude jaoks |
| `omarchy audio input mute` | Vaigista mikrofon või tühista selle vaigistus |

Kui heli või Bluetooth lakkab üldse töötamast, vaata [tõrkeotsing](50-troubleshooting.md).

## Näidikud

Väike kobar keskel on näidikute vidin. Need on olekumärgid režiimide jaoks, mille oled sisse lülitanud: ära sega, öövalgus, järjekorras [meeldetuletus](13-reminders.md), aktiivne ekraanisalvestus ja ärkvel püsimine, pluss punased hoiatused, kuni paroolita sudo või [paroolita sisselogimine](49-security.md#passwordless-login) on sees. Need süttivad, kui režiim on aktiivne, ja püsivad muidu eemal. Hõlju kohe nende kõrval, kus passiivsed asuksid, ja need tuhmuvad sisse, nii et saad ühel klõpsata selle sisselülitamiseks, ilma selle kiirklahvi teadmata. Aktiivsel klõpsamine lülitab selle tagasi välja. Veel üks on ainult olek: kaugseanss süttib punaselt, kuni keegi on selle masinaga gliffi kaudu ühendatud. Režiimid ise on kaetud jaotises [lülitid](16-toggles-idle-screensaver.md).

Kui eelistad, et need oleksid alati nähtavad, määra `alwaysShow` väärtuseks `true` kirjel `omarchy.indicators` [seadistusfailis](#the-config-file). Ja kui hoolid ainult mõnest neist, loetle need, mida soovid, väljal `items`: `["Dnd", "Reminder", "NightLight"]`. Sul võib olla rohkem kui üks näidikute vidin, nii et eri osad saavad näidata eri alamhulki.

## Riba ümberkorraldamine

Sa ei pea asjade liigutamiseks seadistusfaili avama. Sa teed seda hiirega:

- **Liiguta riba.** Haara ribal keskmise ümber tühjast lapist ja lohista see teise ekraaniserva poole ning riba liigub sinna. Vasak, parem, ülemine või alumine kõik töötavad ja iga vidin kohandub (vertikaalsed ribad langevad tagasi kompaktsetele ainult ikoonidega vormidele). Klõps ja hoidmine alustab sama lohistamist.
- **Muuda selle tausta.** Tee samal tühjal ruumil topeltvasakklõps, et riba tausta tsükliliselt vahetada läbipaistvast klaasjaks ja läbipaistmatuks.
- **Liiguta vidinat.** Lohista iga vidinat selle ümberjärjestamiseks või viska see teise ossa. Teised vidinad libisevad laiali, et teha ruumi kohta, kuhu see maandub.

Riba keskosa on kast: mis iganes selle sees on, püsib ühe rühmana keskel ja selle mõlemal küljel olevad vidinad ripuvad selle servadest. Kuni vidinat lohistad, kuvatakse kast kontuurina või joonena üle riba, kui see on tühi, ja sa saad selle sisse või selle kõrvale kukutada. Kui kukutamine maanduks kasti, kasvab kast vidina sissevõtmiseks.

Vidina, mida soovid käepärast, aga mitte alati vaateväljas, saab panna salve sahtlisse: lohista see salvele ja sahtel avaneb selle vastuvõtmiseks. See istub seal rakenduste ikoonide järel, ilmub iga kord, kui sahtel ilmub, ja hoiab oma sahtlit avatuna, kuni selle paneel on üleval. Lohista see ribale tagasi, et see tagasi panna.

Kui eelistad menüüst valida, on jaotises _Välimus > Menüüriba_ asend ja _Taust_ valib, kuidas riba joonistatakse: _Läbipaistmatu_, _Klaasjas_ (läbipaistev, selle taga olev hägustatud) või _Läbipaistev_.

Samadel asjadel on käsud, mida sa soovid [dotfiles](44-dotfiles.md) seadistuse jaoks:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidina täielikuks lisamiseks või eemaldamiseks kasuta pluginate käske. `omarchy plugin list` trükib iga vidina, mida kest teab, koos selle id-ga, ja seejärel:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Riba peitmine

`Super + Shift + Space` lülitab riba välja ja tagasi sisse. Paneelid ja kiirklahvid töötavad edasi, sa saad lihtsalt pikslid tagasi. See on ka menüüs jaotises _Välimus > Menüüriba > Peida_.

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

Iga vidin on üks kirje ühes viiest paigutuse massiivist ja selle seaded asuvad sellel kirjel sees. Eraldi seadete faili pole ja `config` alamobjekti pole. Kella `format`, `formatAlt` (millele paremklõps tsükliliselt vahetab) ja `verticalFormat` asuvad kõik otse seal kirjel `{ "id": "omarchy.clock" }`.

`center` on kast riba keskel: kõik selle sees on ekraanil ühe rühmana keskel. `centerBegin` ja `centerEnd` ripuvad kasti mõlemal küljel, nii püsib kell täpselt keskel, isegi kui ilm ja värskenduse märk tulevad ja lähevad. Pane `center` alla rohkem kui üks vidin ja need on koos keskel; jäta see tühjaks ja `centerBegin` ja `centerEnd` kohtuvad riba keskel.

Üks reegel, mis tasub meelde jätta: **kui sul on oma `shell.json`, siis loeb see**. Kuni sa midagi ei kohanda, loeb kest Omarchy vaikefaili. Hetkel, kui lohistad vidinat, käivitad `omarchy bar` või muudad faili ise, on see sinu oma. Omarchy ei ühenda oma vaikeväärtusi sinu faili, nii et uued vaikevidinad tulevastes Omarchy väljaannetes ei ilmu su ribale automaatselt. `omarchy bar defaults` paneb tarnitud paigutuse tagasi iga kord, kui soovid puhtalt lehelt alustada.

Samas failis on ka su jõudeoleku ajad ülemisel tasemel, väljaspool võtit `bar`. Vaata [jõudeolek](16-toggles-idle-screensaver.md#idle).
