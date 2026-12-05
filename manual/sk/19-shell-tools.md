# Nástroje shellu

Okrem štandardných linuxových nástrojov sa Omarchy dodáva aj s množstvom vylepšených nástrojov shellu. Tu sú tie kľúčové.

## fzf

[fzf](https://junegunn.github.io/fzf/) vám prináša fuzzy vyhľadávanie súborov cez alias `ff`. Prejdite do ľubovoľného adresára, napíšte `ff` a môžete fuzzy vyhľadávaním nájsť ľubovoľný súbor v danom strome, pričom na pravej strane vidíte náhľad súborov, na ktoré výber zužujete.

Pomocou `Ctrl + R` môžete cez fzf fuzzy vyhľadávať v histórii príkazov.

Neovim má rovnaký druh fuzzy vyhľadávača súborov zabudovaný na `Space Space`.

Úplný manuál nájdete cez `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) je náhrada za cd. Pamätá si adresáre, v ktorých ste boli, takže nabudúce do nich môžete ľahšie skočiť. Povedzme, že raz urobíte `cd ~/.config/omarchy`. Nabudúce môžete urobiť len `cd omarchy` (alebo dokonca len `cd oma`) a Zoxide vás zavedie priamo tam.

Úplný manuál nájdete cez `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) prehľadáva obsah súborov pomocou `rg <pattern> <path>`, napríklad `rg Controller app/` nájde všetky zmienky o `Controller` v adresári app.

Tento nástroj používa aj Neovim, keď napíšete `Space S G`.

Úplný manuál nájdete cez `man rg`.

## eza

[eza](https://eza.rocks/) je náhrada za ls. Prináša výpisy adresárov s viacerými informáciami, farbami a ikonami. V predvolenom nastavení je eza aliasovaná ako ls. Môžete použiť aj `lt` na získanie výpisu s dvomi úrovňami vnorena. `lsa` vám dá výpis vrátane skrytých súborov. A `lta` vnorený výpis so skrytými súbormi.

Úplný manuál nájdete cez `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) je náhrada za `find`, ktorá sa používa ľahšie. Použite `fd person.rb` na nájdenie súboru s názvom `person.rb` v aktuálnom strome. `fd person.rb /` prehľadá celý súborový systém. `fd person.rb / -H` prehľadá celý súborový systém vrátane skrytých adresárov.

Úplný manuál nájdete cez `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) je `cat` so zvýrazňovaním syntaxe, číslami riadkov a stránkovaním. Spustite `bat somefile.rb` a uvidíte, prečo je ťažké vrátiť sa späť. Potichu za vás robí prácu aj inde: farbí vaše man stránky a vykresľuje náhľady v `ff`.

Úplný manuál nájdete cez `man bat`.

## tldr

[tldr](https://tldr.sh/) je protiliek na man stránky, ktoré sa otvárajú tromi obrazovkami histórie, než vám ukážu jediný príklad. `tldr tar` vám dá hŕstku volaní, ktoré ste skutočne chceli.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) sťahuje video z YouTube a stoviek ďalších stránok. `yt-dlp <url>` stiahne najlepšiu dostupnú kvalitu do aktuálneho adresára.

Úplný manuál nájdete cez `man yt-dlp`.

## try

[try](https://github.com/tobi/try) uľahčuje správu programátorských experimentov pomocou adresárov s dátumovou pečiatkou. Všetky experimenty žijú v `~/Work/tries` a môžete k nim pristupovať cez `try`.

Omarchy automaticky nepridáva adresár `bin/` projektu do `PATH`. Dôveryhodné lokálne nástroje projektu spúšťajte s explicitnou relatívnou cestou, napríklad `bin/rails` alebo `./bin/dev`.
