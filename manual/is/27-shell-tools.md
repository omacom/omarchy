# Skeljartól

Auk venjulegu Linux-tólanna fylgir Omarchy einnig heill hellingur af endurbættum tólum fyrir skelina, skipanalínuna sem þú slærð inn í skjáherminum. Hér eru þau helstu.

| Tól | Hvað það gerir |
| --- | --- |
| `ff` (fzf) | Finndu skrár með óljósri leit |
| `cd` (Zoxide) | Hoppaðu í möppur sem þú hefur verið í |
| `rg` (ripgrep) | Leitaðu í innihaldi skráa |
| `ls` (eza) | Listaðu upp möppur |
| `fd` | Finndu skrár eftir nafni |
| `bat` | Sýndu skrá með málskipunarlitun |
| `tldr` | Stutt dæmi fyrir hvaða skipun sem er |
| `yt-dlp` | Sæktu myndband |
| `try` | Haltu reglu á forritunartilraunum |

## fzf

[fzf](https://junegunn.github.io/fzf/) gefur þér óljósa skráaleit í gegnum stuttnefnið `ff`. Farðu í hvaða möppu sem er, sláðu inn `ff`, og þú getur leitað þig óljóst áfram að hvaða skrá sem er í því tré, á meðan þú sérð forskoðun á skránum sem þú ert að þrengja leitina að hægra megin.

Þú getur notað `Ctrl + R` til að nota fzf til að leita óljóst í gegnum skipanasöguna þína.

Neovim er með sams konar óljósan skráaleitara innbyggðan á `Space Space`.

Heildarhandbókina má finna með `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) kemur í staðinn fyrir cd. Það man möppurnar sem þú hefur verið í, svo þú getur hoppað í þær auðveldlegar næst. Segjum að þú keyrir `cd ~/.config/omarchy` einu sinni. Næst getur þú bara keyrt `cd omarchy` (eða jafnvel bara `cd oma`), og Zoxide fer með þig beint þangað.

Heildarhandbókina má finna með `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) leitar í innihaldi skráa með `rg <pattern> <path>`, eins og `rg Controller app/` til að finna allar tilvísanir í `Controller` í möppunni app.

Þetta tól er líka notað af Neovim þegar þú slærð inn `Space S G`.

Heildarhandbókina má finna með `man rg`.

## eza

[eza](https://eza.rocks/) kemur í staðinn fyrir ls. Það gefur þér yfirlit yfir möppur með meiri upplýsingum, litum og táknum. Sjálfgefið hefur eza fengið stuttnefnið ls. Þú getur líka notað `lt` til að fá yfirlit yfir tvö stig af hreiðrun. `lsa` gefur þér yfirlit með földum skrám. Og `lta` hreiðrað yfirlit með földum skrám.

Heildarhandbókina má finna með `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) er auðveldara í notkun í staðinn fyrir `find`. Notaðu `fd person.rb` til að finna skrá sem heitir `person.rb` innan núverandi trés. `fd person.rb /` leitar í öllu skráarkerfinu. `fd person.rb / -H` leitar í öllu skráarkerfinu, þar með talið í földum möppum.

Heildarhandbókina má finna með `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) er `cat` með málskipunarlitun, línunúmerum og síðuskiptingu. Keyrðu `bat somefile.rb` og þú munt sjá af hverju erfitt er að fara til baka. Það vinnur líka hljóðlega fyrir þig annars staðar: það er það sem litar man-síðurnar þínar (handbækurnar sem þú opnar með `man`), og það sem birtir forskoðanirnar í `ff`.

Heildarhandbókina má finna með `man bat`.

## tldr

[tldr](https://tldr.sh/) er móteitrið við man-síðum sem byrja á þremur skjám af sögu áður en þær sýna þér eitt einasta dæmi. `tldr tar` gefur þér þau fáu notkunardæmi sem þú vildir í raun.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) sækir myndband frá YouTube og hundruðum annarra vefsvæða. `yt-dlp <url>` sækir bestu fáanlegu gæðin í núverandi möppu.

Heildarhandbókina má finna með `man yt-dlp`.

## try

[try](https://github.com/tobi/try) gerir það auðvelt að halda utan um forritunartilraunir með dagsetningarstimpluðum möppum. Allar tilraunir búa í `~/Work/tries` og þú getur nálgast þær með `try`.

## bin-möppur verkefna

Omarchy bætir `bin/` möppu verkefnis ekki sjálfkrafa við `PATH`. Keyrðu traust staðbundin tól verkefnis með skýrri afstæðri slóð, eins og `bin/rails` eða `./bin/dev`.
