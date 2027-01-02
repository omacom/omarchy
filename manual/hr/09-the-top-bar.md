# Gornja traka

Traka uz vrh zaslona je gornja traka. Prikazuje vaše radne prostore, sat i stanje zvuka, mreže, baterije i ostaloga, a svaka ikona na njoj otvara ploču u kojoj te stvari mijenjate. To je jedini dio radne površine koji je uvijek na zaslonu, pa se isplati znati što svi ti mali znakovi rade.

Gornja traka dio je ljuske Omarchy, jednog programa koji također iscrtava izbornik, obavijesti, skočni prozor za glasnoću i svjetlinu te zaključani zaslon. Zato se savršeno tematski uklapa sa svime ostalim i zato se ploča otvara trenutno umjesto da se pokreće nova aplikacija.

## Što je na njoj prema zadanim postavkama

Gornja traka ima tri dijela:

- **Lijevo:** logotip Omarchy (koji otvara izbornik Omarchy) i pokazatelji radnih prostora.
- **Sredina:** pokazatelji statusa [indikatori](#indicators), sat, Elsewhen (svjetski sat), vrijeme i značka za ažuriranje Omarchyja.
- **Desno:** programska traka sustava (ikone pokrenutih aplikacija), raspored tipkovnice, agenti, bluetooth, zvuk, mreža, zaslon i napajanje. Kada više ljudi [dijeli računalo](49-security.md#sharing-a-computer), na kraju je ikona za prebacivanje među njima.

![Lijeva strana gornje trake: logotip Omarchy i brojevi radnih prostora](images/top-bar-left.webp)
![Sredina gornje trake: pokazatelji statusa, sat, svjetski sat i vrijeme](images/top-bar-center.webp)

![Desna strana gornje trake: programska traka sustava, zatim agenti, bluetooth, zvuk, zaslon, mreža i napajanje](images/top-bar-right.webp)

Neki od njih pojavljuju se samo kada imaju što reći:

- Raspored tipkovnice pojavljuje se samo ako ste konfigurirali više od jednog rasporeda ili načina unosa.
- Značka za ažuriranje pojavljuje se samo kada čeka ažuriranje Omarchyja.
- Widget kamere pojavljuje se na desnoj strani dok je vaša web-kamera u upotrebi, s gama, kontrastom i zasićenjem za njezinu sliku.
- Widget Shure MV7+ pojavljuje se na desnoj strani dok je taj mikrofon priključen.

## Klikanje po traci

Gotovo svaki widget nešto radi na lijevi, desni i srednji klik, a nekoliko ih reagira na pomicanje. Ovo je dio koji ljudi propuštaju: desna i srednja tipka ondje su gdje se krije mnogo dobrih stvari.

| Widget | Lijevi klik | Desni klik | Srednji klik / pomicanje |
| --- | --- | --- | --- |
| Izbornik | Izbornik Omarchy | Novi terminal | — |
| Radni prostori | Usredotoči taj radni prostor na ovom monitoru | — | Pomicanje: sljedeći/prethodni radni prostor |
| Sat | Skočni kalendar | Kružna promjena formata oznake | Srednji klik: birač vremenske zone |
| Svjetski sat | Ploča svjetskog sata | Osvježi | Srednji klik: osvježi |
| Vrijeme | Skočna prognoza | Potpuna vremenska prognoza kao obavijest | Srednji klik: osvježi |
| Zvuk | Ploča za zvuk | Isključi zvuk | Srednji klik: ploča · pomicanje: glasnoća |
| Mikrofon | Isključi mikrofon | — | Srednji klik: ploča za zvuk · pomicanje: glasnoća ulaza |
| Mreža | Mrežna ploča | — | — |
| Bluetooth | Ploča za Bluetooth | Uključi/isključi radio | — |
| Zaslon | Ploča za zaslon | — | Pomicanje: svjetlina |
| Napajanje | Ploča za napajanje | Uključi/isključi postotak baterije | — |
| Mediji | Reproduciraj/pauziraj | Skočni prozor slike omota | Srednji klik: sljedeće · pomicanje: prethodno/sljedeće |
| Agenti | Ploča za agente | Pokreni svog agenta | Srednji klik: osvježi potrošnju |
| Programska traka sustava | Zadrži pokazivač za otkrivanje ladice | Desni klik na strelicu za upravljanje | — |
| Ažuriranje Omarchyja | Pokreni ažuriranje | — | — |

Nije sve u toj tablici na vašoj gornjoj traci odmah po instalaciji. Medijski widget (što se trenutačno reproducira, s pjesmom i izvođačem koji se pomiče) i widget mikrofona ugrađeni su, ali su prema zadanim postavkama isključeni. Dodajte ih ako ih želite, kao što je opisano pod [preuređivanje trake](#rearranging-the-bar).

## Ploče

Klik na ikonu na gornjoj traci otvara ploču, pravi skočni prozor s klizačima, popisima i navigacijom tipkovnicom, a ne opis alata. Svaka ima i tipkovni prečac, pa nikada ne morate ciljati znak od 16 piksela:

| Tipkovni prečac | Ploča |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Uključi/isključi n-tu ploču u desnom dijelu |

Bluetooth, Audio, Display i Power također su u izborniku Omarchy pod _Postavke > Hardver_, a Wi-Fi pod _Postavke > Mreža_, svaki sve dok je njegova ikona na traci.

Ploče nisu prikazi za čitanje. Na njima se stvari doista rade:

- **Audio** ima glavni klizač glasnoće, birač izlaznog uređaja i mikser po aplikaciji, pa možete stišati onu jednu karticu preglednika bez diranja svega ostaloga.
- **Network** pretražuje Wi-Fi, pokazuje jačinu signala, povezuje se i omogućuje vam odabir DNS davatelja.
- **Bluetooth** navodi vaše uređaje s povezivanjem/odspajanjem i razinama baterije. Uparivanje novog uređaja opisano je pod [zvuk i Bluetooth](#sound-and-bluetooth).
- **Power** pokazuje napunjenost, veličinu i zdravlje vaše baterije te koliko je baterije potrošila zadnja spavanja. Grafički prikazuje zadnja 24 sata razine baterije i vremena na napajanju (zadržite pokazivač nad satom da vidite što je potrošio) zajedno s vremenom uključenosti zaslona. Također ograničava punjenje kako bi štedjelo bateriju (s jednokratnim dopunjavanjem do 100 % za putovanja) i prebacuje profile napajanja (pamti odvojeni odabir za bateriju i AC).
- **Display** prikazuje jedan zaslon odjednom, s njegovom svjetlinom, veličinom teksta, mjerilom, razlučivošću i stopom osvježavanja. S više zaslona, karta ispod prikazuje ih sve u njihovim relativnim veličinama: povucite jedan uz drugi da ih rasporedite, desno kliknite jedan da ga zakrenete ili prebacite cijelu postavku između Extend i Mirror. Više pogledajte u [monitori](34-monitors.md).
- **Clock** otvara mjesečnu mrežu s ISO brojevima tjedana i pomicanjem po mjesecima.
- **World clock** drži redak po gradu, s njegovim vremenom i kako ondje protječe dan. Pretraživanje pronalazi mjesta kao i vremenske zone, pa je Fort Lauderdale Fort Lauderdale, a ne New York. Ako redak na vrhu navodi pogrešan grad, kliknite ga i recite gdje ste. Odaberite negdje u drugoj vremenskoj zoni i sat sustava također se premješta ondje, što je korisno kada putujete. Zadržite pokazivač nad gradom i kliknite gumb osobe da kažete tko ondje živi: obična imena ili `@` GitHub oznake da povežete i njihova lica.

Svaka ploča prihvaća tipkovnicu kao i miš: strelice pomiču, `Return` aktivira, `Tab` prelazi na susjednu ploču, a `Esc` zatvara.

`Super + Ctrl + 1-9` broji ploče slijeva nadesno u desnom dijelu, preskačući programsku traku sustava jer ona nema vlastitu ploču. Tako broj odgovara ikoni na koju biste pokazali.

### Tailscale i Dropbox

Još dva widgeta pojavljuju se na gornjoj traci tek kada instalirate odgovarajuću uslugu iz _Instalacija > Usluga_, a oba rade više od izvještavanja o statusu. Same usluge pogledajte u [komercijalne aplikacije i usluge](22-commercial-apps-services.md).

Ploča **Tailscale** povezuje i odspaja vaš tailnet (privatnu mrežu koju Tailscale stvara od vaših uređaja), prebacuje među računima i bira izlazni čvor, uređaj kroz koji vaš internetski promet izlazi (u tom popisu pojavljuju se i vaši uređaji i regije Mullvada).

Također pregledava vaše uređaje. Kada je jedan odabran, `s` mu šalje datoteke putem Taildrop, Tailscale prijenosa datoteka, što je najbrži način da premjestite datoteku na telefon ili drugo prijenosno računalo. `c` kopira IP uređaja, `n` njegovo ime, a `d` njegovo puno DNS ime. Na svakom retku uređaja postoji i gumb za slanje, ako radije klikate. Isto iz terminala je `omarchy tailscale send <machine> [file...]`. Više pogledajte u [umrežavanje](36-networking.md).

Ploča **Dropbox** upravlja prijavom, pokazuje koliko ste prostora za pohranu iskoristili i navodi nedavno sinkronizirane datoteke.

Uklanjanjem bilo koje usluge njezin widget nestaje s gornje trake.

## Zvuk i Bluetooth

Dvije ploče pokrivaju sve o tome što čujete i što vas čuje: Audio na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Obje se otvaraju i iz svojih ikona na gornjoj traci.

### Povezivanje Bluetooth slušalica, zvučnika, miševa i tipkovnica

1. Stavite uređaj u način uparivanja. To je obično dug pritisak na njegovu tipku za uključivanje ili Bluetooth dok svjetlo ne zatreperi.
2. Otvorite ploču za Bluetooth s `Super + Ctrl + B`. Pretražuje čim se otvori. Ako je Bluetooth isključen, prvo ga uključite na ploči.
3. Pronađite uređaj pod _DOSTUPNO_ i pritisnite _Upari_.

To je to. Uređaj se pomiče gore u _POVEZANO_ i od tada se sam ponovno povezuje kada je uključen u blizini. Dok je udaljen, ostaje na ploči pod _UPARENO_, gdje ga možete ručno _Poveži_, _Odspoji_ ili _Zaboravi_ da počnete ispočetka.

Ako zvuk nastavi izlaziti iz prijenosnog računala nakon što se slušalice povežu, odaberite ih kao izlaz na ploči Audio.

### Odabir odakle zvuk izlazi i kamo ulazi

Ploča Audio ima tri dijela:

- _IZLAZ_ ima glasnoću i svako mjesto kamo zvuk može ići: zvučnike prijenosnog računala, slušalice, monitor putem HDMI, Bluetooth zvučnik. Kliknite jedno da sve pošaljete ondje, uključujući ono što se već reproducira. AirPods s poništavanjem šuma ovdje pokazuju i svoju bateriju i tri načina slušanja: _Noiseless_ blokira svijet, _Adaptive_ mu se prilagođava, a _Transparent_ ga propušta.
- _ULAZ_ radi isto za mikrofone.
- _IZVORI_ navodi svaku aplikaciju koja trenutačno proizvodi zvuk s vlastitom glasnoćom, pa možete stišati jednu karticu preglednika ili igru bez diranja ostaloga. Pojavljuje se samo dok se nešto reproducira.

Na tipkovnici tipke za glasnoću i isključivanje zvuka rade što biste očekivali, a `Alt` s pojačavanjem ili smanjivanjem glasnoće pomičete se u finijim koracima. `Shift + Mute` skače na sljedeći izlaz, što je brz način prebacivanja između zvučnika i slušalica. Tipka za isključivanje mikrofona isključuje mikrofon.

### Iz terminala

| Naredba | Što radi |
| --- | --- |
| `omarchy bluetooth status` | Je li Bluetooth uključen i što je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radio, zapamćen preko ponovnih pokretanja |
| `omarchy bluetooth scan` | Traži uređaje u blizini |
| `omarchy bluetooth pair "AirPods Pro"` | Uparuje, vjeruje i povezuje uređaj, po imenu ili adresi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kao gumbi na ploči |
| `omarchy audio output switch` | Skače na sljedeći izlaz |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnoća, ili `+1` i `-1` za fine korake |
| `omarchy audio input mute` | Isključuje ili uključuje mikrofon |

Ako zvuk ili Bluetooth potpuno prestanu raditi, pogledajte [rješavanje problema](50-troubleshooting.md).

## Indikatori

Mali skup u sredini je widget indikatora. To su znakovi statusa za načine koje ste uključili: ne ometaj, noćno svjetlo, [podsjetnik](13-reminders.md) u redu čekanja, aktivno snimanje zaslona i ostani budan, uz upozorenja, crvena u većini tema, dok je uključeno sudo bez lozinke ili [prijava bez lozinke](49-security.md#passwordless-login). Svijetle kada je način aktivan, a inače se ne nameću. Zadržite pokazivač odmah kraj njih, gdje bi sjedili neaktivni, i oni se zatamnjeno pojave, pa možete kliknuti jedan da ga uključite bez poznavanja njegovog tipkovnog prečaca. Klik na aktivni isključuje ga. Još jedan je samo status: udaljena sesija svijetli crveno dok je netko povezan na ovaj uređaj putem gliff. Sami načini opisani su u [prekidači](16-toggles-idle-screensaver.md).

Dok [Omarchy Dictation](15-text-extraction-dictation.md) sluša, u traci se pojavljuje mikrofon. Kliknite ga da zaustavite snimanje i zalijepite tekst.

Ako biste radije da su uvijek vidljivi, postavite `alwaysShow` na `true` na unosu `omarchy.indicators` u [konfiguracijskoj datoteci](#the-config-file). A ako vas zanimaju samo neki od njih, navedite one koje želite u `items`: `["Dnd", "Reminder", "NightLight"]`. Možete imati više od jednog widgeta indikatora, pa različiti dijelovi mogu prikazivati različite podskupove.

## Preuređivanje trake

Ne morate otvarati konfiguracijsku datoteku da biste stvari pomicali. Radite to mišem:

- **Pomaknite traku.** Uhvatite prazan dio trake oko sredine i povucite ga prema drugom rubu zaslona i traka se premješta ondje. Lijevo, desno, gore ili dolje sve funkcionira, a svaki widget prilagođava se (okomite trake vraćaju se na kompaktne oblike samo s ikonama). Klik i držanje pokreće isto povlačenje.
- **Promijenite njezinu pozadinu.** Dvostruko kliknite lijevom tipkom isti prazan prostor da kružno mijenjate pozadinu trake od čiste do staklaste do neprozirne.
- **Pomaknite widget.** Povucite bilo koji widget da ga preuredite ili bacite u drugi dio. Ostali widgeti razmiču se da naprave mjesto gdje će sletjeti.

Sredina trake je okvir: što god je u njemu ostaje centrirano kao jedna skupina, a widgeti s bilo koje njegove strane vise s njegovih rubova. Dok povlačite widget, okvir se prikazuje kao obris, ili kao crta preko trake kada je prazan, i možete ispustiti u njega ili kraj njega. Kada bi ispuštanje sletjelo u okvir, okvir raste da primi widget.

Widget koji želite imati pri ruci, ali ne uvijek na vidiku, može ići u ladicu programske trake sustava: povucite ga na programsku traku sustava i ladica se otvara da ga primi. Ondje sjedi nakon ikona aplikacija, pojavljuje se kad god ladica, i drži svoju ladicu otvorenom dok je njegova ploča gore. Povucite ga natrag na traku da ga vratite.

Ako biste radije birali iz izbornika, _Izgled > Traka izbornika_ ima položaj, a _Pozadina_ bira kako se traka iscrtava: _Neprozirna_, _Staklasta_ (prozirna, s onim iza nje zamućenim) ili _Čista_.

Iste stvari imaju naredbe, što je ono što želite za postavku [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Da biste widget potpuno dodali ili uklonili, koristite naredbe za dodatke. `omarchy plugin list` ispisuje svaki widget koji ljuska poznaje s njegovim id, a zatim:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Programska traka zadataka ili traka izbornika

Još tri widgeta ugrađena su i prema zadanim postavkama isključena, za traku koja radi kao ona na računalu s kojeg ste došli. Prikazuju se na traci uz vrh ili dno.

| Widget | Što je to | Uključite ga |
| --- | --- | --- |
| Popis prozora | Prozori radnog prostora po ikoni i naslovu. Kliknite jedan da ga usredotočite ili da minimizirate onaj u kojem ste; srednji klik zatvara ga | `omarchy plugin enable omarchy.window-list` |
| Traka izbornika | Izbornici za aplikaciju u kojoj ste i njezine prozore, i jedan za sustav kada izbornik Omarchy nije na traci | `omarchy plugin enable omarchy.menu-bar` |
| Naslov zaslona | Verzija Omarchyja i slobodna memorija | `omarchy plugin enable omarchy.screen-title` |

Popis prozora i traka izbornika također vraćaju minimizirane prozore. Bez ijednog od njih, dok koji je isključen izlazi dok je prozor minimiziran.

Izbornik Omarchy može nositi riječ kraj svog logotipa, kao što je Start:

```bash
omarchy bar set omarchy.menu label Start
```

Izbornik se otvara u sredini zaslona. Da se umjesto toga otvara uz svoj gumb, kao što to radi izbornik Start:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Skrivanje trake

`Super + Shift + Space` isključuje traku i ponovno je uključuje. Ploče i tipkovni prečaci i dalje rade, samo dobivate piksele natrag. Također je u izborniku pod _Izgled > Traka izbornika > Sakrij_.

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

Svaki widget jedan je unos u jednoj od pet matrica rasporeda i njegove postavke sjede izravno na tom unosu. Nema zasebne datoteke postavki i nema podobjekta `config`. Satov `format`, `formatAlt` (na što desni klik kružno prelazi) i `verticalFormat` svi žive upravo ondje na `{ "id": "omarchy.clock" }`.

`center` je okvir u sredini trake: sve u njemu centrirano je na zaslonu kao jedna skupina. `centerBegin` i `centerEnd` vise s bilo koje strane okvira, što je način na koji sat ostaje točno u sredini čak i dok vrijeme i značka za ažuriranje dolaze i odlaze. Stavite više od jednog widgeta u `center` i centrirani su zajedno; ostavite ga praznim i `centerBegin` i `centerEnd` susreću se u sredini trake.

Jedno pravilo koje se isplati usvojiti: **kada imate vlastiti `shell.json`, on je taj koji se računa**. Dok ništa ne prilagođavate, ljuska čita zadanu datoteku Omarchyja. U trenutku kada povučete widget, pokrenete `omarchy bar` ili sami uredite datoteku, ona je vaša. Omarchy ne spaja svoje zadane postavke u vašu datoteku, pa se novi zadani widgeti u budućim izdanjima Omarchyja neće automatski pojaviti na vašoj traci. `omarchy bar defaults` vraća isporučeni raspored kad god želite čist početak.

Ista datoteka također drži vaša vremena mirovanja na najvišoj razini, izvan ključa `bar`. Pogledajte [mirovanje](16-toggles-idle-screensaver.md#idle).
