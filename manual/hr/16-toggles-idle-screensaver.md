# Prekidači, mirovanje i čuvar zaslona

Mnogo toga što iz dana u dan mijenjate zapravo i nije postavka. To je način rada koji uključite na sat vremena pa ga opet isključite: noćno svjetlo dok radite do kasno, ne ometaj dok održavate prezentaciju, ostanite budni dok nešto gledate. Omarchy ih naziva prekidačima i svi rade na isti način: prečac, stavka u izborniku i naredba, svi pogađaju isti prekidač.

Ovo poglavlje pokriva i što se događa kad se odmaknete: čuvara zaslona, zaključavanje u mirovanju i zaključani zaslon.

### Izbornik prekidača

`Super + Ctrl + O` izravno otvara _Trigger > Toggle_, a do tamo možete doći i iz izbornika Omarchy (`Super + Space`). Prekidači za izgled radne površine nalaze se odmah pokraj njega, pod _Appearance_.

Iz terminala su isti prekidači `omarchy toggle <thing>`. Pokrenite sam `omarchy toggle` da biste vidjeli cijelu skupinu.

| Prekidač | Prečac | Naredba |
| ------ | ------ | ------- |
| Noćno svjetlo | — | `omarchy toggle nightlight` |
| Utišavanje obavijesti | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Ostanite budni (bez zaključavanja u mirovanju) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Prikupljanje podataka o rušenju | — | `omarchy toggle crash-capture` |
| Čuvar zaslona | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) sinkronizacija teme | — | `omarchy toggle theme sync` |
| Gornja traka | `Super + Shift + Space` | `omarchy toggle bar` |
| Radna površina preko cijelog zaslona (bez trake, bez razmaka) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacije, zamućenje i sjene | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` tipka | `omarchy device touchpad` |
| Zaslon osjetljiv na dodir | — | `omarchy device touchscreen` |
| Obustava | — | `omarchy toggle suspend` |
| Hibridni GPU | — | `omarchy device gpu hybrid` |

Prekidači za touchpad, zaslon osjetljiv na dodir i hibridni GPU nalaze se pod _Trigger > Hardware_ (`Super + Ctrl + H`), a ne pod Toggle, jer se pojavljuju samo kad doista imate taj hardver. Touchpad ili zaslon osjetljiv na dodir koji isključite ostaje isključen i nakon ponovnog pokretanja.

_Appearance_ sadrži gornju traku (pod _Menu Bar_) i animacije, plus nekoliko stvari koje nisu naredbe `omarchy toggle`, ali se ponašaju jednako: postotak baterije na gornjoj traci, zadani raspored radnog prostora i, pod _Windows_, razmake između prozora (`Super + Shift + Backspace`) i kvadratni omjer za 1 prozor (`Super + Ctrl + Backspace`).

Kad radna površina nema GPU kojim bi crtala i mora crtati pomoću CPU-a, kao na Macovima čiji GPU još nije podržan, u većini virtualnih strojeva ili kad se grafički upravljački program ne uspije učitati, Omarchy za tu sesiju isključuje animacije, zamućenje i sjene i o tome vas jednom obavijesti. _Appearance > Animations On_ vraća ih natrag, a Omarchy to pamti i za kasnije sesije.

Da biste prekidač provjerili iz skripte, upotrijebite `omarchy toggle enabled`, koji odgovara svojim izlaznim kodom:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Većina prekidača je datoteka zastavice pod `~/.local/state/omarchy/toggles/`. Zastavice su nazvane prema isključenom stanju (`screensaver-off`, `suspend-off`, `bar-off`), pa njihova prisutnost znači da je značajka onemogućena.

### Pokazatelji na gornjoj traci

Kad je neki način rada uključen, dobijete mali glif na sredini gornje trake pokraj sata. Kliknite ga da biste način rada ponovno isključili. Pogledajte [pokazatelji](09-the-top-bar.md#indicators) za značenje svakoga od njih i kako da uvijek budu vidljivi.

### Noćno svjetlo

Noćno svjetlo zagrijava zaslon na 4000K, a ponovnim uključivanjem prekidača vraća ga na 6500K. Prebacite ga iz izbornika prekidača (`Super + Ctrl + O`) ili naredbom `omarchy toggle nightlight`. Pokreće ga program pod nazivom hyprsunset, koji će prekidač pokrenuti za vas ako već nije pokrenut.

Prema zadanim postavkama, zaslon ostaje netaknut dok ne zatražite toplinu. Ako biste radije da se mijenja prema satu, otvorite _Setup > Config > Hyprsunset_ i profil zamijenite vremenskim profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Zatim pokrenite hyprsunset pri prijavi dodavanjem `o.launch_on_start("hyprsunset")` u `~/.config/hypr/autostart.lua`. Par 4000K/6500K koji prekidač koristi fiksan je, pa je _Setup > Config > Hyprsunset_ ujedno i mjesto na koje idete ako želite drugu temperaturu.

### Ne ometaj

`Super + Ctrl + Alt + ,` utišava obavijesti, a pokazatelj prekriženog zvona nalazi se na gornjoj traci dok je uključen. Ništa se ne gubi: utišane obavijesti zadržavaju se, a `Super + Shift + Alt + ,` zadnjih nekoliko vraća na zaslon. Pogledajte [utišavanje obavijesti](12-notices.md#silencing-notifications) za ono što i dalje prolazi.

### Mirovanje

Kad prestanete koristiti računalo, čuvar zaslona pokreće se nakon dvije i pol minute, a zaslon se zaključava nakon pet. Vremena su blok `idle` najviše razine u `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Oba su broja sekunde koje se broje od trenutka kad ste prešli u mirovanje, a ne jedan od drugoga. Dakle, sa zadanim postavkama zaključani zaslon preuzima nakon pet minuta, bez obzira na to je li čuvar zaslona radio ili nije. Spremite datoteku i ljuska će odmah preuzeti nova vremena.

Ako odbacite čuvara zaslona prije roka za zaključavanje, to se računa kao aktivnost i zaključavanje na čekanju otkazuje se. Neće vas zaključati samo zato što ste bacili pogled na svoje računalo.

Da biste u potpunosti zaustavili zaključavanje u mirovanju, `Super + Ctrl + I` (ili `omarchy toggle idle`) uključuje ostajanje budnim, a pokazatelj šalice kave pojavljuje se na gornjoj traci. Taj pritisnite prije duge prezentacije ili gradnje koju želite pratiti. Pritisnite ga ponovno da biste se vratili na normalno. `omarchy toggle idle status` ispisuje trenutačno stanje kao JSON ako vam treba iz skripte.

Ovdje je riječ o zaključavanju i čuvaru zaslona, a ne o napajanju. Obustava i hibernacija imaju vlastito postavljanje u [spavanje sustava](37-system-sleep.md).

### Čuvar zaslona

Omarchyjev čuvar zaslona je ASCII umjetnost koja prolazi kroz nasumične tekstualne efekte, po jedan primjerak po monitoru. Bilo koja tipka, klik, pomicanje kotačićem ili pokret miša zatvara ga.

Možete ga pokrenuti na zahtjev iz _System > Screensaver_ (`Super + Esc` otvara izbornik System), što ga prisilno pokreće čak i ako ste isključili čuvara zaslona u mirovanju. Prema zadanim postavkama nema vlastiti prečac.

`omarchy toggle screensaver` isključuje onoga u mirovanju, ako biste radije išli izravno s posla na zaključano.

Logotip koji crta vaš je da ga promijenite, pod _Appearance > Branding > Screensaver_. Prenesite png ili svg i Omarchy će ga pretvoriti u ASCII. Pogledajte [brendiranje](42-branding.md).

### Zaključani zaslon

`Super + Ctrl + L` zaključava računalo. Time se pokreće zaključani zaslon iz ljuske Omarchy, gasi zaslon, vaš raspored tipkovnice vraća na prvi kako lozinku ne biste upisivali u pogrešnoj abecedi i, ako ga imate pokrenutog, usput zaključava 1Password.

Zaključani zaslon prihvaća lozinku, a prihvatit će i otisak prsta kad ga postavite. To i drugi načini provjere autentičnosti obrađeni su u [hardverska provjera autentičnosti](38-hardware-authentication.md).
