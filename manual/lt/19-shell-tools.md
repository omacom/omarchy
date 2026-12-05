# Komandinės eilutės įrankiai

Be standartinių Linux įrankių, Omarchy taip pat pateikiama su krūva patobulintų komandinės eilutės įrankių. Štai svarbiausi iš jų.

## fzf

[fzf](https://junegunn.github.io/fzf/) suteikia jums neraiškią failų paiešką per `ff` slapyvardį. Nueikite į bet kurį katalogą, įveskite `ff` ir galėsite neraiškios paieškos būdu pasiekti bet kurį failą tame medyje, dešinėje pusėje matydami failų, iki kurių siaurinate paiešką, peržiūrą.

Galite naudoti `Ctrl + R`, kad per fzf neraiškiai ieškotumėte savo komandų istorijoje.

Neovim turi tokį patį neraiškų failų ieškiklį, įtaisytą ant `Space Space`.

Visą vadovą rasite per `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) yra cd pakaitalas. Jis atsimena katalogus, kuriuose buvote, kad kitą kartą galėtumėte lengviau į juos peršokti. Tarkime, kartą atliekate `cd ~/.config/omarchy`. Kitą kartą galite tiesiog atlikti `cd omarchy` (arba net tik `cd oma`), ir Zoxide nuves jus tiesiai ten.

Visą vadovą rasite per `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) ieško failų turinio naudodamas `rg <pattern> <path>`, pavyzdžiui, `rg Controller app/` randa visus `Controller` paminėjimus kataloge app.

Šį įrankį taip pat naudoja Neovim, kai įvedate `Space S G`.

Visą vadovą rasite per `man rg`.

## eza

[eza](https://eza.rocks/) yra ls pakaitalas. Jis pateikia jums katalogų sąrašus su daugiau informacijos, spalvomis ir piktogramomis. Pagal numatytuosius nustatymus eza buvo susieta slapyvardžiu kaip ls. Taip pat galite naudoti `lt`, kad gautumėte dviejų lygių įdėjimo gylio sąrašą. `lsa` pateikia jums sąrašą su paslėptais failais. O `lta` — įdėtą sąrašą su paslėptais failais.

Visą vadovą rasite per `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) yra lengviau naudojamas `find` pakaitalas. Naudokite `fd person.rb`, kad rastumėte failą pavadinimu `person.rb` dabartiniame medyje. `fd person.rb /` ieškos visoje failų sistemoje. `fd person.rb / -H` ieško visoje failų sistemoje, įskaitant paslėptus katalogus.

Visą vadovą rasite per `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) yra `cat` su sintaksės paryškinimu, eilučių numeriais ir puslapiavimu. Paleiskite `bat somefile.rb` ir pamatysite, kodėl sunku grįžti atgal. Jis taip pat tyliai dirba už jus kitur: būtent jis nuspalvina jūsų man puslapius ir atvaizduoja peržiūras `ff`.

Visą vadovą rasite per `man bat`.

## tldr

[tldr](https://tldr.sh/) yra priešnuodis man puslapiams, kurie prasideda trimis ekranais istorijos, prieš parodydami jums vienintelį pavyzdį. `tldr tar` pateikia jums tą saujelę iškvietimų, kurių iš tikrųjų norėjote.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) atsisiunčia vaizdo įrašus iš YouTube ir šimtų kitų svetainių. `yt-dlp <url>` į dabartinį katalogą parsiunčia geriausios prieinamos kokybės įrašą.

Visą vadovą rasite per `man yt-dlp`.

## try

[try](https://github.com/tobi/try) leidžia lengvai tvarkyti programavimo eksperimentus su datos žyma pažymėtais katalogais. Visi eksperimentai gyvena `~/Work/tries` ir galite juos pasiekti per `try`.

Omarchy automatiškai neprideda projekto `bin/` katalogo į `PATH`. Paleiskite patikimus projekte esančius įrankius su aiškiu santykiniu keliu, pavyzdžiui, `bin/rails` arba `./bin/dev`.
