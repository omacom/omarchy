# Gornja traka

Traka uz vrh vašeg zaslona je gornja traka. Pokazuje vaše radne prostore, sat i stanje zvuka, mreže, baterije i ostaloga, a svaka ikona na njoj otvara panel u kojem te stvari mijenjate. To je jedini dio radne površine koji je uvijek na zaslonu, pa vrijedi znati što svi ti mali glifovi rade.

Gornja traka je dio Omarchy shella, jedinog programa koji također crta izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaključani zaslon. Zato se savršeno tematski uklapa sa svim ostalim i zato se panel otvara trenutačno umjesto da pokrene novu aplikaciju.

## Što je na njoj prema zadanim postavkama

Gornja traka ima tri dijela:

- **Lijevo:** Omarchy logo (koji otvara Omarchy izbornik) i indikatori radnih prostora.
- **Sredina:** status [indikatori](#indicators), sat, Elsewhen (svjetski sat), vrijeme i značka za Omarchy ažuriranje.
- **Desno:** sistemska ladica (ikone pokrenutih aplikacija), raspored tipkovnice, agenti, bluetooth, zvuk, mreža, zaslon i napajanje.

![Lijevi dio gornje trake: Omarchy logo i brojevi radnih prostora](images/top-bar-left.webp)
![Središnji dio gornje trake: indikatori statusa, sat, svjetski sat i vrijeme](images/top-bar-center.webp)

![Desni dio gornje trake: ladica, zatim agenti, bluetooth, zvuk, zaslon, mreža i napajanje](images/top-bar-right.webp)

Nekoliko njih pojavljuje se samo kad imaju nešto za reći:

- Raspored tipkovnice pojavljuje se samo ako ste konfigurirali više od jednog rasporeda ili načina unosa.
- Značka za ažuriranje pojavljuje se samo kad čeka Omarchy ažuriranje.
- Widget kamere pojavljuje se na desnoj strani dok je vaša web-kamera u upotrebi, s gamom, kontrastom i zasićenjem za njezinu sliku.
- Shure MV7+ widget pojavljuje se na desnoj strani dok je taj mikrofon priključen.

## Klikanje uokolo

Gotovo svaki widget nešto radi na lijevi, desni i srednji klik, a nekoliko ih reagira na skrolanje. Ovo je dio koji ljudi propuštaju: desni i srednji gumbi mjesto su gdje se skriva mnogo dobrih stvari.

| Widget | Lijevi klik | Desni klik | Srednji klik / skrolanje |
| --- | --- | --- | --- |
| Izbornik | Omarchy izbornik | Novi terminal | — |
| Radni prostori | Fokusiraj taj radni prostor na ovom monitoru | — | Skrolanje: sljedeći/prethodni radni prostor |
| Sat | Skočni prozor kalendara | Kruženje kroz formate oznake | Srednji klik: birač vremenske zone |
| Svjetski sat | Panel svjetskog sata | Osvježi | Srednji klik: osvježi |
| Vrijeme | Skočni prozor prognoze | Puna prognoza kao obavijest | Srednji klik: osvježi |
| Zvuk | Panel zvuka | Stišaj | Srednji klik: panel · skrolanje: glasnoća |
| Mikrofon | Stišaj mikrofon | — | Srednji klik: panel zvuka · skrolanje: ulazna glasnoća |
| Mreža | Panel mreže | — | — |
| Bluetooth | Panel Bluetootha | Uključi/isključi radio | — |
| Zaslon | Panel zaslona | — | Skrolanje: svjetlina |
| Napajanje | Panel napajanja | Uključi/isključi postotak baterije | — |
| Mediji | Reproduciraj/pauziraj | Skočni prozor naslovnice | Srednji klik: sljedeće · skrolanje: prethodno/sljedeće |
| Agenti | Panel agenata | Pokreni svog agenta | Srednji klik: osvježi potrošnju |
| Ladica | Zadržite pokazivač da otkrijete ladicu | Desni klik na chevron za upravljanje | — |
| Omarchy ažuriranje | Pokreni ažuriranje | — | — |

Nije sve u toj tablici na vašoj gornjoj traci odmah po instalaciji. Widget medija (što se trenutačno reproducira, s klizećom pjesmom i izvođačem) i widget mikrofona ugrađeni su, ali su prema zadanim postavkama isključeni. Dodajte ih ako ih želite, kako je opisano pod [preuređivanje trake](#rearranging-the-bar).

## Paneli

Klik na ikonu na gornjoj traci otvara panel, što je pravi skočni prozor s klizačima, popisima i navigacijom tipkovnicom, a ne opis alata. Svaki ima i prečac, pa nikad ne morate ciljati glif od 16 piksela:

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

Bluetooth, Zvuk, Zaslon i Napajanje također su u Omarchy izborniku pod _Setup > Hardware_, a Wi-Fi pod _Setup > Network_, svaki dok je njegova ikona na traci.

Paneli nisu očitanja. Oni su mjesto gdje zapravo obavljate stvar:

- **Zvuk** ima klizač glavne glasnoće, birač izlaznog uređaja i mikser po aplikaciji, pa možete stišati onu jednu karticu preglednika bez diranja svega ostaloga.
- **Mreža** skenira Wi-Fi, pokazuje jačinu signala, povezuje se i omogućuje vam da odaberete DNS davatelja usluga.
- **Bluetooth** navodi vaše uređaje s povezivanjem/odspajanjem i razinama baterije. Uparivanje novog uređaja obrađeno je pod [zvuk i Bluetooth](#sound-and-bluetooth).
- **Napajanje** pokazuje napunjenost, veličinu i zdravlje vaše baterije te koliko je baterije potrošilo posljednje spavanje. Grafički prikazuje posljednja 24 sata razine baterije i vremena na napajanju (zadržite pokazivač iznad sata da vidite što je potrošio) zajedno s vašim vremenom uključenog zaslona. Također ograničava punjenje kako bi poštedjelo bateriju (s jednokratnim dopunjavanjem do 100% za slučaj kad putujete) i mijenja profile napajanja (pamti odvojeni odabir za bateriju i AC).
- **Zaslon** pokazuje jedan zaslon odjednom, s njegovom svjetlinom, veličinom teksta, mjerilom, razlučivošću i brzinom osvježavanja. S više od jednog zaslona, karta ispod pokazuje ih sve u njihovim relativnim veličinama: povucite jedan uz drugi da ih rasporedite, desno kliknite jedan da ga zakrenete ili prebacite cijelu postavku između Extend i Mirror. Pogledajte [monitori](34-monitors.md) za više.
- **Sat** otvara mjesečnu mrežu s ISO brojevima tjedana i pomicanjem po mjesecima.
- **Svjetski sat** drži redak po gradu, s njegovim vremenom i time kako mu prolazi dan. Pretraživanje pronalazi gradove kao i vremenske zone, pa je Fort Lauderdale Fort Lauderdale, a ne New York. Ako redak na vrhu imenuje pogrešan grad, kliknite ga i recite gdje ste. Odaberite negdje u drugoj vremenskoj zoni i sistemski sat također se pomiče tamo, što je zgodno kad putujete. Zadržite pokazivač iznad grada i kliknite gumb osobe da kažete tko tamo živi: obična imena ili `@` GitHub handleove da ponesete i njihova lica.

Svaki panel prima i tipkovnicu kao i miš: strelice se pomiču, `Return` aktivira, `Tab` prelazi na susjedni panel, a `Esc` zatvara.

`Super + Ctrl + 1-9` broji panele slijeva nadesno u desnom dijelu, preskačući ladicu jer ona nema vlastiti panel. Pa broj odgovara ikoni na koju biste pokazali.

### Tailscale i Dropbox

Još dva widgeta pojavljuju se na gornjoj traci tek kad instalirate odgovarajuću uslugu iz _Install > Service_, a oba rade više od izvještavanja o statusu. Pogledajte [komercijalne aplikacije i usluge](22-commercial-apps-services.md) za same usluge.

**Tailscale** panel povezuje i odspaja vaš tailnet (privatnu mrežu koju Tailscale stvara od vaših strojeva), prebacuje između računa i bira exit node, stroj kroz koji vaš internetski promet izlazi (i vaši vlastiti strojevi i Mullvad regije pojavljuju se na tom popisu).

Također pregledava vaše strojeve. S jednim odabranim, `s` mu šalje datoteke preko Taildropa, Tailscaleova prijenosa datoteka, što je najbrži način da premjestite datoteku na svoj telefon ili drugo prijenosno računalo. `c` kopira IP stroja, `n` njegovo ime, a `d` njegovo puno DNS ime. Na svakom retku stroja postoji i gumb za slanje, ako radije klikate. Isto iz terminala je `omarchy tailscale send <machine> [file...]`. Pogledajte [umrežavanje](36-networking.md) za više.

**Dropbox** panel upravlja prijavom, pokazuje koliko ste prostora za pohranu iskoristili i navodi nedavno sinkronizirane datoteke.

Uklanjanje bilo koje usluge vraća njezin widget s gornje trake.

## Zvuk i Bluetooth

Dva panela pokrivaju sve o tome što čujete i što vas čuje: Zvuk na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba se također otvaraju s njihovih ikona u gornjoj traci.

### Povezivanje Bluetooth slušalica, zvučnika, miševa i tipkovnica

1. Stavite uređaj u način uparivanja. To je obično dugi pritisak na njegov gumb za napajanje ili Bluetooth dok lampica ne počne treperiti.
2. Otvorite Bluetooth panel sa `Super + Ctrl + B`. Skenira čim se otvori. Ako je Bluetooth isključen, prvo ga uključite u panelu.
3. Pronađite uređaj pod _AVAILABLE_ i pritisnite _Pair_.

To je to. Uređaj se pomiče gore u _CONNECTED_ i od tada se sam ponovno povezuje kad je uključen u blizini. Dok je odsutan, ostaje u panelu pod _PAIRED_, gdje ga možete ručno _Connect_, _Disconnect_ ili _Forget_ da počnete ispočetka.

Ako zvuk i dalje izlazi iz prijenosnog računala nakon što se slušalice povežu, odaberite ih kao izlaz u panelu Zvuk.

### Biranje odakle zvuk izlazi i kamo ulazi

Panel Zvuk ima tri dijela:

- _OUTPUT_ ima glasnoću i svako mjesto kamo zvuk može ići: zvučnike prijenosnog računala, slušalice, monitor preko HDMI-ja, Bluetooth zvučnik. Kliknite jedno da sve pošaljete tamo, uključujući ono što se već reproducira. AirPods s poništavanjem buke ovdje također pokazuju svoju bateriju i tri načina slušanja: _Noiseless_ isključuje svijet, _Adaptive_ mu se prilagođava, a _Transparent_ ga propušta.
- _INPUT_ radi isto za mikrofone.
- _SOURCES_ navodi svaku aplikaciju koja trenutačno proizvodi zvuk s vlastitom glasnoćom, pa možete stišati jednu karticu preglednika ili igru bez diranja ostatka. Pojavljuje se samo dok se nešto reproducira.

Na tipkovnici tipke za glasnoću i stišavanje rade što biste očekivali, a `Alt` s pojačavanjem ili stišavanjem glasnoće pomiče se u finijim koracima. `Shift + Mute` skače na sljedeći izlaz, što je brzi način za prebacivanje između zvučnika i slušalica. Tipka za stišavanje mikrofona stišava mikrofon.

### Iz terminala

| Naredba | Što radi |
| --- | --- |
| `omarchy bluetooth status` | Je li Bluetooth uključen i što je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radio, zapamćen preko ponovnih pokretanja |
| `omarchy bluetooth scan` | Traženje uređaja u blizini |
| `omarchy bluetooth pair "AirPods Pro"` | Uparivanje, označivanje kao pouzdanog i povezivanje uređaja, po imenu ili adresi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kao gumbi na panelu |
| `omarchy audio output switch` | Prelazak na sljedeći izlaz |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnoća ili `+1` i `-1` za fine korake |
| `omarchy audio input mute` | Stišavanje ili ponovno uključivanje mikrofona |

Ako zvuk ili Bluetooth potpuno prestanu raditi, pogledajte [rješavanje problema](50-troubleshooting.md).

## Indikatori

Mala skupina u sredini je widget indikatora. To su glifovi statusa za načine koje ste uključili: ne ometaj, noćno svjetlo, [podsjetnik](13-reminders.md) u redu čekanja, aktivno snimanje zaslona i ostani budan, plus crvena upozorenja dok su uključeni sudo bez lozinke ili [prijava bez lozinke](49-security.md#passwordless-login). Svijetle kad je način aktivan i inače se drže podalje. Zadržite pokazivač tik uz njih, gdje bi sjedili neaktivni, i oni blijedo uđu prigušeni, pa možete kliknuti jedan da ga uključite bez poznavanja njegova prečaca. Klik na aktivni isključuje ga natrag. Još jedan je samo status: udaljena sesija svijetli crveno dok je netko povezan na ovaj stroj preko gliffa. Sami načini obrađeni su u [preklopnici](16-toggles-idle-screensaver.md).

Dok [Omarchy Dictation](15-text-extraction-dictation.md) sluša, mikrofon se pojavljuje u traci. Kliknite ga da zaustavite snimanje i zalijepite tekst.

Ako biste radije da su uvijek vidljivi, postavite `alwaysShow` na `true` na unosu `omarchy.indicators` u [datoteci konfiguracije](#the-config-file). A ako vam je stalo samo do nekih od njih, navedite one koje želite u `items`: `["Dnd", "Reminder", "NightLight"]`. Možete imati više od jednog widgeta indikatora, pa različiti dijelovi mogu pokazivati različite podskupove.

## Preuređivanje trake

Ne morate otvarati datoteku konfiguracije da pomaknete stvari. Radite to mišem:

- **Pomaknite traku.** Uhvatite prazan dio trake oko sredine i povucite ga prema drugom rubu zaslona i traka se pomiče tamo. Lijevo, desno, gore ili dolje sve radi, a svaki widget se prilagođava (okomite trake vraćaju se na kompaktne oblike samo s ikonama). Klik-i-držanje započinje isto povlačenje.
- **Promijenite njezinu pozadinu.** Dvostruko lijevo kliknite taj isti prazni prostor da kružite pozadinom trake od prozirne preko staklaste do neprozirne.
- **Pomaknite widget.** Povucite bilo koji widget da ga preuredite ili bacite u drugi dio. Ostali widgeti razmiču se da naprave mjesta gdje će sletjeti.

Sredina trake je kutija: što god je u njoj ostaje centrirano kao jedna skupina, a widgeti s bilo koje njezine strane vise s njezinih rubova. Dok povlačite widget, kutija se prikazuje kao obris ili kao crta preko trake kad je prazna, a možete ispustiti u nju ili pokraj nje. Kad bi ispuštanje sletjelo u kutiju, kutija raste da primi widget.

Widget koji želite u blizini, ali ne uvijek na vidiku, može ići u ladicu ladice za ladicu: povucite ga na ladicu i ladica se otvara da ga primi. Sjedi tamo nakon ikona aplikacija, pojavljuje se kad god se ladica pojavi i drži svoju ladicu otvorenom dok je njegov panel gore. Povucite ga natrag van na traku da ga vratite.

Ako biste radije birali iz izbornika, _Appearance > Menu Bar_ ima položaj, a _Background_ bira kako se traka crta: _Opaque_, _Glassy_ (prozirno, s onim iza sebe zamućenim) ili _Clear_.

Iste stvari imaju naredbe, što je ono što želite za postavku [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Da u potpunosti dodate ili uklonite widget, upotrijebite naredbe dodataka. `omarchy plugin list` ispisuje svaki widget koji shell poznaje s njegovim id-jem, a zatim:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Traka zadataka ili traka izbornika

Još tri widgeta ugrađena su i prema zadanim postavkama isključena, za traku koja radi kao ona na računalu s kojeg ste došli. Pokazuju se na traci uz vrh ili dno.

| Widget | Što je | Uključite ga |
| --- | --- | --- |
| Popis prozora | Prozori radnog prostora po ikoni i naslovu. Kliknite jedan da ga fokusirate ili da minimizirate onaj u kojem ste; srednji klik ga zatvara | `omarchy plugin enable omarchy.window-list` |
| Traka izbornika | Izbornici za aplikaciju u kojoj ste i njezine prozore te jedan za sustav kad Omarchy izbornik nije na traci | `omarchy plugin enable omarchy.menu-bar` |
| Naslov zaslona | Omarchy verzija i slobodna memorija | `omarchy plugin enable omarchy.screen-title` |

Popis prozora i traka izbornika također vraćaju minimizirane prozore. Bez ijednog od njih, dock koji je isključen izlazi dok je prozor minimiziran.

Omarchy izbornik može nositi riječ pokraj svog loga, kao što je Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrivanje trake

`Super + Shift + Space` isključuje traku i ponovno je uključuje. Paneli i prečaci i dalje rade, samo dobivate piksele natrag. Također je u izborniku pod _Appearance > Menu Bar > Hide_.

## Datoteka konfiguracije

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

Svaki widget je jedan unos u jednom od pet nizova rasporeda, a njegove postavke sjede umetnute na tom unosu. Nema zasebne datoteke postavki i nema podobjekta `config`. Satov `format`, `formatAlt` (na što desni klik kruži) i `verticalFormat` svi žive upravo tamo na `{ "id": "omarchy.clock" }`.

`center` je kutija u sredini trake: sve u njoj centrirano je na zaslonu kao jedna skupina. `centerBegin` i `centerEnd` vise s bilo koje strane kutije, što je način na koji sat ostaje točno u sredini čak i dok vrijeme i značka za ažuriranje dolaze i odlaze. Stavite više od jednog widgeta u `center` i centrirani su zajedno; ostavite ga praznim i `centerBegin` i `centerEnd` susreću se u sredini trake.

Jedno pravilo koje vrijedi usvojiti: **kad jednom imate vlastiti `shell.json`, on je taj koji se računa**. Dok ne prilagodite ništa, shell čita Omarchyjevu zadanu datoteku. Trenutka kad povučete widget, pokrenete `omarchy bar` ili sami uredite datoteku, vi ste njezin vlasnik. Omarchy ne spaja svoje zadane postavke u vašu datoteku, pa se novi zadani widgeti u budućim Omarchy izdanjima neće automatski pojaviti na vašoj traci. `omarchy bar defaults` vraća isporučeni raspored kad god želite čist početak.

Ista datoteka također drži vaša vremena mirovanja na najvišoj razini, izvan ključa `bar`. Pogledajte [mirovanje](16-toggles-idle-screensaver.md#idle).
