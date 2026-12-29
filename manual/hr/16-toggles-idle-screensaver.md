# Prekidači, mirovanje i čuvar zaslona

Mnogo toga što mijenjaš iz dana u dan zapravo nije postavka. To je način rada koji uključiš na sat vremena i zatim opet isključiš: noćno svjetlo dok radiš do kasno, ne ometaj dok prezentiraš, ostani budan dok nešto gledaš. Omarchy ih naziva prekidačima i svi rade na isti način: prečac, stavka u izborniku i naredba, svi pogađaju isti prekidač.

Ovo poglavlje pokriva i što se događa kad se odmakneš: čuvar zaslona, zaključavanje u mirovanju i zaslon za zaključavanje.

### Izbornik prekidača

`Super + Ctrl + O` izravno otvara _Okidač > Prekidač_, ili tamo možeš doći iz Omarchy izbornika (`Super + Space`). Prekidači za izgled radne površine nalaze se pokraj njega, pod _Izgled_.

Iz terminala su isti prekidači `omarchy toggle <thing>`. Pokreni sam `omarchy toggle` da vidiš cijelu skupinu.

| Prekidač | Prečac | Naredba |
| ------ | ------ | ------- |
| Noćno svjetlo | — | `omarchy toggle nightlight` |
| Utišaj obavijesti | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Ostani budan (bez zaključavanja u mirovanju) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Snimanje rušenja | — | `omarchy toggle crash-capture` |
| Čuvar zaslona | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) sinkronizacija teme | — | `omarchy toggle theme sync` |
| Gornja traka | `Super + Shift + Space` | `omarchy toggle bar` |
| Radna površina preko cijelog zaslona (bez trake, bez razmaka) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacije, zamućenje i sjene | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` tipka | `omarchy device touchpad` |
| Zaslon osjetljiv na dodir | — | `omarchy device touchscreen` |
| Suspenzija | — | `omarchy toggle suspend` |
| Hibridni GPU | — | `omarchy device gpu hybrid` |

Prekidači za touchpad, zaslon osjetljiv na dodir i hibridni GPU nalaze se pod _Okidač > Hardver_ (`Super + Ctrl + H`), a ne pod Prekidač, jer se pojavljuju samo kad doista imaš taj hardver. Touchpad ili zaslon osjetljiv na dodir koji isključiš ostaje isključen i nakon ponovnog pokretanja.

_Izgled_ sadrži gornju traku (pod _Traka izbornika_) i animacije, plus nekoliko stvari koje nisu naredbe `omarchy toggle`, ali se ponašaju isto: postotak baterije u gornjoj traci, zadani raspored radnog prostora i, pod _Prozori_, razmake među prozorima (`Super + Shift + Backspace`) i kvadratni omjer za 1 prozor (`Super + Ctrl + Backspace`).

Kad radna površina nema GPU kojim bi crtala i mora crtati pomoću CPU-a, kao na Macovima čiji GPU još nije podržan, u većini virtualnih strojeva ili kad se grafički upravljački program ne uspije učitati, Omarchy za tu sesiju isključuje animacije, zamućenje i sjene i jednom te o tome obavijesti obaviješću. _Izgled > Animacije uključene_ vraća ih natrag, a Omarchy to pamti i za kasnije sesije.

Da bi prekidač provjerio iz skripte, upotrijebi `omarchy toggle enabled`, koji odgovara svojim izlaznim kodom:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Većina prekidača je datoteka zastavice pod `~/.local/state/omarchy/toggles/`. Zastavice su nazvane po isključenom stanju (`screensaver-off`, `suspend-off`, `bar-off`), pa njihova prisutnost znači da je značajka onemogućena.

### Indikatori u gornjoj traci

Kad je neki način rada uključen, dobiješ mali glif u sredini gornje trake pokraj sata. Klikni ga da bi način rada opet isključio. Pogledaj [indikatore](09-the-top-bar.md#indicators) za značenje svakog od njih i kako da uvijek ostanu vidljivi.

### Noćno svjetlo

Noćno svjetlo zagrijava zaslon na 4000K, a ponovno prebacivanje vraća ga na 6500K. Prebaci ga iz izbornika prekidača (`Super + Ctrl + O`) ili s `omarchy toggle nightlight`. Pokreće ga program nazvan hyprsunset, koji prekidač pokreće za tebe ako već ne radi.

Prema zadanim postavkama zaslon ostaje nepromijenjen dok ne zatražiš toplinu. Ako želiš da se mijenja prema satu, otvori _Postavljanje > Konfiguracija > Hyprsunset_ i zamijeni profil vremenskim profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Zatim pokreni hyprsunset pri prijavi dodavanjem `o.launch_on_start("hyprsunset")` u `~/.config/hypr/autostart.lua`. Par 4000K/6500K koji prekidač upotrebljava fiksan je, pa je _Postavljanje > Konfiguracija > Hyprsunset_ i mjesto kamo ideš ako želiš drugu temperaturu.

### Ne ometaj

`Super + Ctrl + Alt + ,` utišava obavijesti, a indikator prekriženog zvona sjedi u gornjoj traci dok je uključen. Ništa se ne gubi: utišane obavijesti zadržavaju se, a `Super + Shift + Alt + ,` posljednjih nekoliko vraća na zaslon. Pogledaj [utišavanje obavijesti](12-notices.md#silencing-notifications) za ono što i dalje prolazi.

### Mirovanje

Kad prestaneš upotrebljavati stroj, čuvar zaslona pokreće se nakon dvije i pol minute, a zaslon se zaključava nakon pet. Vremena su blok `idle` na najvišoj razini u `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Oba su broja sekunde koje se broje od trenutka kad si otišao u mirovanje, a ne jedan od drugoga. Dakle uz zadane postavke zaslon za zaključavanje preuzima nakon pet minuta, bez obzira na to je li čuvar zaslona radio. Spremi datoteku i ljuska odmah preuzima nova vremena.

Ako odbaciš čuvar zaslona prije roka za zaključavanje, to se računa kao aktivnost i zaključavanje na čekanju se otkazuje. Ne zaključava te zato što si bacio pogled na stroj.

Da bi u potpunosti zaustavio zaključavanje u mirovanju, `Super + Ctrl + I` (ili `omarchy toggle idle`) uključuje način ostani budan, a indikator šalice kave pojavljuje se u gornjoj traci. To je onaj koji trebaš pritisnuti prije duge prezentacije ili builda koji želiš gledati. Pritisni ga opet da se vratiš na normalno. `omarchy toggle idle status` ispisuje trenutačno stanje kao JSON ako ti treba iz skripte.

Ovdje je riječ o zaključavanju i čuvaru zaslona, a ne o napajanju. Suspenzija i hibernacija imaju vlastito postavljanje u [spavanju sustava](37-system-sleep.md).

### Čuvar zaslona

Omarchyjev čuvar zaslona je ASCII umjetnost koja prolazi kroz nasumične tekstualne efekte, po jedan primjerak po monitoru. Bilo koja tipka, klik, pomicanje ili pokret miša zatvara ga.

Možeš ga pokrenuti na zahtjev iz _Sustav > Čuvar zaslona_ (`Super + Esc` otvara izbornik Sustav), što ga prisilno pokreće čak i ako si isključio čuvara zaslona u mirovanju. Prema zadanim postavkama nema vlastiti prečac.

`omarchy toggle screensaver` je ono što isključuje onoga u mirovanju, ako radije ideš izravno s posla na zaključano.

Logotip koji crta tvoj je da ga promijeniš, pod _Izgled > Vizualni identitet > Čuvar zaslona_. Prenesi png ili svg i Omarchy ga pretvara u ASCII. Pogledaj [vizualni identitet](42-branding.md).

Taj se zove Terminal Effects i zadani je, ali nije jedini. Odaberi _Medusa_ pod _Izgled > Čuvar zaslona_ za prozirne meduze koje plivaju prema svjetlu, u bojama tvoje teme. Odabir jednog odmah ga prikazuje.

_Instaliraj_ ispod popisa dodaje jedan iz git repozitorija (`omarchy screensaver install <url>`), a _Ažuriraj_ i _Ukloni_ pojavljuju se kad imaš neke svoje. Ili neka ti agent napravi jedan od nule: zatraži leteće tostere, zvjezdano polje ili čega god se rado sjećaš, a vještina omarchy-make-screensaver preuzima od tamo. Čuvar zaslona koji je napravio netko drugi kod je koji radi na tvom stroju, poput [dodatka](46-shell-plugins.md), pa instaliraj od ljudi kojima vjeruješ. Na stroju bez GPU-a kojim bi crtao, poput većine virtualnih strojeva, Omarchy prikazuje Terminal Effects što god odabrao.

### Zaslon za zaključavanje

`Super + Ctrl + L` zaključava stroj. To pokreće zaslon za zaključavanje iz Omarchy ljuske, zatamnjuje zaslon, vraća raspored tipkovnice na prvi tako da lozinku ne upisuješ u krivoj abecedi i, ako ga imaš pokrenutog, usput zaključava 1Password.

Zaslon za zaključavanje prihvaća lozinku, a prihvatit će i otisak prsta kad ga postaviš. To, i drugi načini provjere autentičnosti, pokriveni su u [hardverskoj provjeri autentičnosti](38-hardware-authentication.md).

`omarchy lock screen layout` odabire kako izgleda: `field` za samo polje za lozinku, `clock` za veliki sat iznad njega, `corner` za mali sat u kutu ili `splash` za isti zaslon koji otključava tvoj pogon. `omarchy lock screen blur off` ostavlja pozadinu oštrom, a `omarchy-shell lock preview` prikazuje rezultat bez zaključavanja. Neke teme donose vlastiti zaslon za zaključavanje, a tvoj se vraća kad prijeđeš na sljedeću temu.
