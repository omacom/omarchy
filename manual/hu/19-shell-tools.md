# Shell-eszközök

A szokásos Linux-eszközök mellett az Omarchy egy csomó továbbfejlesztett shell-eszközt is tartalmaz. Íme a legfontosabbak.

## fzf

Az [fzf](https://junegunn.github.io/fzf/) lehetővé teszi a fájlok fuzzy keresését az `ff` alias segítségével. Menj bármelyik könyvtárba, írd be, hogy `ff`, és fuzzy kereséssel eljuthatsz az adott fa bármelyik fájljához, miközben a jobb oldalon előnézetet látsz azokról a fájlokról, amelyekre éppen szűkíted a keresést.

A `Ctrl + R` billentyűkombinációval az fzf segítségével fuzzy keresést végezhetsz a parancselőzményeid között.

A Neovimban ugyanilyen fuzzy fájlkereső van beépítve a `Space Space` billentyűkombinációra.

A teljes kézikönyv a `man fzf` paranccsal érhető el.

## Zoxide

A [Zoxide](https://github.com/ajeetdsouza/zoxide) a cd helyettesítője. Megjegyzi azokat a könyvtárakat, amelyekben jártál, így legközelebb könnyebben odaugorhatsz. Tegyük fel, hogy egyszer kiadod a `cd ~/.config/omarchy` parancsot. Legközelebb elég csak a `cd omarchy` (vagy akár csak a `cd oma`) parancsot kiadnod, és a Zoxide közvetlenül odavisz.

A teljes kézikönyv a `man zoxide` paranccsal érhető el.

## ripgrep

A [ripgrep](https://github.com/BurntSushi/ripgrep) a fájlok tartalmában keres az `rg <pattern> <path>` használatával, például az `rg Controller app/` paranccsal megtalálhatod a `Controller` összes említését az app könyvtárban.

Ezt az eszközt használja a Neovim is, amikor beírod, hogy `Space S G`.

A teljes kézikönyv a `man rg` paranccsal érhető el.

## eza

Az [eza](https://eza.rocks/) az ls helyettesítője. Több információval, színekkel és ikonokkal jeleníti meg a könyvtárak tartalmát. Alapértelmezés szerint az eza ls néven van aliasolva. Használhatod a `lt` parancsot is, hogy két szint mélységig listázd a beágyazott elemeket. Az `lsa` a rejtett fájlokat is tartalmazó listát ad. Az `lta` pedig beágyazott listát rejtett fájlokkal.

A teljes kézikönyv a `man eza` paranccsal érhető el.

## fd

Az [fd](https://github.com/sharkdp/fd) a `find` könnyebben használható helyettesítője. A `fd person.rb` paranccsal megkereshetsz egy `person.rb` nevű fájlt az aktuális fában. A `fd person.rb /` a teljes fájlrendszerben keres. A `fd person.rb / -H` a teljes fájlrendszerben keres, a rejtett könyvtárakat is beleértve.

A teljes kézikönyv a `man fd` paranccsal érhető el.

## bat

A [bat](https://github.com/sharkdp/bat) a `cat` szintaxiskiemeléssel, sorszámokkal és lapozással. Futtasd a `bat somefile.rb` parancsot, és megérted, miért nehéz utána visszatérni. Csendben dolgozik neked máshol is: ez színezi a man oldalaidat, és ez jeleníti meg az előnézeteket az `ff` parancsban.

A teljes kézikönyv a `man bat` paranccsal érhető el.

## tldr

A [tldr](https://tldr.sh/) az ellenszere azoknak a man oldalaknak, amelyek három képerdőnyi történelemmel nyitnak, mielőtt egyetlen példát is mutatnának. A `tldr tar` megadja azt a néhány hívást, amire valójában szükséged volt.

## yt-dlp

A [yt-dlp](https://github.com/yt-dlp/yt-dlp) videókat tölt le a YouTube-ról és több száz más oldalról. A `yt-dlp <url>` az elérhető legjobb minőséget tölti le az aktuális könyvtárba.

A teljes kézikönyv a `man yt-dlp` paranccsal érhető el.

## try

A [try](https://github.com/tobi/try) megkönnyíti a programozási kísérletek kezelését dátumbélyeggel ellátott könyvtárakkal. Minden kísérlet a `~/Work/tries` könyvtárban él, és a `try` segítségével érheted el őket.

Az Omarchy nem adja hozzá automatikusan egy projekt `bin/` könyvtárát a `PATH` változóhoz. A megbízható, projektlokális eszközöket explicit relatív elérési úttal futtasd, például `bin/rails` vagy `./bin/dev` formában.
