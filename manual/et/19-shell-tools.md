# Kesta tööriistad

Lisaks tavalistele Linuxi tööriistadele on Omarchyl kaasas ka hulk täiustatud kesta tööriistu. Siin on neist olulisemad.

## fzf

[fzf](https://junegunn.github.io/fzf/) annab sulle failide hägusotsingu `ff` aliase kaudu. Mine suvalisse kataloogi, kirjuta `ff` ja saad hägusotsinguga jõuda ükskõik millise failini selles puus, nähes samal ajal paremal pool nende failide eelvaadet, mille hulgast sa valikut kitsendad.

Saad kasutada `Ctrl + R`, et kasutada fzf-i hägusotsinguks oma käskude ajaloo seas.

Neovimil on sama laadi hägus failiotsija sisse ehitatud klahvikombinatsioonile `Space Space`.

Täieliku kasutusjuhendi leiad käsuga `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) on cd asendus. See jätab meelde kataloogid, kus sa oled olnud, et saaksid järgmisel korral hõlpsamini nende juurde hüpata. Oletame, et teed korra `cd ~/.config/omarchy`. Järgmisel korral võid lihtsalt teha `cd omarchy` (või isegi lihtsalt `cd oma`) ja Zoxide viib su otse sinna.

Täieliku kasutusjuhendi leiad käsuga `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) otsib failide sisust käsuga `rg <pattern> <path>`, näiteks `rg Controller app/`, et leida kõik `Controller` mainimised kataloogis app.

Seda tööriista kasutab ka Neovim, kui kirjutad `Space S G`.

Täieliku kasutusjuhendi leiad käsuga `man rg`.

## eza

[eza](https://eza.rocks/) on ls-i asendus. See annab sulle kataloogiloendid rohkema teabe, värvide ja ikoonidega. Vaikimisi on eza aliaseeritud ls-iks. Võid kasutada ka `lt`, et saada kahe taseme sügavune pesastatud loend. `lsa` annab sulle loendi koos peidetud failidega. Ja `lta` pesastatud loendi koos peidetud failidega.

Täieliku kasutusjuhendi leiad käsuga `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) on lihtsamini kasutatav asendus `find`-ile. Kasuta `fd person.rb`, et leida fail nimega `person.rb` praegusest puust. `fd person.rb /` otsib kogu failisüsteemist. `fd person.rb / -H` otsib kogu failisüsteemist, sealhulgas peidetud kataloogidest.

Täieliku kasutusjuhendi leiad käsuga `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) on `cat` süntaksi esiletõstmise, reanumbrite ja lehekülgede kaupa kuvamisega. Käivita `bat somefile.rb` ja saad aru, miks on raske tagasi minna. See teeb vaikselt tööd ka mujal sinu eest: see värvib sinu man-lehed ja renderdab eelvaated `ff`-is.

Täieliku kasutusjuhendi leiad käsuga `man bat`.

## tldr

[tldr](https://tldr.sh/) on vastumürk man-lehtedele, mis algavad kolme ekraanitäie ajalooga, enne kui näitavad sulle ainsatki näidet. `tldr tar` annab sulle selle peotäie käivitamisviise, mida sa tegelikult tahtsidki.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) laadib alla videoid YouTube'ist ja sadadelt teistelt saitidelt. `yt-dlp <url>` haarab parima saadaoleva kvaliteedi praegusesse kataloogi.

Täieliku kasutusjuhendi leiad käsuga `man yt-dlp`.

## try

[try](https://github.com/tobi/try) teeb programmeerimiskatsetuste haldamise kuupäevatempliga kataloogidega lihtsaks. Kõik katsetused asuvad kaustas `~/Work/tries` ja pääsed neile ligi `try` kaudu.

Omarchy ei lisa projekti `bin/` kataloogi automaatselt `PATH`-i. Käivita usaldusväärsed projektikohalikud tööriistad selge suhtelise teega, näiteks `bin/rails` või `./bin/dev`.
