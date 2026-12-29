# Skeljartól

Til viðbótar við stöðluðu Linux-tólin fylgir Omarchy einnig fullt af endurbættum skeljartólum. Hér eru þau helstu.

## fzf

[fzf](https://junegunn.github.io/fzf/) gefur þér þokuleit að skrám með `ff` samnefninu. Farðu inn í hvaða möppu sem er, sláðu inn `ff`, og þú munt geta þokuleitað þig að hvaða skrá sem er í því tré, á meðan þú sérð forskoðun á skránum sem þú ert að þrengja valið að hægra megin.

Þú getur notað `Ctrl + R` til að nota fzf til að þokuleita í gegnum skipanasöguna þína.

Neovim hefur sömu tegund af þokuleit að skrám innbyggða á `Space Space`.

Heildarhandbókina má finna með `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) kemur í staðinn fyrir cd. Það man möppurnar sem þú hefur verið í, svo þú getur hoppað þangað aftur næst á auðveldari hátt. Segjum að þú gerir `cd ~/.config/omarchy` einu sinni. Næst geturðu bara gert `cd omarchy` (eða jafnvel bara `cd oma`), og Zoxide fer beint með þig þangað.

Heildarhandbókina má finna með `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) leitar í innihaldi skráa með `rg <pattern> <path>`, eins og `rg Controller app/` til að finna allar tilvísanir í `Controller` í möppunni app.

Þetta tól er líka notað af Neovim þegar þú slærð inn `Space S G`.

Heildarhandbókina má finna með `man rg`.

## eza

[eza](https://eza.rocks/) kemur í staðinn fyrir ls. Það gefur þér möppulista með meiri upplýsingum, litum og táknum. Sjálfgefið hefur eza fengið samnefnið ls. Þú getur líka notað `lt` til að fá lista sem nær tvö stig niður í hreiðrun. `lsa` gefur þér lista sem inniheldur líka faldar skrár. Og `lta` hreiðraðan lista með földum skrám.

Heildarhandbókina má finna með `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) er staðgengill fyrir `find` sem er auðveldari í notkun. Notaðu `fd person.rb` til að finna skrá sem heitir `person.rb` innan núverandi trés. `fd person.rb /` mun leita í öllu skráarkerfinu. `fd person.rb / -H` leitar í öllu skráarkerfinu, þar á meðal í földum möppum.

Heildarhandbókina má finna með `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) er `cat` með setningarlitun, línunúmerum og síðuskiptingu. Keyrðu `bat somefile.rb` og þú munt sjá af hverju það er erfitt að fara til baka. Það er líka hljóðlega að vinna fyrir þig annars staðar: það er það sem litar man-síðurnar þínar, og það sem birtir forskoðanirnar í `ff`.

Heildarhandbókina má finna með `man bat`.

## tldr

[tldr](https://tldr.sh/) er móteitrið gegn man-síðum sem opna með þremur skjám af sögu áður en þær sýna þér eitt einasta dæmi. `tldr tar` gefur þér þær fáu keyrslur sem þú vildir í raun og veru.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) sækir myndbönd frá YouTube og hundruðum annarra vefsvæða. `yt-dlp <url>` nær í bestu gæði sem völ er á inn í núverandi möppu.

Heildarhandbókina má finna með `man yt-dlp`.

## try

[try](https://github.com/tobi/try) gerir það auðvelt að halda utan um forritunartilraunir með dagsetningarstimpluðum möppum. Allar tilraunir búa í `~/Work/tries` og þú getur nálgast þær með `try`.

Omarchy bætir ekki `bin/` möppu verkefnis við `PATH` sjálfkrafa. Keyrðu traust verkefnabundin tól með skýrri afstæðri slóð, eins og `bin/rails` eða `./bin/dev`.
