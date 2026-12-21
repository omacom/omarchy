# Gornja traka

Traka duž vrha zaslona je gornja traka. Pokazuje vaše radne prostore, sat i stanje zvuka, mreže, baterije i ostaloga, a svaka ikona na njoj otvara ploču u kojoj te stvari mijenjate. To je jedini dio radne površine koji je uvijek na zaslonu, pa se isplati znati što svi ti mali glifovi rade.

Gornja traka dio je Omarchy ljuske, jedinog programa koji crta i izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaključani zaslon. Zato se savršeno tematski uklapa u sve ostalo i zato se ploča otvara odmah, umjesto da se pokreće nova aplikacija.

## Što se na njoj nalazi prema zadanim postavkama

Gornja traka ima tri odjeljka:

- **Lijevo:** logotip Omarchy (koji otvara izbornik Omarchy) i pokazatelji radnih prostora.
- **Sredina:** [indikatori](#indicators) stanja, sat, Elsewhen (svjetski sat), vrijeme i značka ažuriranja Omarchy.
- **Desno:** ladica sustava (ikone pokrenutih aplikacija), raspored tipkovnice, agenti, bluetooth, zvuk, mreža, zaslon i napajanje.

![Lijeva strana gornje trake: logotip Omarchy i brojevi radnih prostora](images/top-bar-left.webp)
![Sredina gornje trake: indikatori stanja, sat, svjetski sat i vrijeme](images/top-bar-center.webp)

![Desna strana gornje trake: ladica, zatim agenti, bluetooth, zvuk, zaslon, mreža i napajanje](images/top-bar-right.webp)

Nekoliko njih pojavljuje se samo kada ima što reći:

- Raspored tipkovnice pojavljuje se samo ako ste konfigurirali više od jednog rasporeda ili načina unosa.
- Značka ažuriranja pojavljuje se samo kada čeka ažuriranje Omarchy.
- Widget kamere pojavljuje se s desne strane dok se vaša web-kamera koristi, s gamom, kontrastom i zasićenjem za njezinu sliku.
- Widget za Shure MV7+ pojavljuje se s desne strane dok je taj mikrofon priključen.

## Klikanje uokolo

Gotovo svaki widget nešto radi na lijevi, desni i srednji klik, a nekoliko ih reagira na listanje. To je dio koji ljudima promiče: desna i srednja tipka ondje su gdje se skriva velik dio dobrih stvari.

| Widget | Lijevo | Desno | Srednje / listanje |
| --- | --- | --- | --- |
| Izbornik | Izbornik Omarchy | Novi terminal | — |
| Radni prostori | Usredotoči taj radni prostor na ovom monitoru | — | Listanje: sljedeći/prethodni radni prostor |
| Sat | Skočni kalendar | Kružna izmjena formata oznake | Srednje: birač vremenske zone |
| Svjetski sat | Ploča svjetskog sata | Osvježi | Srednje: osvježi |
| Vrijeme | Skočna prognoza | Cjelovito vrijeme kao obavijest | Srednje: osvježi |
| Zvuk | Ploča zvuka | Utišaj | Srednje: ploča · listanje: glasnoća |
| Mikrofon | Utišaj mikrofon | — | Srednje: ploča zvuka · listanje: glasnoća ulaza |
| Mreža | Ploča mreže | — | — |
| Bluetooth | Ploča Bluetooth | Uključi/isključi radio | — |
| Zaslon | Ploča zaslona | — | Listanje: svjetlina |
| Napajanje | Ploča napajanja | Uključi/isključi postotak baterije | — |
| Mediji | Reproduciraj/pauziraj | Skočni prozor slike omota | Srednje: sljedeće · listanje: prethodno/sljedeće |
| Agenti | Ploča agenata | Pokreni svog agenta | Srednje: osvježi potrošnju |
| Ladica | Zadržavanje pokazivača otkriva ladicu | Desni klik na ševron za upravljanje | — |
| Ažuriranje Omarchy | Pokreni ažuriranje | — | — |

Nije sve iz te tablice na vašoj gornjoj traci odmah po instalaciji. Widget medija (što se trenutačno reproducira, s listajućom pjesmom i izvođačem) i widget mikrofona ugrađeni su, ali su prema zadanim postavkama isključeni. Dodajte ih ako ih želite, kako je opisano pod [preuređivanje trake](#rearranging-the-bar).

## Ploče

Klik na ikonu na gornjoj traci otvara ploču, što je pravi skočni prozor s klizačima, popisima i navigacijom tipkovnicom, a ne opis alata. Svaka ima i prečac, pa nikada ne morate ciljati glif od 16 piksela:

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
| `Super + Ctrl + 1-9` | Uključi/isključi n-tu ploču u desnom odjeljku |

Ploče nisu samo prikazi očitanja. Na njima zapravo radite stvar:

- **Zvuk** ima glavni klizač glasnoće, birač izlaznog uređaja i mikser za svaku aplikaciju, pa možete stišati onu jednu karticu preglednika, a da ne dirate sve ostalo.
- **Mreža** traži Wi-Fi, pokazuje jačinu signala, povezuje se i dopušta vam da odaberete pružatelja DNS.
- **Bluetooth** navodi vaše uređaje s povezivanjem/odspajanjem i razinama baterije. Uparivanje novog uređaja opisano je pod [zvuk i Bluetooth](#sound-and-bluetooth).
- **Napajanje** pokazuje napunjenost, veličinu i zdravlje baterije te koliko je baterije potrošilo posljednje spavanje. Prikazuje grafikon razine baterije u posljednja 24 sata i vremena na napajanju (zadržite pokazivač iznad sata da biste vidjeli što je potrošio) zajedno s vremenom uključenog zaslona. Također ograničava punjenje da bi poštedjelo bateriju (s jednokratnim dopunjavanjem do 100 % za putovanja) i prebacuje profile napajanja (pamti zaseban odabir za bateriju i AC).
- **Zaslon** pokazuje jedan zaslon u jednom trenutku, s njegovom svjetlinom, veličinom teksta, skalom, razlučivošću i stopom osvježavanja. S više zaslona karta ispod pokazuje ih sve u njihovim relativnim veličinama: povucite jedan uz drugi da biste ih rasporedili, kliknite jedan desnom tipkom da biste ga zakrenuli ili prebacite cijelu postavku između Proširi i Zrcali. Više pogledajte u [monitori](34-monitors.md).
- **Sat** otvara mjesečnu mrežu s brojevima tjedana ISO i pomicanjem po mjesecima.
- **Svjetski sat** drži redak za svaki grad, s njegovim vremenom i time kako mu prolazi dan. Pretraživanje pronalazi i gradove, a ne samo vremenske zone, pa je Fort Lauderdale Fort Lauderdale, a ne New York. Ako redak na vrhu navodi pogrešan grad, kliknite ga i recite gdje se nalazite. Odaberite mjesto u drugoj vremenskoj zoni i sistemski sat također se pomiče onamo, što je zgodno kad putujete. Zadržite pokazivač iznad grada i kliknite gumb s osobom da biste rekli tko ondje živi: obična imena ili `@` GitHub korisnička imena, da sa sobom povučete i njihova lica.

Svaka ploča prihvaća i tipkovnicu, a ne samo miš: strelice se pomiču, `Return` aktivira, `Tab` prelazi na susjednu ploču, a `Esc` zatvara.

`Super + Ctrl + 1-9` broji ploče slijeva nadesno u desnom odjeljku, preskačući ladicu jer nema vlastitu ploču. Tako broj odgovara ikoni na koju biste pokazali.

### Tailscale i Dropbox

Još dva widgeta pojavljuju se na gornjoj traci tek kada iz _Install > Service_ instalirate odgovarajuću uslugu, a oba rade više od samog izvještavanja o stanju. Same usluge pogledajte u [komercijalne aplikacije i usluge](22-commercial-apps-services.md).

Ploča **Tailscale** povezuje i odspaja vaš tailnet (privatnu mrežu koju Tailscale čini od vaših strojeva), prebacuje između računa i odabire izlazni čvor, stroj kroz koji vaš internetski promet izlazi (vaši vlastiti strojevi i regije Mullvad pojavljuju se na tom popisu).

Također pregledava vaše strojeve. Kada je jedan odabran, `s` mu šalje datoteke preko Taildrop, prijenosa datoteka Tailscale, što je najbrži način da datoteku premjestite na telefon ili drugo prijenosno računalo. `c` kopira IP stroja, `n` njegovo ime, a `d` njegovo puno ime DNS. Na svakom retku stroja nalazi se i gumb za slanje, ako radije klikate. Isto iz terminala glasi `omarchy tailscale send <machine> [file...]`. Više pogledajte u [umrežavanje](36-networking.md).

Ploča **Dropbox** obavlja prijavu, pokazuje koliko ste prostora za pohranu iskoristili i navodi nedavno sinkronizirane datoteke.

Uklanjanje bilo koje usluge uklanja i njezin widget s gornje trake.

## Zvuk i Bluetooth

Dvije ploče pokrivaju sve o tome što čujete i što čuje vas: Zvuk na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Obje se otvaraju i sa svojih ikona na gornjoj traci.

### Povezivanje Bluetooth slušalica, zvučnika, miševa i tipkovnica

1. Stavite uređaj u način uparivanja. To je obično dugi pritisak na njegovu tipku za uključivanje ili Bluetooth dok svjetlo ne zatreperi.
2. Otvorite ploču Bluetooth s `Super + Ctrl + B`. Čim se otvori, započinje pretraživanje. Ako je Bluetooth isključen, prvo ga uključite na ploči.
3. Pronađite uređaj pod _DOSTUPNO_ i pritisnite _Upari_.

To je to. Uređaj se pomiče gore u _POVEZANO_ i od tada se sam ponovno povezuje kada je uključen u blizini. Dok je odsutan, ostaje na ploči pod _UPARENO_, gdje ga možete ručno _Poveži_, _Odspoji_ ili _Zaboravi_ da biste počeli iznova.

Ako zvuk nakon povezivanja slušalica i dalje izlazi iz prijenosnog računala, odaberite ih kao izlaz na ploči Zvuk.

### Odabir odakle zvuk izlazi i kamo ulazi

Ploča Zvuk ima tri dijela:

- _IZLAZ_ ima glasnoću i svako mjesto kamo zvuk može otići: zvučnike prijenosnog računala, slušalice, monitor preko HDMI, zvučnik Bluetooth. Kliknite jedno da biste sve poslali onamo, uključujući ono što se već reproducira.
- _ULAZ_ radi isto za mikrofone.
- _IZVORI_ navodi svaku aplikaciju koja upravo stvara zvuk, svaku s vlastitom glasnoćom, pa možete stišati jednu karticu preglednika ili igru, a da ne dirate ostalo. Pojavljuje se samo dok se nešto reproducira.

Na tipkovnici tipke za glasnoću i utišavanje rade što biste očekivali, a `Alt` s pojačavanjem ili stišavanjem glasnoće pomiče se u finijim koracima. `Shift + Mute` skače na sljedeći izlaz, što je brz način za prebacivanje između zvučnika i slušalica. Tipka za utišavanje mikrofona utišava mikrofon.

### Iz terminala

| Naredba | Što radi |
| --- | --- |
| `omarchy bluetooth status` | Je li Bluetooth uključen i što je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapamćen preko ponovnih pokretanja |
| `omarchy bluetooth scan` | Traži uređaje u blizini |
| `omarchy bluetooth pair "AirPods Pro"` | Uparuje, vjeruje i povezuje uređaj, prema imenu ili adresi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto što i gumbi na ploči |
| `omarchy audio output switch` | Skače na sljedeći izlaz |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnoća, ili `+1` i `-1` za fine korake |
| `omarchy audio input mute` | Utišava ili ponovno uključuje mikrofon |

Ako zvuk ili Bluetooth u potpunosti prestanu raditi, pogledajte [rješavanje problema](50-troubleshooting.md).

## Indikatori

Mala skupina u sredini je widget indikatora. To su glifovi stanja za načine koje ste uključili: ne ometaj, noćno svjetlo, [podsjetnik](13-reminders.md) na čekanju, aktivno snimanje zaslona i ostani budan, plus crvena upozorenja dok je uključeno sudo bez lozinke ili [prijava bez lozinke](49-security.md#passwordless-login). Svijetle kada je način aktivan, a inače se drže po strani. Zadržite pokazivač tik uz njih, ondje gdje bi sjedili neaktivni, i oni će blijedo zasvijetliti prigušeno, pa jedan možete kliknuti da biste ga uključili, a da ne znate njegov prečac. Klik na aktivni isključuje ga. Još je jedan samo za status: udaljena sesija svijetli crveno dok je netko povezan s ovim strojem putem gliff. Sami načini opisani su u [prekidači](16-toggles-idle-screensaver.md).

Ako biste radije da su uvijek vidljivi, postavite `alwaysShow` na `true` na unosu `omarchy.indicators` u [konfiguracijska datoteka](#the-config-file). A ako vam je stalo samo do nekih od njih, navedite one koje želite u `items`: `["Dnd", "Reminder", "NightLight"]`. Možete imati više od jednog widgeta indikatora, pa različiti odjeljci mogu pokazivati različite podskupove.

## Preuređivanje trake

Ne morate otvarati konfiguracijsku datoteku da biste premještali stvari. Radite to mišem:

- **Premjestite traku.** Uhvatite prazan dio trake oko sredine i povucite ga prema drugom rubu zaslona i traka se pomiče onamo. Lijevo, desno, gore ili dolje — sve radi, a svaki se widget prilagođava (okomite trake vraćaju se na kompaktne oblike samo s ikonama). Klik i držanje započinje isto povlačenje.
- **Promijenite njezinu pozadinu.** Dvostruko kliknite lijevom tipkom na isti prazan prostor da biste kružno mijenjali pozadinu trake od prozirne preko staklaste do neprozirne.
- **Premjestite widget.** Povucite bilo koji widget da biste mu promijenili redoslijed ili ga bacite u drugi odjeljak. Ostali widgeti razmiču se da bi napravili mjesta ondje gdje će sletjeti.

Sredina trake je kutija: što god je u njoj, ostaje centrirano kao jedna skupina, a widgeti s bilo koje njezine strane vise s njezinih rubova. Dok povlačite widget, kutija se pokazuje kao obris, ili kao crta preko trake kada je prazna, a možete ispustiti u nju ili pokraj nje. Kada bi ispuštanje završilo u kutiji, kutija raste da bi primila widget.

Widget koji želite imati pri ruci, ali ne uvijek na vidiku, može ići u ladicu ladice sustava: povucite ga na ladicu i ladica se otvara da bi ga primila. Ondje sjedi nakon ikona aplikacija, pojavljuje se kad god se ladica pojavi i drži svoju ladicu otvorenom dok je njegova ploča gore. Povucite ga natrag na traku da biste ga vratili.

Ako radije birate iz izbornika, _Izgled > Traka izbornika_ ima položaj, a _Pozadina trake_ bira kako se traka crta: _Neprozirna traka_, _Staklasta traka_ (prozirna, s onim što je iza nje zamućeno) ili _Prozirna traka_.

Iste stvari imaju naredbe, a to je ono što želite za postavku [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Da biste widget u cijelosti dodali ili uklonili, upotrijebite naredbe za dodatke. `omarchy plugin list` ispisuje svaki widget koji ljuska poznaje, zajedno s njegovim id, a zatim:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Skrivanje trake

`Super + Shift + Space` isključuje traku i ponovno je uključuje. Ploče i prečaci i dalje rade, samo dobivate piksele natrag. Nalazi se i u izborniku pod _Izgled > Traka izbornika > Sakrij traku_.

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

Svaki widget jedan je unos u jednom od pet nizova rasporeda, a njegove postavke sjede izravno na tom unosu. Ne postoji zasebna datoteka postavki i ne postoji podobjekt `config`. `format`, `formatAlt` (ono na što desni klik kružno prelazi) i `verticalFormat` sata žive upravo ondje, na `{ "id": "omarchy.clock" }`.

`center` je kutija u sredini trake: sve u njoj centrirano je na zaslonu kao jedna skupina. `centerBegin` i `centerEnd` vise s bilo koje strane kutije, što je način na koji sat ostaje točno u sredini čak i dok vrijeme i značka ažuriranja dolaze i odlaze. Stavite više od jednog widgeta u `center` i bit će centrirani zajedno; ostavite ga praznim i `centerBegin` i `centerEnd` sastaju se u sredini trake.

Jedno pravilo koje se isplati usvojiti: **čim imate vlastiti `shell.json`, on je taj koji se računa**. Dok ne prilagodite ništa, ljuska čita zadanu datoteku Omarchy. Onog trenutka kada povučete widget, pokrenete `omarchy bar` ili sami uredite datoteku, ona je vaša. Omarchy ne spaja svoje zadane postavke u vašu datoteku, pa se novi zadani widgeti u budućim izdanjima Omarchy neće automatski pojaviti na vašoj traci. `omarchy bar defaults` vraća isporučeni raspored kad god želite čist početak.

Ista datoteka na najvišoj razini, izvan ključa `bar`, drži i vaša vremena mirovanja. Pogledajte [mirovanje](16-toggles-idle-screensaver.md#idle).
