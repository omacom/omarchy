# Preklopi, nedejavnost in ohranjevalnik zaslona

Veliko stvari, ki jih spreminjate iz dneva v dan, v resnici ni nastavitev. Je način, ki ga vklopite za eno uro in nato spet izklopite: nočna svetloba, ko delate pozno, ne moti, ko predstavljate, ostanite budni, ko nekaj gledate. Omarchy jim pravi preklopi in vsi delujejo na enak način: bližnjica, vnos v meniju in ukaz, vsi zadenejo isto stikalo.

To poglavje pokriva tudi, kaj se zgodi, ko se odmaknete: ohranjevalnik zaslona, zaklepanje ob nedejavnosti in zaklenjeni zaslon.

### Meni preklopov

`Super + Ctrl + O` neposredno odpre _Sprožilec > Preklop_, ali pa tja pridete iz menija Omarchy (`Super + Space`). Stikala za videz namizja so zraven, pod _Videz_.

Iz terminala so ista stikala `omarchy toggle <thing>`. Zaženite samo `omarchy toggle`, da vidite celotno skupino.

| Preklop | Bližnjica | Ukaz |
| ------ | ------ | ------- |
| Nočna svetloba | — | `omarchy toggle nightlight` |
| Utišanje obvestil | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Ostanite budni (brez zaklepanja ob nedejavnosti) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Zajem ob sesutju | — | `omarchy toggle crash-capture` |
| Ohranjevalnik zaslona | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) sinhronizacija teme | — | `omarchy toggle theme sync` |
| Zgornja vrstica | `Super + Shift + Space` | `omarchy toggle bar` |
| Celozaslonsko namizje (brez vrstice, brez vrzeli) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacije, zameglitev in sence | — | `omarchy toggle animations` |
| Sledilna ploščica | tipka `Touchpad Toggle` | `omarchy device touchpad` |
| Zaslon na dotik | — | `omarchy device touchscreen` |
| Začasna zaustavitev | — | `omarchy toggle suspend` |
| Hibridni GPU | — | `omarchy device gpu hybrid` |

Stikala za sledilno ploščico, zaslon na dotik in hibridni GPU so pod _Sprožilec > Strojna oprema_ (`Super + Ctrl + H`) in ne pod Preklop, saj se prikažejo le, ko to strojno opremo dejansko imate. Sledilna ploščica ali zaslon na dotik, ki ju izklopite, ostaneta izklopljena tudi po ponovnem zagonu.

_Videz_ vsebuje zgornjo vrstico (pod _Menijska vrstica_) in animacije ter nekaj stvari, ki niso ukazi `omarchy toggle`, a se obnašajo enako: odstotek baterije v zgornji vrstici, privzeta postavitev delovnih prostorov in pod _Okna_ vrzeli med okni (`Super + Shift + Backspace`) ter kvadratno razmerje stranic pri 1 oknu (`Super + Ctrl + Backspace`).

Ko namizje nima GPU za risanje in mora namesto tega risati s CPU, kot na računalnikih Mac, katerih GPU še ni podprt, v večini virtualnih strojev ali ko se grafični gonilnik ne naloži, Omarchy za to sejo izklopi animacije, zameglitev in sence ter vam to enkrat pove z obvestilom. _Videz > Animacije vklopljene_ jih vrne nazaj, Omarchy pa si to zapomni tudi za poznejše seje.

Če želite preklop preveriti iz skripta, uporabite `omarchy toggle enabled`, ki odgovori s svojo izhodno kodo:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Večina preklopov je datoteka z zastavico pod `~/.local/state/omarchy/toggles/`. Zastavice so poimenovane po izklopljenem stanju (`screensaver-off`, `suspend-off`, `bar-off`), zato njihova prisotnost pomeni, da je funkcija onemogočena.

### Kazalniki v zgornji vrstici

Ko je način vklopljen, dobite majhen glif na sredini zgornje vrstice poleg ure. Kliknite ga, da način spet izklopite. Glejte [kazalniki](09-the-top-bar.md#indicators) za to, kaj pomeni posamezen in kako jih ohraniti vedno vidne.

### Nočna svetloba

Nočna svetloba zaslon segreje na 4000K, ponovni preklop pa ga vrne na 6500K. Preklopite jo iz menija preklopov (`Super + Ctrl + O`) ali z `omarchy toggle nightlight`. Poganja jo program hyprsunset, ki ga preklop za vas zažene, če še ne teče.

Privzeto zaslon ostane nedotaknjen, dokler ne zahtevate topline. Če želite, da se preklaplja po uri, odprite _Nastavitve > Konfiguracija > Hyprsunset_ in profil zamenjajte s časovnim profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Nato hyprsunset zaženite ob prijavi tako, da v `~/.config/hypr/autostart.lua` dodate `o.launch_on_start("hyprsunset")`. Par 4000K/6500K, ki ga uporablja preklop, je fiksen, zato je _Nastavitve > Konfiguracija > Hyprsunset_ tudi kraj, kamor greste, če želite drugačno temperaturo.

### Ne moti

`Super + Ctrl + Alt + ,` utiša obvestila, prekrižani kazalnik zvonca pa je v zgornji vrstici, dokler je vklopljeno. Nič se ne izgubi: utišana obvestila se zadržijo, `Super + Shift + Alt + ,` pa zadnjih nekaj vrne na zaslon. Glejte [utišanje obvestil](12-notices.md#silencing-notifications) za to, kaj še vedno pride skozi.

### Nedejavnost

Ko stroj prenehate uporabljati, se ohranjevalnik zaslona zažene po dveh minutah in pol, zaslon pa se zaklene po petih. Časovna razporeda sta blok `idle` na najvišji ravni v `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obe številki sta sekundi, šteti od trenutka, ko ste postali nedejavni, ne ena od druge. S privzetimi vrednostmi torej zaklenjeni zaslon prevzame pri petih minutah, ne glede na to, ali se je ohranjevalnik zaslona zagnal ali ne. Datoteko shranite in lupina nove časovne razporede prevzame takoj.

Če ohranjevalnik zaslona zavrnete pred rokom za zaklepanje, to šteje kot dejavnost in čakajoče zaklepanje se prekliče. Ne boste zaklenjeni zato, ker ste pogledali na svoj stroj.

Če želite zaklepanje ob nedejavnosti popolnoma ustaviti, `Super + Ctrl + I` (ali `omarchy toggle idle`) vklopi ostanite budni, v zgornji vrstici pa se prikaže kazalnik skodelice kave. Tega pritisnete pred dolgo predstavitvijo ali gradnjo, ki jo želite gledati. Pritisnite ga znova, da se vrnete v običajno stanje. `omarchy toggle idle status` trenutno stanje izpiše kot JSON, če ga potrebujete iz skripta.

Tu gre za zaklepanje in ohranjevalnik zaslona, ne za napajanje. Začasna zaustavitev in hibernacija imata svojo nastavitev v [spanje sistema](37-system-sleep.md).

### Ohranjevalnik zaslona

Ohranjevalnik zaslona v Omarchy je umetnost ASCII, ki teče skozi naključne učinke besedila, en primerek na monitor. Katera koli tipka, klik, pomik ali premik miške ga zapre.

Na zahtevo ga lahko zaženete iz _Sistem > Ohranjevalnik zaslona_ (`Super + Esc` odpre meni Sistem), ki ga vsili navzgor, tudi če ste ohranjevalnik zaslona ob nedejavnosti izklopili. Privzeto nima svoje bližnjice.

`omarchy toggle screensaver` izklopi tistega ob nedejavnosti, če želite iti naravnost od dela do zaklenjenega stanja.

Logotip, ki ga riše, lahko spremenite pod _Videz > Prepoznavna podoba > Ohranjevalnik zaslona_. Naložite png ali svg in Omarchy bo to pretvoril v ASCII. Glejte [prepoznavna podoba](42-branding.md).

### Zaklenjeni zaslon

`Super + Ctrl + L` zaklene stroj. To zažene zaklenjeni zaslon iz lupine Omarchy, zatemni zaslon, vašo postavitev tipkovnice ponastavi na prvo, da gesla ne tipkate v napačni abecedi, in, če ga imate zagnanega, na poti ven zaklene 1Password.

Zaklenjeni zaslon sprejme geslo, sprejel pa bo tudi prstni odtis, ko ga nastavite. To in drugi načini avtentikacije so pokriti v [strojna avtentikacija](38-hardware-authentication.md).
