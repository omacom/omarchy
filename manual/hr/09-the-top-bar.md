# Gornja traka

Traka uz vrh vašeg zaslona je gornja traka. Prikazuje vaše radne prostore, sat i stanje zvuka, mreže, baterije i ostaloga, a svaka ikona na njoj otvara panel u kojem te stvari mijenjate. To je jedini dio radne površine koji je uvijek na zaslonu, pa vrijedi znati što svi ti mali glifovi rade.

Gornja traka je dio ljuske Omarchy, jedinstvenog programa koji također crta izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaključani zaslon. Zato se savršeno tematski uklapa sa svim ostalim i zato se panel otvara odmah umjesto pokretanja nove aplikacije.

## Što je na njoj prema zadanim postavkama

Gornja traka ima tri dijela:

- **Lijevo:** logotip Omarchy (koji otvara izbornik Omarchy) i indikatori radnih prostora.
- **Sredina:** [indikatori](#indicators) statusa, sat, Elsewhen (svjetski sat), vrijeme i značka ažuriranja Omarchyja.
- **Desno:** sistemska ladica (ikone pokrenutih aplikacija), raspored tipkovnice, agenti, Bluetooth, zvuk, mreža, zaslon i napajanje.

![Lijeva strana gornje trake: logotip Omarchy i brojevi radnih prostora](images/top-bar-left.webp)
![Sredina gornje trake: indikatori statusa, sat, svjetski sat i vrijeme](images/top-bar-center.webp)

![Desna strana gornje trake: ladica, zatim agenti, Bluetooth, zvuk, zaslon, mreža i napajanje](images/top-bar-right.webp)

Nekoliko njih pojavljuje se samo kad imaju što reći:

- Raspored tipkovnice pojavljuje se samo ako ste konfigurirali više od jednog rasporeda ili metode unosa.
- Značka ažuriranja pojavljuje se samo kad čeka ažuriranje Omarchyja.
- Widget kamere pojavljuje se na desnoj strani dok je vaša web-kamera u uporabi, s gamom, kontrastom i zasićenjem za njezinu sliku.
- Widget Shure MV7+ pojavljuje se na desnoj strani dok je taj mikrofon priključen.

## Klikanje po traci

Gotovo svaki widget nešto radi na lijevi, desni i srednji klik, a nekoliko ih reagira na listanje. Ovo je dio koji ljudi propuštaju: desna i srednja tipka mjesta su gdje se krije mnogo dobrih stvari.

| Widget | Lijevi klik | Desni klik | Srednji klik / listanje |
| --- | --- | --- | --- |
| Izbornik | Izbornik Omarchy | Novi terminal | — |
| Radni prostori | Fokusiraj taj radni prostor na ovom monitoru | — | Listanje: sljedeći/prethodni radni prostor |
| Sat | Skočni prozor kalendara | Kruži kroz formate oznake | Srednji klik: birač vremenske zone |
| Svjetski sat | Panel svjetskog sata | Osvježi | Srednji klik: osvježi |
| Vrijeme | Skočni prozor prognoze | Potpuno vrijeme kao obavijest | Srednji klik: osvježi |
| Zvuk | Panel zvuka | Isključi zvuk | Srednji klik: panel · listanje: glasnoća |
| Mikrofon | Isključi mikrofon | — | Srednji klik: panel zvuka · listanje: glasnoća ulaza |
| Mreža | Panel mreže | — | — |
| Bluetooth | Panel Bluetootha | Uključi/isključi radio | — |
| Zaslon | Panel zaslona | — | Listanje: svjetlina |
| Napajanje | Panel napajanja | Uključi/isključi postotak baterije | — |
| Mediji | Reproduciraj/pauziraj | Skočni prozor naslovnice | Srednji klik: sljedeće · listanje: prethodno/sljedeće |
| Agenti | Panel agenata | Pokreni svog agenta | Srednji klik: osvježi potrošnju |
| Ladica | Zadrži pokazivač za otkrivanje ladice | Desni klik na strelicu za upravljanje | — |
| Ažuriranje Omarchyja | Pokreni ažuriranje | — | — |

Nije sve u toj tablici na vašoj gornjoj traci odmah po instalaciji. Widget medija (što se trenutačno reproducira, s pjesmom i izvođačem koji se pomiču) i widget mikrofona ugrađeni su, ali prema zadanim postavkama isključeni. Dodajte ih ako ih želite, kako je opisano pod [preuređivanje trake](#rearranging-the-bar).

## Paneli

Klikanje ikone na gornjoj traci otvara panel, što je pravi skočni prozor s klizačima, popisima i navigacijom tipkovnicom, a ne tooltip. Svaki također ima prečac, pa nikada ne morate ciljati glif od 16 piksela:

| Prečac | Panel |
| --- | --- |
| `Super + Ctrl + A` | Zvuk |
| `Super + Ctrl + N` | Mreža |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Zaslon |
| `Super + Ctrl + P` | Napajanje |
| `Super + Ctrl + Alt + D` | Kalendar |
| `Super + Ctrl + Alt + E` | Svjetski sat |
| `Super + Ctrl + X` | Agenti |
| `Super + Ctrl + 1-9` | Uključi/isključi n-ti panel u desnom dijelu |

Bluetooth, Zvuk, Zaslon i Napajanje također su u izborniku Omarchy pod _Postavke > Hardver_, a Wi-Fi pod _Postavke > Mreža_, svaki dok god je njegova ikona na traci.

Paneli nisu samo prikazi. Na njima zapravo radite ono što trebate:

- **Zvuk** ima glavni klizač glasnoće, birač izlaznog uređaja i mikser po aplikaciji, pa možete stišati tu jednu karticu preglednika bez diranja svega ostaloga.
- **Mreža** traži Wi-Fi, prikazuje jačinu signala, povezuje se i omogućuje vam odabir pružatelja DNS-a.
- **Bluetooth** navodi vaše uređaje s povezivanjem/odspajanjem i razinama baterije. Uparivanje novog uređaja opisano je pod [zvuk i Bluetooth](#sound-and-bluetooth).
- **Napajanje** prikazuje napunjenost, veličinu i zdravlje baterije te koliko je baterije potrošilo posljednje spavanje. Grafički prikazuje posljednja 24 sata razine baterije i vremena na napajanju (zadržite pokazivač iznad sata da vidite što je potrošio) zajedno s vremenom uključenog zaslona. Također ograničava punjenje radi štednje baterije (s jednokratnim dopunjavanjem do 100% za putovanja) i prebacuje profile napajanja (pamti odvojeni odabir za bateriju i AC).
- **Zaslon** prikazuje jedan zaslon odjednom, s njegovom svjetlinom, veličinom teksta, skalom, razlučivošću i brzinom osvježavanja. S više od jednog zaslona, karta ispod prikazuje ih sve u njihovim relativnim veličinama: povucite jedan uz drugi da ih rasporedite, desno kliknite jedan da ga zakrenete ili prebacite cijelu postavku između načina Proširi i Zrcali. Pogledajte [monitori](34-monitors.md) za više.
- **Sat** otvara mjesečnu mrežu s ISO brojevima tjedana i pomicanjem po mjesecima.
- **Svjetski sat** drži redak po gradu, s njegovim vremenskim uvjetima i kako mu prolazi dan. Pretraživanje pronalazi i gradove i vremenske zone, pa je Fort Lauderdale Fort Lauderdale, a ne New York. Ako redak na vrhu navodi pogrešan grad, kliknite ga i recite gdje ste. Odaberite negdje u drugoj vremenskoj zoni i sistemski sat također se pomiče tamo, što je zgodno kad putujete. Zadržite pokazivač iznad grada i kliknite gumb osobe da kažete tko tamo živi: obična imena ili GitHub korisnička imena s `@` da sa sobom povedete i njihova lica.

Svaki panel prima i tipkovnicu i miš: strelice se pomiču, `Return` aktivira, `Tab` prelazi na susjedni panel, a `Esc` zatvara.

`Super + Ctrl + 1-9` broji panele slijeva zdesna u desnom dijelu, preskačući ladicu jer ona nema vlastiti panel. Broj stoga odgovara ikoni na koju biste pokazali.

### Tailscale i Dropbox

Još dva widgeta pojavljuju se na gornjoj traci tek kad instalirate odgovarajuću uslugu iz _Instaliraj > Usluga_, a oba rade više od izvješćivanja o statusu. Pogledajte [komercijalne aplikacije i usluge](22-commercial-apps-services.md) za same usluge.

Panel **Tailscale** povezuje i odspaja vaš tailnet (privatnu mrežu koju Tailscale čini od vaših strojeva), prebacuje između računa i bira izlazni čvor, stroj kroz koji vaš internetski promet izlazi (vaši vlastiti strojevi i regije Mullvada pojavljuju se na tom popisu).

Također pregledava vaše strojeve. Kad je jedan odabran, `s` šalje datoteke na njega putem Taildropa, Tailscaleova prijenosa datoteka, što je najbrži način da datoteku premjestite na telefon ili drugo prijenosno računalo. `c` kopira IP stroja, `n` njegovo ime, a `d` njegovo puno DNS ime. Na svakom retku stroja postoji i gumb za slanje, ako radije klikate. Isto iz terminala je `omarchy tailscale send <machine> [file...]`. Pogledajte [umrežavanje](36-networking.md) za više.

Panel **Dropbox** upravlja prijavom, prikazuje koliko ste prostora za pohranu iskoristili i navodi nedavno sinkronizirane datoteke.

Uklanjanje bilo koje usluge uklanja i njezin widget s gornje trake.

## Zvuk i Bluetooth

Dva panela pokrivaju sve o tome što čujete i što vas čuje: Zvuk na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba se također otvaraju s njihovih ikona na gornjoj traci.

### Povezivanje Bluetooth slušalica, zvučnika, miševa i tipkovnica

1. Stavite uređaj u način uparivanja. To je obično dugi pritisak na njegovu tipku za napajanje ili Bluetooth dok svjetlo ne zatreperi.
2. Otvorite panel Bluetooth s `Super + Ctrl + B`. Skenira čim se otvori. Ako je Bluetooth isključen, prvo ga uključite u panelu.
3. Pronađite uređaj pod _DOSTUPNO_ i pritisnite _Upari_.

To je to. Uređaj se pomiče gore u _POVEZANO_ i od tada se sam ponovno povezuje kad je uključen u blizini. Dok je odsutan, ostaje u panelu pod _UPARENI_, gdje ga možete ručno _Povezati_, _Odspojiti_ ili _Zaboraviti_ da počnete ispočetka.

Ako zvuk i dalje izlazi iz prijenosnog računala nakon što se slušalice povežu, odaberite ih kao izlaz u panelu Zvuk.

### Odabir odakle zvuk izlazi i kamo ulazi

Panel Zvuk ima tri dijela:

- _IZLAZ_ ima glasnoću i svako mjesto kamo zvuk može ići: zvučnike prijenosnog računala, slušalice, monitor preko HDMI-ja, Bluetooth zvučnik. Kliknite jedno da sve pošaljete tamo, uključujući ono što se već reproducira. AirPods s poništavanjem buke također ovdje prikazuju svoju bateriju i tri načina slušanja: _Bez buke_ blokira svijet, _Prilagodljivo_ se prilagođava njemu, a _Prozirno_ ga pušta unutra.
- _ULAZ_ radi isto za mikrofone.
- _IZVORI_ navodi svaku aplikaciju koja trenutačno proizvodi zvuk s vlastitom glasnoćom, pa možete stišati jednu karticu preglednika ili igru bez diranja ostaloga. Pojavljuje se samo dok se nešto reproducira.

Na tipkovnici tipke za glasnoću i isključivanje zvuka rade što biste očekivali, a `Alt` s glasnoćom gore ili dolje pomiče se u finijim koracima. `Shift + Mute` skače na sljedeći izlaz, što je brz način za prebacivanje između zvučnika i slušalica. Tipka za isključivanje mikrofona isključuje mikrofon.

### Iz terminala

| Naredba | Što radi |
| --- | --- |
| `omarchy bluetooth status` | Je li Bluetooth uključen i što je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapamćen preko ponovnih pokretanja |
| `omarchy bluetooth scan` | Traži uređaje u blizini |
| `omarchy bluetooth pair "AirPods Pro"` | Upari, označi kao pouzdan i poveži uređaj, po imenu ili adresi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kao gumbi na panelu |
| `omarchy audio output switch` | Skoči na sljedeći izlaz |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnoća, ili `+1` i `-1` za fine korake |
| `omarchy audio input mute` | Isključi ili uključi mikrofon |

Ako zvuk ili Bluetooth potpuno prestanu raditi, pogledajte [rješavanje problema](50-troubleshooting.md).

## Indikatori

Mali skup u sredini je widget indikatora. To su glifovi statusa za načine koje ste uključili: ne ometaj, noćno svjetlo, [podsjetnik](13-reminders.md) na čekanju, aktivno snimanje zaslona i ostani budan, plus crvena upozorenja dok je uključeno sudo bez lozinke ili [prijava bez lozinke](49-security.md#passwordless-login). Svijetle kad je način aktivan i inače se ne nameću. Zadržite pokazivač odmah pored njih, gdje bi sjedili neaktivni, i oni će se pojaviti prigušeni, pa možete kliknuti jedan da ga uključite bez poznavanja njegova prečaca. Klikanje aktivnog isključuje ga. Još jedan je samo status: udaljena sesija svijetli crveno dok je netko povezan s ovim strojem putem gliffa. Sami načini opisani su u [prekidači](16-toggles-idle-screensaver.md).

Ako biste radije da uvijek budu vidljivi, postavite `alwaysShow` na `true` na unosu `omarchy.indicators` u [konfiguracijskoj datoteci](#the-config-file). A ako vas zanimaju samo neki od njih, navedite one koje želite u `items`: `["Dnd", "Reminder", "NightLight"]`. Možete imati više od jednog widgeta indikatora, pa različiti dijelovi mogu prikazivati različite podskupove.

## Preuređivanje trake

Ne morate otvarati konfiguracijsku datoteku da biste stvari premjestili. To radite mišem:

- **Premjestite traku.** Uhvatite prazan dio trake oko sredine i povucite ga prema drugom rubu zaslona, i traka se tamo pomiče. Lijevo, desno, gore ili dolje sve radi, a svaki widget se prilagođava (okomite trake vraćaju se na kompaktne oblike samo s ikonama). Klik i držanje započinje isto povlačenje.
- **Promijenite njezinu pozadinu.** Dvokliknite lijevom tipkom na isti prazan prostor da kružite pozadinom trake od prozirne do staklaste do neprozirne.
- **Premjestite widget.** Povucite bilo koji widget da ga preuredite ili bacite u drugi dio. Ostali widgeti razmiču se da naprave mjesta gdje će sletjeti.

Sredina trake je kutija: što god je u njoj ostaje centrirano kao jedna skupina, a widgeti s bilo koje strane vise s njezinih rubova. Dok povlačite widget, kutija se prikazuje kao obris, ili kao crta preko trake kad je prazna, i možete ispustiti u nju ili pored nje. Kad bi ispuštanje završilo u kutiji, kutija raste da primi widget.

Widget koji želite imati pri ruci, ali ne uvijek na vidiku, može ići u ladicu sistemske ladice: povucite ga na ladicu i ladica se otvara da ga primi. Sjedi tamo nakon ikona aplikacija, pojavljuje se kad god se pojavi ladica i drži svoju ladicu otvorenom dok je njegov panel otvoren. Povucite ga natrag van na traku da ga vratite.

Ako radije birate iz izbornika, _Izgled > Traka izbornika_ ima položaj, a _Pozadina_ bira kako se traka crta: _Neprozirna_, _Staklasta_ (prozirna, s onim iza nje zamućenim) ili _Prozirna_.

Iste stvari imaju naredbe, što je ono što želite za postavku [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Za dodavanje ili uklanjanje widgeta u cijelosti koristite naredbe dodataka. `omarchy plugin list` ispisuje svaki widget koji ljuska poznaje s njegovim id-om, a zatim:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Traka zadataka ili traka izbornika

Još tri widgeta ugrađena su i prema zadanim postavkama isključena, za traku koja radi kao ona na računalu s kojeg ste došli. Prikazuju se na traci uz vrh ili dno.

| Widget | Što je | Uključivanje |
| --- | --- | --- |
| Popis prozora | Prozori radnog prostora po ikoni i naslovu. Kliknite jedan da ga fokusirate ili da minimizirate onaj u kojem ste; srednji klik ga zatvara | `omarchy plugin enable omarchy.window-list` |
| Traka izbornika | Izbornici za aplikaciju u kojoj ste i njezine prozore te jedan za sustav kad izbornik Omarchy nije na traci | `omarchy plugin enable omarchy.menu-bar` |
| Naslov zaslona | Verzija Omarchyja i slobodna memorija | `omarchy plugin enable omarchy.screen-title` |

Popis prozora i traka izbornika također vraćaju minimizirane prozore, pa s bilo kojim od njih uključenim možete isključiti dok i i dalje minimizirati.

Izbornik Omarchy može nositi riječ pored svog logotipa, kao što je Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrivanje trake

`Super + Shift + Space` isključuje traku i ponovno je uključuje. Paneli i prečaci i dalje rade, samo dobivate piksele natrag. Također je u izborniku pod _Izgled > Traka izbornika > Sakrij_.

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

Svaki widget je jedan unos u jednom od pet nizova rasporeda, a njegove postavke sjede izravno na tom unosu. Ne postoji zasebna datoteka postavki i ne postoji podobjekt `config`. `format`, `formatAlt` (na što desni klik kruži) i `verticalFormat` sata svi se nalaze upravo tamo na `{ "id": "omarchy.clock" }`.

`center` je kutija u sredini trake: sve u njoj centrirano je na zaslonu kao jedna skupina. `centerBegin` i `centerEnd` vise s bilo koje strane kutije, što je način na koji sat ostaje točno u sredini čak i dok vrijeme i značka ažuriranja dolaze i odlaze. Stavite više od jednog widgeta u `center` i oni se centriraju zajedno; ostavite ga praznim i `centerBegin` i `centerEnd` susreću se u sredini trake.

Jedno pravilo koje vrijedi internalizirati: **kad imate vlastiti `shell.json`, on je taj koji se računa**. Dok ništa ne prilagodite, ljuska čita zadanu datoteku Omarchyja. Onog trenutka kad povučete widget, pokrenete `omarchy bar` ili sami uredite datoteku, vi ste njegov vlasnik. Omarchy ne spaja svoje zadane postavke u vašu datoteku, pa se novi zadani widgeti u budućim izdanjima Omarchyja neće automatski pojaviti na vašoj traci. `omarchy bar defaults` vraća isporučeni raspored kad god želite čist početak.

Ista datoteka također drži vaša vremena mirovanja na najvišoj razini, izvan ključa `bar`. Pogledajte [mirovanje](16-toggles-idle-screensaver.md#idle).
