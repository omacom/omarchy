# Gornja traka

Traka uz vrh vašeg zaslona je gornja traka. Pokazuje vaše radne prostore, sat i stanje zvuka, mreže, baterije i ostalog, a svaka ikona na njoj otvara panel u kojem mijenjate te stvari. To je jedini dio radne površine koji je uvijek na zaslonu, pa vrijedi znati što svi ti mali znakovi rade.

Gornja traka dio je Omarchy ljuske, jednog programa koji također crta izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaključani zaslon. Zato se savršeno uklapa s temom svega ostalog i zato se panel otvara odmah umjesto pokretanja nove aplikacije.

## Što je na njoj prema zadanim postavkama

Gornja traka ima tri dijela:

- **Lijevo:** Omarchy logotip (koji otvara Omarchy izbornik) i pokazatelji radnih prostora.
- **Središte:** statusni [pokazatelji](#indicators), sat, Elsewhen (svjetski sat), vrijeme i značka za Omarchy ažuriranje.
- **Desno:** ladica sustava (ikone pokrenutih aplikacija), raspored tipkovnice, agenti, bluetooth, zvuk, mreža, zaslon i napajanje.

![Lijevi dio gornje trake: Omarchy logotip i brojevi radnih prostora](images/top-bar-left.webp)
![Središnji dio gornje trake: statusni pokazatelji, sat, svjetski sat i vrijeme](images/top-bar-center.webp)

![Desni dio gornje trake: ladica, zatim agenti, bluetooth, zvuk, zaslon, mreža i napajanje](images/top-bar-right.webp)

Nekoliko njih pojavljuje se samo kad ima što reći:

- Raspored tipkovnice pojavljuje se samo ako ste konfigurirali više od jednog rasporeda ili načina unosa.
- Značka za ažuriranje pojavljuje se samo kad vas čeka Omarchy ažuriranje.
- Widget kamere pojavljuje se na desnoj strani dok je vaša web-kamera u uporabi, s gamom, kontrastom i zasićenjem za njezinu sliku.
- Shure MV7+ widget pojavljuje se na desnoj strani dok je taj mikrofon priključen.

## Klikanje uokolo

Gotovo svaki widget nešto radi na lijevi, desni i srednji klik, a nekoliko ih reagira na pomicanje kotačićem. Ovo je dio koji ljudi propuštaju: desna i srednja tipka ondje su gdje se krije mnogo dobrih stvari.

| Widget | Lijevo | Desno | Srednji klik / pomicanje kotačićem |
| --- | --- | --- | --- |
| Izbornik | Omarchy izbornik | Novi terminal | — |
| Radni prostori | Fokusiraj taj radni prostor na ovom monitoru | — | Pomicanje kotačićem: sljedeći/prethodni radni prostor |
| Sat | Skočni prozor kalendara | Kružite kroz formate oznake | Srednji klik: birač vremenske zone |
| Svjetski sat | Panel svjetskog sata | Osvježi | Srednji klik: osvježi |
| Vrijeme | Skočni prozor prognoze | Puna prognoza kao obavijest | Srednji klik: osvježi |
| Zvuk | Panel zvuka | Isključi zvuk | Srednji klik: panel · pomicanje kotačićem: glasnoća |
| Mikrofon | Isključi mikrofon | — | Srednji klik: panel zvuka · pomicanje kotačićem: ulazna glasnoća |
| Mreža | Panel mreže | — | — |
| Bluetooth | Panel Bluetootha | Uključi/isključi radio | — |
| Zaslon | Panel zaslona | — | Pomicanje kotačićem: svjetlina |
| Napajanje | Panel napajanja | Uključi/isključi postotak baterije | — |
| Mediji | Reproduciraj/pauziraj | Skočni prozor naslovne slike | Srednji klik: sljedeće · pomicanje kotačićem: prethodno/sljedeće |
| Agenti | Panel agenata | Pokreni svog agenta | Srednji klik: osvježi potrošnju |
| Ladica | Zadržite pokazivač za otkrivanje ladice | Desni klik na strelicu za upravljanje | — |
| Omarchy ažuriranje | Pokreni ažuriranje | — | — |

Nije sve u toj tablici na vašoj gornjoj traci odmah po instalaciji. Medijski widget (što trenutačno svira, s pjesmom i izvođačem koji se pomiču) i widget mikrofona ugrađeni su, ali prema zadanim postavkama isključeni. Dodajte ih ako ih želite, kako je opisano pod [preuređivanjem trake](#rearranging-the-bar).

## Paneli

Klikanje ikone na gornjoj traci otvara panel, što je pravi skočni prozor s klizačima, popisima i navigacijom tipkovnicom, a ne opis alata. Svaki ima i prečac, pa nikad ne morate ciljati znak od 16 piksela:

| Prečac | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Prebacuj n-ti panel u desnom dijelu |

Bluetooth, Audio, Display i Power također su u Omarchy izborniku pod _Setup > Hardware_, a Wi-Fi pod _Setup > Network_, svaki dok god je njegova ikona na traci.

Paneli nisu očitanja. Ondje zapravo radite tu stvar:

- **Zvuk** ima glavni klizač za glasnoću, birač izlaznog uređaja i mikser po aplikaciji, pa možete utišati onu jednu karticu preglednika bez diranja svega ostalog.
- **Mreža** skenira Wi-Fi, pokazuje jačinu signala, povezuje se i omogućuje vam odabir DNS davatelja.
- **Bluetooth** navodi vaše uređaje s povezivanjem/odspajanjem i razinama baterije. Uparivanje novog uređaja opisano je pod [zvukom i Bluetoothom](#sound-and-bluetooth).
- **Napajanje** pokazuje napunjenost, veličinu i zdravlje vaše baterije te koliko je baterije potrošilo posljednje spavanje. Grafički prikazuje posljednja 24 sata razine baterije i vremena na napajanju (zadržite pokazivač iznad sata da vidite što je potrošio) uz vaše vrijeme uključenog zaslona. Također ograničava punjenje radi poštede baterije (s jednokratnim dopunjavanjem do 100% za putovanja) i mijenja profile napajanja (pamti odvojeni odabir za bateriju i AC).
- **Zaslon** pokazuje jedan zaslon odjednom, s njegovom svjetlinom, veličinom teksta, mjerilom, razlučivošću i brzinom osvježavanja. S više od jednog zaslona, karta ispod pokazuje ih sve u njihovim relativnim veličinama: povucite jedan uz drugi da ih rasporedite, desno kliknite jedan da ga zakrenete ili prebacite cijelu postavku između Extend i Mirror. Pogledajte [monitore](34-monitors.md) za više.
- **Sat** otvara mjesečnu mrežu s ISO brojevima tjedana i koračanjem po mjesecima.
- **Svjetski sat** drži redak po gradu, s vremenskim uvjetima ondje i time kako mu protječe dan. Pretraživanje pronalazi gradove kao i vremenske zone, pa je Fort Lauderdale Fort Lauderdale, a ne New York. Ako redak na vrhu imenuje pogrešan grad, kliknite ga i recite gdje ste. Odaberite negdje u drugoj vremenskoj zoni i sustavni sat također se pomiče onamo, što je zgodno kad putujete. Zadržite pokazivač iznad grada i kliknite gumb osobe da kažete tko ondje živi: obična imena ili `@` GitHub oznake da ponesete i njihova lica.

Svaki panel prihvaća i tipkovnicu kao i miš: strelice pomiču, `Return` aktivira, `Tab` korača do susjednog panela, a `Esc` zatvara.

`Super + Ctrl + 1-9` broji panele slijeva nadesno u desnom dijelu, preskačući ladicu jer ona nema vlastiti panel. Broj stoga odgovara ikoni na koju biste pokazali.

### Tailscale i Dropbox

Dva dodatna widgeta pojavljuju se na gornjoj traci tek kad instalirate odgovarajuću uslugu iz _Install > Service_, i oba rade više od izvješćivanja o statusu. Pogledajte [komercijalne aplikacije i usluge](22-commercial-apps-services.md) za same usluge.

**Tailscale** panel povezuje i odspaja vaš tailnet (privatnu mrežu koju Tailscale stvara od vaših uređaja), prebacuje između računa i odabire izlazni čvor, uređaj kroz koji vaš internetski promet izlazi (vaši vlastiti uređaji i Mullvad regije pojavljuju se na tom popisu).

Također pregledava vaše uređaje. Kad je jedan odabran, `s` mu šalje datoteke preko Taildropa, Tailscaleova prijenosa datoteka, što je najbrži način da premjestite datoteku na telefon ili drugo prijenosno računalo. `c` kopira IP uređaja, `n` njegovo ime, a `d` njegovo puno DNS ime. Na svakom retku uređaja također postoji gumb za slanje, ako radije klikate. Isto iz terminala je `omarchy tailscale send <machine> [file...]`. Pogledajte [umrežavanje](36-networking.md) za više.

**Dropbox** panel upravlja prijavom, pokazuje koliko ste pohrane iskoristili i navodi nedavno sinkronizirane datoteke.

Uklanjanje bilo koje usluge uklanja i njezin widget s gornje trake.

## Zvuk i Bluetooth

Dva panela pokrivaju sve o tome što čujete i što čuje vas: Audio na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba se otvaraju i sa svojih ikona na gornjoj traci.

### Povezivanje Bluetooth slušalica, zvučnika, miševa i tipkovnica

1. Stavite uređaj u način uparivanja. To je obično dugi pritisak na njegovu tipku za uključivanje ili Bluetooth dok svjetlo ne zatreperi.
2. Otvorite Bluetooth panel sa `Super + Ctrl + B`. Skenira čim se otvori. Ako je Bluetooth isključen, prvo ga uključite u panelu.
3. Pronađite uređaj pod _AVAILABLE_ i pritisnite _Pair_.

To je to. Uređaj se pomiče gore u _CONNECTED_ i od tada se sam ponovno povezuje kad je uključen u blizini. Ostaje u panelu pod _PAIRED_ dok je odsutan, gdje ga možete ručno _Connect_, _Disconnect_ ili _Forget_ da počnete ispočetka.

Ako zvuk i dalje izlazi iz prijenosnog računala nakon što se slušalice povežu, odaberite ih kao izlaz u Audio panelu.

### Odabir odakle zvuk izlazi i ulazi

Audio panel ima tri dijela:

- _OUTPUT_ ima glasnoću i svako mjesto kamo zvuk može ići: zvučnike prijenosnog računala, slušalice, monitor preko HDMI-ja, Bluetooth zvučnik. Kliknite jedno da sve šaljete onamo, uključujući ono što već svira. AirPods s poništavanjem buke ovdje pokazuju i svoju bateriju i tri načina slušanja: _Noiseless_ isključuje svijet, _Adaptive_ se prilagođava njemu, a _Transparent_ ga propušta.
- _INPUT_ radi isto za mikrofone.
- _SOURCES_ navodi svaku aplikaciju koja trenutačno proizvodi zvuk s vlastitom glasnoćom, pa možete utišati jednu karticu preglednika ili igru bez diranja ostalog. Pojavljuje se samo dok nešto svira.

Na tipkovnici tipke za glasnoću i isključivanje zvuka rade što biste očekivali, a `Alt` s glasnoćom gore ili dolje pomiče se u finijim koracima. `Shift + Mute` skače na sljedeći izlaz, što je brzi način za prebacivanje između zvučnika i slušalica. Tipka za isključivanje mikrofona isključuje mikrofon.

### Iz terminala

| Naredba | Što radi |
| --- | --- |
| `omarchy bluetooth status` | Je li Bluetooth uključen i što je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radio, zapamćen preko ponovnih pokretanja |
| `omarchy bluetooth scan` | Traži uređaje u blizini |
| `omarchy bluetooth pair "AirPods Pro"` | Uparuje, povjerava i povezuje uređaj, po imenu ili adresi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kao gumbi u panelu |
| `omarchy audio output switch` | Skače na sljedeći izlaz |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnoća, ili `+1` i `-1` za fine korake |
| `omarchy audio input mute` | Isključuje ili uključuje mikrofon |

Ako zvuk ili Bluetooth potpuno prestanu raditi, pogledajte [rješavanje problema](50-troubleshooting.md).

## Pokazatelji

Mali skup u središtu widget je pokazatelja. To su statusni znakovi za načine koje ste uključili: ne ometaj, noćno svjetlo, [podsjetnik](13-reminders.md) u redu čekanja, aktivno snimanje zaslona i ostani budan, plus crvena upozorenja dok su uključeni sudo bez lozinke ili [prijava bez lozinke](49-security.md#passwordless-login). Svijetle kad je način aktivan i inače se drže po strani. Zadržite pokazivač tik uz njih, gdje bi sjedili neaktivni, i oni će se prigušeno pojaviti, pa možete kliknuti jedan da ga uključite bez poznavanja njegova prečaca. Klikanje aktivnog isključuje ga. Još jedan je samo za status: udaljena sesija svijetli crveno dok je netko povezan s ovim uređajem kroz gliff. Sami načini opisani su u [prekidačima](16-toggles-idle-screensaver.md).

Ako biste radije da su uvijek vidljivi, postavite `alwaysShow` na `true` na unosu `omarchy.indicators` u [konfiguracijskoj datoteci](#the-config-file). A ako vas zanimaju samo neki od njih, navedite one koje želite u `items`: `["Dnd", "Reminder", "NightLight"]`. Možete imati više od jednog widgeta pokazatelja, pa različiti dijelovi mogu pokazivati različite podskupove.

## Preuređivanje trake

Ne morate otvarati konfiguracijsku datoteku da biste pomicali stvari. Radite to mišem:

- **Pomaknite traku.** Uzmite prazan dio trake oko središta i povucite ga prema drugom rubu zaslona, i traka se pomiče onamo. Lijevo, desno, gore ili dolje sve radi, a svaki widget se prilagođava (okomite trake vraćaju se na kompaktne oblike samo s ikonama). Klik-i-zadrži započinje isto povlačenje.
- **Promijenite njezinu pozadinu.** Dvaput lijevo kliknite taj isti prazan prostor da kružite pozadinom trake od prozirne do staklene do neprozirne.
- **Pomaknite widget.** Povucite bilo koji widget da ga preuredite ili bacite u drugi dio. Ostali widgeti razmiču se da naprave mjesto gdje će sletjeti.

Sredina trake je kutija: što god je u njoj ostaje centrirano kao jedna skupina, a widgeti s bilo koje strane vješaju se o njezine rubove. Dok povlačite widget, kutija se prikazuje kao obris, ili crta preko trake kad je prazna, i možete ispustiti u nju ili pokraj nje. Kad bi ispuštanje završilo u kutiji, kutija raste da primi widget.

Widget koji želite u blizini, ali ne uvijek na vidiku, može ići u ladicu ladice sustava: povucite ga na ladicu sustava i ladica se otvara da ga primi. Sjedi ondje nakon ikona aplikacija, pojavljuje se kad god se ladica pojavi i drži svoju ladicu otvorenom dok je njegov panel gore. Povucite ga natrag na traku da ga vratite.

Ako radije birate iz izbornika, _Appearance > Menu Bar_ ima položaj, a _Background_ bira kako se traka crta: _Opaque_, _Glassy_ (prozirno, s onim iza zamućenim) ili _Clear_.

Iste stvari imaju naredbe, što je ono što želite za [dotfiles](44-dotfiles.md) postavku:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Za potpuno dodavanje ili uklanjanje widgeta koristite naredbe za dodatke. `omarchy plugin list` ispisuje svaki widget koji ljuska poznaje s njegovim id-om, a zatim:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Traka zadataka ili traka izbornika

Tri dodatna widgeta ugrađena su i prema zadanim postavkama isključena, za traku koja radi kao ona na računalu s kojeg ste došli. Pokazuju se na traci uz vrh ili dno.

| Widget | Što je to | Uključivanje |
| --- | --- | --- |
| Popis prozora | Prozori radnog prostora po ikoni i naslovu. Kliknite jedan da ga fokusirate ili da minimizirate onaj u kojem ste; srednji klik ga zatvara | `omarchy plugin enable omarchy.window-list` |
| Traka izbornika | Izbornici za aplikaciju u kojoj ste i njezine prozore, i jedan za sustav kad Omarchy izbornik nije na traci | `omarchy plugin enable omarchy.menu-bar` |
| Naslov zaslona | Omarchy verzija i slobodna memorija | `omarchy plugin enable omarchy.screen-title` |

Popis prozora i traka izbornika također vraćaju minimizirane prozore. Bez ijednog od njih, dock koji je isključen pojavljuje se dok je prozor minimiziran.

Omarchy izbornik može nositi riječ pokraj svog logotipa, kao što je Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrivanje trake

`Super + Shift + Space` isključuje traku i ponovno je uključuje. Paneli i prečaci i dalje rade, samo dobivate piksele natrag. Također je u izborniku pod _Appearance > Menu Bar > Hide_.

## Konfiguracijska datoteka

Sve je pohranjeno u `~/.config/omarchy/shell.json`, pod ključem `bar`. Evo skraćene verzije:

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

Svaki widget jedan je unos u jednom od pet polja rasporeda, a njegove postavke sjede u retku na tom unosu. Ne postoji zasebna datoteka postavki i nema podobjekta `config`. `format`, `formatAlt` (na što desni klik kruži) i `verticalFormat` sata svi žive upravo ondje na `{ "id": "omarchy.clock" }`.

`center` je kutija u sredini trake: sve u njoj centrirano je na zaslonu kao jedna skupina. `centerBegin` i `centerEnd` vješaju se o bilo koju stranu kutije, što je način na koji sat ostaje točno u središtu čak i dok vrijeme i značka za ažuriranje dolaze i odlaze. Stavite više od jednog widgeta u `center` i oni se centriraju zajedno; ostavite ga praznim i `centerBegin` i `centerEnd` sastaju se u sredini trake.

Jedno pravilo vrijedno usvajanja: **kad imate vlastiti `shell.json`, on je taj koji se računa**. Dok ništa ne prilagodite, ljuska čita Omarchy zadanu datoteku. U trenutku kad povučete widget, pokrenete `omarchy bar` ili sami uredite datoteku, ona je vaša. Omarchy ne spaja svoje zadane postavke u vašu datoteku, pa se novi zadani widgeti u budućim Omarchy izdanjima neće automatski pojaviti na vašoj traci. `omarchy bar defaults` vraća isporučeni raspored kad god želite čist početak.

Ista datoteka također drži vaša vremena mirovanja na najvišoj razini, izvan ključa `bar`. Pogledajte [mirovanje](16-toggles-idle-screensaver.md#idle).
