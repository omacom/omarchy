# Ülemine riba

Riba ekraani ülaosas on ülemine riba. See näitab sinu tööalasid, kella ning heli, võrgu, aku ja ülejäänu olekut ning iga ikoon sellel avab paneeli, kus sa neid asju muudad. See on ainus töölaua osa, mis on alati ekraanil, nii et tasub teada, mida kõik need väikesed märgid teevad.

Ülemine riba on osa Omarchy kestast, sellest ühest programmist, mis joonistab välja ka menüü, teatised, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Seepärast sobitub see teemalt täiuslikult kõige muuga ja seepärast avaneb paneel silmapilkselt, selle asemel et käivitada uut rakendust.

## Mis sellel vaikimisi on

Ülemisel ribal on kolm jaotist:

- **Vasakul:** Omarchy logo (mis avab Omarchy menüü) ja tööalade näidikud.
- **Keskel:** oleku [näidikud](#indicators), kell, Elsewhen (maailmakell), ilm ja Omarchy värskenduse märk.
- **Paremal:** süsteemisalv (töötavate rakenduste ikoonid), klaviatuuripaigutus, agendid, Bluetooth, heli, võrk, ekraan ja toide.

![Ülemise riba vasak pool: Omarchy logo ja tööalade numbrid](images/top-bar-left.webp)
![Ülemise riba keskosa: olekunäidikud, kell, maailmakell ja ilm](images/top-bar-center.webp)

![Ülemise riba parem pool: salv, seejärel agendid, Bluetooth, heli, ekraan, võrk ja toide](images/top-bar-right.webp)

Mõned neist ilmuvad ainult siis, kui neil on midagi öelda:

- Klaviatuuripaigutus ilmub ainult siis, kui oled seadistanud rohkem kui ühe paigutuse või sisestusmeetodi.
- Värskenduse märk ilmub ainult siis, kui Omarchy värskendus on ootel.
- Paremal ilmub kaamera vidin, kuni veebikaamera on kasutusel, koos selle pildi gamma, kontrasti ja küllastusega.
- Paremal ilmub Shure MV7+ vidin, kuni see mikrofon on ühendatud.

## Klõpsamine

Peaaegu iga vidin teeb midagi vasaku, parema ja keskmise klõpsu peale ja mitu neist reageerib kerimisele. See on osa, mis inimestel märkamata jääb: parema ja keskmise nupu alla on peidetud palju head kraami.

| Vidin | Vasak | Parem | Keskmine / kerimine |
| --- | --- | --- | --- |
| Menüü | Omarchy menüü | Uus terminal | — |
| Tööalad | Fokuseeri see tööala sellel monitoril | — | Kerimine: järgmine/eelmine tööala |
| Kell | Kalendri hüpikaken | Vaheta sildi vormingut | Keskmine: ajavööndi valija |
| Maailmakell | Maailmakella paneel | Värskenda | Keskmine: värskenda |
| Ilm | Ilmaprognoosi hüpikaken | Täielik ilm teatisena | Keskmine: värskenda |
| Heli | Heli paneel | Vaigista | Keskmine: paneel · kerimine: helitugevus |
| Mikrofon | Vaigista mikrofon | — | Keskmine: heli paneel · kerimine: sisendi helitugevus |
| Võrk | Võrgupaneel | — | — |
| Bluetooth | Bluetoothi paneel | Lülita raadio ümber | — |
| Ekraan | Ekraanipaneel | — | Kerimine: heledus |
| Toide | Toitepaneel | Lülita aku protsendi näitamist | — |
| Meedia | Esita/peata | Kaanepildi hüpikaken | Keskmine: järgmine · kerimine: eelmine/järgmine |
| Agendid | Agentide paneel | Käivita oma agent | Keskmine: värskenda kasutust |
| Salv | Hõlju sahtli näitamiseks | Paremklõps ševronil haldamiseks | — |
| Omarchy värskendus | Käivita värskendus | — | — |

Kõik selles tabelis pole sinu ülemisel ribal kohe karbist võttes olemas. Meediavidin (mis parajasti mängib, koos keriva loo ja esitajaga) ja mikrofonividin on mõlemad sisse ehitatud, aga vaikimisi välja lülitatud. Lisa need, kui soovid, nagu on kirjeldatud jaotises [riba ümberkorraldamine](#rearranging-the-bar).

## Paneelid

Ülemise riba ikoonil klõpsamine avab paneeli, mis on korralik hüpikaken liugurite, loendite ja klaviatuuriga navigeerimisega, mitte kohtspikker. Igal neist on ka kiirklahv, nii et sa ei pea kunagi sihtima 16-pikslilist märki:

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

Bluetooth, Heli, Ekraan ja Toide on ka Omarchy menüüs jaotises _Setup > Hardware_ ja Wi-Fi jaotises _Setup > Network_, igaüks nii kaua, kuni selle ikoon on ribal.

Paneelid pole näidikud. Need on kohad, kus sa asja päriselt ära teed:

- **Heli** paneelil on peamine helitugevuse liugur, väljundseadme valija ja rakendusepõhine mikser, nii et saad keerata vaiksemaks selle ühe brauseri vahelehe, ilma ülejäänut puutumata.
- **Võrk** otsib Wi-Fi võrke, näitab signaali tugevust, loob ühenduse ja laseb sul valida DNS-i pakkuja.
- **Bluetooth** loetleb sinu seadmed koos ühendamise/lahutamise ja aku tasemetega. Uue seadme sidumist käsitletakse jaotises [heli ja Bluetooth](#sound-and-bluetooth).
- **Toide** näitab sinu aku laetust, mahtuvust ja tervist ning seda, kui palju akut viimane unerežiim kasutas. See joonistab graafiku viimase 24 tunni aku tasemest ja võrgutoitel oldud ajast (hõlju tunni kohal, et näha, mida see kasutas) kõrvuti sinu ekraani seesoleku ajaga. See piirab ka laadimist aku säästmiseks (koos ühekordse täislaadimisega 100%-ni reisimise ajaks) ja vahetab toiteprofiile (see jätab meelde eraldi valiku aku ja AC jaoks).
- **Ekraan** näitab üht ekraani korraga koos selle heleduse, teksti suuruse, mastaabi, eraldusvõime ja värskendussagedusega. Kui ekraane on rohkem kui üks, näitab all olev kaart neid kõiki nende suhtelistes suurustes: lohista üks teise kõrvale nende paigutamiseks, tee ühel paremklõps selle pööramiseks või vaheta kogu seadistus Extend ja Mirror vahel. Vaata lähemalt jaotisest [monitorid](34-monitors.md).
- **Kell** avab kuuvõrgustiku ISO nädalanumbrite ja kuude kaupa liikumisega.
- **Maailmakell** hoiab iga linna jaoks üht rida koos selle ilma ja sellega, kuidas selle päev kulgeb. Otsing leiab nii linnu kui ka ajavööndeid, nii et Fort Lauderdale on Fort Lauderdale, mitte New York. Kui ülaosas olev rida nimetab valet linna, klõpsa sellel ja ütle, kus sa oled. Vali koht teises ajavööndis ja süsteemi kell liigub samuti sinna, mis on reisimisel mugav. Hõlju linna kohal ja klõpsa isiku nuppu, et öelda, kes seal elab: tavalised nimed või `@` GitHubi kasutajanimed, et tuua kaasa ka nende näod.

Iga paneel võtab vastu nii klaviatuuri kui ka hiire: nooled liiguvad, `Return` aktiveerib, `Tab` liigub naaberpaneelile ja `Esc` sulgeb.

`Super + Ctrl + 1-9` loendab paneele vasakult paremale paremas jaotises, jättes salve vahele, kuna sellel pole oma paneeli. Nii vastab number ikoonile, millele sa osutaksid.

### Tailscale ja Dropbox

Ülemisele ribale ilmub veel kaks vidinat alles siis, kui installid vastava teenuse jaotisest _Install > Service_, ja mõlemad teevad enamat kui ainult olekut näitavad. Teenuste endi kohta vaata jaotisest [ärilised rakendused ja teenused](22-commercial-apps-services.md).

**Tailscale** paneel ühendab ja lahutab sinu tailnet'i (privaatvõrgu, mille Tailscale sinu masinatest teeb), vahetab kontode vahel ja valib väljumisõlme, masina, mille kaudu sinu internetiliiklus välja läheb (selles loendis kuvatakse nii sinu enda masinad kui ka Mullvad piirkonnad).

See sirbib ka sinu masinaid. Kui üks on valitud, saadab `s` sellele faile Taildropi kaudu, Tailscale'i failiedastuse kaudu, mis on kiireim viis faili telefoni või teise sülearvutisse liigutamiseks. `c` kopeerib masina IP, `n` selle nime ja `d` selle täieliku DNS-nime. Igal masina real on ka saatmisnupp, kui eelistad klõpsata. Sama asi terminalist on `omarchy tailscale send <machine> [file...]`. Vaata lähemalt jaotisest [võrgundus](36-networking.md).

**Dropbox** paneel tegeleb sisselogimisega, näitab, kui palju salvestusruumi oled kasutanud, ja loetleb hiljuti sünkroonitud failid.

Kumma tahes teenuse eemaldamine võtab selle vidina ülemiselt ribalt jälle maha.

## Heli ja Bluetooth

Kaks paneeli katavad kõike selle kohta, mida sa kuuled ja mis sind kuuleb: Heli klahvidega `Super + Ctrl + A` ja Bluetooth klahvidega `Super + Ctrl + B`. Mõlemad avanevad ka nende ikoonidelt ülemisel ribal.

### Bluetooth kõrvaklappide, kõlarite, hiirte ja klaviatuuride ühendamine

1. Pane seade sidumisrežiimi. Tavaliselt tähendab see pikka vajutust selle toite- või Bluetoothi nupul, kuni tuli hakkab vilkuma.
2. Ava Bluetoothi paneel klahvidega `Super + Ctrl + B`. See hakkab avanedes kohe otsima. Kui Bluetooth on välja lülitatud, lülita see paneelil esmalt sisse.
3. Leia seade jaotise _AVAILABLE_ alt ja vajuta _Pair_.

See on kõik. Seade liigub üles jaotisse _CONNECTED_ ja edaspidi ühendub see ise uuesti, kui see läheduses sisse lülitatakse. Eemal olles püsib see paneelil jaotises _PAIRED_, kus saad selle käsitsi _Connect_ abil ühendada, _Disconnect_ abil lahutada või _Forget_ abil unustada, et otsast alustada.

Kui heli tuleb pärast kõrvaklappide ühendamist endiselt sülearvutist, vali need Heli paneelil väljundiks.

### Selle valimine, kust heli välja tuleb ja sisse läheb

Heli paneelil on kolm osa:

- _OUTPUT_ jaotises on helitugevus ja iga koht, kuhu heli saab minna: sülearvuti kõlarid, kõrvaklapid, HDMI kaudu ühendatud monitor, Bluetoothi kõlar. Klõpsa ühel, et saata kõik sinna, sealhulgas see, mis juba mängib. Mürasummutusega AirPods näitavad siin ka oma akut ja kolme kuulamisrežiimi: _Noiseless_ blokeerib maailma välja, _Adaptive_ kohandub sellega ja _Transparent_ laseb selle sisse.
- _INPUT_ teeb sama mikrofonide jaoks.
- _SOURCES_ loetleb iga rakenduse, mis parajasti heli teeb, koos selle oma helitugevusega, nii et saad keerata vaiksemaks ühe brauseri vahelehe või mängu, ilma ülejäänut puutumata. See ilmub ainult siis, kuni midagi mängib.

Klaviatuuril teevad helitugevuse ja vaigistamise klahvid seda, mida ootaksid, ja `Alt` koos helitugevuse suurendamise või vähendamisega liigub peenemate sammudega. `Shift + Mute` hüppab järgmise väljundi juurde, mis on kiire viis kõlarite ja kõrvaklappide vahel vahetamiseks. Mikrofoni vaigistamise klahv vaigistab mikrofoni.

### Terminalist

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy bluetooth status` | Kas Bluetooth on sisse lülitatud ja mis on ühendatud |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetoothi raadio, mis jääb meelde taaskäivituste vahel |
| `omarchy bluetooth scan` | Otsi läheduses olevaid seadmeid |
| `omarchy bluetooth pair "AirPods Pro"` | Seo, usalda ja ühenda seade nime või aadressi järgi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama mis paneeli nupud |
| `omarchy audio output switch` | Hüppa järgmise väljundi juurde |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Helitugevus või `+1` ja `-1` peenemate sammude jaoks |
| `omarchy audio input mute` | Vaigista mikrofon või tühista selle vaigistus |

Kui heli või Bluetooth lakkab üldse töötamast, vaata jaotist [tõrkeotsing](50-troubleshooting.md).

## Näidikud

Keskel olev väike kobar on näidikute vidin. Need on olekumärgid režiimide jaoks, mille oled sisse lülitanud: ära sega, öövalgus, järjekorras olev [meeldetuletus](13-reminders.md), aktiivne ekraanisalvestus ja ärkvel püsimine, lisaks punased hoiatused, kuni paroolita sudo või [paroolita sisselogimine](49-security.md#passwordless-login) on sisse lülitatud. Need süttivad, kui režiim on aktiivne, ja püsivad muidu eemal. Hõlju kohe nende kõrval, kus mitteaktiivsed asuksid, ja need ilmuvad tuhmilt nähtavale, nii et saad ühel klõpsata selle sisselülitamiseks, ilma selle kiirklahvi teadmata. Aktiivsel klõpsamine lülitab selle jälle välja. Üks veel on ainult oleku jaoks: kaugseanss süttib punaselt, kuni keegi on selle masinaga gliffi kaudu ühendatud. Režiime endid käsitletakse jaotises [lülitid](16-toggles-idle-screensaver.md).

Kui eelistaksid, et need oleksid alati nähtavad, määra [konfiguratsioonifailis](#the-config-file) kirje `omarchy.indicators` juures `alwaysShow` väärtuseks `true`. Ja kui hoolid ainult mõnest neist, loetle soovitud `items` all: `["Dnd", "Reminder", "NightLight"]`. Näidikute vidinaid võib olla rohkem kui üks, nii et eri jaotised saavad näidata eri alamhulki.

## Riba ümberkorraldamine

Asjade liigutamiseks ei pea sa konfiguratsioonifaili avama. Sa teed seda hiirega:

- **Liiguta riba.** Haara keskosa ümbruses ribal tühjast kohast ja lohista seda teise ekraaniserva poole ning riba liigub sinna. Vasak, parem, ülemine ja alumine serv töötavad kõik ja iga vidin kohandub (vertikaalsed ribad taanduvad kompaktsetele ainult ikoonidega vormidele). Klõpsamine ja all hoidmine alustab sama lohistamist.
- **Muuda selle tausta.** Tee samal tühjal kohal topeltvasakklõps, et vahetada riba tausta läbipaistvast klaasjaks ja läbipaistmatuks.
- **Liiguta vidinat.** Lohista suvalist vidinat selle ümberjärjestamiseks või teise jaotisse viskamiseks. Teised vidinad libisevad lahku, et teha ruumi kohale, kuhu see maandub.

Riba keskosa on kast: kõik, mis selles on, püsib ühe rühmana keskel ja selle mõlemal küljel olevad vidinad ripuvad selle servade küljes. Vidina lohistamise ajal kuvatakse kast kontuurina või tühjana joont üle riba ja sa saad selle sisse või selle kõrvale kukutada. Kui kukutamine maanduks kastis, kasvab kast vidina vastuvõtmiseks.

Vidin, mida soovid käepärast, aga mitte alati silma all hoida, võib minna salve sahtlisse: lohista see salvele ja sahtel avaneb selle vastuvõtmiseks. See istub seal rakenduste ikoonide järel, ilmub iga kord, kui sahtel ilmub, ja hoiab oma sahtlit avatuna, kuni selle paneel on üleval. Lohista see ribale tagasi, et see tagasi panna.

Kui eelistad menüüst valida, on jaotises _Appearance > Menu Bar_ asukoht ja _Background_ valib, kuidas riba joonistatakse: _Opaque_, _Glassy_ (läbipaistev, selle taga olev hägustatud) või _Clear_.

Samadel asjadel on käsud, mida sa soovid [dotfiles](44-dotfiles.md) seadistuse jaoks:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidina täielikuks lisamiseks või eemaldamiseks kasuta pluginate käske. `omarchy plugin list` prindib iga vidina, mida kest teab, koos selle id-ga, ja seejärel:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Tegumiriba või menüüriba

Veel kolm vidinat on sisse ehitatud ja vaikimisi välja lülitatud riba jaoks, mis töötab nagu see arvutil, millelt sa tulid. Need kuvatakse üla- või alaosas oleval ribal.

| Vidin | Mis see on | Lülita see sisse |
| --- | --- | --- |
| Akende loend | Tööala aknad ikooni ja pealkirja järgi. Klõpsa ühel selle fokuseerimiseks või selle minimeerimiseks, milles sa oled; keskmine klõps sulgeb selle | `omarchy plugin enable omarchy.window-list` |
| Menüüriba | Menüüd rakenduse jaoks, milles sa oled, ja selle akende jaoks ning üks süsteemi jaoks, kui Omarchy menüü pole ribal | `omarchy plugin enable omarchy.menu-bar` |
| Ekraani pealkiri | Omarchy versioon ja vaba mälu | `omarchy plugin enable omarchy.screen-title` |

Akende loend ja menüüriba toovad ka minimeeritud aknad tagasi. Ilma kummatagi tuleb väljalülitatud dokk välja, kuni aken on minimeeritud.

Omarchy menüü võib kanda oma logo kõrval sõna, näiteks Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Riba peitmine

`Super + Shift + Space` lülitab riba välja ja jälle sisse. Paneelid ja kiirklahvid töötavad edasi, sa saad lihtsalt pikslid tagasi. See on ka menüüs jaotises _Appearance > Menu Bar > Hide_.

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

Iga vidin on üks kirje ühes viiest paigutuse massiivist ja selle sätted asuvad samal kirjel reasiseselt. Eraldi sätete faili pole ja `config` alamobjekti pole. Kella `format`, `formatAlt` (millele paremklõps vahetab) ja `verticalFormat` elavad kõik sealsamas kirjel `{ "id": "omarchy.clock" }`.

`center` on riba keskel olev kast: kõik selles olev on ekraanil ühe rühmana keskel. `centerBegin` ja `centerEnd` ripuvad kasti mõlemal küljel, tänu millele püsib kell täpselt keskel ka siis, kui ilm ja värskenduse märk tulevad ja lähevad. Pane `center` alla rohkem kui üks vidin ja need on koos keskel; jäta see tühjaks ja `centerBegin` ning `centerEnd` kohtuvad riba keskel.

Üks reegel, mis tasub endale selgeks teha: **kui sul on oma `shell.json`, siis loeb see**. Kuni sa midagi ei kohanda, loeb kest Omarchy vaikefaili. Sel hetkel, kui lohistad vidinat, käivitad `omarchy bar` või muudad faili ise, kuulub see sulle. Omarchy ei ühenda oma vaikeväärtusi sinu faili, nii et uued vaikevidinad tulevastes Omarchy väljaannetes ei ilmu sinu ribale automaatselt. `omarchy bar defaults` paneb tarnitud paigutuse tagasi iga kord, kui soovid puhtalt lehelt alustada.

Samas failis on ka sinu jõudeaja ajastused ülemisel tasemel, väljaspool võtit `bar`. Vaata jaotist [jõudeolek](16-toggles-idle-screensaver.md#idle).
