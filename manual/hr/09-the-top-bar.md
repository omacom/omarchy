# Gornja traka

Traka uz vrh vašeg zaslona je gornja traka. Prikazuje vaše radne prostore, sat te stanje zvuka, mreže, baterije i ostalog, a svaka ikona na njoj otvara panel na kojem te stvari mijenjate. To je jedini dio radne površine koji je uvijek na zaslonu, pa vrijedi znati što svi ti mali glifovi rade.

Gornja traka dio je Omarchy shella, jedinog programa koji crta i izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaključani zaslon. Zato se savršeno uklapa u temu sa svime ostalim i zato se panel otvara trenutačno, umjesto da se pokreće nova aplikacija.

## Što je na njoj po zadanim postavkama

Gornja traka ima tri dijela:

- **Lijevo:** logotip Omarchyja (koji otvara Omarchy izbornik) i indikatori radnih prostora.
- **Sredina:** [indikatori](#indicators) statusa, sat, Elsewhen (svjetski sat), vrijeme i značka za ažuriranje Omarchyja.
- **Desno:** područje sustava (ikone pokrenutih aplikacija), raspored tipkovnice, agenti, bluetooth, zvuk, mreža, zaslon i napajanje.

![Lijeva strana gornje trake: logotip Omarchyja i brojevi radnih prostora](images/top-bar-left.webp)
![Sredina gornje trake: indikatori statusa, sat, svjetski sat i vrijeme](images/top-bar-center.webp)

![Desna strana gornje trake: područje sustava, zatim agenti, bluetooth, zvuk, zaslon, mreža i napajanje](images/top-bar-right.webp)

Neki od njih pojavljuju se samo kad imaju nešto za reći:

- Raspored tipkovnice pojavljuje se samo ako ste konfigurirali više od jednog rasporeda ili načina unosa.
- Značka za ažuriranje pojavljuje se samo kad čeka ažuriranje Omarchyja.
- Widget kamere pojavljuje se s desne strane dok se vaša web-kamera koristi, s gammom, kontrastom i zasićenjem za njezinu sliku.
- Widget za Shure MV7+ pojavljuje se s desne strane dok je taj mikrofon priključen.

## Klikanje okolo

Gotovo svaki widget nešto radi na lijevi, desni i srednji klik, a nekoliko ih reagira na pomicanje. To je dio koji ljudi propuštaju: desni i srednji gumb skrivaju mnogo dobrih stvari.

| Widget | Lijevo | Desno | Srednje / pomicanje |
| --- | --- | --- | --- |
| Menu | Omarchy izbornik | Novi terminal | — |
| Workspaces | Fokusiraj taj radni prostor na ovom monitoru | — | Pomicanje: sljedeći/prethodni radni prostor |
| Clock | Skočni prozor kalendara | Mijenjaj format oznake u krug | Srednje: birač vremenske zone |
| World clock | Panel svjetskog sata | Osvježi | Srednje: osvježi |
| Weather | Skočni prozor prognoze | Potpuna vremenska prognoza kao obavijest | Srednje: osvježi |
| Audio | Panel zvuka | Utišaj | Srednje: panel · pomicanje: glasnoća |
| Microphone | Utišaj mikrofon | — | Srednje: panel zvuka · pomicanje: glasnoća ulaza |
| Network | Panel mreže | — | — |
| Bluetooth | Panel za Bluetooth | Uključi/isključi radio | — |
| Display | Panel zaslona | — | Pomicanje: svjetlina |
| Power | Panel napajanja | Uključi/isključi postotak baterije | — |
| Media | Reproduciraj/pauziraj | Skočni prozor s naslovnicom | Srednje: sljedeće · pomicanje: prethodno/sljedeće |
| Agents | Panel agenata | Pokreni svog agenta | Srednje: osvježi potrošnju |
| Tray | Zadrži pokazivač za otkrivanje ladice | Desni klik na strelicu za upravljanje | — |
| Omarchy update | Pokreni ažuriranje | — | — |

Nije sve u toj tablici na vašoj gornjoj traci iz kutije. Widget za medije (što se trenutačno reproducira, s pomicanjem pjesme i izvođača) i widget za mikrofon ugrađeni su, ali su po zadanim postavkama isključeni. Dodajte ih ako ih želite, kako je opisano pod [preuređivanjem trake](#rearranging-the-bar).

## Paneli

Klik na ikonu na gornjoj traci otvara panel, što je pravi skočni prozor s klizačima, popisima i navigacijom tipkovnicom, a ne opis alata. Svaki ima i prečac, pa nikada ne morate ciljati glif od 16 piksela:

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
| `Super + Ctrl + 1-9` | Uključi/isključi n-ti panel u desnom dijelu |

Bluetooth, Audio, Display i Power također su u Omarchy izborniku pod _Setup > Hardware_, a Wi-Fi pod _Setup > Network_, svaki dok god je njegova ikona na traci.

Paneli nisu samo prikazi. Na njima zapravo radite stvar:

- **Audio** ima glavni klizač glasnoće, birač izlaznog uređaja i mikser po aplikaciji, pa možete stišati tu jednu karticu preglednika bez diranja svega ostalog.
- **Network** traži Wi-Fi, prikazuje jačinu signala, povezuje se i omogućuje vam odabir DNS pružatelja.
- **Bluetooth** navodi vaše uređaje s povezivanjem/odspajanjem i razinama baterije. Uparivanje novog uređaja opisano je pod [zvukom i Bluetoothom](#sound-and-bluetooth).
- **Power** prikazuje napunjenost, veličinu i zdravlje vaše baterije te koliko je baterije potrošilo posljednje spavanje. Grafički prikazuje posljednja 24 sata razine baterije i vremena na napajanju (zadržite pokazivač nad satom da vidite što je potrošio) uz vrijeme s uključenim zaslonom. Također ograničava punjenje kako bi štedio bateriju (s jednokratnim dopunjavanjem do 100% za putovanja) i prebacuje profile napajanja (pamti odvojeni odabir za bateriju i AC).
- **Display** prikazuje jedan zaslon odjednom, s njegovom svjetlinom, veličinom teksta, skalom, razlučivošću i brzinom osvježavanja. S više od jednog zaslona, karta ispod prikazuje ih sve u relativnim veličinama: povucite jedan uz drugi da ih rasporedite, kliknite jedan desnom tipkom da ga zakrenete ili prebacite cijelu postavku između Extend i Mirror. Više pogledajte u [monitorima](34-monitors.md).
- **Clock** otvara mjesečnu mrežu s ISO brojevima tjedana i pomicanjem po mjesecima.
- **World clock** drži redak po gradu, s njegovim vremenom i time kako mu prolazi dan. Pretraživanje pronalazi i mjesta i vremenske zone, pa je Fort Lauderdale Fort Lauderdale, a ne New York. Ako redak na vrhu navodi pogrešan grad, kliknite ga i recite gdje ste. Odaberite negdje u drugoj vremenskoj zoni i sistemski sat također se pomiče tamo, što je zgodno kad putujete. Zadržite pokazivač nad gradom i kliknite gumb osobe da kažete tko tamo živi: obična imena ili `@` GitHub oznake da ponesete i njihova lica.

Svaki panel prima i tipkovnicu i miš: strelice pomiču, `Return` aktivira, `Tab` pomiče na susjedni panel, a `Esc` zatvara.

`Super + Ctrl + 1-9` broji panele slijeva nadesno u desnom dijelu, preskačući područje sustava jer ono nema vlastiti panel. Broj tako odgovara ikoni na koju biste pokazali.

### Tailscale i Dropbox

Još dva widgeta pojavljuju se na gornjoj traci tek kad instalirate odgovarajuću uslugu iz _Install > Service_, a oba rade više od prikaza statusa. Same usluge pogledajte u [commercial apps & services](22-commercial-apps-services.md).

Panel **Tailscale** povezuje i odspaja vaš tailnet (privatnu mrežu koju Tailscale stvara od vaših računala), prebacuje između računa i odabire izlazni čvor, računalo kroz koje izlazi vaš internetski promet (u tom popisu pojavljuju se i vaša računala i Mullvad regije).

Također pregledava vaša računala. S jednim odabranim, `s` mu šalje datoteke preko Taildropa, Tailscaleova prijenosa datoteka, što je najbrži način da datoteku premjestite na telefon ili drugo prijenosno računalo. `c` kopira IP računala, `n` njegovo ime, a `d` njegovo puno DNS ime. Na svakom retku računala ima i gumb za slanje, ako radije klikate. Isto iz terminala je `omarchy tailscale send <machine> [file...]`. Više pogledajte u [networking](36-networking.md).

Panel **Dropbox** upravlja prijavom, prikazuje koliko ste prostora za pohranu iskoristili i navodi nedavno sinkronizirane datoteke.

Uklanjanje bilo koje usluge uklanja i njezin widget s gornje trake.

## Zvuk i Bluetooth

Dva panela pokrivaju sve o tome što čujete i što čuje vas: Audio na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba se otvaraju i sa svojih ikona na gornjoj traci.

### Povezivanje Bluetooth slušalica, zvučnika, miševa i tipkovnica

1. Stavite uređaj u način uparivanja. To je obično dug pritisak na njegov gumb za napajanje ili Bluetooth dok svjetlo ne zatreperi.
2. Otvorite panel za Bluetooth s `Super + Ctrl + B`. Skenira čim se otvori. Ako je Bluetooth isključen, prvo ga uključite u panelu.
3. Pronađite uređaj pod _AVAILABLE_ i pritisnite _Pair_.

To je to. Uređaj se pomiče gore u _CONNECTED_ i od tada se sam ponovno povezuje kad je uključen u blizini. Dok je odsutan, ostaje u panelu pod _PAIRED_, gdje ga možete ručno _Connect_, _Disconnect_ ili _Forget_ da počnete ispočetka.

Ako zvuk i dalje izlazi iz prijenosnog računala nakon što se slušalice povežu, odaberite ih kao izlaz u panelu Audio.

### Odabir odakle zvuk izlazi i kamo ulazi

Panel Audio ima tri dijela:

- _OUTPUT_ ima glasnoću i sva mjesta kamo zvuk može ići: zvučnike prijenosnog računala, slušalice, monitor preko HDMI-ja, Bluetooth zvučnik. Kliknite jedno da sve pošaljete tamo, uključujući ono što se već reproducira. AirPods s poništavanjem buke ovdje prikazuju i svoju bateriju i tri načina slušanja: _Noiseless_ blokira svijet, _Adaptive_ mu se prilagođava, a _Transparent_ ga propušta.
- _INPUT_ radi isto za mikrofone.
- _SOURCES_ navodi svaku aplikaciju koja trenutačno stvara zvuk, sa svojom glasnoćom, pa možete stišati jednu karticu preglednika ili igru bez diranja ostalog. Pojavljuje se samo dok se nešto reproducira.

Na tipkovnici tipke za glasnoću i utišavanje rade što biste očekivali, a `Alt` s glasnoćom gore ili dolje pomiče se u finijim koracima. `Shift + Mute` skače na sljedeći izlaz, što je brz način za prebacivanje između zvučnika i slušalica. Tipka za utišavanje mikrofona utišava mikrofon.

### Iz terminala

| Naredba | Što radi |
| --- | --- |
| `omarchy bluetooth status` | Je li Bluetooth uključen i što je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Radio za Bluetooth, zapamćen preko ponovnih pokretanja |
| `omarchy bluetooth scan` | Traži uređaje u blizini |
| `omarchy bluetooth pair "AirPods Pro"` | Upari, vjeruj i poveži uređaj, po imenu ili adresi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kao gumbi na panelu |
| `omarchy audio output switch` | Skoči na sljedeći izlaz |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnoća, ili `+1` i `-1` za fine korake |
| `omarchy audio input mute` | Utišaj ili vrati zvuk mikrofona |

Ako zvuk ili Bluetooth potpuno prestanu raditi, pogledajte [troubleshooting](50-troubleshooting.md).

## Indikatori

Mala skupina u sredini je widget indikatora. To su glifovi statusa za načine koje ste uključili: ne ometaj, noćno svjetlo, [podsjetnik](13-reminders.md) u redu čekanja, aktivno snimanje zaslona i ostani budan, plus upozorenja, crvena u većini tema, dok su uključeni passwordless sudo ili [passwordless login](49-security.md#passwordless-login). Svijetle kad je način aktivan, a inače se drže po strani. Zadržite pokazivač tik uz njih, gdje bi sjedili neaktivni, i oni će se pojaviti prigušeni, pa možete kliknuti jedan da ga uključite bez poznavanja njegova prečaca. Klik na aktivni isključuje ga. Još jedan je samo za status: udaljena sesija svijetli crveno dok je netko povezan s ovim računalom kroz gliff. Sami načini opisani su u [toggles](16-toggles-idle-screensaver.md).

Dok [Omarchy Dictation](15-text-extraction-dictation.md) sluša, u traci se pojavljuje mikrofon. Kliknite ga da zaustavite snimanje i zalijepite tekst.

Ako biste radije da uvijek budu vidljivi, postavite `alwaysShow` na `true` na unosu `omarchy.indicators` u [konfiguracijskoj datoteci](#the-config-file). A ako vam je stalo samo do nekih od njih, navedite one koje želite u `items`: `["Dnd", "Reminder", "NightLight"]`. Možete imati više od jednog widgeta indikatora, pa različiti dijelovi mogu prikazivati različite podskupove.

## Preuređivanje trake

Ne morate otvarati konfiguracijsku datoteku da premjestite stvari. Radite to mišem:

- **Premjestite traku.** Uhvatite prazan dio trake oko sredine i povucite ga prema drugom rubu zaslona, i traka se pomiče tamo. Lijevo, desno, gore ili dolje sve radi, a svaki se widget prilagođava (okomite trake vraćaju se na kompaktne oblike samo s ikonama). Klik-i-drži započinje isto povlačenje.
- **Promijenite njezinu pozadinu.** Dvaput kliknite lijevom tipkom na isti prazan prostor da pozadinu trake mijenjate u krug od prozirne do staklene do neprozirne.
- **Premjestite widget.** Povucite bilo koji widget da ga preuredite ili bacite u drugi dio. Ostali widgeti razmiču se da naprave mjesto gdje će sletjeti.

Sredina trake je kutija: što god je u njoj, ostaje centrirano kao jedna skupina, a widgeti s bilo koje strane vise s njezinih rubova. Dok povlačite widget, kutija se prikazuje kao obris, ili kao crta preko trake kad je prazna, a možete ispustiti u nju ili uz nju. Kad bi ispuštanje sletjelo u kutiju, kutija raste da primi widget.

Widget koji želite u blizini, ali ne uvijek na vidiku, može ići u ladicu područja sustava: povucite ga na područje sustava i ladica se otvara da ga primi. Sjedi tamo nakon ikona aplikacija, pojavljuje se kad god se pojavi ladica i drži ladicu otvorenom dok je njegov panel otvoren. Povucite ga natrag van na traku da ga vratite.

Ako biste radije birali iz izbornika, _Appearance > Menu Bar_ ima položaj, a _Background_ odabire kako se traka crta: _Opaque_, _Glassy_ (providno, s onim iza njega zamućenim) ili _Clear_.

Iste stvari imaju naredbe, što želite za postavku s [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Da u potpunosti dodate ili uklonite widget, koristite naredbe za dodatke. `omarchy plugin list` ispisuje svaki widget koji shell poznaje s njegovim id-om, a zatim:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Traka zadataka ili traka izbornika

Još tri widgeta ugrađena su i po zadanim postavkama isključena, za traku koja radi kao ona na računalu s kojeg ste došli. Prikazuju se na traci uz vrh ili dno.

| Widget | Što je | Uključite ga |
| --- | --- | --- |
| Window list | Prozori radnog prostora po ikoni i naslovu. Kliknite jedan da ga fokusirate ili da minimizirate onaj u kojem ste; srednji klik ga zatvara | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Izbornici za aplikaciju u kojoj ste i njezine prozore te jedan za sustav kad Omarchy izbornik nije na traci | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Verzija Omarchyja i slobodna memorija | `omarchy plugin enable omarchy.screen-title` |

Popis prozora i traka izbornika također vraćaju minimizirane prozore. Bez ijednog od njih, isključeni dock izlazi dok je prozor minimiziran.

Omarchy izbornik može nositi riječ uz svoj logotip, poput Start:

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

Svaki widget je jedan unos u jednom od pet polja izgleda, a njegove postavke sjede izravno na tom unosu. Nema odvojene datoteke postavki i nema podobjekta `config`. `format`, `formatAlt` (na što desni klik mijenja u krug) i `verticalFormat` sata svi žive upravo tamo na `{ "id": "omarchy.clock" }`.

`center` je kutija u sredini trake: sve u njoj centrirano je na zaslonu kao jedna skupina. `centerBegin` i `centerEnd` vise s bilo koje strane kutije, što je način na koji sat ostaje točno u sredini čak i dok widget za vrijeme i značka za ažuriranje dolaze i odlaze. Stavite više od jednog widgeta u `center` i oni su centrirani zajedno; ostavite ga praznim i `centerBegin` i `centerEnd` susreću se u sredini trake.

Jedno pravilo koje vrijedi usvojiti: **kad jednom imate vlastiti `shell.json`, on je taj koji se računa**. Dok ništa ne prilagodite, shell čita zadanu datoteku Omarchyja. Onog trenutka kad povučete widget, pokrenete `omarchy bar` ili sami uredite datoteku, vaša je. Omarchy ne spaja svoje zadane postavke u vašu datoteku, pa se novi zadani widgeti u budućim izdanjima Omarchyja neće automatski pojaviti na vašoj traci. `omarchy bar defaults` vraća isporučeni izgled kad god želite čist početak.

Ista datoteka također drži vaša vremena mirovanja na najvišoj razini, izvan ključa `bar`. Pogledajte [idle](16-toggles-idle-screensaver.md#idle).
