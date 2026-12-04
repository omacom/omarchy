# Gornja traka

Traka duž vrha vašeg zaslona je Omarchy traka. Nije naknadno pričvršćena statusna traka, već dio Omarchy shella, jednog dugotrajnog Quickshell procesa koji također crta izbornik, obavijesti, OSD iskočne prozore i zaslon za zaključavanje. Zato se savršeno tematski uklapa sa svime ostalim i zato se panel otvara trenutno umjesto da pokreće novu aplikaciju.

Ujedno je jedini dio radne površine koji je uvijek na zaslonu, pa vrijedi znati što svi ti mali glifovi rade.

## Što je na njoj prema zadanim postavkama

Traka ima tri dijela. S lijeve strane nalazi se Omarchy logotip (pokretač izbornika) i pokazatelji radnih prostora. U sredini dobivate pokazatelje statusa, sat, Elsewhen (svjetski sat), vremensku prognozu i značku za Omarchy ažuriranje. S desne strane: sistemska ladica, raspored tipkovnice (kada je konfigurirano više od jednog rasporeda ili načina unosa), agenti, bluetooth, zvuk, mreža, zaslon i napajanje.

Nekoliko njih pojavljuje se samo kada imaju što reći. Raspored tipkovnice pojavljuje se samo ako ste konfigurirali više od jednog rasporeda ili načina unosa. Značka za ažuriranje pojavljuje se samo kada čeka Omarchy ažuriranje. Još dva widgeta nalaze se s desne strane i pojavljuju se samo kada su primjenjivi: widget kamere dok je vaša web-kamera u uporabi, s gama, kontrastom i zasićenjem za njezinu sliku, i Shure MV7+ widget dok je taj mikrofon priključen.

## Klikanje okolo

Gotovo svaki widget nešto radi na lijevi, desni i srednji klik, a nekoliko ih reagira na pomicanje. Ovo je dio koji ljudi propuštaju — desna i srednja tipka ondje su gdje se skriva velik dio dobrih stvari.

| Widget | Lijevi | Desni | Srednji / pomicanje |
| --- | --- | --- | --- |
| Izbornik | Omarchy izbornik | Novi terminal | — |
| Radni prostori | Fokusiraj taj radni prostor na ovom monitoru | — | Pomicanje: sljedeći/prethodni radni prostor |
| Sat | Iskočni prozor kalendara | Kruži kroz format oznake | Srednji: birač vremenske zone |
| Svjetski sat | Panel svjetskog sata | Osvježi | Srednji: osvježi |
| Vrijeme | Iskočni prozor prognoze | Potpuna vremenska prognoza kao obavijest | Srednji: osvježi |
| Zvuk | Panel zvuka | Utišaj | Srednji: panel · pomicanje: glasnoća |
| Mikrofon | Utišaj mikrofon | — | Srednji: panel zvuka · pomicanje: ulazna glasnoća |
| Mreža | Panel mreže | — | — |
| Bluetooth | Panel Bluetootha | Uključi/isključi radio | — |
| Zaslon | Panel zaslona | — | Pomicanje: svjetlina |
| Napajanje | Panel napajanja | Preklopi postotak baterije | — |
| Mediji | Reproduciraj/pauziraj | Iskočni prozor naslovnice | Srednji: sljedeće · pomicanje: prethodno/sljedeće |
| Agenti | Panel agenata | Pokreni svog agenta | Srednji: osvježi korištenje |
| Ladica | Prijeđi mišem za otkrivanje ladice | Desni klik na chevron za upravljanje | — |
| Omarchy ažuriranje | Pokreni ažuriranje | — | — |

Nije sve u toj tablici na vašoj traci odmah po instalaciji. Widget medija (MPRIS trenuta reprodukcija, s pomicanjem pjesme i izvođača) i widget mikrofona ugrađeni su, ali isključeni prema zadanim postavkama — dodajte ih ako ih želite, kao što je opisano u nastavku.

## Paneli

Klik na ikonu trake otvara panel, što je pravi iskočni prozor s klizačima, popisima i navigacijom tipkovnicom, a ne opis alata. Svaki ima i prečac, pa nikada ne morate ciljati glif od 16 piksela:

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
| `Super + Ctrl + 1-9` | Preklopi n-ti panel u desnom dijelu |

Paneli nisu prikazi očitanja. Na njima zapravo obavljate posao:

- **Zvuk** ima glavni klizač glasnoće, birač izlaznog uređaja i mikser za pojedinačne aplikacije, pa možete stišati onu jednu karticu preglednika bez diranja svega ostaloga.
- **Mreža** skenira Wi-Fi, prikazuje jačinu signala, povezuje se i omogućuje vam odabir DNS davatelja.
- **Bluetooth** navodi vaše uređaje s povezivanjem/odspajanjem i razinama baterije.
- **Napajanje** prikazuje napunjenost, veličinu i zdravlje vaše baterije, grafikon razine baterije i vremena na napajanju u posljednja 24 sata (prijeđite mišem preko sata da biste vidjeli što je trošio) uz vaše vrijeme uključenog zaslona, prikazuje koliko je baterije potrošilo posljednje spavanje, ograničava punjenje radi poštede baterije (s jednokratnim dopunjavanjem do 100% za putovanja) i prebacuje profile napajanja (pamti odvojeni odabir za bateriju i AC).
- **Zaslon** prikazuje jedan zaslon odjednom, s njegovom svjetlinom, veličinom teksta, skalom, razlučivošću i stopom osvježavanja. S više od jednog zaslona, mapa ispod prikazuje ih sve u relativnim veličinama: povucite jedan uz drugi da biste ih rasporedili, desnim klikom na jedan ga rotirajte ili prebacite cijelu postavku između Extend i Mirror. Pogledajte [monitori](33-monitors.md) za dublju priču.
- **Sat** otvara mjesečnu mrežu s ISO brojevima tjedana i pomicanjem po mjesecima.
- **Svjetski sat** drži redak za svaki grad, s njegovim vremenom i kako mu protječe dan. Pretraživanje pronalazi i gradove kao i vremenske zone, pa je Fort Lauderdale Fort Lauderdale, a ne New York. Ako redak na vrhu navodi pogrešan grad, kliknite ga i recite gdje se nalazite; odaberite negdje u drugoj vremenskoj zoni i sistemski sat također se pomiče onamo, što je zgodno kada putujete. Prijeđite mišem preko grada i kliknite gumb osobe da biste rekli tko ondje živi — obična imena ili `@` GitHub korisnička imena kako biste povukli i njihova lica.

Svaki panel prihvaća i tipkovnicu i miša: strelice pomiču, Return aktivira, Tab prelazi na susjedni panel, a Escape zatvara.

`Super + Ctrl + 1-9` broji panele slijeva nadesno u desnom dijelu, preskačući ladicu jer nema vlastiti panel. Broj stoga odgovara ikoni na koju biste pokazali.

### Tailscale i Dropbox

Još dva widgeta pojavljuju se na traci tek kada instalirate odgovarajuću uslugu iz **Instaliranje → Usluga**, a oba vrijedi poznavati jer rade više od izvješćivanja o statusu.

Panel **Tailscale** povezuje i odspaja tailnet, prebacuje između računa i odabire izlazni čvor (vaši vlastiti strojevi i Mullvad regije pojavljuju se na tom popisu). Također pregledava vaše strojeve — a s jednim odabranim, `s` šalje datoteke na njega putem Taildropa, što je najbrži način da premjestite datoteku na svoj telefon ili drugo prijenosno računalo. `c` kopira IP stroja, `n` njegovo ime, a `d` njegovo puno DNS ime. Na svakom retku stroja postoji i gumb za slanje, ako radije klikate. Ista stvar iz terminala je `omarchy tailscale send <machine> [file...]`.

Panel **Dropbox** upravlja prijavom, prikazuje koliko ste pohrane iskoristili i navodi nedavno sinkronizirane datoteke.

Uklanjanje bilo koje usluge uklanja i njezin widget s trake.

## Pokazatelji

Mali skup u sredini je widget pokazatelja. To su glifovi statusa za načine koje ste uključili: ne ometaj, noćno svjetlo, [podsjetnik](09-reminders.md) na čekanju, aktivno snimanje zaslona i ostani budan, plus crvena upozorenja dok je uključeno sudo bez lozinke ili [prijava bez lozinke](48-security.md#passwordless-login). Svijetle kada je način aktivan, a inače se drže po strani — prijeđite mišem tik pokraj njih, gdje bi sjedili neaktivni, da biste zavirili u njih. Klik na pokazatelj prebacuje taj način. Još jedan je samo za status: udaljena sesija svijetli crveno dok je netko povezan s ovim strojem putem gliff.

Ako biste radije da su uvijek vidljivi, postavite `alwaysShow` na `true` na widgetu. A ako vas zanimaju samo neki od njih, navedite one koje želite u `items`: `["Dnd", "Reminder", "NightLight"]`. Možete imati više od jednog widgeta pokazatelja, pa različiti dijelovi mogu prikazivati različite podskupove.

## Preuređivanje trake

Traka se konfigurira sama. Ne morate otvarati konfiguracijsku datoteku da biste premjestili stvari.

Uhvatite prazan dio trake oko sredine i povucite ga prema drugom rubu zaslona, i traka se pomiče onamo — lijevo, desno, gore ili dolje, sve radi, a svaki widget se prilagođava (okomite trake vraćaju se na kompaktne oblike samo s ikonama). Klik-i-držanje započinje isto povlačenje. Dvostrukim lijevim klikom na isti prazan prostor kružite kroz pozadinu trake od prozirne do staklene do neprozirne. I povucite bilo koji widget da biste mu promijenili redoslijed ili ga ubacili u drugi dio; ostali widgeti razmiču se da bi napravili mjesta gdje će pasti.

Sredina trake je kutija: što god je u njoj ostaje centrirano kao jedna skupina, a widgeti s obje njezine strane vise s njezinih rubova. Dok povlačite widget, kutija se prikazuje kao obris, ili kao crta preko trake kada je prazna, a možete ispustiti u nju ili pokraj nje. Kada bi ispuštanje palo u kutiju, kutija raste da bi primila widget.

Widget koji želite imati pri ruci, ali ne uvijek na vidiku, može ići u ladicu palete: povucite ga na paletu i ladica se otvara da bi ga primila. Sjedi ondje nakon ikona aplikacija, pojavljuje se kad god se pojavi ladica i drži svoju ladicu otvorenom dok je njegov panel otvoren. Povucite ga natrag na traku da biste ga vratili.

Ako radije birate iz izbornika, **Izgled → Traka izbornika** ima položaj, a **Pozadina trake** odabire kako se traka crta: **Neprozirna traka**, **Staklena traka** (prozirna, sa zamućenim onim što je iza nje) ili **Prozirna traka**.

Iste stvari imaju naredbe, što je ono što želite za postavku [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Za potpuno dodavanje ili uklanjanje widgeta upotrijebite naredbe dodataka. `omarchy plugin list` ispisuje svaki widget koji shell poznaje s njegovim id-jem, a zatim:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Sakrivanje trake

`Super + Shift + Space` isključuje traku i ponovno je uključuje bez ubijanja shella — paneli i prečaci nastavljaju raditi, samo dobivate natrag piksele. Također se nalazi u izborniku pod **Izgled → Traka izbornika → Sakrij traku**.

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

Svaki widget je jedan unos u jednom od pet polja rasporeda, a njegove postavke sjede u istom retku na tom unosu — nema zasebne datoteke postavki i nema podobjekta `config`. `format`, `formatAlt` (na što desni klik kruži) i `verticalFormat` sata svi žive upravo ondje na `{ "id": "omarchy.clock" }`.

`center` je kutija u sredini trake: sve u njoj centrirano je na zaslonu kao jedna skupina. `centerBegin` i `centerEnd` vise s obje strane kutije, što je način na koji sat ostaje točno u sredini čak i dok vrijeme i značka za ažuriranje dolaze i odlaze. Stavite više od jednog widgeta u `center` i centrirani su zajedno; ostavite ga praznim i `centerBegin` i `centerEnd` susreću se u sredini trake.

Jedno pravilo koje vrijedi usvojiti: **kada jednom imate vlastiti `shell.json`, on je kanonski**. Dok ne prilagodite ništa, shell čita Omarchy zadanu datoteku. U trenutku kada povučete widget, pokrenete `omarchy bar` ili sami uredite datoteku, ona je vaša — nema dubokog spajanja, pa se novi zadani widgeti u budućim Omarchy izdanjima neće automatski pojaviti na vašoj traci. `omarchy bar defaults` vraća isporučeni raspored kad god želite čist početak.

Ista datoteka također drži vaše vremenske odgode mirovanja na najvišoj razini, izvan ključa `bar`: `idle.screensaver` i `idle.lock`, oboje u sekundama od kada ste postali neaktivni. Zadani čuvar zaslona stoga se uključuje nakon 150 sekundi, a zaključavanje nakon 300.
