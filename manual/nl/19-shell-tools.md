# Shell-tools

Naast de standaard Linux-tools levert Omarchy ook een stel verbeterde shell-tools. Dit zijn de belangrijkste.

## fzf

[fzf](https://junegunn.github.io/fzf/) geeft je fuzzy zoeken naar bestanden via de `ff`-alias. Ga naar een willekeurige map, typ `ff`, en je kunt fuzzy je weg vinden naar elk bestand in die boom, terwijl je aan de rechterkant een preview ziet van de bestanden die je aan het filteren bent.

Je kunt `Ctrl + R` gebruiken om met fzf fuzzy te zoeken in je opdrachtgeschiedenis.

Neovim heeft dezelfde soort fuzzy bestandszoeker ingebouwd op `Space Space`.

De volledige handleiding vind je via `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) is een vervanging voor cd. Het onthoudt de mappen waar je bent geweest, zodat je er de volgende keer makkelijker naartoe kunt springen. Stel dat je één keer `cd ~/.config/omarchy` doet. De volgende keer kun je gewoon `cd omarchy` doen (of zelfs alleen `cd oma`), en Zoxide brengt je er direct naartoe.

De volledige handleiding vind je via `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) doorzoekt de inhoud van bestanden met `rg <pattern> <path>`, zoals `rg Controller app/` om alle vermeldingen van `Controller` in de map app te vinden.

Deze tool wordt ook gebruikt door Neovim wanneer je `Space S G` typt.

De volledige handleiding vind je via `man rg`.

## eza

[eza](https://eza.rocks/) is een vervanging voor ls. Het geeft je mapoverzichten met meer informatie, kleur en pictogrammen. Standaard is eza gealiast als ls. Je kunt ook `lt` gebruiken om een overzicht te krijgen van twee niveaus diep geneste mappen. `lsa` geeft je een overzicht inclusief verborgen bestanden. En `lta` een genest overzicht met verborgen bestanden.

De volledige handleiding vind je via `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) is een makkelijker te gebruiken vervanging voor `find`. Gebruik `fd person.rb` om een bestand met de naam `person.rb` binnen de huidige boom te vinden. `fd person.rb /` doorzoekt het volledige bestandssysteem. `fd person.rb / -H` doorzoekt het volledige bestandssysteem, inclusief verborgen mappen.

De volledige handleiding vind je via `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) is `cat` met syntaxaccentuering, regelnummers en paginering. Voer `bat somefile.rb` uit en je snapt waarom het moeilijk is om nog terug te gaan. Het doet ook stilletjes elders werk voor je: het is wat je man pages kleurt, en wat de previews in `ff` rendert.

De volledige handleiding vind je via `man bat`.

## tldr

[tldr](https://tldr.sh/) is het tegengif voor man pages die openen met drie schermen geschiedenis voordat je één enkel voorbeeld te zien krijgt. `tldr tar` geeft je het handjevol aanroepen dat je eigenlijk wilde.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) downloadt video van YouTube en honderden andere sites. `yt-dlp <url>` haalt de best beschikbare kwaliteit binnen in de huidige map.

De volledige handleiding vind je via `man yt-dlp`.

## try

[try](https://github.com/tobi/try) maakt het makkelijk om programmeerexperimenten te beheren met mappen met een datumstempel. Alle experimenten leven in `~/Work/tries` en je hebt er toegang toe via `try`.

Omarchy voegt de `bin/`-map van een project niet automatisch toe aan `PATH`. Voer vertrouwde projectlokale tools uit met een expliciet relatief pad, zoals `bin/rails` of `./bin/dev`.
