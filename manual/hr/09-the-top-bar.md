# Gornja traka

Traka duž vrha zaslona je gornja traka. Prikazuje vaše radne prostore, sat i stanje zvuka, mreže, baterije i ostaloga, a svaka ikona na njoj otvara panel u kojem te stvari mijenjate. To je jedini dio radne površine koji je uvijek na zaslonu, pa vrijedi znati što svi ti mali glifovi rade.

Gornja traka dio je ljuske Omarchy, jednog programa koji također iscrtava izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaključani zaslon. Zato se savršeno tematski slaže sa svime ostalim i zato se panel otvara trenutno umjesto da pokreće novu aplikaciju.

## Što je na njoj prema zadanim postavkama

Gornja traka ima tri dijela:

- **Lijevo:** logotip Omarchy (koji otvara izbornik Omarchy) i indikatori radnih prostora.
- **Sredina:** [indikatori](#indicators) statusa, sat, Elsewhen (svjetski sat), vremenska prognoza i bedž za ažuriranje Omarchyja.
- **Desno:** sistemska ladica (ikone pokrenutih aplikacija), raspored tipkovnice, agenti, bluetooth, audio, mreža, zaslon i napajanje.

![Lijevi dio gornje trake: logotip Omarchy i brojevi radnih prostora](images/top-bar-left.webp)
![Središnji dio gornje trake: indikatori statusa, sat, svjetski sat i vremenska prognoza](images/top-bar-center.webp)

![Desni dio gornje trake: ladica, zatim agenti, bluetooth, audio, zaslon, mreža i napajanje](images/top-bar-right.webp)

Neki od njih pojavljuju se samo kad imaju što reći:

- Raspored tipkovnice pojavljuje se samo ako ste konfigurirali više od jednog rasporeda ili načina unosa.
- Bedž za ažuriranje pojavljuje se samo kad čeka ažuriranje Omarchyja.
- Widget kamere pojavljuje se na desnoj strani dok je vaša web-kamera u uporabi, s gamom, kontrastom i zasićenjem za njezinu sliku.
- Widget za Shure MV7+ pojavljuje se na desnoj strani dok je taj mikrofon priključen.

## Klikanje posvuda

Gotovo svaki widget nešto radi na lijevi, desni i srednji klik, a nekoliko ih reagira na listanje. Ovo je dio koji ljudima promiče: desna i srednja tipka ondje su gdje se skriva mnogo dobrih stvari.

| Widget | Lijevi klik | Desni klik | Srednji klik / listanje |
| --- | --- | --- | --- |
| Izbornik | Izbornik Omarchy | Novi terminal | — |
| Radni prostori | Fokusiraj taj radni prostor na ovom monitoru | — | Listanje: sljedeći/prethodni radni prostor |
| Sat | Skočni prozor kalendara | Kruži kroz formate oznake | Srednji klik: odabir vremenske zone |
| Svjetski sat | Panel svjetskog sata | Osvježi | Srednji klik: osvježi |
| Vrijeme | Skočni prozor prognoze | Potpuna prognoza kao obavijest | Srednji klik: osvježi |
| Audio | Panel za audio | Utišaj | Srednji klik: panel · listanje: glasnoća |
| Mikrofon | Utišaj mikrofon | — | Srednji klik: panel za audio · listanje: ulazna glasnoća |
| Mreža | Panel za mrežu | — | — |
| Bluetooth | Panel za Bluetooth | Uključi/isključi radio | — |
| Zaslon | Panel za zaslon | — | Listanje: svjetlina |
| Napajanje | Panel za napajanje | Uključi/isključi postotak baterije | — |
| Mediji | Reproduciraj/pauziraj | Skočni prozor naslovnice | Srednji klik: sljedeće · listanje: prethodno/sljedeće |
| Agenti | Panel za agente | Pokreni svog agenta | Srednji klik: osvježi potrošnju |
| Ladica | Zadrži pokazivač da otkriješ ladicu | Desni klik na ševron za upravljanje | — |
| Ažuriranje Omarchyja | Pokreni ažuriranje | — | — |

Nije sve u toj tablici na vašoj gornjoj traci odmah po instalaciji. Widget za medije (što se trenutačno reproducira, s pjesmom i izvođačem koji se pomiču) i widget za mikrofon oba su ugrađena, ali prema zadanim postavkama isključena. Dodajte ih ako ih želite, kako je opisano pod [preuređivanje trake](#rearranging-the-bar).

## Paneli

Klik na ikonu na gornjoj traci otvara panel, koji je pravi skočni prozor s klizačima, popisima i navigacijom tipkovnicom, a ne opis alata. Svaki ima i tipkovničku kraticu, pa nikada ne morate ciljati glif od 16 piksela:

| Tipkovnička kratica | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Mreža |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Zaslon |
| `Super + Ctrl + P` | Napajanje |
| `Super + Ctrl + Alt + D` | Kalendar |
| `Super + Ctrl + Alt + E` | Svjetski sat |
| `Super + Ctrl + X` | Agenti |
| `Super + Ctrl + 1-9` | Uključi/isključi n-ti panel u desnom dijelu |

Bluetooth, Audio, Zaslon i Napajanje također su u izborniku Omarchy pod _Postavke > Hardver_, a Wi-Fi pod _Postavke > Mreža_, svaki dok god je njegova ikona na traci.

Paneli nisu samo očitanja. Na njima zapravo obavljate stvari:

- **Audio** ima glavni klizač za glasnoću, birač izlaznog uređaja i mikser po aplikaciji, pa možete stišati onu jednu karticu preglednika bez diranja svega ostaloga.
- **Mreža** traži Wi-Fi, prikazuje jačinu signala, spaja se i omogućuje vam odabir pružatelja DNS-a.
- **Bluetooth** navodi vaše uređaje sa spajanjem/odspajanjem i razinama baterije. Uparivanje novoga opisano je pod [zvuk i Bluetooth](#sound-and-bluetooth).
- **Napajanje** prikazuje napunjenost, veličinu i zdravlje vaše baterije te koliko je baterije potrošilo posljednje spavanje. Iscrtava posljednja 24 sata razine baterije i vremena na napajanju (zadržite pokazivač nad satom da vidite što je potrošio) uz vrijeme uključenog zaslona. Također ograničava punjenje kako bi štedjelo bateriju (s jednokratnim dopunjavanjem do 100% za putovanja) i prebacuje profile napajanja (pamti odvojeni odabir za bateriju i AC).
- **Zaslon** prikazuje jedan zaslon odjednom, s njegovom svjetlinom, veličinom teksta, mjerilom, razlučivošću i frekvencijom osvježavanja. S više od jednog zaslona, karta ispod prikazuje ih sve u njihovim relativnim veličinama: povucite jedan uz drugi da ih rasporedite, desnim klikom na jedan ga zakrenite ili cijelu postavu prebacite između Proširi i Zrcali. Više pogledajte u [monitorima](34-monitors.md).
- **Sat** otvara mjesečnu mrežu s brojevima ISO tjedana i kretanjem po mjesecima.
- **Svjetski sat** drži redak po gradu, s njegovim vremenom i kako mu protječe dan. Pretraga pronalazi mjesta kao i vremenske zone, pa je Fort Lauderdale Fort Lauderdale, a ne New York. Ako redak na vrhu navodi pogrešan grad, kliknite ga i recite gdje ste. Odaberite negdje u drugoj vremenskoj zoni i sistemski sat također se pomiče onamo, što je zgodno kad putujete. Zadržite pokazivač nad gradom i kliknite gumb osobe da kažete tko ondje živi: obična imena ili `@` GitHub oznake da ponesete i njihova lica.

Svaki panel prima tipkovnicu kao i miša: strelice pomiču, `Return` aktivira, `Tab` prelazi na susjedni panel, a `Esc` zatvara.

`Super + Ctrl + 1-9` broji panele slijeva nadesno u desnom dijelu, preskačući ladicu jer ona nema vlastiti panel. Broj tako odgovara ikoni na koju biste pokazali.

### Tailscale i Dropbox

Još dva widgeta pojavljuju se na gornjoj traci tek kad instalirate odgovarajuću uslugu iz _Instaliraj > Usluga_, a oba čine više nego što samo izvještavaju o statusu. Same usluge pogledajte u [komercijalne aplikacije i usluge](22-commercial-apps-services.md).

Panel **Tailscale** spaja i odspaja vaš tailnet (privatnu mrežu koju Tailscale čini od vaših strojeva), prebacuje između računa i bira izlazni čvor, stroj kroz koji vaš internetski promet izlazi (vaši vlastiti strojevi i regije Mullvada pojavljuju se na tom popisu).

Također pregledava vaše strojeve. Kad je jedan odabran, `s` šalje datoteke na njega putem Taildropa, Tailscaleova prijenosa datoteka, što je najbrži način da datoteku premjestite na telefon ili drugo prijenosno računalo. `c` kopira IP stroja, `n` njegovo ime, a `d` njegovo puno DNS ime. Na svakom retku stroja postoji i gumb za slanje, ako radije klikate. Isto iz terminala glasi `omarchy tailscale send <machine> [file...]`. Više pogledajte u [umrežavanje](36-networking.md).

Panel **Dropbox** upravlja prijavom, prikazuje koliko ste pohrane potrošili i navodi nedavno sinkronizirane datoteke.

Uklanjanje bilo koje usluge uklanja njezin widget s gornje trake.

## Zvuk i Bluetooth

Dva panela pokrivaju sve o tome što čujete i što čuje vas: Audio na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba se otvaraju i sa svojih ikona na gornjoj traci.

### Spajanje Bluetooth slušalica, zvučnika, miševa i tipkovnica

1. Stavite uređaj u način uparivanja. To je obično dugi pritisak na njegovu tipku za napajanje ili Bluetooth dok lampica ne počne treptati.
2. Otvorite panel za Bluetooth pomoću `Super + Ctrl + B`. Pretražuje čim se otvori. Ako je Bluetooth isključen, prvo ga uključite u panelu.
3. Pronađite uređaj pod _DOSTUPNO_ i pritisnite _Upari_.

To je to. Uređaj se pomiče gore u _SPOJENO_ i od tada se sam ponovno spaja kad ga uključite u blizini. Dok je odsutan, ostaje u panelu pod _UPARENO_, gdje ga možete ručno _Spoji_, _Odspoji_ ili _Zaboravi_ da počnete ispočetka.

Ako zvuk i dalje izlazi iz prijenosnog računala nakon što se slušalice spoje, odaberite ih kao izlaz u panelu za Audio.

### Odabir odakle zvuk izlazi i kamo ulazi

Panel za Audio ima tri dijela:

- _IZLAZ_ ima glasnoću i svako mjesto kamo zvuk može ići: zvučnike prijenosnog računala, slušalice, monitor putem HDMI-ja, Bluetooth zvučnik. Kliknite jedno da sve pošaljete onamo, uključujući ono što se već reproducira. AirPods s poništavanjem buke ovdje prikazuju i svoju bateriju i tri načina slušanja: _Bez buke_ blokira svijet, _Prilagodljivo_ mu se prilagođava, a _Prozirno_ ga propušta.
- _ULAZ_ čini isto za mikrofone.
- _IZVORI_ navodi svaku aplikaciju koja trenutačno stvara zvuk s vlastitom glasnoćom, pa možete stišati jednu karticu preglednika ili igru bez diranja ostaloga. Pojavljuje se samo dok se nešto reproducira.

Na tipkovnici tipke za glasnoću i utišavanje rade što biste očekivali, a `Alt` s pojačavanjem ili stišavanjem glasnoće pomiče se u finijim koracima. `Shift + Mute` skače na sljedeći izlaz, što je brzi način prebacivanja između zvučnika i slušalica. Tipka za utišavanje mikrofona utišava mikrofon.

### Iz terminala

| Naredba | Što radi |
| --- | --- |
| `omarchy bluetooth status` | Je li Bluetooth uključen i što je spojeno |
| `omarchy bluetooth on`, `off`, `toggle` | Radio za Bluetooth, zapamćen preko ponovnih pokretanja |
| `omarchy bluetooth scan` | Traži uređaje u blizini |
| `omarchy bluetooth pair "AirPods Pro"` | Upari, vjeruj i spoji uređaj, po imenu ili adresi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kao gumbi na panelu |
| `omarchy audio output switch` | Skoči na sljedeći izlaz |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnoća, ili `+1` i `-1` za fine korake |
| `omarchy audio input mute` | Utišaj ili poništi utišavanje mikrofona |

Ako zvuk ili Bluetooth potpuno prestanu raditi, pogledajte [rješavanje problema](50-troubleshooting.md).

## Indikatori

Mali skup u sredini je widget indikatora. To su glifovi statusa za načine koje ste uključili: ne ometaj, noćno svjetlo, [podsjetnik](13-reminders.md) na čekanju, aktivno snimanje zaslona i ostani budan, plus upozorenja, crvena u većini tema, dok je uključeno sudo bez lozinke ili [prijava bez lozinke](49-security.md#passwordless-login). Svijetle kad je način aktivan, a inače se drže po strani. Zadržite pokazivač odmah kraj njih, gdje bi sjedili neaktivni, i oni će se pojaviti prigušeni, pa možete kliknuti jedan da ga uključite bez poznavanja njegove tipkovničke kratice. Klik na aktivni isključuje ga natrag. Još jedan je samo status: udaljena sesija svijetli crveno dok je netko spojen na ovaj stroj putem gliffa. Sami načini opisani su u [prekidačima](16-toggles-idle-screensaver.md).

Dok [Omarchy Dictation](15-text-extraction-dictation.md) sluša, u traci se pojavljuje mikrofon. Kliknite ga da zaustavite snimanje i zalijepite tekst.

Ako biste radije da su uvijek vidljivi, postavite `alwaysShow` na `true` na stavci `omarchy.indicators` u [konfiguracijskoj datoteci](#the-config-file). A ako vam je stalo samo do nekih od njih, navedite one koje želite u `items`: `["Dnd", "Reminder", "NightLight"]`. Možete imati više od jednog widgeta indikatora, pa različiti dijelovi mogu prikazivati različite podskupove.

## Preuređivanje trake

Ne morate otvarati konfiguracijsku datoteku da biste stvari premještali. To radite mišem:

- **Premjestite traku.** Uhvative prazan dio trake oko sredine i povucite ga prema drugom rubu zaslona, a traka se pomiče onamo. Lijevo, desno, gore ili dolje sve radi, a svaki widget se prilagođava (okomite trake vraćaju se na kompaktne oblike samo s ikonama). Klik-i-držanje započinje isto povlačenje.
- **Promijenite njezinu pozadinu.** Dvostrukim lijevim klikom na isti prazan prostor kružite pozadinom trake od prozirne do staklene do neprozirne.
- **Premjestite widget.** Povucite bilo koji widget da mu promijenite redoslijed ili ga bacite u drugi dio. Ostali widgeti razmiču se da naprave mjesta gdje će sletjeti.

Sredina trake je kutija: što god je u njoj ostaje centrirano kao jedna skupina, a widgeti s bilo koje strane vise s njezinih rubova. Dok povlačite widget, kutija se prikazuje kao obris, ili kao linija preko trake kad je prazna, a možete ispustiti u nju ili kraj nje. Kad bi ispuštanje sletjelo u kutiju, kutija raste da primi widget.

Widget koji želite pri ruci, ali ne uvijek na vidiku, može ići u ladicu sistemske ladice: povucite ga na ladicu i ladica se otvara da ga primi. Sjedi ondje nakon ikona aplikacija, pojavljuje se kad god i ladica, i drži svoju ladicu otvorenom dok je njegov panel otvoren. Povucite ga natrag na traku da ga vratite.

Ako radije birate iz izbornika, _Izgled > Traka izbornika_ ima položaj, a _Pozadina_ bira kako se traka iscrtava: _Neprozirno_, _Stakleno_ (prozirno, s onim iza zamućenim) ili _Prozirno_.

Iste stvari imaju naredbe, što želite za postavku [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Da biste widget potpuno dodali ili uklonili, koristite naredbe za dodatke. `omarchy plugin list` ispisuje svaki widget o kojem ljuska zna s njegovim id-jem, a zatim:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Traka zadataka ili traka izbornika

Još tri widgeta su ugrađena i prema zadanim postavkama isključena, za traku koja radi kao ona na računalu s kojeg ste došli. Prikazuju se na traci duž vrha ili dna.

| Widget | Što je to | Uključi ga |
| --- | --- | --- |
| Popis prozora | Prozori radnog prostora po ikoni i naslovu. Kliknite jedan da ga fokusirate ili da minimizirate onaj u kojem ste; srednji klik ga zatvara | `omarchy plugin enable omarchy.window-list` |
| Traka izbornika | Izbornici za aplikaciju u kojoj ste i njezine prozore te jedan za sustav kad izbornik Omarchy nije na traci | `omarchy plugin enable omarchy.menu-bar` |
| Naslov zaslona | Verzija Omarchyja i slobodna memorija | `omarchy plugin enable omarchy.screen-title` |

Popis prozora i traka izbornika također vraćaju minimizirane prozore. Bez ijednoga, dock koji je isključen izlazi dok je prozor minimiziran.

Izbornik Omarchy može nositi riječ kraj svog logotipa, kao što je Start:

```bash
omarchy bar set omarchy.menu label Start
```

Izbornik se otvara u sredini zaslona. Da biste ga umjesto toga otvarali uz njegov gumb, kao što to radi izbornik Start:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Skrivanje trake

`Super + Shift + Space` isključuje traku i ponovno je uključuje. Paneli i tipkovničke kratice nastavljaju raditi, samo dobivate piksele natrag. Također je u izborniku pod _Izgled > Traka izbornika > Sakrij_.

## Konfiguracijska datoteka

Sve je to pohranjeno u `~/.config/omarchy/shell.json`, pod ključem `bar`. Evo skraćene verzije:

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

Svaki widget je jedna stavka u jednom od pet polja rasporeda, a njegove postavke sjede umetnute na toj stavci. Nema zasebne datoteke postavki i nema podobjekta `config`. `format`, `formatAlt` (na što desni klik kruži) i `verticalFormat` sata svi žive upravo ondje na `{ "id": "omarchy.clock" }`.

`center` je kutija u sredini trake: sve u njoj centrirano je na zaslonu kao jedna skupina. `centerBegin` i `centerEnd` vise s bilo koje strane kutije, što je način na koji sat ostaje točno u sredini čak i dok vremenska prognoza i bedž za ažuriranje dolaze i odlaze. Stavite više od jednog widgeta u `center` i centrirani su zajedno; ostavite ga praznim i `centerBegin` i `centerEnd` sastaju se u sredini trake.

Jedno pravilo koje vrijedi usvojiti: **jednom kad imate vlastiti `shell.json`, on je taj koji se računa**. Dok ništa ne prilagodite, ljuska čita zadanu datoteku Omarchyja. Onog trenutka kad povučete widget, pokrenete `omarchy bar` ili sami uredite datoteku, vaša je. Omarchy ne spaja svoje zadane postavke u vašu datoteku, pa se novi zadani widgeti u budućim izdanjima Omarchyja neće automatski pojaviti na vašoj traci. `omarchy bar defaults` vraća isporučeni raspored kad god želite čist početak.

Ista datoteka također drži vaša vremena mirovanja na najvišoj razini, izvan ključa `bar`. Pogledajte [mirovanje](16-toggles-idle-screensaver.md#idle).
