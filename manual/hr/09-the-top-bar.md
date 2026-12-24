# Gornja traka

Traka duž vrha vašeg zaslona je gornja traka. Prikazuje vaše radne prostore, sat i stanje zvuka, mreže, baterije i ostalog, a svaka ikona na njoj otvara panel u kojem mijenjate te stvari. To je jedini dio radne površine koji je uvijek na zaslonu, pa vrijedi znati što svi ti mali glifovi rade.

Gornja traka dio je Omarchy ljuske, jedinog programa koji također crta izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaključani zaslon. Zato se savršeno tematski uklapa sa svim ostalim i zato se panel otvara trenutno umjesto pokretanja nove aplikacije.

## Što je na njoj prema zadanim postavkama

Gornja traka ima tri dijela:

- **Lijevo:** logotip Omarchyja (koji otvara Omarchy izbornik) i pokazatelji radnih prostora.
- **Sredina:** [indikatori](#indicators) statusa, sat, Elsewhen (svjetski sat), vrijeme i značka za ažuriranje Omarchyja.
- **Desno:** ladica sustava (ikone pokrenutih aplikacija), raspored tipkovnice, agenti, bluetooth, zvuk, mreža, zaslon i napajanje.

![Lijeva strana gornje trake: logotip Omarchyja i brojevi radnih prostora](images/top-bar-left.webp)
![Sredina gornje trake: indikatori statusa, sat, svjetski sat i vrijeme](images/top-bar-center.webp)

![Desna strana gornje trake: ladica, zatim agenti, bluetooth, zvuk, zaslon, mreža i napajanje](images/top-bar-right.webp)

Nekoliko njih pojavljuje se samo kad imaju nešto za reći:

- Raspored tipkovnice pojavljuje se samo ako ste konfigurirali više od jednog rasporeda ili metode unosa.
- Značka za ažuriranje pojavljuje se samo kad vas čeka ažuriranje Omarchyja.
- Widget kamere pojavljuje se na desnoj strani dok je vaša web-kamera u upotrebi, s gamom, kontrastom i zasićenošću za njezinu sliku.
- Widget za Shure MV7+ pojavljuje se na desnoj strani dok je taj mikrofon priključen.

## Klikanje po traci

Gotovo svaki widget nešto radi na lijevi, desni i srednji klik, a nekoliko ih reagira na pomicanje kotačićem. Ovo je dio koji ljudi propuštaju: desna i srednja tipka skrivaju mnogo dobrih stvari.

| Widget | Lijevo | Desno | Sredina / kotačić |
| --- | --- | --- | --- |
| Izbornik | Omarchy izbornik | Novi terminal | — |
| Radni prostori | Fokusiraj taj radni prostor na ovom monitoru | — | Kotačić: sljedeći/prethodni radni prostor |
| Sat | Skočni prozor kalendara | Ciklički mijenja format oznake | Sredina: odabir vremenske zone |
| Svjetski sat | Panel svjetskog sata | Osvježi | Sredina: osvježi |
| Vrijeme | Skočni prozor prognoze | Potpuno vrijeme kao obavijest | Sredina: osvježi |
| Zvuk | Panel zvuka | Utišaj | Sredina: panel · kotačić: glasnoća |
| Mikrofon | Utišaj mikrofon | — | Sredina: panel zvuka · kotačić: ulazna glasnoća |
| Mreža | Panel mreže | — | — |
| Bluetooth | Panel za Bluetooth | Uključi/isključi radio | — |
| Zaslon | Panel zaslona | — | Kotačić: svjetlina |
| Napajanje | Panel napajanja | Uključi/isključi postotak baterije | — |
| Mediji | Reproduciraj/pauziraj | Skočni prozor s naslovnicom | Sredina: sljedeće · kotačić: preth./sljed. |
| Agenti | Panel agenata | Pokreni svog agenta | Sredina: osvježi potrošnju |
| Ladica | Zadrži pokazivač za otkrivanje ladice | Desni klik na strelicu za upravljanje | — |
| Ažuriranje Omarchyja | Pokreni ažuriranje | — | — |

Nije sve u toj tablici na vašoj gornjoj traci odmah po instalaciji. Widget za medije (što se trenutačno reproducira, s pjesmom i izvođačem koji se pomiču) i widget za mikrofon ugrađeni su, ali prema zadanim postavkama isključeni. Dodajte ih ako ih želite, kao što je opisano pod [preuređivanjem trake](#rearranging-the-bar).

## Paneli

Klik na ikonu na gornjoj traci otvara panel, što je pravi skočni prozor s klizačima, popisima i navigacijom tipkovnicom, a ne opis alata. Svaki također ima prečac, pa nikada ne morate ciljati glif od 16 piksela:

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

Paneli nisu očitanja. Oni su mjesto gdje zapravo radite stvar:

- **Zvuk** ima glavni klizač glasnoće, odabir izlaznog uređaja i mikser po aplikaciji, pa možete stišati tu jednu karticu preglednika, a da ne dirate sve ostalo.
- **Mreža** traži Wi-Fi, prikazuje jačinu signala, povezuje se i omogućuje vam odabir DNS pružatelja.
- **Bluetooth** navodi vaše uređaje s povezivanjem/odspajanjem i razinama baterije. Uparivanje novog uređaja opisano je pod [zvuk i Bluetooth](#sound-and-bluetooth).
- **Napajanje** prikazuje napunjenost, veličinu i zdravlje vaše baterije te koliko je baterije potrošilo posljednje spavanje. Grafički prikazuje posljednja 24 sata razine baterije i vremena na napajanju (zadržite pokazivač iznad sata da vidite što je potrošio) zajedno s vremenom uključenog zaslona. Također ograničava punjenje kako bi poštedjelo bateriju (uz jednokratno dopunjavanje do 100% za putovanja) i prebacuje profile napajanja (pamti zaseban odabir za bateriju i AC).
- **Zaslon** prikazuje jedan zaslon odjednom, s njegovom svjetlinom, veličinom teksta, mjerilom, razlučivošću i stopom osvježavanja. S više od jednog zaslona, karta ispod prikazuje ih sve u njihovim relativnim veličinama: povucite jedan uz drugi da ih rasporedite, desnom tipkom kliknite jedan da ga zakrenete ili prebacite cijelu postavku između Extend i Mirror. Pogledajte [monitore](34-monitors.md) za više.
- **Sat** otvara mjesečnu mrežu s ISO brojevima tjedana i koračanjem po mjesecima.
- **Svjetski sat** drži redak po gradu, s njegovim vremenom i time kako mu prolazi dan. Pretraživanje pronalazi i mjesta i vremenske zone, pa je Fort Lauderdale Fort Lauderdale, a ne New York. Ako redak na vrhu navodi pogrešan grad, kliknite ga i recite gdje ste. Odaberite negdje u drugoj vremenskoj zoni i sustavni sat pomiče se i tamo, što je zgodno kad putujete. Zadržite pokazivač iznad grada i kliknite gumb osobe da kažete tko tamo živi: obična imena ili `@` GitHub korisnička imena da ponesete i njihova lica.

Svaki panel prima i tipkovnicu i miša: strelice se pomiču, `Return` aktivira, `Tab` prelazi na susjedni panel, a `Esc` zatvara.

`Super + Ctrl + 1-9` broji panele slijeva nadesno u desnom dijelu, preskačući ladicu jer nema vlastiti panel. Pa broj odgovara ikoni na koju biste pokazali.

### Tailscale i Dropbox

Još dva widgeta pojavljuju se na gornjoj traci tek nakon što instalirate odgovarajuću uslugu iz _Install > Service_, i oba rade više od izvještavanja o statusu. Pogledajte [komercijalne aplikacije i usluge](22-commercial-apps-services.md) za same usluge.

Panel **Tailscale** povezuje i odspaja vaš tailnet (privatnu mrežu koju Tailscale stvara od vaših uređaja), prebacuje između računa i odabire izlazni čvor, uređaj kroz koji vaš internetski promet izlazi (u tom se popisu pojavljuju i vaši vlastiti uređaji i Mullvad regije).

Također pregledava vaše uređaje. Kad je jedan odabran, `s` mu šalje datoteke preko Taildropa, Tailscaleova prijenosa datoteka, što je najbrži način da premjestite datoteku na svoj telefon ili drugo prijenosno računalo. `c` kopira IP uređaja, `n` njegovo ime, a `d` njegovo puno DNS ime. Na svakom retku uređaja postoji i gumb za slanje, ako radije klikate. Isto iz terminala je `omarchy tailscale send <machine> [file...]`. Pogledajte [umrežavanje](36-networking.md) za više.

Panel **Dropbox** upravlja prijavom, prikazuje koliko ste prostora za pohranu iskoristili i navodi nedavno sinkronizirane datoteke.

Uklanjanje bilo koje usluge uklanja i njezin widget s gornje trake.

## Zvuk i Bluetooth

Dva panela pokrivaju sve o tome što čujete i što čuje vas: Zvuk na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba se također otvaraju iz svojih ikona na gornjoj traci.

### Povezivanje Bluetooth slušalica, zvučnika, miševa i tipkovnica

1. Stavite uređaj u način uparivanja. To je obično dugi pritisak na njegovu tipku za uključivanje ili Bluetooth dok lampica ne zatreperi.
2. Otvorite panel za Bluetooth tipkama `Super + Ctrl + B`. Skenira čim se otvori. Ako je Bluetooth isključen, prvo ga uključite u panelu.
3. Pronađite uređaj pod _AVAILABLE_ i pritisnite _Pair_.

To je to. Uređaj se pomiče gore u _CONNECTED_ i od tada se sam ponovno povezuje kad je uključen u blizini. Ostaje u panelu pod _PAIRED_ dok je odsutan, gdje ga možete ručno _Connect_, _Disconnect_ ili _Forget_ da počnete ispočetka.

Ako zvuk i dalje izlazi iz prijenosnog računala nakon što se slušalice povežu, odaberite ih kao izlaz u panelu Zvuk.

### Biranje odakle zvuk izlazi i kamo ulazi

Panel Zvuk ima tri dijela:

- _OUTPUT_ ima glasnoću i svako mjesto kamo zvuk može ići: zvučnike prijenosnog računala, slušalice, monitor preko HDMI-ja, Bluetooth zvučnik. Kliknite jedno da sve pošaljete tamo, uključujući ono što se već reproducira.
- _INPUT_ radi isto za mikrofone.
- _SOURCES_ navodi svaku aplikaciju koja trenutačno proizvodi zvuk s vlastitom glasnoćom, pa možete stišati jednu karticu preglednika ili igru, a da ne dirate ostalo. Pojavljuje se samo dok se nešto reproducira.

Na tipkovnici tipke za glasnoću i utišavanje rade što biste očekivali, a `Alt` s pojačavanjem ili stišavanjem glasnoće pomiče se u finijim koracima. `Shift + Mute` preskače na sljedeći izlaz, što je brz način za prebacivanje između zvučnika i slušalica. Tipka za utišavanje mikrofona utišava mikrofon.

### Iz terminala

| Naredba | Što radi |
| --- | --- |
| `omarchy bluetooth status` | Je li Bluetooth uključen i što je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radio, zapamćen preko ponovnih pokretanja |
| `omarchy bluetooth scan` | Traži uređaje u blizini |
| `omarchy bluetooth pair "AirPods Pro"` | Upari, vjeruj i poveži uređaj, po imenu ili adresi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kao gumbi u panelu |
| `omarchy audio output switch` | Skoči na sljedeći izlaz |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnoća, ili `+1` i `-1` za fine korake |
| `omarchy audio input mute` | Utišaj ili ponovno uključi mikrofon |

Ako zvuk ili Bluetooth potpuno prestanu raditi, pogledajte [rješavanje problema](50-troubleshooting.md).

## Indikatori

Mali skup u sredini je widget indikatora. To su glifovi statusa za načine koje ste uključili: ne ometaj, noćno svjetlo, [podsjetnik](13-reminders.md) na čekanju, aktivno snimanje zaslona i ostani budan, plus crvena upozorenja dok je uključeno sudo bez lozinke ili [prijava bez lozinke](49-security.md#passwordless-login). Zasvijetle kad je način aktivan i inače se ne miješaju. Zadržite pokazivač tik uz njih, gdje bi sjedili neaktivni, i oni će se pojaviti prigušeni, pa možete kliknuti jedan da ga uključite, a da ne znate njegov prečac. Klik na aktivni isključuje ga. Još jedan je samo status: udaljena sesija svijetli crveno dok je netko povezan na ovaj uređaj kroz gliff. Sami načini opisani su u [prebacivanjima](16-toggles-idle-screensaver.md).

Ako biste radije da uvijek budu vidljivi, postavite `alwaysShow` na `true` na unosu `omarchy.indicators` u [konfiguracijskoj datoteci](#the-config-file). A ako vam je stalo samo do nekih od njih, navedite one koje želite u `items`: `["Dnd", "Reminder", "NightLight"]`. Možete imati više od jednog widgeta indikatora, pa različiti dijelovi mogu prikazivati različite podskupove.

## Preuređivanje trake

Ne morate otvarati konfiguracijsku datoteku da premjestite stvari. To radite mišem:

- **Premjestite traku.** Uhvatite prazan dio trake oko sredine i povucite ga prema drugom rubu zaslona i traka se premješta tamo. Lijevo, desno, gore ili dolje sve radi, a svaki se widget prilagođava (okomite trake vraćaju se na kompaktne oblike samo s ikonama). Klik i držanje pokreće isto povlačenje.
- **Promijenite njezinu pozadinu.** Dvaput kliknite lijevom tipkom na isti prazan prostor da ciklički mijenjate pozadinu trake od prozirne do staklaste do neprozirne.
- **Premjestite widget.** Povucite bilo koji widget da ga preuredite ili bacite u drugi dio. Ostali widgeti razmiču se da naprave mjesta gdje će pasti.

Sredina trake je kutija: što god je u njoj, ostaje centrirano kao jedna skupina, a widgeti s obje strane vise s njezinih rubova. Dok povlačite widget, kutija se prikazuje kao obris, ili crta preko trake kad je prazna, i možete ispustiti u nju ili uz nju. Kad bi ispuštanje palo u kutiju, kutija raste da primi widget.

Widget koji želite pri ruci, ali ne uvijek u vidokrugu, može ići u ladicu ladice sustava: povucite ga na ladicu i ladica se otvara da ga primi. Sjedi tamo nakon ikona aplikacija, pojavljuje se kad god se pojavi ladica i drži svoju ladicu otvorenom dok je njegov panel gore. Povucite ga natrag na traku da ga vratite.

Ako radije birate iz izbornika, _Appearance > Menu Bar_ ima položaj, a _Background_ bira kako se traka crta: _Opaque_, _Glassy_ (prozirno, s onim iza zamućenim) ili _Clear_.

Iste stvari imaju naredbe, što je ono što želite za postavku [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Da biste u potpunosti dodali ili uklonili widget, upotrijebite naredbe za dodatke. `omarchy plugin list` ispisuje svaki widget koji ljuska poznaje s njegovim id-om, a zatim:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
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

Svaki widget je jedan unos u jednom od pet nizova rasporeda, a njegove postavke sjede izravno na tom unosu. Nema zasebne datoteke postavki i nema podobjekta `config`. Satov `format`, `formatAlt` (na što desni klik ciklički prelazi) i `verticalFormat` svi žive upravo tamo na `{ "id": "omarchy.clock" }`.

`center` je kutija u sredini trake: sve u njoj centrirano je na zaslonu kao jedna skupina. `centerBegin` i `centerEnd` vise s obje strane kutije, i tako sat ostaje točno u sredini čak i dok vrijeme i značka za ažuriranje dolaze i odlaze. Stavite više od jednog widgeta u `center` i centrirani su zajedno; ostavite ga praznim i `centerBegin` i `centerEnd` susreću se u sredini trake.

Jedno pravilo koje vrijedi internalizirati: **kad jednom imate vlastiti `shell.json`, on je taj koji se računa**. Dok ne prilagodite ništa, ljuska čita zadanu datoteku Omarchyja. U trenutku kad povučete widget, pokrenete `omarchy bar` ili sami uredite datoteku, vi ste vlasnik. Omarchy ne spaja svoje zadane postavke u vašu datoteku, pa se novi zadani widgeti u budućim izdanjima Omarchyja neće automatski pojaviti na vašoj traci. `omarchy bar defaults` vraća isporučeni raspored kad god želite čist početak.

Ista datoteka također drži vaša vremena mirovanja na najvišoj razini, izvan ključa `bar`. Pogledajte [mirovanje](16-toggles-idle-screensaver.md#idle).
