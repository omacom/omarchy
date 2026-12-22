# Shell-værktøjer

Ud over de almindelige Linux-værktøjer leveres Omarchy også med en række forbedrede værktøjer til shellen, kommandolinjen du skriver på i terminalen. Her er de vigtigste.

| Værktøj | Hvad det gør |
| --- | --- |
| `ff` (fzf) | Find filer med fuzzy-søgning |
| `cd` (Zoxide) | Hop til mapper, du har været i |
| `rg` (ripgrep) | Søg i filers indhold |
| `ls` (eza) | Vis mapper |
| `fd` | Find filer efter navn |
| `bat` | Vis en fil med syntaksfremhævning |
| `tldr` | Korte eksempler til enhver kommando |
| `yt-dlp` | Download video |
| `try` | Hold styr på programmeringseksperimenter |

## fzf

[fzf](https://junegunn.github.io/fzf/) giver dig fuzzy-søgning efter filer via aliaset `ff`. Gå til en hvilken som helst mappe, skriv `ff`, og du kan fuzzy-søge dig frem til enhver fil i det træ, mens du i højre side ser en forhåndsvisning af de filer, du indsnævrer søgningen til.

Du kan bruge `Ctrl + R` til at bruge fzf til at fuzzy-søge i din kommandohistorik.

Neovim har den samme slags fuzzy-filfinder indbygget på `Space Space`.

Hele manualen finder du via `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) er en erstatning for cd. Den husker de mapper, du har været i, så du lettere kan hoppe til dem næste gang. Lad os sige, at du én gang kører `cd ~/.config/omarchy`. Næste gang kan du bare køre `cd omarchy` (eller endda bare `cd oma`), og Zoxide fører dig direkte derhen.

Hele manualen finder du via `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) søger i filers indhold ved hjælp af `rg <pattern> <path>`, f.eks. `rg Controller app/` for at finde alle omtaler af `Controller` i mappen app.

Dette værktøj bruges også af Neovim, når du trykker på `Space S G`.

Hele manualen finder du via `man rg`.

## eza

[eza](https://eza.rocks/) er en erstatning for ls. Den giver dig mappeoversigter med flere oplysninger, farver og ikoner. Som standard er eza blevet til et alias for ls. Du kan også bruge `lt` til at få en oversigt over to niveauer af indlejring. `lsa` giver dig en oversigt inklusive skjulte filer. Og `lta` en indlejret oversigt med skjulte filer.

Hele manualen finder du via `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) er en erstatning for `find`, der er nemmere at bruge. Brug `fd person.rb` til at finde en fil ved navn `person.rb` i det aktuelle træ. `fd person.rb /` søger i hele filsystemet. `fd person.rb / -H` søger i hele filsystemet, inklusive skjulte mapper.

Hele manualen finder du via `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) er `cat` med syntaksfremhævning, linjenumre og paging. Kør `bat somefile.rb`, så forstår du, hvorfor det er svært at gå tilbage. Den arbejder også stille for dig andre steder: Det er den, der farvelægger dine man-sider (manualerne, du åbner med `man`), og den, der gengiver forhåndsvisningerne i `ff`.

Hele manualen finder du via `man bat`.

## tldr

[tldr](https://tldr.sh/) er modgiften mod man-sider, der åbner med tre skærmbilleder historie, før de viser dig et eneste eksempel. `tldr tar` giver dig den håndfuld kald, du faktisk ville have.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) downloader video fra YouTube og hundredvis af andre websteder. `yt-dlp <url>` henter den bedst tilgængelige kvalitet til den aktuelle mappe.

Hele manualen finder du via `man yt-dlp`.

## try

[try](https://github.com/tobi/try) gør det nemt at holde styr på programmeringseksperimenter med datomærkede mapper. Alle eksperimenter bor i `~/Work/tries`, og du kan få adgang til dem via `try`.

## Projekters bin-mapper

Omarchy tilføjer ikke automatisk et projekts `bin/`-mappe til `PATH`. Kør betroede projektlokale værktøjer med en eksplicit relativ sti, f.eks. `bin/rails` eller `./bin/dev`.
