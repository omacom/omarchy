# Skalverktyg

Utöver de vanliga Linux-verktygen levereras Omarchy också med ett gäng förbättrade skalverktyg. Här är de viktigaste.

## fzf

[fzf](https://junegunn.github.io/fzf/) ger dig fuzzysökning av filer via aliaset `ff`. Gå till valfri katalog, skriv `ff`, så kan du fuzzysöka dig fram till valfri fil i det trädet, samtidigt som du ser en förhandsgranskning av filerna du sållar fram på höger sida.

Du kan använda `Ctrl + R` för att använda fzf till att fuzzysöka igenom din kommandohistorik.

Neovim har samma sorts fuzziga filfinnare inbyggd på `Space Space`.

Den fullständiga manualen hittar du via `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) är en ersättning för cd. Den minns katalogerna du har varit i, så att du lättare kan hoppa till dem nästa gång. Säg att du gör `cd ~/.config/omarchy` en gång. Nästa gång kan du bara göra `cd omarchy` (eller till och med bara `cd oma`), så tar Zoxide dig direkt dit.

Den fullständiga manualen hittar du via `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) söker igenom innehållet i filer med `rg <pattern> <path>`, som `rg Controller app/` för att hitta alla omnämnanden av `Controller` i katalogen app.

Det här verktyget används också av Neovim när du skriver `Space S G`.

Den fullständiga manualen hittar du via `man rg`.

## eza

[eza](https://eza.rocks/) är en ersättning för ls. Den ger dig kataloglistningar med mer information, färg och ikoner. Som standard har eza aliasats som ls. Du kan också använda `lt` för att få en listning med två nivåers nästling. `lsa` ger dig en listning inklusive dolda filer. Och `lta` en nästlad listning med dolda filer.

Den fullständiga manualen hittar du via `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) är en mer lättanvänd ersättning för `find`. Använd `fd person.rb` för att hitta en fil som heter `person.rb` i det aktuella trädet. `fd person.rb /` söker igenom hela filsystemet. `fd person.rb / -H` söker igenom hela filsystemet, inklusive dolda kataloger.

Den fullständiga manualen hittar du via `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) är `cat` med syntaxmarkering, radnummer och sidvisning. Kör `bat somefile.rb` så förstår du varför det är svårt att gå tillbaka. Den gör också tyst jobb åt dig på andra ställen: det är den som färglägger dina man-sidor, och den som renderar förhandsgranskningarna i `ff`.

Den fullständiga manualen hittar du via `man bat`.

## tldr

[tldr](https://tldr.sh/) är motgiftet mot man-sidor som inleds med tre skärmar av historik innan de visar dig ett enda exempel. `tldr tar` ger dig det lilla antal anrop du faktiskt ville ha.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) laddar ner video från YouTube och hundratals andra webbplatser. `yt-dlp <url>` hämtar den bästa tillgängliga kvaliteten till den aktuella katalogen.

Den fullständiga manualen hittar du via `man yt-dlp`.

## try

[try](https://github.com/tobi/try) gör det enkelt att hantera programmeringsexperiment med datumstämplade kataloger. Alla experiment bor i `~/Work/tries` och du når dem via `try`.

Omarchy lägger inte automatiskt till ett projekts `bin/`-katalog i `PATH`. Kör betrodda projektlokala verktyg med en explicit relativ sökväg, som `bin/rails` eller `./bin/dev`.
