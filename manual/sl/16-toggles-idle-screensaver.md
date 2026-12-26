# Preklopi, nedejavnost in ohranjevalnik zaslona

Veliko tega, kar spreminjaš iz dneva v dan, v resnici ni nastavitev. Je način, ki ga vklopiš za eno uro in nato spet izklopiš: nočna svetloba, ko delaš pozno, ne moti, ko predstavljaš, ostani buden, ko nekaj gledaš. Omarchy jim pravi preklopi in vsi delujejo na enak način: bližnjica na tipkovnici, vnos v meniju in ukaz, vsi zadenejo isto stikalo.

To poglavje pokriva tudi, kaj se zgodi, ko se odmakneš: ohranjevalnik zaslona, zaklep ob nedejavnosti in zaklenjeni zaslon.

### Meni preklopov

`Super + Ctrl + O` odpre _Trigger > Toggle_ neposredno, lahko pa prideš tja tudi iz menija Omarchy (`Super + Space`). Stikala za videz namizja so zraven, pod _Appearance_.

Iz terminala so ista stikala `omarchy toggle <thing>`. Zaženi samo `omarchy toggle`, da vidiš celotno skupino.

| Preklop | Bližnjica | Ukaz |
| ------ | ------ | ------- |
| Nočna svetloba | — | `omarchy toggle nightlight` |
| Utišanje obvestil | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Ostani buden (brez zaklepa ob nedejavnosti) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Zajem ob sesutju | — | `omarchy toggle crash-capture` |
| Ohranjevalnik zaslona | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) sinhronizacija teme | — | `omarchy toggle theme sync` |
| Zgornja vrstica | `Super + Shift + Space` | `omarchy toggle bar` |
| Celozaslonsko namizje (brez vrstice, brez vrzeli) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacije, zameglitev in sence | — | `omarchy toggle animations` |
| Sledilna ploščica | `Touchpad Toggle` key | `omarchy device touchpad` |
| Zaslon na dotik | — | `omarchy device touchscreen` |
| Začasna zaustavitev | — | `omarchy toggle suspend` |
| Hibridni GPU | — | `omarchy device gpu hybrid` |

Stikala za sledilno ploščico, zaslon na dotik in hibridni GPU so pod _Trigger > Hardware_ (`Super + Ctrl + H`) in ne pod Toggle, saj se prikažejo le, če to strojno opremo dejansko imaš. Sledilna ploščica ali zaslon na dotik, ki ju izklopiš, ostaneta izklopljena tudi po ponovnem zagonu.

_Appearance_ vsebuje zgornjo vrstico (pod _Menu Bar_) in animacije ter še nekaj stvari, ki niso ukazi `omarchy toggle`, a se obnašajo enako: odstotek baterije v zgornji vrstici, privzeto postavitev delovnih prostorov in pod _Windows_ vrzeli med okni (`Super + Shift + Backspace`) ter kvadratno razmerje za 1 okno (`Super + Ctrl + Backspace`).

Ko namizje nima GPU za risanje in mora namesto tega risati s CPU, kot na računalnikih Mac, katerih GPU še ni podprt, v večini navideznih strojev ali ko se grafični gonilnik ne naloži, Omarchy za to sejo izklopi animacije, zameglitev in sence in ti to enkrat sporoči z obvestilom. _Appearance > Animations On_ jih vrne nazaj in Omarchy si to zapomni tudi za poznejše seje.

Če želiš preklop preveriti iz skripta, uporabi `omarchy toggle enabled`, ki odgovori z izhodno kodo:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Večina preklopov je datoteka z zastavico pod `~/.local/state/omarchy/toggles/`. Zastavice so poimenovane po izklopljenem stanju (`screensaver-off`, `suspend-off`, `bar-off`), zato njihova prisotnost pomeni, da je funkcija onemogočena.

### Kazalniki v zgornji vrstici

Ko je način vklopljen, se na sredini zgornje vrstice ob uri prikaže majhen glif. Klikni ga, da način spet izklopiš. Glej [kazalniki](09-the-top-bar.md#indicators) za pomen vsakega od njih in kako poskrbiš, da so vedno vidni.

### Nočna svetloba

Nočna svetloba ogreje zaslon na 4000K, ponovni preklop pa ga vrne na 6500K. Preklopi jo iz menija preklopov (`Super + Ctrl + O`) ali z `omarchy toggle nightlight`. Poganja jo program hyprsunset, ki ga preklop zažene namesto tebe, če še ne teče.

Zaslon privzeto ostane nedotaknjen, dokler ne zahtevaš topline. Če želiš, da se preklopi po uri, odpri _Setup > Config > Hyprsunset_ in zamenjaj profil s časovnim profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Nato zaženi hyprsunset ob prijavi tako, da v `~/.config/hypr/autostart.lua` dodaš `o.launch_on_start("hyprsunset")`. Par 4000K/6500K, ki ga uporablja preklop, je fiksen, zato je _Setup > Config > Hyprsunset_ tudi mesto, kamor greš, če želiš drugačno temperaturo.

### Ne moti

`Super + Ctrl + Alt + ,` utiša obvestila, medtem ko je vklopljeno, pa v zgornji vrstici sedi kazalnik prečrtanega zvonca. Nič ni izgubljeno: utišana obvestila so zadržana, `Super + Shift + Alt + ,` pa zadnjih nekaj vrne na zaslon. Glej [utišanje obvestil](12-notices.md#silencing-notifications) za to, kaj vseeno pride skozi.

### Nedejavnost

Ko prenehaš uporabljati računalnik, se ohranjevalnik zaslona zažene po dveh minutah in pol, zaslon pa se zaklene po petih. Časi so blok `idle` na najvišji ravni v `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obe številki sta sekundi, šteti od trenutka, ko si postal nedejaven, in ne ena od druge. S privzetimi nastavitvami torej zaklenjeni zaslon prevzame po petih minutah, ne glede na to, ali se je ohranjevalnik zaslona zagnal ali ne. Shrani datoteko in lupina bo nove čase takoj prevzela.

Če ohranjevalnik zaslona zavrneš pred rokom za zaklep, to šteje kot dejavnost in čakajoči zaklep se prekliče. Ne bo te zaklenilo zunaj, če samo pogledaš na računalnik.

Če želiš zaklepanje ob nedejavnosti povsem ustaviti, `Super + Ctrl + I` (ali `omarchy toggle idle`) vklopi način ostani buden, v zgornji vrstici pa se prikaže kazalnik skodelice kave. Tega pritisni pred dolgo predstavitvijo ali gradnjo, ki jo želiš spremljati. Pritisni ga znova, da se vrneš v normalno stanje. `omarchy toggle idle status` izpiše trenutno stanje kot JSON, če ga potrebuješ iz skripta.

Tu gre za zaklepanje in ohranjevalnik zaslona, ne za napajanje. Začasna zaustavitev in hibernacija imata svojo nastavitev v [spanje sistema](37-system-sleep.md).

### Ohranjevalnik zaslona

Ohranjevalnik zaslona v Omarchy je umetnost ASCII, ki teče skozi naključne besedilne učinke, en primerek na monitor. Zapre ga katera koli tipka, klik, drsenje ali premik miške.

Zaženeš ga lahko na zahtevo iz _System > Screensaver_ (`Super + Esc` odpre meni System), kar ga vsili na zaslon, tudi če si ohranjevalnik ob nedejavnosti izklopil. Privzeto nima svoje bližnjice.

`omarchy toggle screensaver` izklopi tistega ob nedejavnosti, če greš raje naravnost iz dela v zaklenjeno stanje.

Logotip, ki ga riše, lahko spremeniš pod _Appearance > Branding > Screensaver_. Naloži png ali svg in Omarchy ga bo pretvoril v ASCII. Glej [blagovna podoba](42-branding.md).

Ta se imenuje Terminal Effects in je privzeti, ni pa edini. Izberi _Medusa_ pod _Appearance > Screensaver_ za prosojne meduze, ki plavajo proti svetlobi, v barvah tvoje teme. Ko enega izbereš, se takoj prikaže.

_Install_ pod seznamom doda enega iz repozitorija git (`omarchy screensaver install <url>`), _Update_ in _Remove_ pa se prikažeta, ko imaš nekaj svojih. Ali pa naj ti ga tvoj agent naredi iz nič: prosi za leteče opekače, zvezdno polje ali kar koli, česar se rad spominjaš, in veščina omarchy-make-screensaver prevzame od tam naprej. Ohranjevalnik zaslona, ki ga je naredil nekdo drug, je koda, ki teče na tvojem računalniku, kot [vtičnik](46-shell-plugins.md), zato nameščaj samo od ljudi, ki jim zaupaš. Na računalniku brez GPU za risanje, kot je večina navideznih strojev, Omarchy prikaže Terminal Effects, ne glede na to, kaj si izbral.

### Zaklenjeni zaslon

`Super + Ctrl + L` zaklene računalnik. To zažene zaklenjeni zaslon iz lupine Omarchy, zatemni zaslon, ponastavi postavitev tipkovnice na prvo, da gesla ne vnašaš v napačni abecedi, in, če teče, ob izhodu zaklene 1Password.

Zaklenjeni zaslon sprejme geslo, sprejel pa bo tudi prstni odtis, ko ga nastaviš. To in druge načine preverjanja pristnosti pokriva [preverjanje pristnosti s strojno opremo](38-hardware-authentication.md).
