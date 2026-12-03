# Gornja traka

Traka uz gornji rub vašeg zaslona je Omarchy traka. Nije naknadno pričvršćena statusna traka, nego dio Omarchy ljuske, jednog dugotrajnog procesa Quickshell koji također crta izbornik, obavijesti, OSD skočne prozore i zaključani zaslon. Zato se savršeno tematski uklapa sa svime ostalim i zato se ploča otvara trenutno umjesto da pokreće novu aplikaciju.

To je ujedno i jedini dio radne površine koji je uvijek na zaslonu, pa vrijedi znati što svi ti mali glifovi rade.

## Što je na njoj prema zadanim postavkama

Traka ima tri dijela. S lijeve strane nalaze se logotip Omarchy (pokretač izbornika) i indikatori radnih prostora. U sredini dobivate indikatore statusa, sat, Elsewhen (svjetski sat), vrijeme i značku za ažuriranje Omarchyja. S desne strane: ladica sustava, raspored tipkovnice (kada je konfigurirano više od jednog rasporeda ili načina unosa), agenti, bluetooth, mreža, zvuk, zaslon i napajanje.

Nekoliko njih pojavljuje se samo kada imaju što reći. Raspored tipkovnice pojavljuje se samo ako ste konfigurirali više od jednog rasporeda ili načina unosa. Značka za ažuriranje pojavljuje se samo kada čeka ažuriranje Omarchyja.

## Klikanje uokolo

Gotovo svaki widget nešto radi na lijevi, desni i srednji klik, a nekoliko ih reagira na pomicanje. Ovo je dio koji ljudi propuštaju — desni i srednji gumb skrivaju mnogo dobrih stvari.

| Widget | Lijevo | Desno | Srednje / pomicanje |
| --- | --- | --- | --- |
| Menu | Izbornik Omarchy | Novi terminal | — |
| Workspaces | Fokusiraj taj radni prostor na ovom monitoru | — | Pomicanje: sljedeći/prethodni radni prostor |
| Clock | Skočni prozor kalendara | Kruži formatom oznake | Srednje: birač vremenske zone |
| World clock | Ploča svjetskog sata | Osvježi | Srednje: osvježi |
| Weather | Skočni prozor prognoze | Potpuna vremenska prognoza kao obavijest | Srednje: osvježi |
| Audio | Ploča za zvuk | Utišaj | Srednje: ploča · pomicanje: glasnoća |
| Microphone | Utišaj mikrofon | — | Srednje: ploča za zvuk · pomicanje: glasnoća ulaza |
| Network | Ploča za mrežu | — | — |
| Bluetooth | Ploča za Bluetooth | Uključi/isključi radio | — |
| Display | Ploča za zaslon | — | Pomicanje: svjetlina |
| Power | Ploča za napajanje | Uključi/isključi postotak baterije | — |
| Media | Reproduciraj/pauziraj | Skočni prozor s naslovnicom | Srednje: sljedeće · pomicanje: prethodno/sljedeće |
| Agents | Ploča za agente | Pokreni svog agenta | Srednje: osvježi potrošnju |
| Tray | Zadrži pokazivač za otkrivanje ladice | Desno na ševronu za upravljanje | — |
| Omarchy update | Pokreni ažuriranje | — | — |

Nije sve u toj tablici na vašoj traci iz kutije. Widget za medije (MPRIS trenutna reprodukcija, s pomičnom pjesmom i izvođačem) i widget za mikrofon ugrađeni su, ali isključeni prema zadanim postavkama — dodajte ih ako ih želite, kako je opisano u nastavku.

## Ploče

Klik na ikonu trake otvara ploču, pravi skočni prozor s klizačima, popisima i navigacijom tipkovnicom, a ne opis alata. Svaka ima i tipkovničku prečicu, pa nikada ne morate ciljati glif od 16 piksela:

| Hotkey | Panel |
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

Ploče nisu samo prikazi. Na njima zapravo obavljate stvari:

- **Audio** ima glavni klizač za glasnoću, birač izlaznog uređaja i mikser po aplikaciji, pa možete stišati tu jednu karticu preglednika bez diranja svega ostalog.
- **Network** traži Wi-Fi, prikazuje jačinu signala, povezuje se i omogućuje vam odabir davatelja DNS usluge.
- **Bluetooth** navodi vaše uređaje s povezivanjem/odspajanjem i razinama baterije.
- **Power** prikazuje statistiku baterije, grafikon razine baterije i vremena na napajanju u posljednja 24 sata (zadržite pokazivač iznad sata da vidite što je trošio) uz vaše vrijeme uključenog zaslona, ograničava punjenje radi očuvanja baterije, mijenja profile napajanja (pamti zaseban odabir za bateriju i AC) i ispisuje neke informacije o sustavu.
- **Display** nosi klizač za svjetlinu, veličinu teksta, unaprijed postavljene postavke skaliranja monitora i — kada imate više od jednog zaslona — kontrole po monitoru. Pogledajte [monitore](33-monitors.md) za detaljniju priču.
- **Clock** otvara mjesečnu mrežu s ISO brojevima tjedana i kretanjem po mjesecima.
- **World clock** čuva redak po gradu, s njegovim vremenom i kako mu prolazi dan. Pretraživanje pronalazi mjesta kao i vremenske zone, pa je Fort Lauderdale Fort Lauderdale, a ne New York. Ako redak na vrhu navodi pogrešan grad, kliknite ga i recite gdje ste; odaberite negdje u drugoj vremenskoj zoni i sistemski sat također se pomiče tamo, što je zgodno kada putujete. Zadržite pokazivač iznad grada i kliknite gumb osobe da kažete tko tamo živi — obična imena ili `@` GitHub korisnička imena da ponesete i njihova lica.

Svaka ploča prima i tipkovnicu kao i miš: strelice se pomiču, Return aktivira, Tab prelazi na susjednu ploču, a Escape zatvara.

`Super + Ctrl + 1-9` broji ploče slijeva nadesno u desnom dijelu, preskačući ladicu jer nema vlastitu ploču. Tako broj odgovara ikoni na koju biste pokazali.

### Tailscale i Dropbox

Još dva widgeta pojavljuju se na traci tek kada instalirate odgovarajuću uslugu iz **Install → Service**, a oba vrijedi poznavati jer rade više od izvještavanja o statusu.

Ploča **Tailscale** povezuje i odspaja tailnet, prebacuje između računa i odabire izlazni čvor (vaši vlastiti strojevi i regije Mullvad pojavljuju se na tom popisu). Također pregledava vaše strojeve — a kada je jedan odabran, `s` mu šalje datoteke preko Taildropa, što je najbrži način za premještanje datoteke na telefon ili drugo prijenosno računalo. `c` kopira IP stroja, `n` njegovo ime, a `d` njegovo puno DNS ime. Na svakom retku stroja postoji i gumb za slanje, ako radije klikate. Isto iz terminala je `omarchy tailscale send <machine> [file...]`.

Ploča **Dropbox** upravlja prijavom, prikazuje koliko ste pohrane iskoristili i navodi nedavno sinkronizirane datoteke.

Uklanjanje bilo koje usluge uklanja i njezin widget s trake.

## Indikatori

Mali skup u sredini je widget indikatora. To su glifovi statusa za načine koje ste uključili: ne ometaj, noćno svjetlo, [podsjetnik](09-reminders.md) na čekanju, aktivno snimanje zaslona i ostani budan, plus upozorenja dok je uključeno sudo bez lozinke ili je netko povezan na udaljenu sesiju. Svijetle kada je način aktivan i inače se ne miješaju — zadržite pokazivač tik uz njih, gdje bi sjedili neaktivni, da virite u te. Klik na indikator uključuje/isključuje taj način. Još jedan je samo status: udaljena sesija svijetli crveno dok je netko povezan na ovaj stroj putem gliffa.

Ako biste radije da su uvijek vidljivi, postavite `alwaysShow` na `true` na widgetu. A ako vas zanimaju samo neki od njih, navedite one koje želite u `items`: `["Dnd", "Reminder", "NightLight"]`. Možete imati više od jednog widgeta indikatora, pa različiti dijelovi mogu prikazivati različite podskupove.

## Preuređivanje trake

Traka se konfigurira sama. Ne morate otvarati konfiguracijsku datoteku da biste pomicali stvari.

Uhvatite prazan dio trake oko sredine i povucite ga prema drugom rubu zaslona i traka se tamo pomiče — lijevo, desno, gore ili dolje sve radi, a svaki widget se prilagođava (okomite trake vraćaju se na kompaktne oblike samo s ikonama). Klik i držanje pokreće isto povlačenje. Dvostrukim lijevim klikom na isti prazan prostor kružite pozadinom trake od prozirne do staklaste do neprozirne. I povucite bilo koji widget da ga preuredite ili bacite u drugi dio; ostali widgeti razmiču se da naprave mjesto gdje će sletjeti.

Sredina trake je kutija: što god je u njoj ostaje centrirano kao jedna grupa, a widgeti s obje strane vise s njezinih rubova. Dok povlačite widget, kutija se prikazuje kao obris ili crta preko trake kada je prazna, a možete ispustiti u nju ili uz nju. Kada bi ispuštanje završilo u kutiji, kutija raste da primi widget.

Widget koji želite u blizini, ali ne uvijek u vidokrugu, može ići u ladicu ladice: povucite ga na ladicu i ladica se otvara da ga primi. Sjedi tamo nakon ikona aplikacija, pojavljuje se kad god se pojavi ladica i drži ladicu otvorenom dok je njegova ploča gore. Povucite ga natrag na traku da ga vratite.

Ako radije birate iz izbornika, **Appearance → Menu Bar** ima položaj, a **Bar Background** bira kako se traka crta: **Opaque Bar**, **Glassy Bar** (prozirna, s onim što je iza nje zamućenim) ili **Clear Bar**.

Iste stvari imaju naredbe, što je ono što želite za postavku [dotfiles](31-dotfiles.md):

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

## Skrivanje trake

`Super + Shift + Space` isključuje traku i ponovno je uključuje bez ubijanja ljuske — ploče i tipkovničke prečice nastavljaju raditi, samo dobivate piksele natrag. Također je u izborniku pod **Appearance → Menu Bar → Hide Bar**.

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

Svaki widget je jedan unos u jednom od pet nizova izgleda, a njegove postavke sjede umetnute na tom unosu — nema zasebne datoteke postavki i nema podobjekta `config`. Satov `format`, `formatAlt` (na što desni klik kruži) i `verticalFormat` žive upravo tamo na `{ "id": "omarchy.clock" }`.

`center` je kutija u sredini trake: sve u njoj centrirano je na zaslonu kao jedna grupa. `centerBegin` i `centerEnd` vise s obje strane kutije, zbog čega sat ostaje točno u sredini čak i dok vrijeme i značka za ažuriranje dolaze i odlaze. Stavite više od jednog widgeta u `center` i centrirani su zajedno; ostavite ga praznim i `centerBegin` i `centerEnd` sastaju se u sredini trake.

Jedno pravilo koje vrijedi usvojiti: **kada jednom imate vlastiti `shell.json`, on je kanonski**. Dok ne prilagodite ništa, ljuska čita zadanu datoteku Omarchyja. U trenutku kada povučete widget, pokrenete `omarchy bar` ili sami uredite datoteku, vi ste vlasnik — nema dubokog spajanja, pa se novi zadani widgeti u budućim izdanjima Omarchyja neće automatski pojaviti na vašoj traci. `omarchy bar defaults` vraća isporučeni izgled kad god želite čist početak.

Ista datoteka također drži vaša vremena mirovanja na najvišoj razini, izvan ključa `bar`: `idle.screensaver` i `idle.lock`, oba u sekundama od kada ste postali neaktivni. Tako zadani čuvar zaslona počinje nakon 150 sekundi, a zaključavanje nakon 300.
