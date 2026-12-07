# Shell-eszközök

A szokásos Linux-eszközök mellett az Omarchy egy csomó továbbfejlesztett eszközt is tartalmaz a shellhez, ahhoz a parancssorhoz, amelybe a terminálban gépelsz. Íme a legfontosabbak.

| Eszköz | Mire való |
| --- | --- |
| `ff` (fzf) | Fájlok fuzzy keresése |
| `cd` (Zoxide) | Ugrás a korábban meglátogatott könyvtárakba |
| `rg` (ripgrep) | Keresés a fájlok tartalmában |
| `ls` (eza) | Könyvtárak listázása |
| `fd` | Fájlok keresése név alapján |
| `bat` | Fájl megjelenítése szintaxiskiemeléssel |
| `tldr` | Rövid példák bármely parancshoz |
| `yt-dlp` | Videó letöltése |
| `try` | Programozási kísérletek rendszerezése |

## fzf

Az [fzf](https://junegunn.github.io/fzf/) fuzzy fájlkeresést ad az `ff` aliason keresztül. Menj bármelyik könyvtárba, írd be, hogy `ff`, és fuzzy kereséssel eljuthatsz az adott fa bármelyik fájljához, miközben a jobb oldalon előnézetet látsz azokról a fájlokról, amelyekre leszűkítetted a keresést.

A `Ctrl + R` billentyűkombinációval az fzf segítségével fuzzy keresést végezhetsz a parancselőzményeid között.

A Neovimban ugyanez a fajta fuzzy fájlkereső van beépítve a `Space Space` billentyűkre.

A teljes kézikönyvet a `man fzf` paranccsal érheted el.

## Zoxide

A [Zoxide](https://github.com/ajeetdsouza/zoxide) a cd helyettesítője. Megjegyzi azokat a könyvtárakat, amelyekben jártál, így legközelebb könnyebben visszaugorhatsz hozzájuk. Tegyük fel, hogy egyszer végrehajtod a `cd ~/.config/omarchy` parancsot. Legközelebb elég csak a `cd omarchy` parancsot (vagy akár csak a `cd oma` parancsot) beírnod, és a Zoxide közvetlenül odavisz.

A teljes kézikönyvet a `man zoxide` paranccsal érheted el.

## ripgrep

A [ripgrep](https://github.com/BurntSushi/ripgrep) a fájlok tartalmában keres a `rg <pattern> <path>` használatával, például a `rg Controller app/` paranccsal megtalálhatod a `Controller` minden említését az app könyvtárban.

Ezt az eszközt használja a Neovim is, amikor beírod: `Space S G`.

A teljes kézikönyvet a `man rg` paranccsal érheted el.

## eza

Az [eza](https://eza.rocks/) az ls helyettesítője. Több információval, színekkel és ikonokkal ad könyvtárlistákat. Alapértelmezés szerint az eza ls néven van aliasolva. A `lt` paranccsal kétszintű beágyazott listát is kaphatsz. Az `lsa` a rejtett fájlokat is tartalmazó listát ad. Az `lta` pedig beágyazott listát rejtett fájlokkal.

A teljes kézikönyvet a `man eza` paranccsal érheted el.

## fd

Az [fd](https://github.com/sharkdp/fd) a `find` könnyebben használható helyettesítője. A `fd person.rb` paranccsal megkereshetsz egy `person.rb` nevű fájlt az aktuális fában. A `fd person.rb /` a teljes fájlrendszerben keres. A `fd person.rb / -H` a teljes fájlrendszerben keres, a rejtett könyvtárakat is beleértve.

A teljes kézikönyvet a `man fd` paranccsal érheted el.

## bat

A [bat](https://github.com/sharkdp/bat) a `cat` szintaxiskiemeléssel, sorszámokkal és lapozással. Futtasd a `bat somefile.rb` parancsot, és megérted, miért nehéz visszatérni. Máshol is csendben dolgozik helyetted: ez színezi a man oldalaidat (azokat a kézikönyveket, amelyeket a `man` paranccsal nyitsz meg), és ez jeleníti meg az előnézeteket az `ff` parancsban.

A teljes kézikönyvet a `man bat` paranccsal érheted el.

## tldr

A [tldr](https://tldr.sh/) az ellenszere azoknak a man oldalaknak, amelyek három képerdőnyi történettel nyitnak, mielőtt egyetlen példát is mutatnának. A `tldr tar` megadja azt a maroknyi hívási módot, amelyre valójában szükséged volt.

## yt-dlp

A [yt-dlp](https://github.com/yt-dlp/yt-dlp) videót tölt le a YouTube-ról és több száz más oldalról. A `yt-dlp <url>` az elérhető legjobb minőséget tölti le az aktuális könyvtárba.

A teljes kézikönyvet a `man yt-dlp` paranccsal érheted el.

## try

A [try](https://github.com/tobi/try) megkönnyíti a programozási kísérletek kezelését dátumbélyeggel ellátott könyvtárakkal. Minden kísérlet a `~/Work/tries` könyvtárban található, és a `try` paranccsal érheted el őket.

## A projektek bin könyvtárai

Az Omarchy nem adja hozzá automatikusan a projektek `bin/` könyvtárát a `PATH` változóhoz. A megbízható, projektlokális eszközöket explicit relatív elérési úttal futtasd, például `bin/rails` vagy `./bin/dev` formában.
