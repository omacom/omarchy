# Kesttööriistad

Lisaks tavalistele Linuxi tööriistadele on Omarchyga kaasas ka hulk täiustatud tööriistu kesta jaoks — käsurea jaoks, kuhu terminalis kirjutad. Siin on kõige olulisemad.

| Tööriist | Mida see teeb |
| --- | --- |
| `ff` (fzf) | Failide leidmine häguotsinguga |
| `cd` (Zoxide) | Hüppamine kataloogidesse, kus oled käinud |
| `rg` (ripgrep) | Failide sisust otsimine |
| `ls` (eza) | Kataloogide loetlemine |
| `fd` | Failide leidmine nime järgi |
| `bat` | Faili näitamine süntaksi esiletõstuga |
| `tldr` | Lühikesed näited iga käsu kohta |
| `yt-dlp` | Video allalaadimine |
| `try` | Programmeerimiskatsetuste korrashoidmine |

## fzf

[fzf](https://junegunn.github.io/fzf/) annab sulle failide häguotsingu `ff` aliase kaudu. Mine suvalisse kataloogi, kirjuta `ff` ja saad häguotsinguga jõuda iga failini selles puus, nähes paremal pool samal ajal eelvaadet failidest, mille hulgast valikut kitsendad.

`Ctrl + R` abil saad fzf-i kasutada oma käsuajaloo häguotsinguks.

Neovimil on samasugune hägus failiotsija sisse ehitatud kombinatsiooni `Space Space` alla.

Täieliku kasutusjuhendi leiad käsuga `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) on cd asendus. See jätab meelde kataloogid, kus oled käinud, et saaksid järgmisel korral hõlpsamini nende juurde hüpata. Oletame, et teed korra `cd ~/.config/omarchy`. Järgmisel korral võid lihtsalt teha `cd omarchy` (või isegi ainult `cd oma`) ja Zoxide viib su otse sinna.

Täieliku kasutusjuhendi leiad käsuga `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) otsib failide sisust käsuga `rg <pattern> <path>`, näiteks `rg Controller app/`, et leida kõik `Controller` mainimised kataloogis app.

Seda tööriista kasutab ka Neovim, kui kirjutad `Space S G`.

Täieliku kasutusjuhendi leiad käsuga `man rg`.

## eza

[eza](https://eza.rocks/) on ls-i asendus. See annab sulle kataloogiloendid rohkema teabe, värvide ja ikoonidega. Vaikimisi on eza aliaseks pandud ls. Võid kasutada ka `lt`-d, et saada kahe taseme sügavune pesastatud loend. `lsa` annab sulle loendi koos peidetud failidega. Ja `lta` pesastatud loendi koos peidetud failidega.

Täieliku kasutusjuhendi leiad käsuga `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) on lihtsamini kasutatav `find`-i asendus. Kasuta `fd person.rb`, et leida praeguses puus fail nimega `person.rb`. `fd person.rb /` otsib läbi kogu failisüsteemi. `fd person.rb / -H` otsib läbi kogu failisüsteemi, kaasa arvatud peidetud kataloogid.

Täieliku kasutusjuhendi leiad käsuga `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) on `cat` süntaksi esiletõstu, reanumbrite ja lehekülgede kaupa kuvamisega. Käivita `bat somefile.rb` ja saad aru, miks on raske tagasi minna. See teeb vaikselt sinu heaks tööd ka mujal: just see värvib sinu man-lehti (juhendeid, mille avad käsuga `man`) ja just see renderdab eelvaateid `ff`-is.

Täieliku kasutusjuhendi leiad käsuga `man bat`.

## tldr

[tldr](https://tldr.sh/) on vastumürk man-lehtedele, mis algavad kolme ekraanitäie ajalooga, enne kui näitavad sulle ühtainsatki näidet. `tldr tar` annab sulle need paar käivitamisviisi, mida tegelikult tahtsid.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) laadib videot alla YouTube'ist ja sadadelt teistelt saitidelt. `yt-dlp <url>` tõmbab parima saadaoleva kvaliteedi praegusesse kataloogi.

Täieliku kasutusjuhendi leiad käsuga `man yt-dlp`.

## try

[try](https://github.com/tobi/try) muudab programmeerimiskatsetuste haldamise kuupäevatempliga kataloogides lihtsaks. Kõik katsetused elavad kaustas `~/Work/tries` ja neile pääsed ligi käsuga `try`.

## Projektide bin-kataloogid

Omarchy ei lisa projekti `bin/` kataloogi automaatselt `PATH`-i. Käivita usaldusväärseid projektikohaseid tööriistu selgesõnalise suhtelise teega, näiteks `bin/rails` või `./bin/dev`.
