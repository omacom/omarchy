# Komandinės eilutės įrankiai

Be standartinių Linux įrankių, Omarchy taip pat prideda krūvą patobulintų įrankių, skirtų shell — komandinei eilutei, į kurią rašote terminale. Štai svarbiausi iš jų.

| Įrankis | Ką jis daro |
| --- | --- |
| `ff` (fzf) | Neryškioji failų paieška |
| `cd` (Zoxide) | Peršokimas į katalogus, kuriuose jau buvote |
| `rg` (ripgrep) | Paieška failų turinyje |
| `ls` (eza) | Katalogų sąrašo rodymas |
| `fd` | Failų paieška pagal pavadinimą |
| `bat` | Failo rodymas su sintaksės paryškinimu |
| `tldr` | Trumpi bet kurios komandos pavyzdžiai |
| `yt-dlp` | Vaizdo įrašų atsisiuntimas |
| `try` | Programavimo eksperimentų tvarkos palaikymas |

## fzf

[fzf](https://junegunn.github.io/fzf/) suteikia neryškiąją failų paiešką per `ff` slapyvardį. Pereikite į bet kurį katalogą, įveskite `ff` ir galėsite neryškiai susirasti bet kurį failą tame medyje, dešinėje pusėje matydami failų, iki kurių siaurinate paiešką, peržiūrą.

Galite naudoti `Ctrl + R`, kad su fzf neryškiai ieškotumėte savo komandų istorijoje.

Neovim turi tokios pačios rūšies neryškiosios failų paieškos įrankį, įdiegtą ir pasiekiamą per `Space Space`.

Visą vadovą rasite per `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) yra cd pakaitalas. Jis prisimena katalogus, kuriuose buvote, todėl kitą kartą į juos pereiti daug lengviau. Tarkime, vieną kartą įvykdote `cd ~/.config/omarchy`. Kitą kartą galėsite tiesiog įvykdyti `cd omarchy` (ar net tiesiog `cd oma`), ir Zoxide nuves jus tiesiai ten.

Visą vadovą rasite per `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) ieško failų turinyje naudodamas `rg <pattern> <path>`, pavyzdžiui, `rg Controller app/`, kad rastų visus `Controller` paminėjimus kataloge app.

Šį įrankį taip pat naudoja Neovim, kai įvedate `Space S G`.

Visą vadovą rasite per `man rg`.

## eza

[eza](https://eza.rocks/) yra ls pakaitalas. Jis pateikia katalogų sąrašus su daugiau informacijos, spalvomis ir piktogramomis. Pagal numatytuosius nustatymus eza yra susietas slapyvardžiu kaip ls. Taip pat galite naudoti `lt`, kad gautumėte dviejų lygių gylio įdėjimo sąrašą. `lsa` pateikia sąrašą kartu su paslėptais failais. O `lta` — įdėtą sąrašą su paslėptais failais.

Visą vadovą rasite per `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) yra lengviau naudojamas `find` pakaitalas. Naudokite `fd person.rb`, kad rastumėte failą pavadinimu `person.rb` dabartiniame medyje. `fd person.rb /` ieškos visoje failų sistemoje. `fd person.rb / -H` ieško visoje failų sistemoje, įskaitant paslėptus katalogus.

Visą vadovą rasite per `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) yra `cat` su sintaksės paryškinimu, eilučių numeriais ir puslapiavimu. Paleiskite `bat somefile.rb` ir suprasite, kodėl sunku grįžti atgal. Jis tyliai dirba už jus ir kitur: būtent jis nuspalvina jūsų man puslapius (vadovus, kuriuos atidarote su `man`) ir atvaizduoja peržiūras `ff`.

Visą vadovą rasite per `man bat`.

## tldr

[tldr](https://tldr.sh/) yra priešnuodis man puslapiams, kurie prasideda trimis ekranais istorijos, dar neparodę nė vieno pavyzdžio. `tldr tar` pateikia tą saujelę iškvietimų, kurių iš tikrųjų norėjote.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) atsisiunčia vaizdo įrašus iš YouTube ir šimtų kitų svetainių. `yt-dlp <url>` į dabartinį katalogą parsiunčia geriausią prieinamą kokybę.

Visą vadovą rasite per `man yt-dlp`.

## try

[try](https://github.com/tobi/try) leidžia lengvai tvarkyti programavimo eksperimentus kataloguose su datos žyma. Visi eksperimentai gyvena `~/Work/tries`, o juos pasiekti galite per `try`.

## Projekto bin katalogai

Omarchy automatiškai neprideda projekto `bin/` katalogo į `PATH`. Patikimus vietinius projekto įrankius paleiskite nurodydami aiškų santykinį kelią, pavyzdžiui, `bin/rails` arba `./bin/dev`.
