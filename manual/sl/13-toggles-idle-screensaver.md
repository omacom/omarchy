# Stikala, mirovanje in ohranjevalnik zaslona

Veliko tega, kar spreminjaš iz dneva v dan, v resnici ni nastavitev. Je način, ki ga vklopiš za eno uro in nato spet izklopiš: nočna svetloba, ko delaš pozno, ne moti, ko predstavljaš, ostani buden, ko nekaj gledaš. Omarchy jim pravi stikala in vsa delujejo enako — bližnjica, vnos v meniju in ukaz, vsi zadenejo isto stikalo.

### Meni stikal

`Super + Ctrl + O` neposredno odpre _Sprožilec > Stikala_, tja pa lahko prideš tudi iz menija Omarchy (`Super + Space`). Vse na tem seznamu je stikalo, ki ga lahko preklopiš, ne da bi razmišljal, kje je shranjeno stanje. Stikala za videz namizja so tik zraven, pod _Videz_.

Iz terminala so ista stikala `omarchy toggle <thing>`. Zaženi samo `omarchy toggle`, da vidiš celotno skupino.

| Stikalo | Bližnjica | Ukaz |
| ------ | ------ | ------- |
| Nočna svetloba | — | `omarchy toggle nightlight` |
| Utišanje obvestil | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Ostani buden (brez zaklepanja v mirovanju) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Zajem sesutij | — | `omarchy toggle crash-capture` |
| Ohranjevalnik zaslona | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) sinhronizacija teme | — | `omarchy toggle theme sync` |
| Menijska vrstica | `Super + Shift + Space` | `omarchy toggle bar` |
| Celozaslonsko namizje (brez vrstice, brez vrzeli) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacije, zameglitev in sence | — | `omarchy toggle animations` |
| Sledilna ploščica | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Zaslon na dotik | — | `omarchy device touchscreen` |
| Zaustavitev | — | `omarchy toggle suspend` |
| Hibridni GPU | — | `omarchy device gpu hybrid` |

Stikala za sledilno ploščico, zaslon na dotik in hibridni GPU so pod _Sprožilec > Strojna oprema_ (`Super + Ctrl + H`) in ne pod Stikala, saj se prikažejo le, ko to strojno opremo dejansko imaš. Stikali za sledilno ploščico in zaslon na dotik preživita ponovno nalaganje Hyprlanda — ime onemogočene naprave se shrani v majhno datoteko s stanjem, ki jo Hyprland prebere ob zagonu in napravo znova onemogoči.

_Videz_ vsebuje menijsko vrstico in animacije ter nekaj stvari, ki niso ukazi `omarchy toggle`, a se obnašajo enako: odstotek baterije v vrstici, privzeto postavitev delovnih prostorov in pod _Okna_ vrzeli med okni (`Super + Shift + Backspace`) ter kvadratno razmerje stranic pri 1 oknu (`Super + Ctrl + Backspace`).

Ko Hyprland nima GPU-ja za risanje in namesto tega upodablja s CPU-jem (llvmpipe), kot na Macih, katerih GPU še ni podprt, v večini virtualnih strojev ali ko se grafični gonilnik ne naloži, Omarchy za to sejo izklopi animacije, zameglitev in sence ter ti to enkrat sporoči z obvestilom. _Videz > Vklop animacij_ jih vrne nazaj, Omarchy pa si to zapomni tudi za poznejše seje.

Večina teh je le datoteka z zastavico pod `~/.local/state/omarchy/toggles/`. Če želiš v skripti vejati na podlagi ene od njih, ti `omarchy-toggle-enabled` da izhodno kodo, namesto da bi moral iti iskat sam:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Zastavice so poimenovane po izklopljenem stanju — `screensaver-off`, `suspend-off`, `bar-off` — zato njihova prisotnost pomeni, da je funkcija onemogočena.

### Indikatorji v vrstici

Ko je način vklopljen, dobiš majhen glif na sredini zgornje vrstice ob uri. To je gradnik indikatorjev in vsebuje snemanje zaslona, čakajoče opomnike, nočno svetlobo, ne moti in ostani buden, pa tudi opozorila, ko sta vklopljena sudo brez gesla ali prijava brez gesla ali ko je nekdo povezan v oddaljeno sejo.

Neaktivni indikatorji so skriti. Z miško se pomakni tik ob aktivne, tja, kjer bi bili skriti, in prikažejo se zatemnjeni, tako da lahko enega klikneš in ga vklopiš, ne da bi poznal njegovo bližnjico. Klik na aktivnega ga spet izklopi. Če jih raje vidiš vse ves čas, nastavi `alwaysShow` na `true` pri vnosu `omarchy.indicators` v `~/.config/omarchy/shell.json` — glej [zgornjo vrstico](05-the-top-bar.md) za to, kako se konfigurirajo gradniki vrstice.

### Nočna svetloba

Nočna svetloba ogreje zaslon na 4000K, ponovni preklop pa ga vrne na 6500K. Preklopiš jo iz menija stikal (`Super + Ctrl + O`) ali z `omarchy toggle nightlight`. Poganja jo hyprsunset, ki ga stikalo zažene zate, če še ne teče.

Privzeto hyprsunset tvojemu zaslonu sploh ne naredi ničesar. `~/.config/hypr/hyprsunset.conf` je dobavljen z identitetnim profilom prav zato, da zaslon ostane nedotaknjen, dokler ne zahtevaš topline. Če raje preklaplja po uri, to zamenjaj s časovnim profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Nato hyprsunset zaženi ob prijavi tako, da dodaš `o.launch_on_start("hyprsunset")` v `~/.config/hypr/autostart.lua`. Par 4000K/6500K, ki ga uporablja stikalo, je fiksen, zato greš v konfiguracijsko datoteko, če želiš drugačno temperaturo.

### Ne moti

`Super + Ctrl + Alt + ,` utiša obvestila. Dokler je vklopljen, se ne prikaže nobeno pojav-no obvestilo, prečrtan zvonec v vrstici pa te opominja, zakaj je namizje utihnilo.

Nič pa ni izgubljeno. Utišana obvestila so zadržana: zadnjih nekaj jih vrni na zaslon s `Super + Shift + Alt + ,`. Glej [obvestila](10-notices.md) za ostalo.

Tri vrste sporočil še vedno pridejo skozi: lastna potrditvena obvestila Omarchyja za nekaj, kar si pravkar naredil („Tema spremenjena“, „Posnetek zaslona shranjen“), kritična opozorila, poslana iz ukazne vrstice, in kode za preverjanje. Klepetalne aplikacije, ki vse označijo kot kritično, da bi se vsilile predte, ne štejejo.

### Mirovanje

Lupina Omarchy ima v lasti vedenje v mirovanju, časovni razporedi pa so blok `idle` na najvišji ravni v `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obe števili sta sekunde, štete od trenutka, ko si šel v mirovanje — ne ena od druge. Zato se s privzetimi nastavitvami ohranjevalnik zaslona prikaže po dveh minutah in pol, zaklenjeni zaslon pa prevzame pri petih minutah, ne glede na to, ali se je ohranjevalnik zaslona zagnal ali ne. Shrani datoteko in lupina nove časovne razporede prevzame takoj.

Če ohranjevalnik zaslona zavrneš pred rokom za zaklepanje, to šteje kot dejavnost in čakajoče zaklepanje je preklicano. Ne ostaneš zaklenjen zunaj le zato, ker si pogledal svoj stroj.

Da v mirovanju povsem prenehaš z zaklepanjem, `Super + Ctrl + I` — ali `omarchy toggle idle` — vklopi ostani buden in v vrstici se prikaže indikator skodelice kave. To je tisti, ki ga pritisneš pred dolgo predstavitvijo ali gradnjo, ki jo želiš gledati. Pritisni ga znova, da se vrneš v normalno stanje. `omarchy toggle idle status` izpiše trenutno stanje kot JSON, če ga potrebuješ iz skripte.

Tu gre za zaklepanje in ohranjevalnik zaslona, ne za napajanje. Zaustavitev in hibernacija imata svojo nastavitev v [spanju sistema](36-system-sleep.md).

### Ohranjevalnik zaslona

Ohranjevalnik zaslona v Omarchyju je umetnost ASCII, ki teče skozi naključne besedilne učinke, en primerek na monitor. Vsaka tipka ali premik miške ga zapre.

Na zahtevo ga lahko zaženeš iz _Sistem > Ohranjevalnik zaslona_ (`Super + Esc`), kar ga vsili na zaslon, tudi če si ohranjevalnik zaslona v mirovanju izklopil. Privzeto zanj ni vezane nobene bližnjice.

`omarchy toggle screensaver` je tisto, ki izklopi tistega v mirovanju, če raje greš naravnost iz dela v zaklenjeno stanje. Vsaka tipka, klik, pomik ali premik miške ga zapre.

Logotip, ki ga riše, lahko spremeniš pod _Videz > Vizualna podoba > Ohranjevalnik zaslona_. Naloži png ali svg in Omarchy ga pretvori v ASCII. Glej [vizualno podobo](41-branding.md).

### Zaklenjeni zaslon

`Super + Ctrl + L` zaklene stroj. To zažene zaklenjeni zaslon iz lupine Omarchy, izprazni zaslon, ponastavi postavitev tipkovnice na prvo, da ne tipkaš gesla v napačni abecedi, in — če ga imaš zagnanega — na poti ven zaklene 1Password.

Zaklenjeni zaslon sprejme geslo, sprejel pa bo tudi prstni odtis, ko ga nastaviš. To in druge načine preverjanja pristnosti pokriva [strojno preverjanje pristnosti](37-hardware-authentication.md).
