# Nástroje shellu

Kromě standardních linuxových nástrojů Omarchy dodává také řadu vylepšených nástrojů pro shell, příkazový řádek, do kterého píšete v terminálu. Tady jsou ty hlavní.

| Nástroj | Co dělá |
| --- | --- |
| `ff` (fzf) | Fuzzy vyhledávání souborů |
| `cd` (Zoxide) | Skákání do adresářů, ve kterých jste už byli |
| `rg` (ripgrep) | Prohledávání obsahu souborů |
| `ls` (eza) | Výpis adresářů |
| `fd` | Hledání souborů podle názvu |
| `bat` | Zobrazení souboru se zvýrazněním syntaxe |
| `tldr` | Krátké příklady pro libovolný příkaz |
| `yt-dlp` | Stahování videa |
| `try` | Udržování pořádku v programátorských experimentech |

## fzf

[fzf](https://junegunn.github.io/fzf/) vám přes alias `ff` poskytne fuzzy vyhledávání souborů. Přejděte do libovolného adresáře, napište `ff` a budete moci fuzzy vyhledáváním najít cestu k libovolnému souboru v daném stromu, přičemž na pravé straně uvidíte náhled souborů, na které zužujete výběr.

Pomocí `Ctrl + R` můžete fzf použít k fuzzy prohledávání historie příkazů.

Neovim má stejný druh fuzzy vyhledávače souborů vestavěný na `Space Space`.

Úplnou příručku najdete přes `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) je náhrada za cd. Pamatuje si adresáře, ve kterých jste byli, takže do nich příště snadněji přeskočíte. Řekněme, že jednou uděláte `cd ~/.config/omarchy`. Příště stačí udělat jen `cd omarchy` (nebo dokonce jen `cd oma`) a Zoxide vás vezme přímo tam.

Úplnou příručku najdete přes `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) prohledává obsah souborů pomocí `rg <pattern> <path>`, například `rg Controller app/` najde všechny zmínky o `Controller` v adresáři app.

Tento nástroj používá také Neovim, když napíšete `Space S G`.

Úplnou příručku najdete přes `man rg`.

## eza

[eza](https://eza.rocks/) je náhrada za ls. Poskytne vám výpisy adresářů s více informacemi, barvami a ikonami. Ve výchozím nastavení je eza aliasována jako ls. Můžete také použít `lt` pro výpis dvou úrovní vnoření. `lsa` vám dá výpis včetně skrytých souborů. A `lta` vnořený výpis se skrytými soubory.

Úplnou příručku najdete přes `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) je snáze použitelná náhrada za `find`. Pomocí `fd person.rb` najdete soubor s názvem `person.rb` v aktuálním stromu. `fd person.rb /` prohledá celý souborový systém. `fd person.rb / -H` prohledá celý souborový systém včetně skrytých adresářů.

Úplnou příručku najdete přes `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) je `cat` se zvýrazněním syntaxe, čísly řádků a stránkováním. Spusťte `bat somefile.rb` a uvidíte, proč je těžké se vracet zpět. Tiše pro vás také odvádí práci jinde: je to právě on, kdo barví vaše man stránky (příručky, které otevíráte pomocí `man`), a kdo vykresluje náhledy v `ff`.

Úplnou příručku najdete přes `man bat`.

## tldr

[tldr](https://tldr.sh/) je protilék na man stránky, které začínají třemi obrazovkami historie, než vám ukážou jediný příklad. `tldr tar` vám dá hrstku způsobů použití, které jste skutečně chtěli.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) stahuje video z YouTube a stovek dalších webů. `yt-dlp <url>` stáhne do aktuálního adresáře nejlepší dostupnou kvalitu.

Úplnou příručku najdete přes `man yt-dlp`.

## try

[try](https://github.com/tobi/try) usnadňuje správu programátorských experimentů pomocí adresářů označených datem. Všechny experimenty jsou uloženy v `~/Work/tries` a můžete k nim přistupovat přes `try`.

## Adresáře bin projektu

Omarchy nepřidává adresář `bin/` projektu do `PATH` automaticky. Důvěryhodné lokální nástroje projektu spouštějte s explicitní relativní cestou, například `bin/rails` nebo `./bin/dev`.
