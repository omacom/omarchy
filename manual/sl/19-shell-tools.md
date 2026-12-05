# Orodja lupine

Poleg standardnih orodij za Linux Omarchy prinaša tudi kopico izboljšanih orodij lupine. Tukaj so ključna.

## fzf

[fzf](https://junegunn.github.io/fzf/) ti omogoča mehko iskanje datotek prek vzdevka `ff`. Pojdi v katerikoli imenik, vtipkaj `ff` in lahko boš z mehkim iskanjem prišel do katerekoli datoteke v tem drevesu, medtem ko boš na desni strani videl predogled datotek, na katere zožuješ izbor.

Z uporabo `Ctrl + R` lahko z fzf mehko iščeš po zgodovini ukazov.

Neovim ima enako vrsto mehkega iskalnika datotek vgrajeno na `Space Space`.

Celoten priročnik najdeš prek `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) je zamenjava za cd. Zapomni si imenike, v katerih si bil, da lahko naslednjič lažje skočiš vanje. Recimo, da enkrat izvedeš `cd ~/.config/omarchy`. Naslednjič lahko narediš samo `cd omarchy` (ali celo samo `cd oma`) in Zoxide te bo popeljal neposredno tja.

Celoten priročnik najdeš prek `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) išče po vsebini datotek z uporabo `rg <pattern> <path>`, na primer `rg Controller app/` za iskanje vseh omemb `Controller` v imeniku app.

To orodje uporablja tudi Neovim, ko vtipkaš `Space S G`.

Celoten priročnik najdeš prek `man rg`.

## eza

[eza](https://eza.rocks/) je zamenjava za ls. Omogoča izpise imenikov z več informacijami, barvami in ikonami. Privzeto je eza nastavljen kot vzdevek za ls. Uporabiš lahko tudi `lt` za izpis dveh ravni gnezdenja. `lsa` ti da izpis, ki vključuje skrite datoteke. In `lta` gnezden izpis s skritimi datotekami.

Celoten priročnik najdeš prek `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) je lažje uporabna zamenjava za `find`. Uporabi `fd person.rb` za iskanje datoteke z imenom `person.rb` v trenutnem drevesu. `fd person.rb /` bo preiskal celoten datotečni sistem. `fd person.rb / -H` preišče celoten datotečni sistem, vključno s skritimi imeniki.

Celoten priročnik najdeš prek `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) je `cat` z osvetljevanjem sintakse, številkami vrstic in paginacijo. Poženi `bat somefile.rb` in videl boš, zakaj se je težko vrniti nazaj. Tiho opravlja delo zate tudi drugje: on barva tvoje strani man in upodablja predoglede v `ff`.

Celoten priročnik najdeš prek `man bat`.

## tldr

[tldr](https://tldr.sh/) je protistrup za strani man, ki se odprejo s tremi zasloni zgodovine, preden ti pokažejo en sam primer. `tldr tar` ti da peščico klicev, ki si jih dejansko želel.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) prenese video z YouTube in na stotine drugih spletnih mest. `yt-dlp <url>` prenese najboljšo razpoložljivo kakovost v trenutni imenik.

Celoten priročnik najdeš prek `man yt-dlp`.

## try

[try](https://github.com/tobi/try) olajša upravljanje programerskih poskusov z imeniki, označenimi z datumom. Vsi poskusi živijo v `~/Work/tries` in do njih lahko dostopaš prek `try`.

Omarchy imenika `bin/` projekta ne doda samodejno v `PATH`. Zaupanja vredna lokalna orodja projekta poženi z izrecno relativno potjo, kot je `bin/rails` ali `./bin/dev`.
