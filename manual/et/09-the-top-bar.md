# Ülemine riba

Riba ekraani ülaservas on ülemine riba. See näitab sinu tööruume, kella ning heli, võrgu, aku ja kõige muu olekut ning iga ikoon sellel avab paneeli, kus sa neid asju muudad. See on ainus töölaua osa, mis on alati ekraanil, nii et tasub teada, mida kõik need väikesed märgid teevad.

Ülemine riba on osa Omarchy kestast, ühestainsast programmist, mis joonistab ka menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Seepärast sobitub see kõigega muuga ideaalselt kokku ja seepärast avaneb paneel silmapilkselt, uut rakendust käivitamata.

## Mis sellel vaikimisi on

Ülemisel ribal on kolm osa:

- **Vasakul:** Omarchy logo (mis avab Omarchy menüü) ja tööruumide näidikud.
- **Keskel:** oleku [näidikud](#indicators), kell, Elsewhen (maailmakell), ilm ja Omarchy värskenduse märk.
- **Paremal:** süsteemisalv (töötavate rakenduste ikoonid), klaviatuuripaigutus, agendid, bluetooth, heli, võrk, ekraan ja toide.

![Ülemise riba vasak osa: Omarchy logo ja tööruumide numbrid](images/top-bar-left.webp)
![Ülemise riba keskosa: olekunäidikud, kell, maailmakell ja ilm](images/top-bar-center.webp)

![Ülemise riba parem osa: salv, seejärel agendid, bluetooth, heli, ekraan, võrk ja toide](images/top-bar-right.webp)

Mõni neist ilmub ainult siis, kui sel on midagi öelda:

- Klaviatuuripaigutus ilmub ainult siis, kui oled seadistanud rohkem kui ühe paigutuse või sisestusmeetodi.
- Värskenduse märk ilmub ainult siis, kui Omarchy värskendus ootab.
- Kaamera vidin ilmub paremale, kuni veebikaamera on kasutusel, koos selle pildi gamma, kontrasti ja küllastusega.
- Shure MV7+ vidin ilmub paremale, kuni see mikrofon on ühendatud.

## Klõpsamine

Peaaegu iga vidin teeb midagi vasaku, parema ja keskmise nupu klõpsamisel ning mitu reageerib ka kerimisele. See on osa, mis inimestel märkamata jääb: parema ja keskmise nupu taha peitub palju head kraami.

| Vidin | Vasak | Parem | Keskmine / kerimine |
| --- | --- | --- | --- |
| Menüü | Omarchy menüü | Uus terminal | — |
| Tööruumid | Fokuseeri see tööruum sellel monitoril | — | Kerimine: järgmine/eelmine tööruum |
| Kell | Kalendri hüpikaken | Vaheta sildi vormingut järjest | Keskmine: ajavööndi valija |
| Maailmakell | Maailmakella paneel | Värskenda | Keskmine: värskenda |
| Ilm | Ilmaennustuse hüpikaken | Täielik ilm teavitusena | Keskmine: värskenda |
| Heli | Heli paneel | Vaigista | Keskmine: paneel · kerimine: helitugevus |
| Mikrofon | Vaigista mikrofon | — | Keskmine: heli paneel · kerimine: sisendi helitugevus |
| Võrk | Võrgu paneel | — | — |
| Bluetooth | Bluetoothi paneel | Lülita raadiot | — |
| Ekraan | Ekraani paneel | — | Kerimine: heledus |
| Toide | Toite paneel | Lülita aku protsendi näitamist | — |
| Meedia | Esita/peata | Albumipildi hüpikaken | Keskmine: järgmine · kerimine: eelmine/järgmine |
| Agendid | Agentide paneel | Käivita oma agent | Keskmine: värskenda kasutusandmeid |
| Salv | Hõlju kohal, et sahtel avada | Paremklõps noolekesel haldamiseks | — |
| Omarchy värskendus | Käivita värskendus | — | — |

Kõik sellest tabelist ei ole sinu ülemisel ribal karbist võttes olemas. Meediavidin (mis praegu mängib, koos keriva loo ja esitajaga) ja mikrofonividin on mõlemad sisse ehitatud, kuid vaikimisi välja lülitatud. Lisa need, kui soovid, nagu on kirjeldatud jaotises [riba ümberkorraldamine](#rearranging-the-bar).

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
| `Super + Ctrl + 1-9` | Näita/varja parema osa n-dat paneeli |

Paneelid ei ole ainult näidikud. Need on kohad, kus sa asja päriselt teed:

- **Helil** on peamine helitugevuse liugur, väljundseadme valija ja iga rakenduse mikser, nii et saad selle ühe brauserikaardi vaiksemaks keerata, ilma kõike muud puudutamata.
- **Võrk** otsib Wi-Fi võrke, näitab signaali tugevust, ühendab ja laseb sul DNS pakkuja valida.
- **Bluetooth** loetleb sinu seadmed koos ühendamise/ühenduse katkestamise ja aku tasemetega. Uue paaristamist käsitletakse jaotises [heli ja Bluetooth](#sound-and-bluetooth).
- **Toide** näitab sinu aku laetust, mahtu ja tervist ning kui palju akut viimane unerežiim kasutas. See joonistab viimase 24 tunni aku taseme ja toitel oldud aja graafiku (hõlju tunni kohal, et näha, mida see kasutas) koos sinu ekraani seesoleku ajaga. See piirab ka laadimist, et akut säästa (ühekordse 100%-ni täislaadimisega selleks ajaks, kui reisid), ja vahetab toiteprofiile (see jätab aku ja AC jaoks eraldi valiku meelde).
- **Ekraan** näitab korraga ühte ekraani koos selle heleduse, teksti suuruse, mõõtkava, eraldusvõime ja värskendussagedusega. Kui ekraane on rohkem kui üks, näitab all olev kaart neid kõiki nende suhtelistes suurustes: lohista üks teise kõrvale, et neid korraldada, tee ühel paremklõps, et seda pöörata, või vaheta kogu seadistus Laienda ja Peegelda vahel. Vaata lisaks [monitorid](34-monitors.md).
- **Kell** avab kuuvõrgustiku ISO nädalanumbrite ja kuude kaupa liikumisega.
- **Maailmakell** hoiab iga linna jaoks ühte rida koos selle ilma ja sellega, kuidas selle päev kulgeb. Otsing leiab nii linnu kui ka ajavööndeid, nii et Fort Lauderdale on Fort Lauderdale, mitte New York. Kui ülemisel real on vale linn, klõpsa sellel ja ütle, kus sa oled. Vali koht teises ajavööndis ja süsteemikell liigub samuti sinna, mis on reisides mugav. Hõlju linna kohal ja klõpsa inimese nuppu, et öelda, kes seal elab: lihtsad nimed või `@` GitHub kasutajanimed, et nende näod kaasa tuua.

Iga paneel võtab vastu nii klaviatuuri kui ka hiire: nooled liigutavad, `Return` aktiveerib, `Tab` liigub naaberpaneelile ja `Esc` sulgeb.

`Super + Ctrl + 1-9` loendab paneele paremas osas vasakult paremale, jättes salve vahele, kuna sel ei ole oma paneeli. Nii vastab number ikoonile, millele sa osutaksid.

### Tailscale ja Dropbox

Veel kaks vidinat ilmuvad ülemisele ribale alles siis, kui installid vastava teenuse _Installi > Teenus_ alt, ja mõlemad teevad enamat kui ainult olekut näitavad. Teenuste endi kohta vaata [kommertsrakendused ja -teenused](22-commercial-apps-services.md).

**Tailscale** paneel ühendab sinu tailneti (privaatvõrgu, mille Tailscale sinu masinatest teeb) ja katkestab selle ühenduse, vahetab kontosid ja valib väljundsolme, masina, mille kaudu sinu internetiliiklus välja läheb (sinu oma masinad ja Mullvad piirkonnad on mõlemad selles loendis).

See sirbib ka sinu masinaid. Kui üks on valitud, saadab `s` sellele Taildropi, Tailscale failiedastuse kaudu faile, mis on kiireim viis fail telefoni või teise sülearvutisse liigutada. `c` kopeerib masina IP, `n` selle nime ja `d` selle täieliku DNS nime. Igal masina real on ka saatmisnupp, kui eelistad klõpsata. Sama asi terminalist on `omarchy tailscale send <machine> [file...]`. Vaata lisaks [võrk](36-networking.md).

**Dropbox** paneel tegeleb sisselogimisega, näitab, kui palju salvestusruumi oled kasutanud, ja loetleb hiljuti sünkroonitud faile.

Kummagi teenuse eemaldamine võtab selle vidina ülemiselt ribalt tagasi maha.

## Heli ja Bluetooth

Kaks paneeli katavad kõike selle kohta, mida sa kuuled ja mis sind kuuleb: Heli klahviga `Super + Ctrl + A` ja Bluetooth klahviga `Super + Ctrl + B`. Mõlemad avanevad ka nende ikoonidelt ülemisel ribal.

### Bluetooth-kõrvaklappide, kõlarite, hiirte ja klaviatuuride ühendamine

1. Pane seade paaristamisrežiimi. See on tavaliselt pikk vajutus selle toite- või Bluetooth-nupul, kuni tuli vilgub.
2. Ava Bluetoothi paneel klahviga `Super + Ctrl + B`. See otsib kohe, kui see avaneb. Kui Bluetooth on välja lülitatud, lülita see paneelil esmalt sisse.
3. Leia seade _SAADAVAL_ alt ja vajuta _Paarista_.

See on kõik. Seade liigub üles _ÜHENDATUD_ alla ja edaspidi ühendub see ise uuesti, kui see läheduses sisse lülitatakse. See püsib paneelil _PAARISTATUD_ all, kuni see eemal on, kus saad selle käsitsi _Ühenda_, selle _Katkesta ühendus_ või selle _Unusta_, et otsast alustada.

Kui heli tuleb pärast kõrvaklappide ühendamist endiselt sülearvutist, vali need Heli paneelil väljundiks.

### Heli väljundi ja sisendi valik

Heli paneelil on kolm osa:

- _VÄLJUNDIL_ on helitugevus ja iga koht, kuhu heli saab minna: sülearvuti kõlarid, kõrvaklapid, monitor HDMI kaudu, Bluetooth-kõlar. Klõpsa ühel, et saata kõik sinna, sealhulgas see, mis juba mängib.
- _SISEND_ teeb sama mikrofonidega.
- _ALLIKAD_ loetleb iga rakenduse, mis parasjagu heli teeb, koos selle oma helitugevusega, nii et saad ühe brauserikaardi või mängu vaiksemaks keerata, ilma ülejäänut puudutamata. See ilmub ainult siis, kuni midagi mängib.

Klaviatuuril teevad helitugevuse ja vaigistamise klahvid seda, mida ootad, ning `Alt` koos helitugevuse suurendamise või vähendamisega liigub peenemate sammudega. `Shift + Mute` hüppab järgmise väljundi juurde, mis on kiire viis kõlarite ja kõrvaklappide vahel vahetada. Mikrofoni vaigistamise klahv vaigistab mikrofoni.

### Terminalist

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy bluetooth status` | Kas Bluetooth on sees ja mis on ühendatud |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetoothi raadio, jääb meelde taaskäivituste vahel |
| `omarchy bluetooth scan` | Otsi läheduses olevaid seadmeid |
| `omarchy bluetooth pair "AirPods Pro"` | Paarista, usalda ja ühenda seade nime või aadressi järgi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama mis paneeli nupud |
| `omarchy audio output switch` | Hüppa järgmise väljundi juurde |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Helitugevus või `+1` ja `-1` peenemate sammude jaoks |
| `omarchy audio input mute` | Vaigista mikrofon või tühista selle vaigistus |

Kui heli või Bluetooth lakkab täielikult töötamast, vaata [tõrkeotsing](50-troubleshooting.md).

## Näidikud

Väike kogum keskel on näidikute vidin. Need on olekumärgid režiimidele, mille oled sisse lülitanud: ära sega, öövalgus, järjekorras olev [meeldetuletus](13-reminders.md), aktiivne ekraanisalvestus ja ärkvel püsimine, lisaks punased hoiatused, kuni paroolita sudo või [paroolita sisselogimine](49-security.md#passwordless-login) on sees. Need süttivad, kui režiim on aktiivne, ja püsivad muidu eemal. Hõlju täpselt nende kõrval, kus mitteaktiivsed asuksid, ja need ilmuvad tuhmilt nähtavale, nii et saad ühe sisselülitamiseks sellel klõpsata, ilma selle kiirklahvi teadmata. Aktiivsel klõpsamine lülitab selle uuesti välja. Üks on ainult oleku jaoks: kaugseanss süttib punaselt, kuni keegi on selle masinaga gliff kaudu ühendatud. Režiime endid käsitletakse jaotises [lülitid](16-toggles-idle-screensaver.md).

Kui eelistad, et need oleksid alati nähtavad, sea `omarchy.indicators` kirjel [seadistusfailis](#the-config-file) `alwaysShow` väärtuseks `true`. Ja kui hoolid ainult mõnest neist, loetle soovitud `items` all: `["Dnd", "Reminder", "NightLight"]`. Sul võib olla rohkem kui üks näidikute vidin, nii et erinevad osad saavad näidata erinevaid alamhulki.

## Riba ümberkorraldamine

Asjade liigutamiseks ei pea sa seadistusfaili avama. Sa teed seda hiirega:

- **Liiguta riba.** Haara riba keskosa ümbert tühjast kohast ja lohista see teise ekraaniserva poole ning riba liigub sinna. Vasak, parem, ülemine ja alumine sobivad kõik ning iga vidin kohandub (vertikaalsed ribad langevad tagasi kompaktsetele, ainult ikoonidega vormidele). Klõps-ja-hoia alustab sama lohistamist.
- **Muuda selle tausta.** Tee topeltvasakklõps samal tühjal kohal, et riba tausta tsüklina vahetada läbipaistva, klaasja ja läbipaistmatu vahel.
- **Liiguta vidinat.** Lohista suvalist vidinat, et seda ümber järjestada või teise ossa visata. Teised vidinad libisevad lahku, et teha ruumi sinna, kuhu see maandub.

Riba keskosa on kast: mis iganes selle sees on, püsib ühe rühmana keskel ja selle mõlemal küljel olevad vidinad ripuvad selle servade küljes. Kui vidinat lohistad, kuvatakse kast kontuurina või tühjana joonena üle riba ja sa saad selle sisse või selle kõrvale kukutada. Kui kukutamine maanduks kasti, kasvab kast, et vidin sisse võtta.

Vidina, mida soovid käepärast, kuid mitte alati silme ees hoida, saab panna salve sahtlisse: lohista see salvele ja sahtel avaneb, et see vastu võtta. See istub seal rakenduste ikoonide järel, ilmub iga kord, kui sahtel ilmub, ja hoiab oma sahtli avatuna, kuni selle paneel on üleval. Lohista see ribale tagasi, et see tagasi panna.

Kui eelistad menüüst valida, on _Välimus > Menüüriba_ all asukoht ja _Riba taust_ valib, kuidas riba joonistatakse: _Läbipaistmatu riba_, _Klaasjas riba_ (läbipaistev, taga olev hägustatud) või _Läbipaistev riba_.

Samadel asjadel on käsud, mis on see, mida sa [dotfiles](44-dotfiles.md) seadistuse jaoks soovid:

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

`Super + Shift + Space` lülitab riba välja ja uuesti sisse. Paneelid ja kiirklahvid töötavad edasi, sa saad lihtsalt pikslid tagasi. See on ka menüüs _Välimus > Menüüriba > Peida riba_ all.

## Seadistusfail

Kõik see on salvestatud faili `~/.config/omarchy/shell.json`, `bar` võtme alla. Siin on kärbitud versioon:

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

Iga vidin on üks kirje ühes viiest paigutuse massiivist ja selle seaded asuvad samal kirjel reasiseselt. Eraldi seadete faili ei ole ja `config` alamobjekti ei ole. Kella `format`, `formatAlt` (millele paremklõps tsüklina vahetab) ja `verticalFormat` asuvad kõik täpselt seal, kirjel `{ "id": "omarchy.clock" }`.

`center` on kast riba keskel: kõik selle sees on ekraanil ühe rühmana keskel. `centerBegin` ja `centerEnd` ripuvad kasti kummagi külje küljes, mistõttu kell püsib täpselt keskel ka siis, kui ilm ja värskenduse märk tulevad ja lähevad. Pane `center` alla rohkem kui üks vidin ja need on koos keskel; jäta see tühjaks ja `centerBegin` ning `centerEnd` kohtuvad riba keskel.

Üks reegel, mis tasub endale selgeks teha: **kui sul on oma `shell.json`, siis see loeb**. Kuni sa midagi ei kohanda, loeb kest Omarchy vaikefaili. Sel hetkel, kui lohistad vidinat, käivitad `omarchy bar` või muudad faili ise, kuulub see sulle. Omarchy ei ühenda oma vaikeväärtusi sinu faili, nii et uued vaikevidinad tulevastes Omarchy väljaannetes ei ilmu sinu ribale automaatselt. `omarchy bar defaults` paneb tarnitud paigutuse tagasi iga kord, kui soovid puhtalt lehelt alustada.

Sama fail hoiab ka sinu jõudeoleku ajastusi ülemisel tasemel, väljaspool `bar` võtit. Vaata [jõudeolek](16-toggles-idle-screensaver.md#idle).
