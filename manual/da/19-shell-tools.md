# Shell-værktøjer

Ud over de almindelige Linux-værktøjer leveres Omarchy også med en række forbedrede shell-værktøjer. Her er de vigtigste.

## fzf

[fzf](https://junegunn.github.io/fzf/) giver dig fuzzy-søgning efter filer via aliaset `ff`. Gå til en vilkårlig mappe, skriv `ff`, og du kan fuzzy-søge dig frem til enhver fil i det træ, mens du ser en forhåndsvisning af de filer, du indsnævrer til, i højre side.

Du kan bruge `Ctrl + R` til at bruge fzf til at fuzzy-søge i din kommandohistorik.

Neovim har den samme slags fuzzy-filsøger indbygget på `Space Space`.

Den fulde manual findes via `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) er en erstatning for cd. Den husker de mapper, du har været i, så du lettere kan springe til dem næste gang. Lad os sige, at du én gang kører `cd ~/.config/omarchy`. Næste gang kan du bare køre `cd omarchy` (eller endda bare `cd oma`), og Zoxide tager dig direkte derhen.

Den fulde manual findes via `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) søger i filers indhold ved hjælp af `rg <pattern> <path>`, f.eks. `rg Controller app/` for at finde alle omtaler af `Controller` i mappen app.

Dette værktøj bruges også af Neovim, når du trykker på `Space S G`.

Den fulde manual findes via `man rg`.

## eza

[eza](https://eza.rocks/) er en erstatning for ls. Den giver dig mappeoversigter med flere oplysninger, farver og ikoner. Som standard er eza aliaset som ls. Du kan også bruge `lt` til at få en oversigt med to niveauer af indlejring. `lsa` giver dig en oversigt inklusive skjulte filer. Og `lta` en indlejret oversigt med skjulte filer.

Den fulde manual findes via `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) er en nemmere erstatning for `find`. Brug `fd person.rb` til at finde en fil ved navn `person.rb` i det aktuelle træ. `fd person.rb /` søger i hele filsystemet. `fd person.rb / -H` søger i hele filsystemet, inklusive skjulte mapper.

Den fulde manual findes via `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) er `cat` med syntaksfremhævning, linjenumre og paging. Kør `bat somefile.rb`, og du vil se, hvorfor det er svært at gå tilbage. Den arbejder også stille for dig andre steder: det er den, der farver dine man-sider, og den, der gengiver forhåndsvisningerne i `ff`.

Den fulde manual findes via `man bat`.

## tldr

[tldr](https://tldr.sh/) er modgiften mod man-sider, der åbner med tre skærmbilleder historie, før de viser dig et eneste eksempel. `tldr tar` giver dig den håndfuld kald, du faktisk ville have.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) downloader video fra YouTube og hundredvis af andre websteder. `yt-dlp <url>` henter den bedste tilgængelige kvalitet til den aktuelle mappe.

Den fulde manual findes via `man yt-dlp`.

## try

[try](https://github.com/tobi/try) gør det nemt at håndtere programmeringseksperimenter med datostemplede mapper. Alle eksperimenter ligger i `~/Work/tries`, og du kan tilgå dem via `try`.

Omarchy tilføjer ikke automatisk et projekts `bin/`-mappe til `PATH`. Kør betroede projektlokale værktøjer med en eksplicit relativ sti, f.eks. `bin/rails` eller `./bin/dev`.
