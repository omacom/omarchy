# Mga Tool sa Shell

Bukod sa mga karaniwang tool ng Linux, may kasama rin ang Omarchy na grupo ng pinahusay na mga tool para sa shell, ang command line na tina-type-an mo sa terminal. Narito ang mga pangunahing tool.

| Tool | Ano ang ginagawa nito |
| --- | --- |
| `ff` (fzf) | Maghanap ng mga file nang fuzzy |
| `cd` (Zoxide) | Tumalon sa mga directory na napuntahan mo na |
| `rg` (ripgrep) | Hanapin ang nilalaman ng mga file |
| `ls` (eza) | Maglista ng mga directory |
| `fd` | Maghanap ng mga file ayon sa pangalan |
| `bat` | Magpakita ng file na may syntax highlighting |
| `tldr` | Maiikling halimbawa para sa kahit anong command |
| `yt-dlp` | Mag-download ng video |
| `try` | Panatilihing maayos ang mga eksperimento sa programming |

## fzf

Ang [fzf](https://junegunn.github.io/fzf/) ay nagbibigay sa iyo ng fuzzy finding ng mga file sa pamamagitan ng `ff` alias. Pumunta sa kahit anong directory, i-type ang `ff`, at makakahanap ka nang fuzzy papunta sa kahit anong file sa tree na iyon, habang nakikita mo sa kanang bahagi ang preview ng mga file na pinapaliit mo ang pagpipilian.

Magagamit mo ang `Ctrl + R` para gamitin ang fzf para maghanap nang fuzzy sa history ng command mo.

May ganoon ding uri ng fuzzy file finder na built in ang Neovim sa `Space Space`.

Mahahanap ang buong manual sa pamamagitan ng `man fzf`.

## Zoxide

Ang [Zoxide](https://github.com/ajeetdsouza/zoxide) ay kapalit ng cd. Naaalala nito ang mga directory na napuntahan mo na, kaya mas madali kang makakatalon papunta sa mga iyon sa susunod. Halimbawa, gawin mo ang `cd ~/.config/omarchy` nang isang beses. Sa susunod, puwede mo na lang gawin ang `cd omarchy` (o kahit `cd oma` lang), at dadalhin ka ng Zoxide diretso roon.

Mahahanap ang buong manual sa pamamagitan ng `man zoxide`.

## ripgrep

Ang [ripgrep](https://github.com/BurntSushi/ripgrep) ay naghahanap sa nilalaman ng mga file gamit ang `rg <pattern> <path>`, tulad ng `rg Controller app/` para hanapin ang lahat ng pagbanggit ng `Controller` sa directory na app.

Ginagamit din ang tool na ito ng Neovim kapag nag-type ka ng `Space S G`.

Mahahanap ang buong manual sa pamamagitan ng `man rg`.

## eza

Ang [eza](https://eza.rocks/) ay kapalit ng ls. Nagbibigay ito sa iyo ng mga listing ng directory na may mas maraming impormasyon, kulay, at mga icon. Bilang default, naka-alias ang eza bilang ls. Magagamit mo rin ang `lt` para makakuha ng listing ng dalawang antas ng lalim ng nesting. Ang `lsa` ay nagbibigay sa iyo ng listing na kasama ang mga hidden file. At ang `lta` ay nested listing na may mga hidden file.

Mahahanap ang buong manual sa pamamagitan ng `man eza`.

## fd

Ang [fd](https://github.com/sharkdp/fd) ay mas madaling gamiting kapalit ng `find`. Gamitin ang `fd person.rb` para hanapin ang file na tinatawag na `person.rb` sa kasalukuyang tree. Ang `fd person.rb /` ay maghahanap sa buong file system. Ang `fd person.rb / -H` ay naghahanap sa buong file system, kasama ang mga hidden directory.

Mahahanap ang buong manual sa pamamagitan ng `man fd`.

## bat

Ang [bat](https://github.com/sharkdp/bat) ay `cat` na may syntax highlighting, mga numero ng linya, at paging. Patakbuhin ang `bat somefile.rb` at makikita mo kung bakit mahirap nang bumalik. Tahimik din itong gumagawa ng trabaho para sa iyo sa ibang lugar: ito ang nagkukulay sa iyong man pages (ang mga manual na binubuksan mo gamit ang `man`), at ito ang nagre-render ng mga preview sa `ff`.

Mahahanap ang buong manual sa pamamagitan ng `man bat`.

## tldr

Ang [tldr](https://tldr.sh/) ang panlunas sa mga man page na nagsisimula sa tatlong screen ng kasaysayan bago ka pakitaan ng kahit isang halimbawa. Ang `tldr tar` ay nagbibigay sa iyo ng iilang invocation na talagang gusto mo.

## yt-dlp

Ang [yt-dlp](https://github.com/yt-dlp/yt-dlp) ay nagda-download ng video mula sa YouTube at daan-daang iba pang site. Ang `yt-dlp <url>` ay kumukuha ng pinakamahusay na kalidad na available papunta sa kasalukuyang directory.

Mahahanap ang buong manual sa pamamagitan ng `man yt-dlp`.

## try

Ang [try](https://github.com/tobi/try) ay nagpapadali sa pamamahala ng mga eksperimento sa programming gamit ang mga directory na may date stamp. Lahat ng eksperimento ay nasa `~/Work/tries` at maa-access mo ang mga ito sa pamamagitan ng `try`.

## Mga bin directory ng proyekto

Hindi awtomatikong idinaragdag ng Omarchy ang `bin/` directory ng isang proyekto sa `PATH`. Patakbuhin ang mga pinagkakatiwalaang project-local tool gamit ang tahasang relative path, tulad ng `bin/rails` o `./bin/dev`.
