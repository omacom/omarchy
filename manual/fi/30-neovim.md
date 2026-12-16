# Neovim

[Neovim](https://neovim.io/) on näppäimistöllä ohjattava tekstieditori, joka toimii terminaalissa. Se ei ole uusissa asennuksissa oletuseditori (se on [Plain](20-guis.md#plain)), mutta se tulee asennettuna täydellisen kokoonpanon, `omarchy-nvim`-paketin, kanssa, joka on viritetty rakkaudella esittelemään parasta, mihin suoraan paketista on mahdollista päästä. Ilman että sinun tarvitsee kirjoittaa riviäkään konfiguraatiota! Se on rakennettu [LazyVimin](https://www.lazyvim.org/) päälle, joka on Neovim-lisäosien ja -konfiguraatioiden jakelu. Se on mahtava.

Neovim on moderni toteutus [vi-editorista](<https://en.wikipedia.org/wiki/Vi_(text_editor)>), jonka Bill Joy loi jo vuonna 1976. Se on modaalinen editori, jossa syöttötila ja komentotila on erotettu toisistaan, ja se on melkoinen supervoima, kun opit edes osan uskomattoman syvästä näppäinkomentovalikoimasta. Mutta oppimiskäyrä on myös melkoinen!

## Neovimin käynnistäminen

Neovimia on yleensä helpointa käyttää terminaalista siirtymällä hakemistoon, jossa haluat työskennellä, ja kirjoittamalla `n`. `n` on `nvim`-komennon alias, joka avaa oletuksena nykyisen hakemiston. Voit avata yksittäisen tiedoston komennolla `n myfile.txt`.

`Super + Shift + N` käynnistää oletuseditorisi, joka on uusissa asennuksissa Plain. Valitse Neovim kohdassa _Setup > Defaults > Editor_, jos haluat sen käynnistävän sen sijaan Neovimin.

## vimin oppiminen

Jos vim-tyylinen muokkaaminen on sinulle täysin uutta, suosittelen tutustumaan [ThePrimeagenin Vim As Your Editor -sarjaan](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) YouTubessa. Se opettaa sinulle perusteet. Tiedä vain, että toisin kuin tutummissa valtavirran editoreissa, perusosaamisen saavuttaminen vimillä vie sinulta pidempään. Mutta kun saavutat sen, myös hyöty on suurempi.

Jos haluat oppia vimin peruskielen, olen kirjoittanut [kolmiosaisesta syntaksista](https://world.hey.com/dhh/wonderful-vi-a1d034d3) ja siitä, miten teet niitä sairaita komboja!

Neovim on käytännössä loputtomasti konfiguroitavissa. Jos haluat todella mennä överiksi, voit luoda oman Neovim-konfiguraatiosi alusta asti. Typecraftilta löytyy loistava kurssi [Neovimin määrittämisestä alusta alkaen](https://www.youtube.com/watch?v=zHTeCSVAFNY). Ja [ThePrimeagenilla on myös sellainen](https://www.youtube.com/watch?v=w7i4amO_zaE).

## LazyVimin perusteet

En aio opettaa sinulle vimiä tässä lyhyessä johdannossa, mutta voin näyttää sinulle muutaman LazyVimin perusasian ja sen, miten siinä liikutaan.

Ensin Neovimissa on ajatus leader-näppäimestä. Se on käytännössä portti kaikkiin komentoihin. LazyVim on asettanut sen `Space`-näppäimeksi. Paina siis vain sitä, odota sekunti, niin näet joukon vaihtoehtoja selitettynä suoraan siinä.

Tässä on muutamia peruskomentoja, joita käytän koko ajan:

- `Space Space` - Etsi sumeasti mitä tahansa tiedostoa nykyisestä hakemistosta.
- `Space S G` - Hae kaikista tiedostoista grepillä, esikatselun kera.
- `Space E` - Näytä tai piilota tiedostopuu.
- `Ctrl + W W` - Hyppää tiedostopuusta editoriin ja takaisin.
- `Shift + H` - Siirry vasemmalle avoimien välilehtien välillä (vim kutsuu niitä puskureiksi).
- `Shift + L` - Siirry oikealle avoimien välilehtien välillä.
- `Space B D` - Sulje välilehti.
- `Space B O` - Sulje kaikki muut välilehdet paitsi nykyinen.
- `Space G G` - Käynnistä LazyGit kelluvassa ruudussa nykyisestä hakemistosta.
- `Space U W` - Vaihda pehmeän rivityksen tilaa.

Kun olet tiedostopuussa (`Space E` näyttää sen, `Ctrl + W W` hyppää sinne), voit lisätä uuden tiedoston näppäimellä `a` tai uuden hakemiston näppäimellä `A`. Paina `?` puussa nähdäksesi kaikki komennot.

Näet kaikki mahdolliset komennot [LazyVimin näppäinkarttasivulla](https://www.lazyvim.org/keymaps), ja yllä olevat löytyvät myös [pikanäppäinviitteestä](10-hotkeys.md#neovim-w-lazyvim).

## Neovimin käyttäminen sudo-muokkauksiin

Jos sinun täytyy muokata tiedostoja, joita voit muuttaa vain järjestelmänvalvojana (root), suorita `sudoedit /etc/sudoers.d/00-sudo-only-file`. Se avaa oletuseditorisi, joten aseta Neovim kohdassa _Setup > Defaults > Editor_, jos haluat sen sinne kaikkine lisäosineen.
