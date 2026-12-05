# Mga Tool sa Shell

Bukod sa karaniwang mga tool ng Linux, may kasama rin ang Omarchy na grupo ng pinahusay na mga tool sa shell. Narito ang mga pangunahing tool.

## fzf

Binibigyan ka ng [fzf](https://junegunn.github.io/fzf/) ng fuzzy finding ng mga file sa pamamagitan ng `ff` alias. Pumunta sa anumang direktoryo, i-type ang `ff`, at makakapag-fuzzy find ka patungo sa anumang file sa tree na iyon, habang nakikita ang preview ng mga file na pinapaliit mo sa kanang bahagi.

Maaari mong gamitin ang `Ctrl + R` para gamitin ang fzf sa pag-fuzzy find sa history ng iyong mga command.

May kaparehong uri ng fuzzy file finder ang Neovim na built-in sa `Space Space`.

Makikita ang buong manual sa pamamagitan ng `man fzf`.

## Zoxide

Ang [Zoxide](https://github.com/ajeetdsouza/zoxide) ay pamalit sa cd. Naaalala nito ang mga direktoryong napuntahan mo na, kaya mas madali kang makakalundag sa mga iyon sa susunod. Halimbawa, gawin mo ang `cd ~/.config/omarchy` nang isang beses. Sa susunod, maaari ka na lang gumawa ng `cd omarchy` (o kahit `cd oma` lang), at dadalhin ka ng Zoxide nang diretso roon.

Makikita ang buong manual sa pamamagitan ng `man zoxide`.

## ripgrep

Hinahanap ng [ripgrep](https://github.com/BurntSushi/ripgrep) ang nilalaman ng mga file gamit ang `rg <pattern> <path>`, tulad ng `rg Controller app/` para hanapin ang lahat ng pagbanggit sa `Controller` sa direktoryong app.

Ginagamit din ang tool na ito ng Neovim kapag nag-type ka ng `Space S G`.

Makikita ang buong manual sa pamamagitan ng `man rg`.

## eza

Ang [eza](https://eza.rocks/) ay pamalit sa ls. Binibigyan ka nito ng mga listahan ng direktoryo na may mas maraming impormasyon, kulay, at mga icon. Bilang default, naka-alias ang eza bilang ls. Maaari mo ring gamitin ang `lt` para makakuha ng listahan ng dalawang antas na lalim ng nesting. Binibigyan ka ng `lsa` ng listahang kasama ang mga nakatagong file. At ang `lta` ay nested na listahan na may mga nakatagong file.

Makikita ang buong manual sa pamamagitan ng `man eza`.

## fd

Ang [fd](https://github.com/sharkdp/fd) ay mas madaling gamiting pamalit sa `find`. Gamitin ang `fd person.rb` para hanapin ang file na tinatawag na `person.rb` sa loob ng kasalukuyang tree. Hahanapin ng `fd person.rb /` ang buong file system. Hinahanap ng `fd person.rb / -H` ang buong file system, kasama ang mga nakatagong direktoryo.

Makikita ang buong manual sa pamamagitan ng `man fd`.

## bat

Ang [bat](https://github.com/sharkdp/bat) ay `cat` na may syntax highlighting, mga numero ng linya, at paging. Patakbuhin ang `bat somefile.rb` at makikita mo kung bakit mahirap nang bumalik. Tahimik din itong gumagawa ng trabaho para sa iyo sa ibang lugar: ito ang kumukulay sa iyong man pages, at ito ang nagre-render ng mga preview sa `ff`.

Makikita ang buong manual sa pamamagitan ng `man bat`.

## tldr

Ang [tldr](https://tldr.sh/) ang panlunas sa man pages na nagsisimula sa tatlong screen ng kasaysayan bago magpakita sa iyo ng kahit isang halimbawa. Binibigyan ka ng `tldr tar` ng iilang invocation na talagang gusto mo.

## yt-dlp

Nagda-download ang [yt-dlp](https://github.com/yt-dlp/yt-dlp) ng video mula sa YouTube at daan-daang iba pang site. Kinukuha ng `yt-dlp <url>` ang pinakamahusay na kalidad na available papunta sa kasalukuyang direktoryo.

Makikita ang buong manual sa pamamagitan ng `man yt-dlp`.

## try

Pinapadali ng [try](https://github.com/tobi/try) ang pamamahala sa mga eksperimento sa programming gamit ang mga direktoryong may date-stamp. Nakatira ang lahat ng eksperimento sa `~/Work/tries` at maa-access mo ang mga ito sa pamamagitan ng `try`.

Hindi awtomatikong idinaragdag ng Omarchy ang `bin/` directory ng isang proyekto sa `PATH`. Patakbuhin ang mga pinagkakatiwalaang project-local na tool gamit ang malinaw na relative path, tulad ng `bin/rails` o `./bin/dev`.
