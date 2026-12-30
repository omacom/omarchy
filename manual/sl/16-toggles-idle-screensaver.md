# Preklopi, nedejavnost in ohranjevalnik zaslona

Veliko tega, kar spreminjaš iz dneva v dan, pravzaprav ni nastavitev. Je način, ki ga vklopiš za eno uro in nato spet izklopiš: nočna luč, ko delaš pozno, ne moti, ko predstavljaš, ostani buden, ko nekaj gledaš. Omarchy tem pravi preklopi in vsi delujejo na enak način: bližnjica na tipkovnici, vnos v meniju in ukaz, vsi zadenejo isto stikalo.

To poglavje pokriva tudi, kaj se zgodi, ko se umakneš: ohranjevalnik zaslona, zaklepanje ob nedejavnosti in zaklenjeni zaslon.

### Meni preklopov

`Super + Ctrl + O` odpre neposredno _Trigger > Toggle_, ali pa tja prideš iz menija Omarchy (`Super + Space`). Stikala za videz namizja so zraven, pod _Appearance_.

Iz terminala so ista stikala `omarchy toggle <thing>`. Zaženi samo `omarchy toggle`, da vidiš celotno skupino.

| Preklop | Bližnjica | Ukaz |
| ------ | ------ | ------- |
| Nočna luč | — | `omarchy toggle nightlight` |
| Utišanje obvestil | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Ostani buden (brez zaklepanja ob nedejavnosti) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Zajemanje sesutij | — | `omarchy toggle crash-capture` |
| Ohranjevalnik zaslona | — | `omarchy toggle screensaver` |
| Sinhronizacija teme [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Zgornja vrstica | `Super + Shift + Space` | `omarchy toggle bar` |
| Namizje na cel zaslon (brez vrstice, brez vrzeli) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacije, zameglitev in sence | — | `omarchy toggle animations` |
| Sledilna ploščica | tipka `Touchpad Toggle` | `omarchy device touchpad` |
| Zaslon na dotik | — | `omarchy device touchscreen` |
| Začasna zaustavitev | — | `omarchy toggle suspend` |
| Hibridni GPU | — | `omarchy device gpu hybrid` |

Stikala za sledilno ploščico, zaslon na dotik in hibridni GPU so pod _Trigger > Hardware_ (`Super + Ctrl + H`) in ne pod Toggle, saj se prikažejo le, ko to strojno opremo dejansko imaš. Sledilna ploščica ali zaslon na dotik, ki ju izklopiš, ostaneta izklopljena tudi po ponovnem zagonu.

V _Appearance_ so zgornja vrstica (pod _Menu Bar_) in animacije ter nekaj stvari, ki niso ukazi `omarchy toggle`, a se obnašajo enako: odstotek baterije v zgornji vrstici, privzeta postavitev delovnih površin ter pod _Windows_ vrzeli med okni (`Super + Shift + Backspace`) in kvadratno razmerje stranic pri enem oknu (`Super + Ctrl + Backspace`).

Ko namizje nima GPU za risanje in mora namesto tega risati s CPU, kot na Macih, katerih GPU še ni podprt, v večini virtualnih strojev ali ko se grafični gonilnik ne naloži, Omarchy za to sejo izklopi animacije, zameglitev in sence in ti to enkrat pove z obvestilom. _Appearance > Animations On_ jih prinese nazaj in Omarchy si to zapomni tudi za poznejše seje.

Če želiš preklop preveriti iz skripte, uporabi `omarchy toggle enabled`, ki odgovori s svojo izhodno kodo:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Večina preklopov je datoteka z zastavico pod `~/.local/state/omarchy/toggles/`. Zastavice so poimenovane po izklopljenem stanju (`screensaver-off`, `suspend-off`, `bar-off`), zato njihova prisotnost pomeni, da je funkcija onemogočena.

### Kazalniki v zgornji vrstici

Ko je način vklopljen, dobiš majhen glif na sredini zgornje vrstice ob uri. Klikni ga, da način spet izklopiš. Glej [kazalniki](09-the-top-bar.md#indicators) za to, kaj pomeni vsak od njih in kako jih obdržati vedno vidne.

### Nočna luč

Nočna luč segreje zaslon na 4000K, ponovni preklop pa ga vrne na 6500K. Preklopi jo iz menija preklopov (`Super + Ctrl + O`) ali z `omarchy toggle nightlight`. Poganja jo program, imenovan hyprsunset, ki ga preklop zažene zate, če še ne teče.

Privzeto zaslon ostane nedotaknjen, dokler ne zahtevaš topline. Če želiš raje, da se preklaplja po uri, odpri _Setup > Config > Hyprsunset_ in profil zamenjaj s časovnim profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Nato zaženi hyprsunset ob prijavi tako, da v `~/.config/hypr/autostart.lua` dodaš `o.launch_on_start("hyprsunset")`. Par 4000K/6500K, ki ga uporablja preklop, je fiksen, zato je _Setup > Config > Hyprsunset_ tudi kraj, kamor greš, če želiš drugačno temperaturo.

### Ne moti

`Super + Ctrl + Alt + ,` utiša obvestila in medtem ko je vklopljeno, v zgornji vrstici sedi kazalnik prečrtanega zvonca. Nič se ne izgubi: utišana obvestila se zadržijo in `Super + Shift + Alt + ,` zadnjih nekaj vrne nazaj na zaslon. Glej [utišanje obvestil](12-notices.md#silencing-notifications) za to, kaj še vedno pride skozi.

### Nedejavnost

Ko prenehaš uporabljati stroj, se ohranjevalnik zaslona zažene po dveh minutah in pol, zaslon pa se zaklene po petih. Časovni nastavitvi sta blok `idle` na najvišji ravni v `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obe številki sta sekundi, šteti od trenutka, ko si postal nedejaven, in ne ena od druge. Tako s privzetimi nastavitvami zaklenjeni zaslon prevzame pri petih minutah, ne glede na to, ali je ohranjevalnik zaslona tekel ali ne. Shrani datoteko in lupina nove časovne nastavitve prevzame takoj.

Če ohranjevalnik zaslona odpraviš pred rokom za zaklepanje, to šteje kot dejavnost in čakajoče zaklepanje se prekliče. Ne bo te zaklenilo ven zgolj zato, ker si pogledal na svoj stroj.

Če želiš zaklepanje ob nedejavnosti povsem ustaviti, `Super + Ctrl + I` (ali `omarchy toggle idle`) vklopi ostani buden in v zgornji vrstici se prikaže kazalnik skodelice kave. Tega pritisni pred dolgo predstavitvijo ali gradnjo, ki jo želiš spremljati. Pritisni ga znova, da se vrneš v običajno stanje. `omarchy toggle idle status` izpiše trenutno stanje kot JSON, če ga potrebuješ iz skripte.

Tu gre za zaklepanje in ohranjevalnik zaslona, ne za napajanje. Začasna zaustavitev in mirovanje imata svojo nastavitev v [spanje sistema](37-system-sleep.md).

### Ohranjevalnik zaslona

Ohranjevalnik zaslona v Omarchy je umetnost ASCII, ki teče skozi naključne besedilne učinke, en primerek na monitor. Zapre ga vsaka tipka, klik, drsenje ali premik miške.

Zaženeš ga lahko na zahtevo iz _System > Screensaver_ (`Super + Esc` odpre meni System), kar ga prisilno prikaže, tudi če si ohranjevalnik zaslona ob nedejavnosti izklopil. Privzeto nima lastne bližnjice.

`omarchy toggle screensaver` izklopi tistega ob nedejavnosti, če želiš raje iti naravnost od dela do zaklenjenega stanja.

Logotip, ki ga riše, lahko spremeniš pod _Appearance > Branding > Screensaver_. Naloži png ali svg in Omarchy ju pretvori v ASCII. Glej [blagovna podoba](42-branding.md).

Tisti se imenuje Terminal Effects in je privzeti, ni pa edini. Izberi _Medusa_ pod _Appearance > Screensaver_ za prosojne meduze, ki plavajo proti svetlobi, v barvah tvoje teme. Ko enega izbereš, se takoj prikaže.

_Install_ pod seznamom doda enega iz repozitorija git (`omarchy screensaver install <url>`), _Update_ in _Remove_ pa se prikažeta, ko imaš kakšnega svojega. Ali pa naj ti ga tvoj agent naredi iz nič: prosi za leteče opekače, zvezdno polje ali kar koli, česar se prijetno spominjaš, in skill omarchy-make-screensaver poskrbi od tam naprej. Ohranjevalnik zaslona, ki ga je naredil nekdo drug, je koda, ki teče na tvojem stroju, kot [vtičnik](46-shell-plugins.md), zato nameščaj od ljudi, ki jim zaupaš. Na stroju brez GPU za risanje, kot je večina virtualnih strojev, Omarchy prikaže Terminal Effects, ne glede na to, kaj si izbral.

### Zaklenjeni zaslon

`Super + Ctrl + L` zaklene stroj. To zažene zaklenjeni zaslon iz lupine Omarchy, zatemni zaslon, ponastavi postavitev tipkovnice na prvo, da gesla ne tipkaš v napačni abecedi, in, če ga imaš zagnanega, spotoma zaklene 1Password.

Zaklenjeni zaslon sprejme geslo, sprejel pa bo tudi prstni odtis, ko ga nastaviš. To in druge načine preverjanja pristnosti pokriva [preverjanje pristnosti s strojno opremo](38-hardware-authentication.md).

`omarchy lock screen layout` izbere, kako izgleda: `field` za samo polje za geslo, `clock` za veliko uro čez njega, `corner` za majhno uro v kotu ali `splash` za isti zaslon, ki odklene tvoj pogon. `omarchy lock screen blur off` pusti ozadje ostro in `omarchy-shell lock preview` prikaže rezultat brez zaklepanja. Nekatere teme prinesejo svoj zaklenjeni zaslon in tvoj je nazaj, ko preklopiš na naslednjo temo. Če čez njega izbereš drug videz, `omarchy lock screen layout theme` vrne nazaj tistega od teme.
