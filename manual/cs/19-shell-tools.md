# Nástroje shellu

Kromě standardních linuxových nástrojů Omarchy obsahuje také řadu vylepšených nástrojů shellu. Tady jsou ty hlavní.

## fzf

[fzf](https://junegunn.github.io/fzf/) vám umožní fuzzy vyhledávání souborů pomocí aliasu `ff`. Přejděte do libovolného adresáře, napište `ff` a budete moci fuzzy vyhledáváním najít jakýkoli soubor v daném stromu, přičemž na pravé straně uvidíte náhled souborů, na které zužujete výběr.

Pomocí `Ctrl + R` můžete fzf použít k fuzzy vyhledávání v historii příkazů.

Neovim má stejný typ fuzzy vyhledávače souborů vestavěný na `Space Space`.

Úplný manuál najdete pomocí `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) je náhrada za cd. Pamatuje si adresáře, ve kterých jste byli, takže se do nich příště můžete snadněji vrátit. Řekněme, že jednou zadáte `cd ~/.config/omarchy`. Příště už můžete zadat jen `cd omarchy` (nebo dokonce jen `cd oma`) a Zoxide vás vezme rovnou tam.

Úplný manuál najdete pomocí `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) prohledává obsah souborů pomocí `rg <pattern> <path>`, například `rg Controller app/` najde všechny zmínky o `Controller` v adresáři app.

Tento nástroj používá také Neovim, když napíšete `Space S G`.

Úplný manuál najdete pomocí `man rg`.

## eza

[eza](https://eza.rocks/) je náhrada za ls. Poskytuje vám výpisy adresářů s větším množstvím informací, barvami a ikonami. Ve výchozím nastavení je eza nastavena jako alias pro ls. Pomocí `lt` také získáte výpis dvou úrovní vnoření. `lsa` vám poskytne výpis včetně skrytých souborů. A `lta` vnořený výpis se skrytými soubory.

Úplný manuál najdete pomocí `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) je snáze použitelná náhrada za `find`. Pomocí `fd person.rb` najdete soubor s názvem `person.rb` v aktuálním stromu. `fd person.rb /` prohledá celý souborový systém. `fd person.rb / -H` prohledá celý souborový systém včetně skrytých adresářů.

Úplný manuál najdete pomocí `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) je `cat` se zvýrazňováním syntaxe, čísly řádků a stránkováním. Spusťte `bat somefile.rb` a uvidíte, proč je těžké se vracet zpět. Tiše za vás také odvádí práci jinde: je to to, co barví vaše manuálové stránky, a to, co vykresluje náhledy v `ff`.

Úplný manuál najdete pomocí `man bat`.

## tldr

[tldr](https://tldr.sh/) je lék na manuálové stránky, které začínají třemi obrazovkami historie, než vám ukážou jediný příklad. `tldr tar` vám poskytne tu hrstku použití, která jste ve skutečnosti chtěli.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) stahuje video z YouTube a stovek dalších webů. `yt-dlp <url>` stáhne nejlepší dostupnou kvalitu do aktuálního adresáře.

Úplný manuál najdete pomocí `man yt-dlp`.

## try

[try](https://github.com/tobi/try) usnadňuje správu programovacích experimentů v adresářích označených datem. Všechny experimenty žijí v `~/Work/tries` a můžete k nim přistupovat pomocí `try`.

Omarchy nepřidává adresář `bin/` projektu do `PATH` automaticky. Důvěryhodné nástroje lokální pro projekt spouštějte s explicitní relativní cestou, například `bin/rails` nebo `./bin/dev`.
