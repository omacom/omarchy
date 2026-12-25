# Gornja traka

Traka uz vrh vašeg zaslona gornja je traka. Ona prikazuje vaše radne prostore, sat i stanje zvuka, mreže, baterije i ostaloga, a svaka ikona na njoj otvara ploču na kojoj te stvari mijenjate. To je jedini dio radne površine koji je uvijek na zaslonu, pa vrijedi znati što svi ti mali glifovi rade.

Gornja traka dio je Omarchy shella, jednog programa koji također crta izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaključani zaslon. Zato se savršeno uklapa u temu sa svim ostalim i zato se ploča otvara odmah, umjesto da pokreće novu aplikaciju.

## Što je na njoj prema zadanim postavkama

Gornja traka ima tri odjeljka:

- **Lijevo:** Omarchy logotip (koji otvara Omarchy izbornik) i pokazatelji radnih prostora.
- **Sredina:** [pokazatelji](#indicators) statusa, sat, Elsewhen (svjetski sat), vrijeme i značka za ažuriranje Omarchyja.
- **Desno:** ladica sustava (ikone pokrenutih aplikacija), raspored tipkovnice, agenti, bluetooth, zvuk, mreža, zaslon i napajanje.

![Lijeva strana gornje trake: Omarchy logotip i brojevi radnih prostora](images/top-bar-left.webp)
![Sredina gornje trake: pokazatelji statusa, sat, svjetski sat i vrijeme](images/top-bar-center.webp)

![Desna strana gornje trake: ladica, zatim agenti, bluetooth, zvuk, zaslon, mreža i napajanje](images/top-bar-right.webp)

Neki od njih pojavljuju se samo kada imaju što reći:

- Raspored tipkovnice pojavljuje se samo ako ste konfigurirali više od jednog rasporeda ili načina unosa.
- Značka za ažuriranje pojavljuje se samo kada čeka ažuriranje Omarchyja.
- Widget kamere pojavljuje se na desnoj strani dok je vaša web-kamera u uporabi, s gamom, kontrastom i zasićenošću za njezinu sliku.
- Widget za Shure MV7+ pojavljuje se na desnoj strani dok je taj mikrofon priključen.

## Klikanje uokolo

Gotovo svaki widget nešto radi na lijevi, desni i srednji klik, a nekoliko ih reagira na pomicanje. Ovo je dio koji ljudima promakne: na desnoj i srednjoj tipki krije se puno dobrih stvari.

| Widget | Lijevi | Desni | Srednji / pomicanje |
| --- | --- | --- | --- |
| Izbornik | Omarchy izbornik | Novi terminal | — |
| Radni prostori | Usredotoči taj radni prostor na ovom monitoru | — | Pomicanje: sljedeći/prethodni radni prostor |
| Sat | Skočni prozor kalendara | Kruži kroz formate oznake | Srednji: birač vremenske zone |
| Svjetski sat | Ploča svjetskog sata | Osvježi | Srednji: osvježi |
| Vrijeme | Skočni prozor prognoze | Potpuno vrijeme kao obavijest | Srednji: osvježi |
| Zvuk | Ploča zvuka | Isključi zvuk | Srednji: ploča · pomicanje: glasnoća |
| Mikrofon | Isključi mikrofon | — | Srednji: ploča zvuka · pomicanje: glasnoća ulaza |
| Mreža | Ploča mreže | — | — |
| Bluetooth | Ploča Bluetootha | Prebaci radio | — |
| Zaslon | Ploča zaslona | — | Pomicanje: svjetlina |
| Napajanje | Ploča napajanja | Prebaci postotak baterije | — |
| Mediji | Reproduciraj/pauziraj | Skočni prozor naslovnice | Srednji: sljedeće · pomicanje: prethodno/sljedeće |
| Agenti | Ploča agenata | Pokreni svog agenta | Srednji: osvježi uporabu |
| Ladica | Zadrži pokazivač za otkrivanje pretinca | Desni klik na ševron za upravljanje | — |
| Ažuriranje Omarchyja | Pokreni ažuriranje | — | — |

Nije sve u toj tablici na vašoj gornjoj traci odmah po instalaciji. Widget za medije (što se trenutačno reproducira, s pomičnom pjesmom i izvođačem) i widget za mikrofon ugrađeni su, ali su prema zadanim postavkama isključeni. Dodajte ih ako ih želite, kao što je opisano pod [preuređivanjem trake](#rearranging-the-bar).

## Ploče

Klikanje ikone na gornjoj traci otvara ploču, pravi skočni prozor s klizačima, popisima i navigacijom tipkovnicom, a ne opis alata. Svaka ima i prečac, pa nikada ne morate ciljati glif od 16 piksela:

| Prečac | Ploča |
| --- | --- |
| `Super + Ctrl + A` | Zvuk |
| `Super + Ctrl + N` | Mreža |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Zaslon |
| `Super + Ctrl + P` | Napajanje |
| `Super + Ctrl + Alt + D` | Kalendar |
| `Super + Ctrl + Alt + E` | Svjetski sat |
| `Super + Ctrl + X` | Agenti |
| `Super + Ctrl + 1-9` | Prebaci n-tu ploču u desnom odjeljku |

Bluetooth, zvuk, zaslon i napajanje nalaze se i u Omarchy izborniku pod _Setup > Hardware_, a Wi-Fi pod _Setup > Network_, svaki dok god je njegova ikona na traci.

Ploče nisu samo prikazi. Na njima zapravo radite stvari:

- **Zvuk** ima glavni klizač glasnoće, birač izlaznog uređaja i mikser po aplikaciji, pa možete stišati tu jednu karticu preglednika bez diranja svega ostaloga.
- **Mreža** skenira Wi-Fi, prikazuje jačinu signala, povezuje se i omogućuje vam odabir DNS pružatelja.
- **Bluetooth** navodi vaše uređaje s povezivanjem/odspajanjem i razinama baterije. Uparivanje novog uređaja opisano je pod [zvuk i Bluetooth](#sound-and-bluetooth).
- **Napajanje** prikazuje napunjenost, veličinu i zdravlje vaše baterije te koliko je baterije potrošilo posljednje spavanje. Grafički prikazuje posljednja 24 sata razine baterije i vremena na napajanju (zadržite pokazivač iznad sata da vidite što je potrošio) uz vaše vrijeme uključenog zaslona. Također ograničava punjenje kako bi štedjelo bateriju (s jednokratnim dopunjavanjem do 100% kada putujete) i prebacuje profile napajanja (pamti zaseban odabir za bateriju i AC).
- **Zaslon** prikazuje jedan zaslon odjednom, s njegovom svjetlinom, veličinom teksta, mjerilom, razlučivošću i brzinom osvježavanja. S više od jednog zaslona, karta ispod prikazuje ih sve u njihovim relativnim veličinama: povucite jedan uz drugi da ih rasporedite, desno kliknite jedan da ga zakrenete ili prebacite cijelu postavku između Extend i Mirror. Više pogledajte u [monitorima](34-monitors.md).
- **Sat** otvara mjesečnu mrežu s ISO brojevima tjedana i pomicanjem po mjesecima.
- **Svjetski sat** drži redak po gradu, s njegovim vremenom i kako mu prolazi dan. Pretraživanje pronalazi i mjesta i vremenske zone, pa je Fort Lauderdale Fort Lauderdale, a ne New York. Ako redak na vrhu navodi pogrešan grad, kliknite ga i recite gdje ste. Odaberite negdje u drugoj vremenskoj zoni i sustavski sat također se pomiče tamo, što je zgodno kada putujete. Zadržite pokazivač iznad grada i kliknite gumb osobe da kažete tko tamo živi: obična imena ili `@` GitHub korisnička imena da povedete i njihova lica.

Svaka ploča prima tipkovnicu kao i miš: strelice se pomiču, `Return` aktivira, `Tab` prelazi na susjednu ploču, a `Esc` zatvara.

`Super + Ctrl + 1-9` broji ploče slijeva nadesno u desnom odjeljku, preskačući ladicu jer ona nema vlastitu ploču. Tako broj odgovara ikoni na koju biste pokazali.

### Tailscale i Dropbox

Još dva widgeta pojavljuju se na gornjoj traci tek kada instalirate odgovarajuću uslugu iz _Install > Service_, a oba rade više od izvješćivanja o statusu. Same usluge pogledajte u [komercijalnim aplikacijama i uslugama](22-commercial-apps-services.md).

Ploča **Tailscale** povezuje i odspaja vaš tailnet (privatnu mrežu koju Tailscale stvara od vaših uređaja), prebacuje između računa i odabire izlazni čvor, uređaj kroz koji vaš internetski promet izlazi (u tom se popisu pojavljuju i vaši uređaji i Mullvad regije).

Ona također pregledava vaše uređaje. Kada je jedan odabran, `s` mu šalje datoteke preko Taildropa, Tailscaleova prijenosa datoteka, što je najbrži način da datoteku premjestite na svoj telefon ili drugo prijenosno računalo. `c` kopira IP uređaja, `n` njegovo ime, a `d` njegovo puno DNS ime. Na svakom retku uređaja postoji i gumb za slanje, ako radije klikate. Isto iz terminala je `omarchy tailscale send <machine> [file...]`. Više pogledajte u [umrežavanju](36-networking.md).

Ploča **Dropbox** upravlja prijavom, prikazuje koliko ste prostora za pohranu iskoristili i navodi nedavno sinkronizirane datoteke.

Uklanjanje bilo koje usluge uklanja i njezin widget s gornje trake.

## Zvuk i Bluetooth

Dvije ploče pokrivaju sve o tome što čujete i što vas čuje: Zvuk na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Obje se otvaraju i s njihovih ikona na gornjoj traci.

### Povezivanje Bluetooth slušalica, zvučnika, miševa i tipkovnica

1. Stavite uređaj u način uparivanja. To je obično dugi pritisak na njegovu tipku za uključivanje ili Bluetooth dok svjetlo ne zatreperi.
2. Otvorite ploču Bluetootha sa `Super + Ctrl + B`. Ona skenira čim se otvori. Ako je Bluetooth isključen, prvo ga uključite na ploči.
3. Pronađite uređaj pod _AVAILABLE_ i pritisnite _Pair_.

To je to. Uređaj se pomiče gore u _CONNECTED_ i od tada se sam ponovno povezuje kada je uključen u blizini. Dok je odsutan, ostaje na ploči pod _PAIRED_, gdje ga možete ručno povezati s _Connect_, odspojiti s _Disconnect_ ili zaboraviti s _Forget_ da krenete ispočetka.

Ako zvuk i dalje izlazi iz prijenosnog računala nakon što se slušalice povežu, odaberite ih kao izlaz na ploči zvuka.

### Odabir odakle zvuk izlazi i kamo ulazi

Ploča zvuka ima tri dijela:

- _OUTPUT_ ima glasnoću i svako mjesto kamo zvuk može ići: zvučnike prijenosnog računala, slušalice, monitor preko HDMI-ja, Bluetooth zvučnik. Kliknite jedno da sve pošaljete tamo, uključujući ono što se već reproducira.
- _INPUT_ radi isto za mikrofone.
- _SOURCES_ navodi svaku aplikaciju koja trenutačno proizvodi zvuk s vlastitom glasnoćom, pa možete stišati jednu karticu preglednika ili igru bez diranja ostaloga. Pojavljuje se samo dok se nešto reproducira.

Na tipkovnici tipke za glasnoću i isključivanje zvuka rade što biste očekivali, a `Alt` s pojačavanjem ili stišavanjem glasnoće pomiče se u finijim koracima. `Shift + Mute` skače na sljedeći izlaz, što je brz način za prebacivanje između zvučnika i slušalica. Tipka za isključivanje mikrofona isključuje mikrofon.

### Iz terminala

| Naredba | Što radi |
| --- | --- |
| `omarchy bluetooth status` | Je li Bluetooth uključen i što je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radio, zapamćen preko ponovnih pokretanja |
| `omarchy bluetooth scan` | Traži uređaje u blizini |
| `omarchy bluetooth pair "AirPods Pro"` | Uparuje, označava kao pouzdan i povezuje uređaj, po imenu ili adresi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kao gumbi na ploči |
| `omarchy audio output switch` | Skače na sljedeći izlaz |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnoća, ili `+1` i `-1` za fine korake |
| `omarchy audio input mute` | Isključuje ili uključuje mikrofon |

Ako zvuk ili Bluetooth potpuno prestanu raditi, pogledajte [rješavanje problema](50-troubleshooting.md).

## Pokazatelji

Mali skup u sredini widget je pokazatelja. To su glifovi statusa za načine koje ste uključili: ne ometaj, noćno svjetlo, [podsjetnik](13-reminders.md) u redu čekanja, aktivno snimanje zaslona i ostani budan, plus crvena upozorenja dok je uključeno sudo bez lozinke ili [prijava bez lozinke](49-security.md#passwordless-login). Svijetle kada je način aktivan i inače se ne miješaju. Zadržite pokazivač odmah pokraj njih, gdje bi sjedili neaktivni, i oni će se pojaviti prigušeni, pa možete kliknuti jedan da ga uključite bez poznavanja njegova prečaca. Klikanje aktivnog isključuje ga. Još je jedan samo za status: udaljena sesija svijetli crveno dok je netko povezan s ovim uređajem preko gliff. Sami načini opisani su u [preklopnicima](16-toggles-idle-screensaver.md).

Ako biste radije da su uvijek vidljivi, postavite `alwaysShow` na `true` na zapisu `omarchy.indicators` u [konfiguracijskoj datoteci](#the-config-file). A ako vam je stalo samo do nekih od njih, navedite one koje želite u `items`: `["Dnd", "Reminder", "NightLight"]`. Možete imati više od jednog widgeta pokazatelja, pa različiti odjeljci mogu prikazivati različite podskupove.

## Preuređivanje trake

Ne morate otvarati konfiguracijsku datoteku da biste pomicali stvari. Radite to mišem:

- **Pomicanje trake.** Zgrabite prazan dio trake oko sredine i povucite ga prema drugom rubu zaslona i traka se pomiče tamo. Lijevi, desni, gornji ili donji rub rade, a svaki se widget prilagođava (okomite trake vraćaju se na kompaktne oblike samo s ikonama). Klik i držanje pokreće isto povlačenje.
- **Promjena njezine pozadine.** Dvaput lijevo kliknite isti prazan prostor da kružite pozadinom trake od prozirne do staklaste do neprozirne.
- **Pomicanje widgeta.** Povucite bilo koji widget da ga preuredite ili bacite u drugi odjeljak. Ostali se widgeti razmiču da naprave mjesta gdje će sletjeti.

Sredina trake je kutija: što god je u njoj, ostaje centrirano kao jedna skupina, a widgeti s obje njezine strane vise s njezinih rubova. Dok povlačite widget, kutija se prikazuje kao obris, ili kao crta preko trake kada je prazna, i možete ispustiti u nju ili pokraj nje. Kada bi ispuštanje završilo u kutiji, kutija raste da primi widget.

Widget koji želite imati pri ruci, ali ne uvijek na vidiku, može ići u pretinac ladice: povucite ga na ladicu i pretinac se otvara da ga primi. Sjedi tamo nakon ikona aplikacija, pojavljuje se kad god se pojavi pretinac i drži svoj pretinac otvorenim dok je njegova ploča gore. Povucite ga natrag na traku da ga vratite.

Ako radije birate iz izbornika, _Appearance > Menu Bar_ ima položaj, a _Background_ odabire kako se traka crta: _Opaque_, _Glassy_ (prozirna, s onim što je iza nje zamućenim) ili _Clear_.

Iste stvari imaju naredbe, što je ono što želite za postavku [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Za dodavanje ili uklanjanje widgeta u cijelosti upotrijebite naredbe dodataka. `omarchy plugin list` ispisuje svaki widget koji shell poznaje s njegovim id-jem, a zatim:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Skrivanje trake

`Super + Shift + Space` isključuje traku i ponovno je uključuje. Ploče i prečaci i dalje rade, samo dobivate piksele natrag. Nalazi se i u izborniku pod _Appearance > Menu Bar > Hide_.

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

Svaki widget jedan je zapis u jednom od pet nizova rasporeda, a njegove postavke sjede izravno na tom zapisu. Nema zasebne datoteke postavki i nema podobjekta `config`. Satov `format`, `formatAlt` (na što desni klik kruži) i `verticalFormat` svi žive upravo tamo na `{ "id": "omarchy.clock" }`.

`center` je kutija u sredini trake: sve u njoj centrirano je na zaslonu kao jedna skupina. `centerBegin` i `centerEnd` vise s obje strane kutije, što je način na koji sat ostaje točno u sredini čak i dok vrijeme i značka za ažuriranje dolaze i odlaze. Stavite više od jednog widgeta u `center` i centrirani su zajedno; ostavite ga praznim i `centerBegin` i `centerEnd` sastaju se u sredini trake.

Jedno pravilo koje vrijedi usvojiti: **jednom kada imate vlastiti `shell.json`, on je taj koji se računa**. Dok ništa ne prilagodite, shell čita zadanu datoteku Omarchyja. Onog trenutka kada povučete widget, pokrenete `omarchy bar` ili sami uredite datoteku, vi ste njegov vlasnik. Omarchy ne spaja svoje zadane postavke u vašu datoteku, pa se novi zadani widgeti u budućim izdanjima Omarchyja neće automatski pojaviti na vašoj traci. `omarchy bar defaults` vraća isporučeni raspored kad god želite čist početak.

Ista datoteka također drži vaša vremena mirovanja na najvišoj razini, izvan ključa `bar`. Pogledajte [mirovanje](16-toggles-idle-screensaver.md#idle).
