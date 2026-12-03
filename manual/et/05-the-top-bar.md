# Ülemine riba

Ekraani ülemises servas olev riba on Omarchy riba. See ei ole külge poogitud olekuriba, vaid osa Omarchy kestast, ühest pikaajalisest Quickshelli protsessist, mis joonistab välja ka menüü, teavitused, OSD hüpikud ja lukustuskuva. Seepärast sobitub see teemast täiuslikult kõige muuga ja paneel avaneb kohe, selle asemel et käivitada uue rakenduse.

See on ka ainus töölaua osa, mis on alati ekraanil, seega tasub teada, mida kõik need väikesed märkid teevad.

## Mis sellel vaikimisi on

Ribal on kolm osa. Vasakul istuvad Omarchy logo (menüükäivitaja) ja tööruumide indikaatorid. Keskel on olekuindikaatorid, kell, Elsewhen (maailmakell), ilm ja Omarchy värskenduse märk. Paremal: süsteemisalv, klaviatuuripaigutus (kui on seadistatud rohkem kui üks paigutus või sisendmeetod), agendid, bluetooth, võrk, heli, ekraan ja toide.

Mõni neist ilmub ainult siis, kui tal on midagi öelda. Klaviatuuripaigutus ilmub ainult siis, kui oled seadistanud rohkem kui ühe paigutuse või sisendmeetodi. Värskenduse märk ilmub ainult siis, kui Omarchy värskendus ootab.

## Klõpsamine

Peaaegu iga vidin teeb midagi vasaku, parema ja keskmise klõpsu peale ning mitu reageerib ka kerimisele. See on osa, mis inimestel märkamata jääb — hea kraam peidab end parema ja keskmise nupu taga.

| Vidin | Vasak | Parem | Keskmine / kerimine |
| --- | --- | --- | --- |
| Menüü | Omarchy menüü | Uus terminal | — |
| Tööruumid | Keskendu sellele tööruumile sellel monitoril | — | Kerimine: järgmine/eelmine tööruum |
| Kell | Kalendri hüpikaken | Vaheta sildi vormingut | Keskmine: ajavööndi valija |
| Maailmakell | Maailmakella paneel | Värskenda | Keskmine: värskenda |
| Ilm | Ilmaennustuse hüpikaken | Täielik ilm teavitusena | Keskmine: värskenda |
| Heli | Helipaneel | Vaigista | Keskmine: paneel · kerimine: helitugevus |
| Mikrofon | Vaigista mikrofon | — | Keskmine: helipaneel · kerimine: sisendi helitugevus |
| Võrk | Võrgupaneel | — | — |
| Bluetooth | Bluetoothi paneel | Lülita raadio | — |
| Ekraan | Ekraanipaneel | — | Kerimine: heledus |
| Toide | Toitepaneel | Lülita aku protsent | — |
| Meedia | Esita/peata | Kaanepildi hüpikaken | Keskmine: järgmine · kerimine: eelmine/järgmine |
| Agendid | Agentide paneel | Käivita oma agent | Keskmine: värskenda kasutust |
| Salv | Hõlju sahtli näitamiseks | Paremklõps noolekesel haldamiseks | — |
| Omarchy värskendus | Käivita värskendus | — | — |

Kõik sellest tabelist ei ole su ribal karbist võttes. Meediavidin (MPRIS praegu taasesitatav, keriva loo ja esitajaga) ja mikrofonividin on mõlemad sisse ehitatud, kuid vaikimisi väljas — lisa need soovi korral, nagu allpool kirjeldatud.

## Paneelid

Riba ikoonil klõpsamine avab paneeli, mis on korralik hüpikaken liugurite, loendite ja klaviatuuril navigeerimisega, mitte kohtspikker. Igal neist on ka kiirklahv, nii et sa ei pea kunagi 16-pikslise märgi pihta sihtima:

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

Paneelid ei ole ainult näidikuteks. Nendega tehakse asju päriselt:

- **Helil** on peamine helitugevuse liugur, väljundseadme valija ja rakenduste kaupa mikser, nii et saad selle ühe brauseri vahekaardi vaiksemaks keerata ilma kõike muud puudutamata.
- **Võrk** otsib Wi-Fi võrke, näitab signaali tugevust, loob ühenduse ja laseb sul DNS pakkujat valida.
- **Bluetooth** loendab su seadmeid koos ühendamise/lahutamise ja akutasemetega.
- **Toide** näitab aku statistikat, joonistab graafiku viimase 24 tunni akutasemest ja võrgutoitel oldud ajast (hõlju tunni kohal, et näha, mida see kasutas) koos ekraani seesoleku ajaga, piirab laadimist aku säästmiseks, vahetab toiteprofiile (see mäletab eraldi valikut aku ja vahelduvvoolu jaoks) ja prindib osa süsteemiteavet.
- **Ekraanil** on heleduse liugur, teksti suurus, monitori skaleerimise eelseaded ja — kui sul on rohkem kui üks ekraan — monitori kaupa juhtnupud. Süvenemiseks vaata [monitorid](33-monitors.md).
- **Kell** avab kuuvõrgustiku koos ISO nädalanumbrite ja kuude kaupa liikumisega.
- **Maailmakell** hoiab iga linna jaoks ühe rea koos selle ilma ja sellega, kuidas selle päev läheb. Otsing leiab nii alevikke kui ka ajavööndeid, nii et Fort Lauderdale on Fort Lauderdale, mitte New York. Kui ülemisel real nimetatakse valesti linna, klõpsa sellel ja anna teada, kus sa oled; vali koht teises ajavööndis ja süsteemikell kolib sinna kaasa, mis on reisimisel mugav. Hõlju linna kohal ja klõpsa inimese nupul, et öelda, kes seal elab — tavanimi või `@` GitHub kasutajanimi, et nende näod endaga tuua.

Iga paneel võtab nii klaviatuuri kui ka hiirt: nooled liiguvad, Return aktiveerib, Tab astub naaberpaneelile ja Escape suleb.

`Super + Ctrl + 1-9` loendab paneele vasakult paremale paremas osas, jättes salve vahele, kuna sellel oma paneeli ei ole. Nii vastab number ikoonile, millele sa osutaksid.

### Tailscale ja Dropbox

Kaks vidinat veel ilmuvad ribale alles siis, kui installid sobiva teenuse **Installimine → Teenus** alt, ja mõlemat tasub teada, kuna nad teevad rohkemat kui lihtsalt olekut teatada.

**Tailscale** paneel ühendab ja lahutab tailnet-i, vahetab kontosid ja valib väljundisõlme (su enda masinad ja Mullvadi piirkonnad on mõlemad selles loendis). Samuti sirvib see sinu masinaid — ja kui üks on valitud, siis `s` saadab sellele Taildropi kaudu failid, mis on kiireim viis faili oma telefoni või teise sülearvutisse liigutada. `c` kopeerib masina IP, `n` selle nime ja `d` selle täieliku DNS nime. Igal masina real on samuti saatmisnupp, kui eelistad klõpsata. Sama asi terminalist on `omarchy tailscale send <machine> [file...]`.

**Dropbox** paneel tegeleb sisselogimisega, näitab, kui palju salvestusruumi oled kasutanud, ja loendab hiljuti sünkroonitud faile.

Kummagi teenuse eemaldamine võtab selle vidina ribalt tagasi maha.

## Indikaatorid

Väike kobar keskel on indikaatorite vidin. Need on olekumärgid režiimidele, mille oled sisse lülitanud: ära-sega, öövalgus, järjekorras seisev [meeldetuletus](09-reminders.md), aktiivne ekraanisalvestus ja ärkvel püsimine, lisaks hoiatused, kui paroolita sudo on sees või keegi on kaugseansiga ühendatud. Nad süttivad, kui režiim on aktiivne, ja püsivad muidu eemal — hõlju kohe nende kõrval, kus mitteaktiivsed asuksid, et neid piiluda. Indikaatoril klõpsamine lülitab seda režiimi. Üks veel on ainult oleku jaoks: kaugseanss süttib punaselt, kui keegi on selle masinaga gliff kaudu ühendatud.

Kui soovid, et nad oleksid alati nähtaval, määra vidinil `alwaysShow` väärtuseks `true`. Ja kui sul on vaid osa neist olulised, loenda need, mida soovid, `items` all: `["Dnd", "Reminder", "NightLight"]`. Sul võib olla rohkem kui üks indikaatorite vidin, nii et erinevad osad võivad näidata erinevaid alamhulkasid.

## Riba ümberkorraldamine

Riba seadistab ennast ise. Asjade liigutamiseks ei pea sa seadistusfaili avama.

Hõiva tühi koht ribal keskkoha ümber ja lohista see teise ekraaniserva poole, ja riba liigub sinna — vasak, parem, ülemine või alumine serv töötab, ja iga vidin kohandub (vertikaalsed ribad taanduvad kompaktsetele ainult-ikooniga vormidele). Klõps ja all hoidmine käivitab sama lohistamise. Topelt-vasakklõps samal tühjal kohal paneb riba tausta läbi, klaasjas ja läbipaistmatu vahel kordamööda liikuma. Ja lohista ükskõik millist vidinat, et see ümber järjestada või teise osasse visata; teised vidinad libisevad lahku, et teha ruumi kohta, kuhu see maandub.

Riba keskkoht on kast: mis selle sees on, püsib ühise rühmana keskel, ja selle mõlemal küljel olevad vidinad ripuvad selle servade otsas. Vidinat lohistades näitab kast end piirjoonena või tühjana joone kaudu üle riba, ja sa saad selle sisse või selle kõrvale kukutada. Kui mahakukkumine läheks kasti, kasvab kast vidina vastuvõtmiseks.

Vidin, mida soovid käepärast, kuid mitte alati silma all, võib minna salve sahtlisse: lohista see salvele ja sahtel avaneb selle vastuvõtmiseks. See istub seal rakenduste ikoonide järel, ilmub välja iga kord, kui sahtelgi, ja hoiab oma sahtli avatuna, kui selle paneel on üleval. Lohista see ribale tagasi, et see tagasi panna.

Kui eelistad menüüst valida, siis **Välimus → Menüüriba** all on asukoht, ja **Riba taust** valib, kuidas riba joonistatakse: **Läbipaistmatu riba**, **Klaasjas riba** (läbinähtav, selja taga olev hägustatud) või **Selge riba**.

Samad asjad on olemas käskudena, mida sa tahad [dotfiles](31-dotfiles.md) seadistuse jaoks:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidina täielikuks lisamiseks või eemaldamiseks kasuta plugina käske. `omarchy plugin list` prindib iga vidina, mida kest teab koos oma id-ga, ja seejärel:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Riba peitmine

`Super + Shift + Space` lülitab riba välja ja tagasi, kesta tapmata — paneelid ja kiirklahvid töötavad endiselt edasi, saad vaid pikslid tagasi. See on menüüs samuti **Välimus → Menüüriba → Peida riba** all.

## Seadistusfail

Kõik see hoitakse `~/.config/omarchy/shell.json` failis `bar` võtme all. Siin on kärbitud versioon:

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

Iga vidin on üks kirje ühes viiest paigutuse massiivist ja selle seaded istuvad selle kirje peal realiseselt — eraldi seadistusfaili ei ole ja ei ole ka `config` alamobjekti. Kella `format`, `formatAlt` (milleni paremklõps läheb) ja `verticalFormat` elavad kõik otse seal `{ "id": "omarchy.clock" }` peal.

`center` on kast riba keskkoha: kõik selles olev on ühe rühmana ekraani keskel keskele joondatud. `centerBegin` ja `centerEnd` ripuvad kasti kummagi külje otsas, mille tõttu kell püsib täpselt keskel ka siis, kui ilm ja värskenduse märk tulevad ja lähevad. Pane rohkem kui üks vidin `center` sisse ja need joondatakse keskele koos; jäta see tühjaks ja `centerBegin` ning `centerEnd` kohtuvad riba keskkoha.

Üks reegel, mida tasub endale selgeks teha: **kui sul on oma `shell.json`, on see kanon**. Kuni sa midagi ei kohanda, loeb kest Omarchy vaikimisi faili. Hetkel, kui vidinat lohistad, `omarchy bar` käsku käivitad või faili ise redigeerid, kuulub see sulle — sügavühendust ei ole, nii et uued vaikimisi vidinad tulevastes Omarchy väljaannetes ei ilmu sinu ribale automaatselt. `omarchy bar defaults` paneb tarnitud paigutuse tagasi iga kord, kui soovid puhta lehe pealt alustada.

Samas failis on ka sinu jõudeaja seaded ülemisel tasemel, väljaspool `bar` võtit: `idle.screensaver` ja `idle.lock`, mõlemad sekundites alates hetkest, mil sa jõude läksid. Nõnda käivitub vaikimisi ekraanisäästja 150 sekundi kohal ja lukk 300 kohal.
