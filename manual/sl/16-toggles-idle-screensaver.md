# Preklopi, nedejavnost in ohranjevalnik zaslona

Veliko tega, kar spreminjaš iz dneva v dan, pravzaprav ni nastavitev. Je način, ki ga vklopiš za eno uro in nato spet izklopiš: nočna svetloba, ko delaš pozno, ne moti, ko predstavljaš, ostani buden, ko nekaj gledaš. Omarchy tem pravi preklopi in vsi delujejo enako: bližnjica, vnos v meniju in ukaz, vsi zadenejo isto stikalo.

To poglavje pokriva tudi, kaj se zgodi, ko se odmakneš: ohranjevalnik zaslona, zaklepanje ob nedejavnosti in zaklenjeni zaslon.

### Meni preklopov

`Super + Ctrl + O` neposredno odpre _Trigger > Toggle_, ali pa tja prideš iz menija Omarchy (`Super + Space`). Stikala za videz namizja so zraven, pod _Appearance_.

Iz terminala so ista stikala `omarchy toggle <thing>`. Zaženi samo `omarchy toggle`, da vidiš celotno skupino.

| Preklop | Bližnjica | Ukaz |
| ------ | ------ | ------- |
| Nočna svetloba | — | `omarchy toggle nightlight` |
| Utišaj obvestila | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Ostani buden (brez zaklepanja ob nedejavnosti) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Zajem ob sesutju | — | `omarchy toggle crash-capture` |
| Ohranjevalnik zaslona | — | `omarchy toggle screensaver` |
| Sinhronizacija teme [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Zgornja vrstica | `Super + Shift + Space` | `omarchy toggle bar` |
| Celozaslonsko namizje (brez vrstice, brez vrzeli) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacije, zameglitev in sence | — | `omarchy toggle animations` |
| Sledilna ploščica | tipka `Touchpad Toggle` | `omarchy device touchpad` |
| Zaslon na dotik | — | `omarchy device touchscreen` |
| Zaustavitev | — | `omarchy toggle suspend` |
| Hibridni GPU | — | `omarchy device gpu hybrid` |

Stikala za sledilno ploščico, zaslon na dotik in hibridni GPU so pod _Trigger > Hardware_ (`Super + Ctrl + H`) in ne pod Toggle, saj se prikažejo le, ko to strojno opremo dejansko imaš. Sledilna ploščica ali zaslon na dotik, ki ga izklopiš, ostane izklopljen tudi po ponovnem zagonu.

_Appearance_ vsebuje zgornjo vrstico (pod _Menu Bar_) in animacije, pa tudi nekaj stvari, ki niso ukazi `omarchy toggle`, a se obnašajo enako: odstotek baterije v zgornji vrstici, privzeto postavitev delovnih prostorov ter pod _Windows_ vrzeli med okni (`Super + Shift + Backspace`) in kvadratno razmerje za 1 okno (`Super + Ctrl + Backspace`).

Kadar namizje nima GPU-ja za risanje in mora risati s CPU-jem, kot na Macih, katerih GPU še ni podprt, v večini virtualnih strojev ali ko se grafični gonilnik ne naloži, Omarchy za to sejo izklopi animacije, zameglitev in sence in ti to enkrat sporoči z obvestilom. _Appearance > Animations On_ jih vrne, Omarchy pa si to zapomni tudi za poznejše seje.

Če želiš preklop preveriti iz skripta, uporabi `omarchy toggle enabled`, ki odgovori s svojo izhodno kodo:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Večina preklopov je datoteka z zastavico pod `~/.local/state/omarchy/toggles/`. Zastavice so poimenovane po izklopljenem stanju (`screensaver-off`, `suspend-off`, `bar-off`), zato njihova prisotnost pomeni, da je funkcija onemogočena.

### Kazalniki v zgornji vrstici

Ko je način vklopljen, dobiš majhen glif na sredini zgornje vrstice poleg ure. Klikni ga, da način spet izklopiš. Glej [kazalniki](09-the-top-bar.md#indicators), kaj pomeni vsak od njih in kako jih ohraniš vedno vidne.

### Nočna svetloba

Nočna svetloba zaslon ogreje na 4000K, ponovni preklop pa ga vrne na 6500K. Preklopiš jo iz menija preklopov (`Super + Ctrl + O`) ali z `omarchy toggle nightlight`. Poganja jo program hyprsunset, ki ga preklop zažene namesto tebe, če še ne teče.

Privzeto zaslon ostane nedotaknjen, dokler ne zahtevaš topline. Če želiš, da preklaplja po uri, odpri _Setup > Config > Hyprsunset_ in profil zamenjaj s časovnim profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Nato hyprsunset zaženi ob prijavi tako, da dodaš `o.launch_on_start("hyprsunset")` v `~/.config/hypr/autostart.lua`. Par 4000K/6500K, ki ga uporablja preklop, je fiksen, zato je _Setup > Config > Hyprsunset_ tudi kraj, kamor greš, če želiš drugačno temperaturo.

### Ne moti

`Super + Ctrl + Alt + ,` utiša obvestila, kazalnik prečrtanega zvonca pa je v zgornji vrstici, dokler je vklopljeno. Nič ni izgubljeno: utišana obvestila so zadržana, `Super + Shift + Alt + ,` pa zadnjih nekaj vrne na zaslon. Glej [utišanje obvestil](12-notices.md#silencing-notifications), kaj še vedno pride skozi.

### Nedejavnost

Ko stroj prenehaš uporabljati, se ohranjevalnik zaslona zažene po dveh minutah in pol, zaslon pa se zaklene po petih. Časa sta blok `idle` na najvišji ravni v `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obe številki sta sekundi, šteti od trenutka, ko si postal nedejaven, ne ena od druge. S privzetimi nastavitvami torej zaklenjeni zaslon prevzame pri petih minutah, ne glede na to, ali je ohranjevalnik zaslona tekel ali ne. Shrani datoteko in lupina nove čase prevzame takoj.

Če ohranjevalnik zaslona zavrneš pred rokom za zaklepanje, to šteje kot dejavnost in čakajoče zaklepanje je preklicano. Ne zaklene te samo zato, ker si pogledal proti svojemu stroju.

Da zaklepanje ob nedejavnosti popolnoma ustaviš, `Super + Ctrl + I` (ali `omarchy toggle idle`) vklopi način ostani buden, v zgornji vrstici pa se prikaže kazalnik skodelice kave. Tega pritisni pred dolgo predstavitvijo ali gradnjo, ki jo želiš spremljati. Pritisni ga znova, da se vrneš v običajno stanje. `omarchy toggle idle status` izpiše trenutno stanje kot JSON, če ga potrebuješ iz skripta.

Tu gre za zaklepanje in ohranjevalnik zaslona, ne za napajanje. Zaustavitev in hibernacija imata svojo nastavitev v [spanje sistema](37-system-sleep.md).

### Ohranjevalnik zaslona

Omarchyjev ohranjevalnik zaslona je umetnost ASCII, ki teče skozi naključne besedilne učinke, en primerek na monitor. Zapre ga vsaka tipka, klik, pomik ali premik miške.

Na zahtevo ga lahko zaženeš iz _System > Screensaver_ (`Super + Esc` odpre meni System), kar ga vsili tudi, če si ohranjevalnik ob nedejavnosti izklopil. Privzeto nima lastne bližnjice.

`omarchy toggle screensaver` izklopi tistega ob nedejavnosti, če greš raje naravnost od dela do zaklenjenega zaslona.

Logotip, ki ga riše, lahko spremeniš pod _Appearance > Branding > Screensaver_. Naloži png ali svg in Omarchy ga pretvori v ASCII. Glej [blagovna podoba](42-branding.md).

Tisti se imenuje Terminal Effects in je privzeti, ni pa edini. Pod _Appearance > Screensaver_ izberi _Medusa_ za prosojne meduze, ki plavajo proti svetlobi, v barvah tvoje teme. Ko enega izbereš, se takoj prikaže.

_Install_ pod seznamom doda enega iz skladišča git (`omarchy screensaver install <url>`), _Update_ in _Remove_ pa se prikažeta, ko imaš nekaj svojih. Ali pa naj ti ga tvoj agent naredi od nič: prosi za leteče opekače, zvezdno polje ali kar koli, česar se rad spominjaš, in veščina omarchy-make-screensaver nadaljuje od tam. Ohranjevalnik zaslona, ki ga je naredil nekdo drug, je koda, ki teče na tvojem stroju, kot [vtičnik](46-shell-plugins.md), zato nameščaj le od ljudi, ki jim zaupaš. Na stroju brez GPU-ja za risanje, kot je večina virtualnih strojev, Omarchy prikaže Terminal Effects, ne glede na to, kaj si izbral.

### Zaklenjeni zaslon

`Super + Ctrl + L` zaklene stroj. To zažene zaklenjeni zaslon iz lupine Omarchy, zatemni zaslon, ponastavi postavitev tipkovnice na prvo, da gesla ne tipkaš v napačni abecedi, in, če ga imaš zagnanega, ob izhodu zaklene 1Password.

Zaklenjeni zaslon sprejme geslo, sprejel pa bo tudi prstni odtis, ko ga nastaviš. To in druge načine overjanja pokriva [overjanje s strojno opremo](38-hardware-authentication.md).

`omarchy lock screen layout` izbere njegov videz: `field` za samo polje za geslo, `clock` za veliko uro nad njim, `corner` za majhno uro v kotu ali `splash` za isti zaslon, ki odklene tvoj pogon. `omarchy lock screen blur off` pusti ozadje ostro, `omarchy-shell lock preview` pa pokaže rezultat brez zaklepanja. Nekatere teme prinesejo svoj zaklenjeni zaslon, tvoj pa se vrne, ko preklopiš na naslednjo temo.
