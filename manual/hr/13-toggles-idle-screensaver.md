# Prekidači, mirovanje i čuvar zaslona

Mnogo toga što mijenjaš iz dana u dan zapravo nije postavka. To je način rada koji uključiš na sat vremena pa opet isključiš: noćno svjetlo dok radiš do kasno, način ne uznemiravaj dok držiš prezentaciju, ostajanje budnim dok nešto gledaš. Omarchy ih naziva prekidačima i svi rade na isti način — tipkovni prečac, stavka u izborniku i naredba, a svi pogađaju isti prekidač.

### Izbornik prekidača

`Super + Ctrl + O` izravno otvara _Trigger > Toggle_, a tamo možeš doći i iz izbornika Omarchy (`Super + Space`). Sve na tom popisu je prekidač koji možeš prebaciti ne razmišljajući o tome gdje se stanje čuva. Prekidači za izgled radne površine nalaze se odmah pored, pod _Appearance_.

Iz terminala su isti prekidači dostupni kao `omarchy toggle <thing>`. Pokreni samo `omarchy toggle` da vidiš cijelu skupinu.

| Prekidač | Tipkovni prečac | Naredba |
| ------ | ------ | ------- |
| Noćno svjetlo | — | `omarchy toggle nightlight` |
| Utišavanje obavijesti | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Ostani budan (bez zaključavanja u mirovanju) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Hvatanje rušenja | — | `omarchy toggle crash-capture` |
| Čuvar zaslona | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) sinkronizacija teme | — | `omarchy toggle theme sync` |
| Traka izbornika | `Super + Shift + Space` | `omarchy toggle bar` |
| Radna površina preko cijelog zaslona (bez trake, bez razmaka) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacije, zamućenje i sjene | — | `omarchy toggle animations` |
| Touchpad | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Zaslon osjetljiv na dodir | — | `omarchy device touchscreen` |
| Obustava | — | `omarchy toggle suspend` |
| Hibridni GPU | — | `omarchy device gpu hybrid` |

Prekidači za touchpad, zaslon osjetljiv na dodir i hibridni GPU nalaze se pod _Trigger > Hardware_ (`Super + Ctrl + H`), a ne pod Toggle, jer se pojavljuju samo kad doista imaš taj hardver. Prekidači za touchpad i zaslon osjetljiv na dodir preživljavaju ponovno učitavanje Hyprlanda — naziv onemogućenog uređaja sprema se u malu datoteku stanja koju Hyprland čita pri pokretanju kako bi ga ponovno onemogućio.

_Appearance_ sadrži traku izbornika i animacije, uz nekoliko stvari koje nisu naredbe `omarchy toggle`, ali se ponašaju jednako: postotak baterije u traci, zadani raspored radnih prostora te, pod _Windows_, razmake među prozorima (`Super + Shift + Backspace`) i kvadratni omjer za 1 prozor (`Super + Ctrl + Backspace`).

Kad Hyprland nema GPU za crtanje i umjesto toga renderira na CPU-u (llvmpipe), kao na Macovima čiji GPU još nije podržan, u većini virtualnih strojeva ili kad se grafički upravljački program ne učita, Omarchy za tu sesiju isključuje animacije, zamućenje i sjene i jednom te o tome obavijesti obaviješću. _Appearance > Animations On_ vraća ih natrag, a Omarchy to pamti i za kasnije sesije.

Većina njih samo je datoteka zastavice pod `~/.local/state/omarchy/toggles/`. Ako u skripti želiš granati prema jednoj od njih, `omarchy-toggle-enabled` daje ti izlazni kod umjesto da ih moraš tražiti:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Zastavice su nazvane po isključenom stanju — `screensaver-off`, `suspend-off`, `bar-off` — pa njihova prisutnost znači da je značajka onemogućena.

### Indikatori u traci

Kad je neki način rada uključen, u sredini gornje trake pored sata dobiješ mali glif. To je widget indikatora i nosi snimanje zaslona, podsjetnike na čekanju, noćno svjetlo, način ne uznemiravaj i ostajanje budnim, uz upozorenja dok je uključeno sudo bez lozinke ili prijava bez lozinke, ili dok je netko povezan na udaljenu sesiju.

Neaktivni indikatori su skriveni. Zadrži pokazivač odmah pored aktivnih, tamo gdje bi se nalazili skriveni, i oni će se prigušeno pojaviti, pa možeš kliknuti jedan da ga uključiš bez poznavanja njegova tipkovnog prečaca. Klik na aktivni indikator isključuje ga. Ako ih radije želiš vidjeti sve cijelo vrijeme, postavi `alwaysShow` na `true` na stavci `omarchy.indicators` u `~/.config/omarchy/shell.json` — vidi [gornju traku](05-the-top-bar.md) za način konfiguriranja widgeta trake.

### Noćno svjetlo

Noćno svjetlo zagrijava zaslon na 4000K, a ponovno prebacivanje vraća ga na 6500K. Prebaci ga iz izbornika prekidača (`Super + Ctrl + O`) ili s `omarchy toggle nightlight`. Pokreće ga hyprsunset, koji će prekidač pokrenuti za tebe ako već ne radi.

Prema zadanim postavkama hyprsunset uopće ne radi ništa tvom zaslonu. `~/.config/hypr/hyprsunset.conf` dolazi s profilom identiteta upravo zato da zaslon ostane netaknut dok ne zatražiš toplinu. Ako radije želiš da se prebacuje prema satu, zamijeni to vremenskim profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Zatim pokreni hyprsunset pri prijavi dodavanjem `o.launch_on_start("hyprsunset")` u `~/.config/hypr/autostart.lua`. Par 4000K/6500K koji koristi prekidač je fiksan, pa je konfiguracijska datoteka mjesto na koje ideš ako želiš drugu temperaturu.

### Ne uznemiravaj

`Super + Ctrl + Alt + ,` utišava obavijesti. Dok je uključen, ne iskaču nikakve toast obavijesti, a indikator prekriženog zvona sjedi u traci da te podsjeti zašto je radna površina utihnula.

Ništa se ipak ne gubi. Utišane obavijesti zadržavaju se: vrati posljednjih nekoliko na zaslon s `Super + Shift + Alt + ,`. Ostatak vidi u [obavijesti](10-notices.md).

Tri vrste poruka i dalje prolaze: vlastite toast potvrde Omarchyja za nešto što si upravo napravio ("Theme changed", "Screenshot saved"), kritična upozorenja poslana iz naredbenog retka i kodovi za provjeru. Aplikacije za chat koje sve označavaju kao kritično kako bi se silom probile ispred tebe ne kvalificiraju se.

### Mirovanje

Ljuska Omarchy upravlja ponašanjem u mirovanju, a vremena su blok `idle` na najvišoj razini u `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Oba broja su sekunde koje se broje od trenutka kad si otišao u mirovanje — a ne jedan od drugoga. Dakle, sa zadanim postavkama čuvar zaslona pojavljuje se nakon dvije i pol minute, a zaslon za zaključavanje preuzima nakon pet minuta, bez obzira na to je li čuvar zaslona radio ili nije. Spremi datoteku i ljuska odmah preuzima nova vremena.

Ako odbaciš čuvar zaslona prije roka za zaključavanje, to se računa kao aktivnost i zaključavanje na čekanju se otkazuje. Nećeš biti zaključan samo zato što si bacio pogled na svoje računalo.

Da u potpunosti zaustaviš zaključavanje u mirovanju, `Super + Ctrl + I` — ili `omarchy toggle idle` — uključuje ostajanje budnim, a u traci se pojavljuje indikator šalice kave. Taj treba pritisnuti prije duge prezentacije ili builda koji želiš gledati. Pritisni ga ponovno za povratak na normalno. `omarchy toggle idle status` ispisuje trenutno stanje kao JSON ako ti treba iz skripte.

Ovo se odnosi na zaključavanje i čuvar zaslona, a ne na napajanje. Obustava i hibernacija imaju vlastite postavke u [spavanju sustava](36-system-sleep.md).

### Čuvar zaslona

Čuvar zaslona Omarchyja je ASCII umjetnost koja prolazi kroz nasumične tekstualne efekte, po jedan primjerak po monitoru. Bilo koja tipka ili pokret miša izlazi iz njega.

Možeš ga pokrenuti na zahtjev iz _System > Screensaver_ (`Super + Esc`), što ga prisilno pokreće čak i ako si isključio čuvar zaslona u mirovanju. Prema zadanim postavkama za njega nije vezan nijedan tipkovni prečac.

`omarchy toggle screensaver` isključuje onaj u mirovanju, ako radije želiš ići izravno iz rada u zaključano stanje. Bilo koja tipka, klik, pomicanje ili pokret miša zatvara ga.

Logotip koji crta možeš promijeniti pod _Appearance > Branding > Screensaver_. Prenesi png ili svg i Omarchy će ga pretvoriti u ASCII. Vidi [brendiranje](41-branding.md).

### Zaslon za zaključavanje

`Super + Ctrl + L` zaključava računalo. To pokreće zaslon za zaključavanje iz ljuske Omarchy, zatamnjuje zaslon, vraća raspored tipkovnice na prvi kako ne bi upisivao lozinku u pogrešnoj abecedi i — ako ga imaš pokrenutog — usput zaključava 1Password.

Zaslon za zaključavanje prihvaća lozinku, a prihvatit će i otisak prsta kad ga postaviš. To i drugi načini provjere autentičnosti obrađeni su u [hardverskoj provjeri autentičnosti](37-hardware-authentication.md).
