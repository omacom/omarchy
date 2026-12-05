# Ülemine riba

Ekraani ülaosas olev riba on Omarchy riba. See ei ole külge poogitud olekuriba, vaid osa Omarchy kestast, ühest pidevalt töötavast Quickshell protsessist, mis joonistab ka menüü, teavitused, OSD hüpikaknad ja lukustusekraani. Seepärast sobib selle välimus täiuslikult kokku kõige muuga ja seepärast avaneb paneel silmapilkselt, selle asemel et käivitada uus rakendus.

See on ka ainus töölaua osa, mis on alati ekraanil, nii et tasub teada, mida kõik need väikesed tähised teevad.

## Mis sellel vaikimisi on

Ribal on kolm sektsiooni. Vasakul asub Omarchy logo (menüü käivitaja) ja tööalade indikaatorid. Keskel on olekuindikaatorid, kell, Elsewhen (maailmakell), ilm ja Omarchy värskendusmärk. Paremal: süsteemisalv, klaviatuuripaigutus (kui konfigureeritud on rohkem kui üks paigutus või sisestusmeetod), agendid, bluetooth, heli, võrk, ekraan ja toide.

Mõned neist ilmuvad ainult siis, kui neil on midagi öelda. Klaviatuuripaigutus ilmub ainult siis, kui oled konfigureerinud rohkem kui ühe paigutuse või sisestusmeetodi. Värskendusmärk ilmub ainult siis, kui Omarchy värskendus ootab. Veel kaks vidinat asuvad paremal ja ilmuvad ainult siis, kui need kohalduvad: kaameravidin, kui sinu veebikaamera on kasutusel, koos selle pildi gamma, kontrasti ja küllastusega, ning Shure MV7+ vidin, kui see mikrofon on ühendatud.

## Klõpsamine

Peaaegu iga vidin teeb midagi vasak-, parem- ja keskmisel klõpsul ning mitu reageerib kerimisele. See on osa, mis inimestel märkamata jääb — parem ja keskmine nupp peidavad endas palju head kraami.

| Vidin | Vasak | Parem | Keskmine / kerimine |
| --- | --- | --- | --- |
| Menüü | Omarchy menüü | Uus terminal | — |
| Tööalad | Fookusta see tööala sellel monitoril | — | Kerimine: järgmine/eelmine tööala |
| Kell | Kalendri hüpikaken | Vaheta sildi vormingut | Keskmine: ajavööndi valija |
| Maailmakell | Maailmakella paneel | Värskenda | Keskmine: värskenda |
| Ilm | Ilmaprognoosi hüpikaken | Täielik ilm teavitusena | Keskmine: värskenda |
| Heli | Helipaneel | Vaigista | Keskmine: paneel · kerimine: helitugevus |
| Mikrofon | Vaigista mikrofon | — | Keskmine: helipaneel · kerimine: sisendi helitugevus |
| Võrk | Võrgupaneel | — | — |
| Bluetooth | Bluetoothi paneel | Lülita raadio sisse/välja | — |
| Ekraan | Ekraanipaneel | — | Kerimine: heledus |
| Toide | Toitepaneel | Lülita aku protsendi kuvamine sisse/välja | — |
| Meedia | Esita/peata | Kaanepildi hüpikaken | Keskmine: järgmine · kerimine: eelmine/järgmine |
| Agendid | Agentide paneel | Käivita oma agent | Keskmine: värskenda kasutust |
| Salv | Hõlju sahtli näitamiseks | Paremklõps noolel haldamiseks | — |
| Omarchy värskendus | Käivita värskendus | — | — |

Kõik tabelis olev ei ole sinu ribal karbist võttes olemas. Meediavidin (MPRIS praegu mängitav, keriva loo ja esitajaga) ja mikrofonividin on mõlemad sisse ehitatud, kuid vaikimisi välja lülitatud — lisa need, kui soovid, nagu allpool kirjeldatud.

## Paneelid

Riba ikoonil klõpsamine avab paneeli, mis on korralik hüpikaken liugurite, loendite ja klaviatuuril navigeerimisega, mitte lihtne kohtspikker. Igal neist on ka kiirklahv, nii et sa ei pea kunagi sihtima 16-pikslist tähist:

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
| `Super + Ctrl + 1-9` | Lülita parema sektsiooni n-ndat paneeli |

Paneelid ei ole pelgalt näidikud. Seal sa tegelikult teedki asja ära:

- **Heli** paneelil on peamine helitugevuse liugur, väljundseadme valija ja rakendusepõhine mikser, nii et saad keerata vaiksemaks selle ühe brauserikaardi, ilma kõike muud puudutamata.
- **Võrk** otsib Wi-Fi võrke, näitab signaali tugevust, loob ühenduse ja laseb sul valida DNS pakkuja.
- **Bluetooth** loetleb sinu seadmed koos ühendamise/ühenduse katkestamise ja aku tasemetega.
- **Toide** näitab sinu aku laetust, mahtuvust ja tervist, joonistab graafikule viimase 24 tunni aku taseme ja vooluvõrgus oldud aja (hõlju tunni kohal, et näha, mida see kasutas) koos sinu ekraani seesoleku ajaga, näitab, kui palju akut viimane unerežiim kasutas, piirab laadimist aku säästmiseks (ühekordse 100%-ni täislaadimisega reisimise ajaks) ja vahetab toiteprofiile (see jätab meelde eraldi valiku aku ja AC jaoks).
- **Ekraan** näitab üht ekraani korraga koos selle heleduse, teksti suuruse, mõõtkava, eraldusvõime ja värskendussagedusega. Rohkem kui ühe ekraani korral näitab all olev kaart neid kõiki nende suhtelistes suurustes: lohista üks teise kõrvale nende paigutamiseks, tee ühel paremklõps selle pööramiseks või vaheta kogu seadistus Laienda ja Peegelda vahel. Sügavama loo leiad jaotisest [monitorid](33-monitors.md).
- **Kell** avab kuuvõrgustiku ISO nädalanumbrite ja kuude kaupa liikumisega.
- **Maailmakell** hoiab iga linna jaoks üht rida koos selle ilma ja sellega, kuidas selle päev kulgeb. Otsing leiab nii linnu kui ka ajavööndeid, nii et Fort Lauderdale on Fort Lauderdale, mitte New York. Kui ülaosas olev rida nimetab valet linna, klõpsa sellel ja ütle, kus sa oled; vali koht teises ajavööndis ja süsteemikell liigub sinna kaasa, mis on reisimisel mugav. Hõlju linna kohal ja klõpsa isiku nuppu, et öelda, kes seal elab — tavalised nimed või `@` GitHub kasutajanimed, et tuua kaasa ka nende näod.

Iga paneel võtab vastu nii klaviatuuri kui ka hiire: nooled liigutavad, Return aktiveerib, Tab liigub naaberpaneelile ja Escape sulgeb.

`Super + Ctrl + 1-9` loendab paneele paremas sektsioonis vasakult paremale, jättes salve vahele, kuna sellel pole oma paneeli. Nii vastab number ikoonile, millele sa osutaksid.

### Tailscale ja Dropbox

Veel kaks vidinat ilmuvad ribale alles siis, kui installid vastava teenuse jaotisest **Installi → Teenus**, ja mõlemat tasub tunda, sest need teevad enamat kui lihtsalt olekut näitavad.

**Tailscale** paneel ühendab tailnet'i ja katkestab sellega ühenduse, vahetab kontode vahel ja valib väljumisõlme (sinu enda masinad ja Mullvad piirkonnad kuvatakse mõlemad selles loendis). See sirbib ka sinu masinaid — ja kui üks on valitud, saadab `s` sellele faile Taildrop kaudu, mis on kiireim viis faili telefoni või teise sülearvutisse liigutamiseks. `c` kopeerib masina IP, `n` selle nime ja `d` selle täieliku DNS nime. Igal masina real on ka saatmisnupp, kui eelistad klõpsata. Sama asi terminalist on `omarchy tailscale send <machine> [file...]`.

**Dropbox** paneel tegeleb sisselogimisega, näitab, kui palju salvestusruumi oled kasutanud, ja loetleb hiljuti sünkroonitud failid.

Kummagi teenuse eemaldamine võtab selle vidina ribalt jälle maha.

## Indikaatorid

Keskel olev väike kobar on indikaatorite vidin. Need on olekutähised režiimidele, mille oled sisse lülitanud: ära sega, öövalgus, järjekorras olev [meeldetuletus](09-reminders.md), aktiivne ekraanisalvestus ja ärkvel püsimine, lisaks punased hoiatused, kui paroolita sudo või [paroolita sisselogimine](48-security.md#passwordless-login) on sees. Need süttivad, kui režiim on aktiivne, ja püsivad muidu eemal — hõlju täpselt nende kõrval, kus mitteaktiivsed asuksid, et neid piiluda. Indikaatoril klõpsamine lülitab selle režiimi sisse/välja. Üks veel on ainult oleku jaoks: kaugseanss süttib punaselt, kui keegi on selle masinaga gliff kaudu ühendatud.

Kui eelistad, et need oleksid alati nähtavad, määra vidinal `alwaysShow` väärtuseks `true`. Ja kui hoolid ainult mõnest neist, loetle soovitud `items` all: `["Dnd", "Reminder", "NightLight"]`. Sul võib olla rohkem kui üks indikaatorite vidin, nii et eri sektsioonid saavad näidata eri alamhulki.

## Riba ümberkorraldamine

Riba konfigureerib ennast ise. Sa ei pea asjade liigutamiseks konfiguratsioonifaili avama.

Haara keskkoha ümber olevast tühjast ribalaigust ja lohista see teise ekraaniserva poole ning riba liigub sinna — vasak, parem, ülemine või alumine serv töötab, ja iga vidin kohandub (vertikaalsed ribad taanduvad kompaktsetele ainult ikoonidega vormidele). Klõps-ja-hoia alustab sama lohistamist. Tee topelt-vasakklõps samal tühjal kohal, et vahetada riba tausta läbipaistvast klaasjaks ja läbipaistmatuks. Ja lohista mis tahes vidinat selle ümberjärjestamiseks või teise sektsiooni viskamiseks; teised vidinad libisevad lahku, et teha ruumi sinna, kuhu see maandub.

Riba keskkoht on kast: mis iganes selles on, püsib tsentreerituna ühe rühmana, ja selle mõlemal küljel olevad vidinad ripuvad selle servade küljes. Vidina lohistamise ajal kuvatakse kast kontuurina või joonena üle riba, kui see on tühi, ja sa saad selle sisse või selle kõrvale kukutada. Kui kukutamine maanduks kasti, kasvab kast vidina sissevõtmiseks.

Vidin, mida tahad käepärast hoida, kuid mitte alati nähtaval, võib minna salve sahtlisse: lohista see salvele ja sahtel avaneb selle vastuvõtmiseks. See istub seal rakenduste ikoonide järel, ilmub alati, kui sahtel ilmub, ja hoiab oma sahtlit avatuna, kuni selle paneel on üleval. Lohista see tagasi ribale, et see tagasi panna.

Kui eelistad menüüst valida, on **Välimus → Menüüriba** all asukoht ja **Riba taust** valib, kuidas riba joonistatakse: **Läbipaistmatu riba**, **Klaasjas riba** (läbipaistev, taga olev hägustatud) või **Läbipaistev riba**.

Samadel asjadel on käsud, mis on see, mida vajad [dotfiles](31-dotfiles.md) seadistuse jaoks:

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

`Super + Shift + Space` lülitab riba välja ja tagasi sisse ilma kesta tapmata — paneelid ja kiirklahvid töötavad edasi, saad lihtsalt pikslid tagasi. See on ka menüüs **Välimus → Menüüriba → Peida riba** all.

## Konfiguratsioonifail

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

Iga vidin on üks kirje ühes viiest paigutusmassiivist ja selle seaded asuvad sellel kirjel reasiseselt — eraldi seadete faili ei ole ja `config` alamobjekti ei ole. Kella `format`, `formatAlt` (millele paremklõps vahetab) ja `verticalFormat` elavad kõik otse seal `{ "id": "omarchy.clock" }` peal.

`center` on riba keskel olev kast: kõik selles olev on tsentreeritud ekraanil ühe rühmana. `centerBegin` ja `centerEnd` ripuvad kasti mõlemal küljel, mistõttu kell püsib täpselt keskel isegi siis, kui ilm ja värskendusmärk tulevad ja lähevad. Pane `center` alla rohkem kui üks vidin ja need tsentreeritakse koos; jäta see tühjaks ja `centerBegin` ning `centerEnd` kohtuvad riba keskel.

Üks reegel, mis tasub endale selgeks teha: **kui sul on oma `shell.json`, on see kanooniline**. Kuni sa midagi ei kohanda, loeb kest Omarchy vaikefaili. Hetkel, kui lohistad vidinat, käivitad `omarchy bar` või muudad faili ise, kuulub see sulle — sügavat ühendamist ei toimu, nii et uued vaikimisi vidinad tulevastes Omarchy väljaannetes ei ilmu sinu ribale automaatselt. `omarchy bar defaults` paneb tarnitud paigutuse tagasi, millal iganes soovid puhtalt lehelt alustada.

Sama fail hoiab ka sinu jõudeaja ajastusi ülemisel tasemel, väljaspool `bar` võtit: `idle.screensaver` ja `idle.lock`, mõlemad sekundites alates jõudeolekusse minekust. Nii käivitub vaikimisi ekraanisäästja 150 sekundi ja lukk 300 sekundi järel.
