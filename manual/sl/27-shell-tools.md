# Lupinska orodja

Poleg standardnih orodij za Linux Omarchy prinaša tudi kup izboljšanih orodij za lupino, ukazno vrstico, v katero tipkate v terminalu. Tukaj so ključna.

| Orodje | Kaj počne |
| --- | --- |
| `ff` (fzf) | Mehko iskanje datotek |
| `cd` (Zoxide) | Skok v imenike, v katerih ste že bili |
| `rg` (ripgrep) | Iskanje po vsebini datotek |
| `ls` (eza) | Izpis imenikov |
| `fd` | Iskanje datotek po imenu |
| `bat` | Prikaz datoteke z označevanjem sintakse |
| `tldr` | Kratki primeri za kateri koli ukaz |
| `yt-dlp` | Prenos videoposnetkov |
| `try` | Urejanje programerskih poskusov |

## fzf

[fzf](https://junegunn.github.io/fzf/) vam prek vzdevka `ff` omogoča mehko iskanje datotek. Pojdite v kateri koli imenik, vtipkajte `ff` in lahko boste z mehkim iskanjem prišli do katere koli datoteke v tem drevesu, medtem ko boste na desni strani videli predogled datotek, med katerimi zožujete izbor.

Z `Ctrl + R` lahko z fzf mehko iščete po zgodovini ukazov.

Neovim ima enako vrsto mehkega iskalnika datotek vgrajeno na `Space Space`.

Celoten priročnik najdete prek `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) je zamenjava za cd. Zapomni si imenike, v katerih ste bili, da lahko naslednjič lažje skočite vanje. Recimo, da enkrat izvedete `cd ~/.config/omarchy`. Naslednjič lahko preprosto izvedete `cd omarchy` (ali celo samo `cd oma`) in Zoxide vas bo pripeljal naravnost tja.

Celoten priročnik najdete prek `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) išče po vsebini datotek z uporabo `rg <pattern> <path>`, na primer `rg Controller app/` za iskanje vseh omemb `Controller` v imeniku app.

To orodje uporablja tudi Neovim, ko vtipkate `Space S G`.

Celoten priročnik najdete prek `man rg`.

## eza

[eza](https://eza.rocks/) je zamenjava za ls. Omogoča izpise imenikov z več informacijami, barvami in ikonami. Privzeto je eza nastavljen kot vzdevek za ls. Uporabite lahko tudi `lt` za izpis dveh ravni gnezdenja. `lsa` vam da izpis vključno s skritimi datotekami. In `lta` gnezden izpis s skritimi datotekami.

Celoten priročnik najdete prek `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) je preprostejša zamenjava za `find`. Uporabite `fd person.rb`, da najdete datoteko z imenom `person.rb` v trenutnem drevesu. `fd person.rb /` bo preiskal celoten datotečni sistem. `fd person.rb / -H` preišče celoten datotečni sistem, vključno s skritimi imeniki.

Celoten priročnik najdete prek `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) je `cat` z označevanjem sintakse, številkami vrstic in straničenjem. Zaženite `bat somefile.rb` in videli boste, zakaj se je težko vrniti. Tiho opravlja delo za vas tudi drugje: to je tisto, kar obarva vaše strani man (priročnike, ki jih odprete z `man`), in kar upodablja predoglede v `ff`.

Celoten priročnik najdete prek `man bat`.

## tldr

[tldr](https://tldr.sh/) je protistrup za strani man, ki se odprejo s tremi zasloni zgodovine, preden vam pokažejo en sam primer. `tldr tar` vam da tistih nekaj načinov uporabe, ki ste jih dejansko želeli.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) prenaša videoposnetke z YouTube in stotin drugih spletnih mest. `yt-dlp <url>` prenese najboljšo razpoložljivo kakovost v trenutni imenik.

Celoten priročnik najdete prek `man yt-dlp`.

## try

[try](https://github.com/tobi/try) olajša upravljanje programerskih poskusov z imeniki, označenimi z datumom. Vsi poskusi živijo v `~/Work/tries` in do njih lahko dostopate prek `try`.

## Imeniki bin v projektu

Omarchy imenika `bin/` v projektu ne doda samodejno v `PATH`. Zaupanja vredna lokalna orodja projekta zaženite z izrecno relativno potjo, na primer `bin/rails` ali `./bin/dev`.
