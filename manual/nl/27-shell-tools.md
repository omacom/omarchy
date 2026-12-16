# Shell-tools

Naast de standaard Linux-tools levert Omarchy ook een heleboel verbeterde tools voor de shell, de opdrachtregel waar je in de terminal op typt. Dit zijn de belangrijkste.

| Tool | Wat het doet |
| --- | --- |
| `ff` (fzf) | Bestanden fuzzy zoeken |
| `cd` (Zoxide) | Naar mappen springen waar je al bent geweest |
| `rg` (ripgrep) | De inhoud van bestanden doorzoeken |
| `ls` (eza) | Mappen weergeven |
| `fd` | Bestanden zoeken op naam |
| `bat` | Een bestand tonen met syntaxmarkering |
| `tldr` | Korte voorbeelden voor elk commando |
| `yt-dlp` | Video downloaden |
| `try` | Programmeerexperimenten op orde houden |

## fzf

[fzf](https://junegunn.github.io/fzf/) geeft je fuzzy finding van bestanden via de `ff`-alias. Ga naar een willekeurige map, typ `ff`, en je kunt fuzzy je weg zoeken naar elk bestand in die boom, terwijl je aan de rechterkant een preview ziet van de bestanden waar je je zoekopdracht op aan het verfijnen bent.

Je kunt `Ctrl + R` gebruiken om met fzf fuzzy door je commandogeschiedenis te zoeken.

Neovim heeft dezelfde soort fuzzy bestandszoeker ingebouwd op `Space Space`.

De volledige handleiding vind je via `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) is een vervanging voor cd. Het onthoudt de mappen waar je bent geweest, zodat je er de volgende keer makkelijker naartoe kunt springen. Stel dat je één keer `cd ~/.config/omarchy` doet. De volgende keer kun je gewoon `cd omarchy` doen (of zelfs gewoon `cd oma`), en Zoxide brengt je er rechtstreeks naartoe.

De volledige handleiding vind je via `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) doorzoekt de inhoud van bestanden met `rg <pattern> <path>`, zoals `rg Controller app/` om alle vermeldingen van `Controller` in de map app te vinden.

Deze tool wordt ook door Neovim gebruikt wanneer je `Space S G` typt.

De volledige handleiding vind je via `man rg`.

## eza

[eza](https://eza.rocks/) is een vervanging voor ls. Het geeft je mapoverzichten met meer informatie, kleur en pictogrammen. Standaard is eza gealiased als ls. Je kunt ook `lt` gebruiken om een overzicht te krijgen van twee niveaus diep geneste mappen. `lsa` geeft je een overzicht inclusief verborgen bestanden. En `lta` een genest overzicht met verborgen bestanden.

De volledige handleiding vind je via `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) is een makkelijker te gebruiken vervanging voor `find`. Gebruik `fd person.rb` om een bestand met de naam `person.rb` in de huidige boom te vinden. `fd person.rb /` doorzoekt het hele bestandssysteem. `fd person.rb / -H` doorzoekt het hele bestandssysteem, inclusief verborgen mappen.

De volledige handleiding vind je via `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) is `cat` met syntaxmarkering, regelnummers en paging. Voer `bat somefile.rb` uit en je ziet waarom het moeilijk is om nog terug te gaan. Het doet ook elders stilletjes werk voor je: het is wat je man pages kleurt (de handleidingen die je opent met `man`), en wat de previews in `ff` rendert.

De volledige handleiding vind je via `man bat`.

## tldr

[tldr](https://tldr.sh/) is het tegengif voor man pages die openen met drie schermen geschiedenis voordat ze je ook maar één voorbeeld laten zien. `tldr tar` geeft je het handjevol aanroepen dat je eigenlijk wilde.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) downloadt video van YouTube en honderden andere sites. `yt-dlp <url>` haalt de best beschikbare kwaliteit binnen in de huidige map.

De volledige handleiding vind je via `man yt-dlp`.

## try

[try](https://github.com/tobi/try) maakt het makkelijk om programmeerexperimenten te beheren met mappen met een datumstempel. Alle experimenten staan in `~/Work/tries` en je kunt ze openen via `try`.

## bin-mappen van projecten

Omarchy voegt de `bin/`-map van een project niet automatisch toe aan `PATH`. Voer vertrouwde projectlokale tools uit met een expliciet relatief pad, zoals `bin/rails` of `./bin/dev`.
