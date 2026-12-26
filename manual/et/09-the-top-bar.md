# Ülemine riba

Riba ekraani ülaosas on ülemine riba. See näitab su tööruume, kella ning heli, võrgu, aku ja muu olekut ning iga ikoon sellel avab paneeli, kus sa neid asju muudad. See on ainus töölaua osa, mis on alati ekraanil, nii et tasub teada, mida kõik need väikesed märgid teevad.

Ülemine riba on osa Omarchy kestast, ühest programmist, mis joonistab ka menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Seepärast sobitub see täiuslikult kõigega muuga kokku ja seepärast avaneb paneel kohe, selle asemel et käivitada uut rakendust.

## Mis sellel vaikimisi on

Ülemisel ribal on kolm jaotist:

- **Vasakul:** Omarchy logo (mis avab Omarchy menüü) ja tööruumide indikaatorid.
- **Keskel:** oleku [indikaatorid](#indicators), kell, Elsewhen (maailmakell), ilm ja Omarchy värskenduse märk.
- **Paremal:** süsteemisalv (töötavate rakenduste ikoonid), klaviatuuripaigutus, agendid, bluetooth, heli, võrk, ekraan ja toide.

![Ülemise riba vasak osa: Omarchy logo ja tööruumide numbrid](images/top-bar-left.webp)
![Ülemise riba keskosa: olekuindikaatorid, kell, maailmakell ja ilm](images/top-bar-center.webp)

![Ülemise riba parem osa: salv, seejärel agendid, bluetooth, heli, ekraan, võrk ja toide](images/top-bar-right.webp)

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
| Tööruumid | Fookusta see tööruum sellel monitoril | — | Kerimine: järgmine/eelmine tööruum |
| Kell | Kalendri hüpikaken | Vaheta sildiformaati tsükliliselt | Keskmine: ajavööndi valija |
| Maailmakell | Maailmakella paneel | Värskenda | Keskmine: värskenda |
| Ilm | Ilmaprognoosi hüpikaken | Täielik ilm teavitusena | Keskmine: värskenda |
| Heli | Heli paneel | Vaigista | Keskmine: paneel · kerimine: helitugevus |
| Mikrofon | Vaigista mikrofon | — | Keskmine: heli paneel · kerimine: sisendi helitugevus |
| Võrk | Võrgu paneel | — | — |
| Bluetooth | Bluetoothi paneel | Lülita raadiot | — |
| Ekraan | Ekraani paneel | — | Kerimine: heledus |
| Toide | Toite paneel | Lülita akuprotsendi kuvamist | — |
| Meedia | Esita/peata | Kaanepildi hüpikaken | Keskmine: järgmine · kerimine: eelmine/järgmine |
| Agendid | Agentide paneel | Käivita oma agent | Keskmine: värskenda kasutust |
| Süsteemisalv | Hõlju, et sahtel nähtavale tuua | Paremklõps noolel, et hallata | — |
| Omarchy värskendus | Käivita värskendus | — | — |

Kõik selles tabelis pole su ülemisel ribal karbist võttes olemas. Meediavidin (mis praegu mängib, koos keriva loo ja esitajaga) ja mikrofonividin on mõlemad sisse ehitatud, kuid vaikimisi välja lülitatud. Lisa need, kui soovid, nagu on kirjeldatud jaotises [riba ümberkorraldamine](#rearranging-the-bar).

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

Bluetooth, Heli, Ekraan ja Toide on ka Omarchy menüüs _Setup > Hardware_ all ja Wi-Fi _Setup > Network_ all, igaüks nii kaua, kuni selle ikoon on ribal.

Paneelid pole näidikud. Need on kohad, kus sa asja päriselt teed:

- **Heli** paneelil on põhihelitugevuse liugur, väljundseadme valija ja rakendusepõhine mikser, nii et saad selle ühe brauseri vahekaardi vaiksemaks keerata, ilma kõike muud puudutamata.
- **Võrk** otsib Wi-Fi võrke, näitab signaali tugevust, loob ühenduse ja laseb sul valida DNS-i pakkuja.
- **Bluetooth** loetleb su seadmed koos ühendamise/ühenduse katkestamise ja akutasemetega. Uue seadme sidumist käsitletakse jaotises [heli ja Bluetooth](#sound-and-bluetooth).
- **Toide** näitab su aku laetust, suurust ja tervist ning kui palju akut viimane unerežiim kasutas. See joonistab viimase 24 tunni akutaseme ja vooluvõrgus oldud aja graafiku (hõlju tunni kohal, et näha, mida see kasutas) koos su ekraani seesoleku ajaga. Samuti piirab see laadimist, et akut säästa (ühekordse 100%-ni täislaadimisega selleks ajaks, kui reisid), ja vahetab toiteprofiile (see jätab meelde eraldi valiku aku ja AC jaoks).
- **Ekraan** näitab üht ekraani korraga koos selle heleduse, teksti suuruse, mõõtkava, eraldusvõime ja värskendussagedusega. Rohkem kui ühe ekraaniga näitab all olev kaart neid kõiki nende suhtelistes suurustes: lohista üks teise kõrvale, et neid korraldada, paremklõpsa ühel, et seda pöörata, või vaheta kogu seadistus Extend ja Mirror vahel. Vaata lisaks [monitorid](34-monitors.md).
- **Kell** avab kuuvõrgustiku ISO nädalanumbrite ja kuude kaupa liikumisega.
- **Maailmakell** hoiab rida iga linna jaoks koos selle ilma ja sellega, kuidas selle päev läheb. Otsing leiab nii linnu kui ka ajavööndeid, nii et Fort Lauderdale on Fort Lauderdale, mitte New York. Kui ülaosas olev rida nimetab vale linna, klõpsa sellel ja ütle, kus sa oled. Vali koht teises ajavööndis ja süsteemikell liigub ka sinna, mis on reisides mugav. Hõlju linna kohal ja klõpsa isiku nuppu, et öelda, kes seal elab: lihtsad nimed või `@` GitHubi kasutajanimed, et nende näod kaasa tuua.

Iga paneel võtab vastu nii klaviatuuri kui ka hiire: nooled liiguvad, `Return` aktiveerib, `Tab` liigub naaberpaneelile ja `Esc` sulgeb.

`Super + Ctrl + 1-9` loendab paneele vasakult paremale paremas jaotises, jättes süsteemisalve vahele, kuna sellel pole oma paneeli. Nii vastab number ikoonile, millele sa osutaksid.

### Tailscale ja Dropbox

Kaks vidinat ilmuvad ülemisele ribale ainult siis, kui oled installinud vastava teenuse _Install > Service_ kaudu, ja mõlemad teevad enamat kui oleku teatamine. Teenuste endi kohta vaata [ärirakendused ja teenused](22-commercial-apps-services.md).

**Tailscale'i** paneel ühendab su tailneti (privaatvõrgu, mille Tailscale su masinatest teeb) ja katkestab selle ühenduse, vahetab kontode vahel ja valib väljundsõlme, masina, mille kaudu su internetiliiklus väljub (sellest loendist leiad nii oma masinad kui ka Mullvad piirkonnad).

See sirbib ka su masinaid. Kui üks on valitud, saadab `s` sellele faile Taildropi kaudu, Tailscale'i failiedastuse, mis on kiireim viis faili su telefoni või teise sülearvutisse liigutamiseks. `c` kopeerib masina IP, `n` selle nime ja `d` selle täieliku DNS-nime. Igal masina real on ka saatmisnupp, kui eelistad klõpsata. Sama asi terminalist on `omarchy tailscale send <machine> [file...]`. Vaata lisaks [võrgundus](36-networking.md).

**Dropboxi** paneel tegeleb sisselogimisega, näitab, kui palju salvestusruumi oled kasutanud, ja loetleb hiljuti sünkroonitud failid.

Kummagi teenuse eemaldamine võtab selle vidina ülemiselt ribalt maha.

## Heli ja Bluetooth

Kaks paneeli katavad kõike selle kohta, mida sa kuuled ja mis sind kuuleb: Heli `Super + Ctrl + A` abil ja Bluetooth `Super + Ctrl + B` abil. Mõlemad avanevad ka nende ikoonidelt ülemisel ribal.

### Bluetoothi kõrvaklappide, kõlarite, hiirte ja klaviatuuride ühendamine

1. Pane seade sidumisrežiimi. See on tavaliselt pikk vajutus selle toite- või Bluetoothi nupul, kuni tuli hakkab vilkuma.
2. Ava Bluetoothi paneel `Super + Ctrl + B` abil. See otsib kohe, kui avaneb. Kui Bluetooth on välja lülitatud, lülita see paneelil kõigepealt sisse.
3. Leia seade _AVAILABLE_ alt ja vajuta _Pair_.

Ongi kõik. Seade liigub üles _CONNECTED_ alla ja edaspidi ühendub see ise uuesti, kui see läheduses sisse lülitatakse. See püsib paneelil _PAIRED_ all, kui see on eemal, kus saad selle käsitsi _Connect_ abil ühendada, _Disconnect_ abil lahti ühendada või _Forget_ abil unustada, et otsast alustada.

Kui heli tuleb pärast kõrvaklappide ühendamist endiselt sülearvutist, vali need Heli paneelil väljundiks.

### Heli väljundi ja sisendi valimine

Heli paneelil on kolm osa:

- _OUTPUT_ paneelil on helitugevus ja iga koht, kuhu heli saab minna: sülearvuti kõlarid, kõrvaklapid, monitor HDMI kaudu, Bluetoothi kõlar. Klõpsa ühel, et saata kõik sinna, kaasa arvatud see, mis juba mängib. Mürasummutusega AirPods näitavad siin ka oma akut ja kolme kuulamisrežiimi: _Noiseless_ blokeerib maailma välja, _Adaptive_ kohandub sellega ja _Transparent_ laseb selle sisse.
- _INPUT_ teeb sama mikrofonide puhul.
- _SOURCES_ loetleb iga rakenduse, mis praegu heli teeb, koos selle oma helitugevusega, nii et saad ühe brauseri vahekaardi või mängu vaiksemaks keerata, ilma ülejäänut puudutamata. See ilmub ainult siis, kui midagi mängib.

Klaviatuuril teevad helitugevuse ja vaigistamise klahvid seda, mida ootad, ja `Alt` koos helitugevuse suurendamise või vähendamisega liigub peenemate sammudega. `Shift + Mute` hüppab järgmisele väljundile, mis on kiire viis kõlarite ja kõrvaklappide vahel vahetamiseks. Mikrofoni vaigistamise klahv vaigistab mikrofoni.

### Terminalist

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy bluetooth status` | Kas Bluetooth on sees ja mis on ühendatud |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetoothi raadio, mis säilib taaskäivituste järel |
| `omarchy bluetooth scan` | Otsi läheduses olevaid seadmeid |
| `omarchy bluetooth pair "AirPods Pro"` | Seo, usalda ja ühenda seade nime või aadressi järgi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama, mis paneeli nupud |
| `omarchy audio output switch` | Hüppa järgmisele väljundile |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Helitugevus või `+1` ja `-1` peenemate sammude jaoks |
| `omarchy audio input mute` | Vaigista mikrofon või tühista selle vaigistus |

Kui heli või Bluetooth lakkab üldse töötamast, vaata [tõrkeotsing](50-troubleshooting.md).

## Indikaatorid

Keskel olev väike kobar on indikaatorite vidin. Need on olekumärgid režiimide jaoks, mille oled sisse lülitanud: ära sega, öövalgus, järjekorras olev [meeldetuletus](13-reminders.md), aktiivne ekraanisalvestus ja ärkvel püsimine, lisaks punased hoiatused, kui paroolita sudo või [paroolita sisselogimine](49-security.md#passwordless-login) on sees. Need süttivad, kui režiim on aktiivne, ja püsivad muidu eemal. Hõlju kohe nende kõrval, kus mitteaktiivsed asuksid, ja need ilmuvad tuhmilt nähtavale, nii et saad ühel klõpsata, et see ilma selle kiirklahvi teadmata sisse lülitada. Aktiivsel klõpsamine lülitab selle uuesti välja. Veel üks on ainult oleku jaoks: kaugseanss süttib punaselt, kuni keegi on selle masinaga gliff kaudu ühendatud. Režiime endid käsitletakse jaotises [lülitid](16-toggles-idle-screensaver.md).

Kui eelistaksid, et need oleksid alati nähtavad, sea [seadistusfailis](#the-config-file) kirje `omarchy.indicators` puhul `alwaysShow` väärtuseks `true`. Ja kui hoolid ainult mõnest neist, loetle soovitud `items` all: `["Dnd", "Reminder", "NightLight"]`. Sul võib olla rohkem kui üks indikaatorite vidin, nii et eri jaotised saavad näidata eri alamhulki.

## Riba ümberkorraldamine

Sa ei pea asjade liigutamiseks seadistusfaili avama. Sa teed seda hiirega:

- **Liiguta riba.** Haara ribal keskosa ümber olevast tühjast lapist ja lohista see teise ekraaniserva poole ning riba liigub sinna. Vasak, parem, ülemine või alumine serv töötab ja iga vidin kohandub (vertikaalsed ribad lähevad tagasi kompaktsetele ainult ikoonidest koosnevatele kujudele). Klõps ja all hoidmine alustab sama lohistamist.
- **Muuda selle tausta.** Tee topeltvasakklõps samal tühjal ruumil, et vahetada riba tausta tsükliliselt läbipaistvast klaasjaks ja läbipaistmatuks.
- **Liiguta vidinat.** Lohista iga vidinat, et seda ümber korraldada või teise jaotisse visata. Teised vidinad libisevad laiali, et teha ruumi kohale, kuhu see maandub.

Riba keskosa on kast: kõik, mis selles on, püsib ühe rühmana keskel ja selle mõlemal küljel olevad vidinad ripuvad selle servade küljes. Vidina lohistamise ajal kuvatakse kast kontuurina või tühjana joonena üle riba ja sa saad selle selle sisse või selle kõrvale kukutada. Kui kukutamine maanduks kastis, kasvab kast, et vidin sisse võtta.

Vidina, mida soovid käepärast hoida, kuid mitte alati silma all, saab panna süsteemisalve sahtlisse: lohista see salve peale ja sahtel avaneb, et selle vastu võtta. See istub seal rakenduste ikoonide järel, ilmub nähtavale iga kord, kui sahtel ilmub, ja hoiab oma sahtli avatuna, kuni selle paneel on üleval. Lohista see tagasi ribale, et see tagasi panna.

Kui eelistad menüüst valida, on _Appearance > Menu Bar_ all asukoht ja _Background_ valib, kuidas riba joonistatakse: _Opaque_, _Glassy_ (läbipaistev, taga olev hägustatud) või _Clear_.

Samatel asjadel on ka käsud, mida sa [dotfiles](44-dotfiles.md) seadistuse puhul soovid:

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

## Riba peitmine

`Super + Shift + Space` lülitab riba välja ja uuesti sisse. Paneelid ja kiirklahvid töötavad edasi, saad lihtsalt pikslid tagasi. See on ka menüüs _Appearance > Menu Bar > Hide_ all.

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

Iga vidin on üks kirje ühes viiest paigutuse massiivist ja selle seaded asuvad samal kirjel reasiseselt. Eraldi seadete faili pole ja alamobjekti `config` pole. Kella `format`, `formatAlt` (see, millele paremklõps tsükliliselt vahetab) ja `verticalFormat` elavad kõik otse seal `{ "id": "omarchy.clock" }` peal.

`center` on kast riba keskel: kõik selles keskendatakse ekraanil ühe rühmana. `centerBegin` ja `centerEnd` ripuvad kasti kummalgi küljel, nii püsib kell täpselt keskel ka siis, kui ilm ja värskenduse märk tulevad ja lähevad. Pane `center` alla rohkem kui üks vidin ja need keskendatakse koos; jäta see tühjaks ja `centerBegin` ning `centerEnd` kohtuvad riba keskel.

Üks reegel tasub pähe õppida: **kui sul on oma `shell.json`, loeb just see**. Kuni sa midagi ei kohanda, loeb kest Omarchy vaikefaili. Hetkel, kui lohistad vidinat, käivitad käsu `omarchy bar` või muudad faili ise, on see sinu oma. Omarchy ei ühenda oma vaikeväärtusi su faili, nii et tulevaste Omarchy väljalasete uued vaikevidinad ei ilmu su ribale automaatselt. `omarchy bar defaults` paneb tarnitud paigutuse tagasi iga kord, kui soovid puhtalt lehelt alustada.

Samas failis on ka su jõudeoleku ajastused ülemisel tasemel, väljaspool võtit `bar`. Vaata [jõudeolek](16-toggles-idle-screensaver.md#idle).
