# Prekidači, mirovanje i čuvar zaslona

Puno toga što mijenjaš iz dana u dan zapravo nije postavka. To je način rada koji uključiš na sat vremena pa opet isključiš: noćno svjetlo dok radiš do kasno, ne ometaj dok držiš prezentaciju, ostani budan dok nešto gledaš. Omarchy ih zove prekidačima i svi rade na isti način: prečac, stavka u izborniku i naredba, svi pogađaju isti prekidač.

Ovo poglavlje pokriva i što se događa kad se odmakneš: čuvar zaslona, zaključavanje u mirovanju i zaslon za zaključavanje.

### Izbornik prekidača

`Super + Ctrl + O` izravno otvara _Trigger > Toggle_, ili do tamo možeš doći iz izbornika Omarchy (`Super + Space`). Prekidači za izgled radne površine nalaze se odmah pokraj, pod _Appearance_.

Iz terminala su isti prekidači `omarchy toggle <thing>`. Pokreni samo `omarchy toggle` da vidiš cijelu skupinu.

| Prekidač | Prečac | Naredba |
| ------ | ------ | ------- |
| Noćno svjetlo | — | `omarchy toggle nightlight` |
| Utišavanje obavijesti | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Ostani budan (bez zaključavanja u mirovanju) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Snimanje rušenja | — | `omarchy toggle crash-capture` |
| Čuvar zaslona | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) sinkronizacija teme | — | `omarchy toggle theme sync` |
| Gornja traka | `Super + Shift + Space` | `omarchy toggle bar` |
| Radna površina preko cijelog zaslona (bez trake, bez razmaka) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacije, zamućenje i sjene | — | `omarchy toggle animations` |
| Touchpad | tipka `Touchpad Toggle` | `omarchy device touchpad` |
| Zaslon osjetljiv na dodir | — | `omarchy device touchscreen` |
| Obustava | — | `omarchy toggle suspend` |
| Hibridni GPU | — | `omarchy device gpu hybrid` |

Prekidači za touchpad, zaslon osjetljiv na dodir i hibridni GPU nalaze se pod _Trigger > Hardware_ (`Super + Ctrl + H`), a ne pod Toggle, jer se pojavljuju samo kad doista imaš taj hardver. Touchpad ili zaslon osjetljiv na dodir koji isključiš ostaje isključen i nakon ponovnog pokretanja.

_Appearance_ sadrži gornju traku (pod _Menu Bar_) i animacije, plus nekoliko stvari koje nisu naredbe `omarchy toggle`, ali se ponašaju isto: postotak baterije u gornjoj traci, zadani raspored radnog prostora i, pod _Windows_, razmaci među prozorima (`Super + Shift + Backspace`) i kvadratni omjer 1 prozora (`Super + Ctrl + Backspace`).

Kad radna površina nema GPU za crtanje i mora crtati pomoću CPU-a, kao na Macovima čiji GPU još nije podržan, u većini virtualnih strojeva ili kad se grafički upravljački program ne uspije učitati, Omarchy za tu sesiju isključuje animacije, zamućenje i sjene i jednom te o tome obavijesti. _Appearance > Animations On_ ih vraća, a Omarchy to pamti i za kasnije sesije.

Za provjeru prekidača iz skripte upotrijebi `omarchy toggle enabled`, koji odgovara svojim izlaznim kodom:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Većina prekidača je datoteka zastavice pod `~/.local/state/omarchy/toggles/`. Zastavice su nazvane po isključenom stanju (`screensaver-off`, `suspend-off`, `bar-off`), pa njihova prisutnost znači da je značajka onemogućena.

### Pokazatelji u gornjoj traci

Kad je neki način rada uključen, u sredini gornje trake pokraj sata dobiješ mali glif. Klikni ga da način rada opet isključiš. Pogledaj [pokazatelji](09-the-top-bar.md#indicators) za značenje svakog od njih i kako da uvijek ostanu vidljivi.

### Noćno svjetlo

Noćno svjetlo zagrijava zaslon na 4000K, a ponovno prebacivanje vraća ga na 6500K. Prebaci ga iz izbornika prekidača (`Super + Ctrl + O`) ili s `omarchy toggle nightlight`. Pokreće ga program zvan hyprsunset, koji prekidač pokreće za tebe ako već ne radi.

Po zadanim postavkama zaslon ostaje netaknut dok ne zatražiš toplinu. Ako bi radije da se mijenja prema satu, otvori _Setup > Config > Hyprsunset_ i zamijeni profil vremenskim profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Zatim pokreni hyprsunset pri prijavi dodavanjem `o.launch_on_start("hyprsunset")` u `~/.config/hypr/autostart.lua`. Par 4000K/6500K koji prekidač koristi fiksan je, pa je _Setup > Config > Hyprsunset_ i mjesto kamo ideš ako želiš drukčiju temperaturu.

### Ne ometaj

`Super + Ctrl + Alt + ,` utišava obavijesti, a pokazatelj prekriženog zvona sjedi u gornjoj traci dok je uključen. Ništa se ne gubi: utišane obavijesti zadržavaju se, a `Super + Shift + Alt + ,` vraća posljednjih nekoliko na zaslon. Pogledaj [utišavanje obavijesti](12-notices.md#silencing-notifications) za ono što ipak prolazi.

### Mirovanje

Kad prestaneš koristiti stroj, čuvar zaslona pokreće se nakon dvije i pol minute, a zaslon se zaključava nakon pet. Vremena su blok `idle` najviše razine u `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Oba su broja sekunde koje se broje od trenutka kad si otišao u mirovanje, a ne jedan od drugoga. Tako uz zadane postavke zaslon za zaključavanje preuzima nakon pet minuta, bez obzira je li čuvar zaslona radio ili ne. Spremi datoteku i ljuska odmah preuzima nova vremena.

Ako odbaciš čuvar zaslona prije roka za zaključavanje, to se računa kao aktivnost i zaključavanje na čekanju se otkazuje. Nećeš ostati zaključan vani zato što si bacio pogled na svoj stroj.

Da potpuno zaustaviš zaključavanje u mirovanju, `Super + Ctrl + I` (ili `omarchy toggle idle`) uključuje ostani budan, a u gornjoj traci pojavljuje se pokazatelj šalice kave. To je onaj koji trebaš pritisnuti prije duge prezentacije ili builda koji želiš pratiti. Pritisni ga opet za povratak na normalno. `omarchy toggle idle status` ispisuje trenutačno stanje kao JSON ako ti treba iz skripte.

Ovdje se radi o zaključavanju i čuvaru zaslona, ne o napajanju. Obustava i hibernacija imaju vlastite postavke u [spavanju sustava](37-system-sleep.md).

### Čuvar zaslona

Omarchyjev čuvar zaslona je ASCII umjetnost koja prolazi kroz nasumične tekstualne efekte, po jedna instanca po monitoru. Bilo koja tipka, klik, pomicanje kotačićem ili pokret miša ga zatvara.

Možeš ga pokrenuti na zahtjev iz _System > Screensaver_ (`Super + Esc` otvara izbornik System), što ga prisilno pokreće čak i ako si isključio čuvara zaslona u mirovanju. Po zadanim postavkama nema vlastiti prečac.

`omarchy toggle screensaver` je ono što isključuje onoga u mirovanju, ako radije ideš izravno s rada na zaključano.

Logotip koji crta možeš mijenjati, pod _Appearance > Branding > Screensaver_. Prenesi png ili svg i Omarchy će ga pretvoriti u ASCII. Pogledaj [brendiranje](42-branding.md).

Taj se zove Terminal Effects i zadani je, ali nije jedini. Odaberi _Medusa_ pod _Appearance > Screensaver_ za prozirne meduze koje plivaju prema svjetlu, u bojama tvoje teme. Odabir jednog odmah ga prikazuje.

_Install_ ispod popisa dodaje jednog iz git repozitorija (`omarchy screensaver install <url>`), a _Update_ i _Remove_ pojavljuju se kad imaš neke svoje. Ili neka ti ga agent napravi od nule: zatraži leteće tostere, zvjezdano polje ili čega se god rado sjećaš, a vještina omarchy-make-screensaver preuzima od tamo. Čuvar zaslona koji je napravio netko drugi kod je koji se izvodi na tvom stroju, kao [dodatak](46-shell-plugins.md), pa instaliraj od ljudi kojima vjeruješ. Na stroju bez GPU-a za crtanje, kao što je većina virtualnih strojeva, Omarchy prikazuje Terminal Effects što god odabrao.

### Zaslon za zaključavanje

`Super + Ctrl + L` zaključava stroj. To pokreće zaslon za zaključavanje iz Omarchy ljuske, zatamnjuje zaslon, vraća raspored tipkovnice na prvi da lozinku ne upisuješ u pogrešnoj abecedi i, ako ga imaš pokrenutog, usput zaključava 1Password.

Zaslon za zaključavanje prima lozinku, a primit će i otisak prsta kad ga postaviš. To i drugi načini autentifikacije obrađeni su u [hardverskoj autentifikaciji](38-hardware-authentication.md).

`omarchy lock screen layout` bira kako izgleda: `field` za samo polje za lozinku, `clock` za veliki sat preko njega, `corner` za mali sat u kutu ili `splash` za isti zaslon koji otključava tvoj disk. `omarchy lock screen blur off` ostavlja pozadinu oštrom, a `omarchy-shell lock preview` prikazuje rezultat bez zaključavanja. Neke teme donose vlastiti zaslon za zaključavanje, a tvoj se vraća kad prijeđeš na sljedeću temu. Ako preko njega odabereš drugi izgled, `omarchy lock screen layout theme` vraća onaj od teme.
