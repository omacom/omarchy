# Skalverktyg

Utöver standardverktygen i Linux levereras Omarchy också med ett gäng förbättrade verktyg för skalet, kommandoraden du skriver på i terminalen. Här är de viktigaste.

| Verktyg | Vad det gör |
| --- | --- |
| `ff` (fzf) | Fuzzy-sök efter filer |
| `cd` (Zoxide) | Hoppa till kataloger du har varit i |
| `rg` (ripgrep) | Sök i filers innehåll |
| `ls` (eza) | Lista kataloger |
| `fd` | Hitta filer efter namn |
| `bat` | Visa en fil med syntaxmarkering |
| `tldr` | Korta exempel för vilket kommando som helst |
| `yt-dlp` | Ladda ner video |
| `try` | Håll ordning på programmeringsexperiment |

## fzf

[fzf](https://junegunn.github.io/fzf/) ger dig fuzzy-sökning efter filer via aliaset `ff`. Gå till valfri katalog, skriv `ff`, så kan du fuzzy-söka dig fram till valfri fil i det trädet, samtidigt som du ser en förhandsgranskning av filerna du sållar bland på höger sida.

Du kan använda `Ctrl + R` för att använda fzf till att fuzzy-söka genom din kommandohistorik.

Neovim har samma sorts fuzzy-filfinnare inbyggd på `Space Space`.

Hela manualen hittar du via `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) är en ersättare för cd. Den kommer ihåg katalogerna du har varit i, så att du lättare kan hoppa till dem nästa gång. Säg att du kör `cd ~/.config/omarchy` en gång. Nästa gång kan du bara köra `cd omarchy` (eller till och med bara `cd oma`), så tar Zoxide dig direkt dit.

Hela manualen hittar du via `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) söker i filers innehåll med `rg <pattern> <path>`, som `rg Controller app/` för att hitta alla omnämnanden av `Controller` i katalogen app.

Det här verktyget används också av Neovim när du skriver `Space S G`.

Hela manualen hittar du via `man rg`.

## eza

[eza](https://eza.rocks/) är en ersättare för ls. Den ger dig kataloglistningar med mer information, färg och ikoner. Som standard har eza aliasats som ls. Du kan också använda `lt` för att få en listning två nivåer djupt. `lsa` ger dig en listning inklusive dolda filer. Och `lta` en kapslad listning med dolda filer.

Hela manualen hittar du via `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) är en enklare att använda ersättare för `find`. Använd `fd person.rb` för att hitta en fil som heter `person.rb` i det aktuella trädet. `fd person.rb /` söker igenom hela filsystemet. `fd person.rb / -H` söker igenom hela filsystemet, inklusive dolda kataloger.

Hela manualen hittar du via `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) är `cat` med syntaxmarkering, radnummer och paginering. Kör `bat somefile.rb` så förstår du varför det är svårt att gå tillbaka. Den gör också diskret jobb åt dig på andra ställen: det är den som färglägger dina man-sidor (manualerna du öppnar med `man`), och den som renderar förhandsgranskningarna i `ff`.

Hela manualen hittar du via `man bat`.

## tldr

[tldr](https://tldr.sh/) är motgiftet mot man-sidor som öppnar med tre skärmar historia innan de visar ett enda exempel. `tldr tar` ger dig det handfull anrop du faktiskt ville ha.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) laddar ner video från YouTube och hundratals andra webbplatser. `yt-dlp <url>` hämtar bästa tillgängliga kvalitet till den aktuella katalogen.

Hela manualen hittar du via `man yt-dlp`.

## try

[try](https://github.com/tobi/try) gör det enkelt att hantera programmeringsexperiment med datumstämplade kataloger. Alla experiment bor i `~/Work/tries` och du når dem via `try`.

## Projektets bin-kataloger

Omarchy lägger inte automatiskt till ett projekts `bin/`-katalog i `PATH`. Kör betrodda projektlokala verktyg med en explicit relativ sökväg, som `bin/rails` eller `./bin/dev`.
