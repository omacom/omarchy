# Nástroje shellu

Okrem štandardných linuxových nástrojov Omarchy dodáva aj kopu vylepšených nástrojov pre shell, príkazový riadok, do ktorého píšete v termináli. Tu sú tie kľúčové.

| Nástroj | Čo robí |
| --- | --- |
| `ff` (fzf) | Fuzzy vyhľadávanie súborov |
| `cd` (Zoxide) | Preskakovanie do adresárov, v ktorých ste už boli |
| `rg` (ripgrep) | Vyhľadávanie v obsahu súborov |
| `ls` (eza) | Výpis adresárov |
| `fd` | Vyhľadávanie súborov podľa názvu |
| `bat` | Zobrazenie súboru so zvýraznením syntaxe |
| `tldr` | Krátke príklady pre akýkoľvek príkaz |
| `yt-dlp` | Sťahovanie videa |
| `try` | Udržiavanie poriadku v programátorských experimentoch |

## fzf

[fzf](https://junegunn.github.io/fzf/) vám poskytuje fuzzy vyhľadávanie súborov cez alias `ff`. Prejdite do ľubovoľného adresára, napíšte `ff` a budete môcť fuzzy vyhľadávaním prejsť k akémukoľvek súboru v danom strome, pričom na pravej strane uvidíte náhľad súborov, na ktoré výber zužujete.

Pomocou `Ctrl + R` môžete použiť fzf na fuzzy vyhľadávanie vo vašej histórii príkazov.

Neovim má rovnaký druh fuzzy vyhľadávača súborov zabudovaný na `Space Space`.

Úplný manuál nájdete cez `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) je náhrada za cd. Pamätá si adresáre, v ktorých ste boli, takže nabudúce do nich môžete ľahšie preskočiť. Povedzme, že raz urobíte `cd ~/.config/omarchy`. Nabudúce môžete urobiť len `cd omarchy` (alebo dokonca len `cd oma`) a Zoxide vás vezme priamo tam.

Úplný manuál nájdete cez `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) vyhľadáva v obsahu súborov pomocou `rg <pattern> <path>`, napríklad `rg Controller app/` nájde všetky zmienky o `Controller` v adresári app.

Tento nástroj používa aj Neovim, keď napíšete `Space S G`.

Úplný manuál nájdete cez `man rg`.

## eza

[eza](https://eza.rocks/) je náhrada za ls. Dáva vám výpisy adresárov s viacerými informáciami, farbami a ikonami. Štandardne je eza aliasovaná ako ls. Môžete použiť aj `lt` na získanie výpisu dvoch úrovní vnorenia. `lsa` vám dá výpis vrátane skrytých súborov. A `lta` vnorený výpis so skrytými súbormi.

Úplný manuál nájdete cez `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) je ľahšie použiteľná náhrada za `find`. Použite `fd person.rb` na nájdenie súboru s názvom `person.rb` v aktuálnom strome. `fd person.rb /` prehľadá celý súborový systém. `fd person.rb / -H` prehľadá celý súborový systém vrátane skrytých adresárov.

Úplný manuál nájdete cez `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) je `cat` so zvýraznením syntaxe, číslami riadkov a stránkovaním. Spustite `bat somefile.rb` a uvidíte, prečo je ťažké vrátiť sa späť. Potichu pre vás robí prácu aj inde: je to to, čo farbí vaše man stránky (manuály, ktoré otvárate pomocou `man`), a to, čo vykresľuje náhľady v `ff`.

Úplný manuál nájdete cez `man bat`.

## tldr

[tldr](https://tldr.sh/) je protiliek na man stránky, ktoré začínajú tromi obrazovkami histórie, než vám ukážu jediný príklad. `tldr tar` vám dá tú hŕstku volaní, ktoré ste skutočne chceli.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) sťahuje video z YouTube a stoviek ďalších stránok. `yt-dlp <url>` stiahne najlepšiu dostupnú kvalitu do aktuálneho adresára.

Úplný manuál nájdete cez `man yt-dlp`.

## try

[try](https://github.com/tobi/try) uľahčuje správu programátorských experimentov s adresármi označenými dátumom. Všetky experimenty žijú v `~/Work/tries` a môžete k nim pristupovať cez `try`.

## Projektové adresáre bin

Omarchy nepridáva adresár `bin/` projektu do `PATH` automaticky. Dôveryhodné lokálne nástroje projektu spúšťajte s explicitnou relatívnou cestou, napríklad `bin/rails` alebo `./bin/dev`.
