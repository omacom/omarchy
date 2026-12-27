# Prekidači, mirovanje i čuvar zaslona

Mnogo toga što mijenjaš iz dana u dan zapravo nije postavka. To je način rada koji uključiš na sat vremena pa ga opet isključiš: noćno svjetlo dok radiš do kasno, način Ne ometaj dok držiš prezentaciju, ostani budan dok nešto gledaš. Omarchy ih naziva prekidačima i svi rade na isti način: prečac, stavka u izborniku i naredba, svi pogađaju isti prekidač.

Ovo poglavlje pokriva i što se događa kad se udaljiš: čuvar zaslona, zaključavanje u mirovanju i zaslon za zaključavanje.

### Izbornik prekidača

`Super + Ctrl + O` izravno otvara _Trigger > Toggle_, ili tamo možeš doći iz izbornika Omarchy (`Super + Space`). Prekidači za izgled radne površine nalaze se pokraj njega, pod _Appearance_.

Iz terminala su isti prekidači `omarchy toggle <thing>`. Pokreni `omarchy toggle` samostalno da vidiš cijelu skupinu.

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
| Touchpad | tipka `Touchpad Toggle` | `omarchy device touchpad` |
| Zaslon osjetljiv na dodir | — | `omarchy device touchscreen` |
| Obustavi | — | `omarchy toggle suspend` |
| Hibridni GPU | — | `omarchy device gpu hybrid` |

Prekidači za touchpad, zaslon osjetljiv na dodir i hibridni GPU nalaze se pod _Trigger > Hardware_ (`Super + Ctrl + H`), a ne pod Toggle, jer se pojavljuju samo kad taj hardver doista imaš. Touchpad ili zaslon osjetljiv na dodir koji isključiš ostaje isključen i nakon ponovnog pokretanja.

_Appearance_ sadrži gornju traku (pod _Menu Bar_) i animacije, plus nekoliko stvari koje nisu naredbe `omarchy toggle`, ali se ponašaju isto: postotak baterije u gornjoj traci, zadani raspored radnog prostora i, pod _Windows_, razmake među prozorima (`Super + Shift + Backspace`) i kvadratni omjer za 1 prozor (`Super + Ctrl + Backspace`).

Kad radna površina nema GPU za crtanje i mora crtati pomoću CPU-a, kao na Macovima čiji GPU još nije podržan, u većini virtualnih strojeva ili kad se grafički upravljački program ne uspije učitati, Omarchy za tu sesiju isključuje animacije, zamućenje i sjene i jednom te o tome obavijesti obaviješću. _Appearance > Animations On_ vraća ih, a Omarchy to pamti i za kasnije sesije.

Da bi prekidač provjerio iz skripte, upotrijebi `omarchy toggle enabled`, koji odgovara svojim izlaznim kodom:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Većina prekidača je datoteka zastavice pod `~/.local/state/omarchy/toggles/`. Zastavice su nazvane po isključenom stanju (`screensaver-off`, `suspend-off`, `bar-off`), pa njihova prisutnost znači da je značajka onemogućena.

### Indikatori u gornjoj traci

Kad je način rada uključen, u sredini gornje trake pokraj sata dobiješ mali glif. Klikni ga da način rada ponovno isključiš. Pogledaj [indikatore](09-the-top-bar.md#indicators) za značenje svakog od njih i kako ih držati uvijek vidljivima.

### Noćno svjetlo

Noćno svjetlo zagrijava zaslon na 4000K, a ponovno prebacivanje vraća ga na 6500K. Prebaci ga iz izbornika prekidača (`Super + Ctrl + O`) ili naredbom `omarchy toggle nightlight`. Pokreće ga program pod nazivom hyprsunset, koji prekidač pokreće za tebe ako već nije pokrenut.

Prema zadanim postavkama zaslon ostaje netaknut dok ne zatražiš toplinu. Ako bi radije da se prebacuje prema satu, otvori _Setup > Config > Hyprsunset_ i zamijeni profil vremenskim profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Zatim pokreni hyprsunset pri prijavi dodavanjem `o.launch_on_start("hyprsunset")` u `~/.config/hypr/autostart.lua`. Par 4000K/6500K koji prekidač koristi fiksan je, pa je _Setup > Config > Hyprsunset_ i mjesto kamo ideš ako želiš drugačiju temperaturu.

### Ne ometaj

`Super + Ctrl + Alt + ,` utišava obavijesti, a indikator prekriženog zvona nalazi se u gornjoj traci dok je uključen. Ništa se ne gubi: utišane obavijesti zadržavaju se, a `Super + Shift + Alt + ,` vraća posljednjih nekoliko na zaslon. Pogledaj [utišavanje obavijesti](12-notices.md#silencing-notifications) za ono što i dalje prolazi.

### Mirovanje

Kad prestaneš koristiti računalo, čuvar zaslona pokreće se nakon dvije i pol minute, a zaslon se zaključava nakon pet. Vremena su blok `idle` na najvišoj razini u `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Oba broja su sekunde koje se broje od trenutka kad si otišao u mirovanje, a ne jedan od drugoga. Dakle, sa zadanim postavkama zaslon za zaključavanje preuzima nakon pet minuta, bez obzira je li čuvar zaslona bio pokrenut ili ne. Spremi datoteku i ljuska odmah preuzima nova vremena.

Ako odbaciš čuvar zaslona prije roka za zaključavanje, to se računa kao aktivnost i zaključavanje na čekanju se otkazuje. Nećeš ostati zaključan samo zato što si bacio pogled na računalo.

Da bi u potpunosti zaustavio zaključavanje u mirovanju, `Super + Ctrl + I` (ili `omarchy toggle idle`) uključuje ostani budan, a indikator šalice kave pojavljuje se u gornjoj traci. To je onaj koji trebaš pritisnuti prije duge prezentacije ili builda koji želiš gledati. Pritisni ga ponovno za povratak na normalno. `omarchy toggle idle status` ispisuje trenutačno stanje kao JSON ako ti treba iz skripte.

Ovdje se radi o zaključavanju i čuvaru zaslona, a ne o napajanju. Obustava i hibernacija imaju vlastitu postavku u [spavanju sustava](37-system-sleep.md).

### Čuvar zaslona

Omarchyjev čuvar zaslona je ASCII umjetnost koja prolazi kroz nasumične tekstualne efekte, po jedna instanca po monitoru. Bilo koja tipka, klik, pomicanje ili pokret miša zatvara ga.

Možeš ga pokrenuti na zahtjev iz _System > Screensaver_ (`Super + Esc` otvara izbornik System), što ga prisilno prikazuje čak i ako si isključio čuvar zaslona u mirovanju. Prema zadanim postavkama nema vlastiti prečac.

`omarchy toggle screensaver` ono je što isključuje onoga u mirovanju, ako bi radije išao ravno s posla na zaključano.

Logotip koji crta možeš promijeniti pod _Appearance > Branding > Screensaver_. Prenesi png ili svg i Omarchy ga pretvara u ASCII. Pogledaj [branding](42-branding.md).

Taj se zove Terminal Effects i zadani je, ali nije jedini. Odaberi _Medusa_ pod _Appearance > Screensaver_ za prozirne meduze koje plivaju prema svjetlu, u bojama tvoje teme. Odabir jednoga odmah ga prikazuje.

_Install_ ispod popisa dodaje jednoga iz git repozitorija (`omarchy screensaver install <url>`), a _Update_ i _Remove_ pojavljuju se kad imaš neke vlastite. Ili neka ti ga agent napravi od nule: zatraži leteće tostere, zvjezdano polje ili čega god se rado sjećaš, a vještina omarchy-make-screensaver preuzima od tamo. Čuvar zaslona koji je napravio netko drugi kod je koji se izvodi na tvom računalu, poput [dodatka](46-shell-plugins.md), pa instaliraj od ljudi kojima vjeruješ. Na računalu bez GPU-a za crtanje, poput većine virtualnih strojeva, Omarchy prikazuje Terminal Effects što god odabrao.

### Zaslon za zaključavanje

`Super + Ctrl + L` zaključava računalo. To pokreće zaslon za zaključavanje iz ljuske Omarchy, zatamnjuje zaslon, vraća raspored tipkovnice na prvi tako da lozinku ne upisuješ u pogrešnoj abecedi i, ako ga imaš pokrenutog, na izlazu zaključava 1Password.

Zaslon za zaključavanje prihvaća lozinku, a prihvatit će i otisak prsta kad ga postaviš. To i drugi načini autentifikacije pokriveni su u [hardverskoj autentifikaciji](38-hardware-authentication.md).
