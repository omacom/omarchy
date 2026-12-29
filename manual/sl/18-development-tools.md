# Razvojna orodja

## Alternativni urejevalniki

Omarchy ima pri novih namestitvah kot privzeti urejevalnik Plain in prednameščen [Neovim](https://neovim.io/), če pa želite nekaj bolj uveljavljenega in domačega, lahko zaženete Omarchy Menu (`Super + Space`) in si ogledate možnosti pod _Install > Editor_. Tam so navedeni VSCode, Grok Build (prej Cursor), Zed, Sublime Text, Helix, Vim in Emacs. Če ne najdete, kar iščete, poglejte pod _Install > Package_ in preverite, ali je na voljo v kakšnem paketu Arch (če pa ni, poskusite pod _Install > AUR_ in preverite AUR).

Izvirni urejevalnik `vi` je prav tako na voljo takoj po namestitvi. Za urejanje datoteke v terminalu zaženite `vi filename`.

Ujemanje teme je na voljo za `VSCode`, `Grok Build`, `VSCodium` in `Helix`.

Privzeti urejevalnik za celoten sistem lahko nastavite pod `Setup > Defaults > Editor`.

## Okolje

Omarchy omogoča nastavitev cele vrste razvojnih okolij prek razdelka _Install > Development_ v Omarchy Menu (`Super + Space`). Tam boste seveda našli _Ruby on Rails_, pa tudi vsa tri glavna izvajalna okolja za JavaScript (Node.js, Bun, Deno) ter priljubljeni ogrodji PHP, kot sta Laravel in Symfony. Oh, na voljo so tudi Go, Rust, Python, Java, Elixir (s Phoenix), .NET, OCaml, Zig, Clojure in Scala. Izbira je res zelo široka!

Večino teh okolij upravlja [Mise](https://mise.jdx.dev/). To je orodje, ki vam omogoča namestitev in zagon več različic programskega jezika na istem računalniku. Je kot rbenv ali rvm za Ruby ali virtualenv za Python, le da deluje za cel kup različnih okolij.

Če želite namestiti, recimo, Ruby, zaženete `mise use -g ruby`, kar bo Ruby namestilo in ga nastavilo kot globalno privzetega. Če pa ima vaš projekt datoteko .ruby-version, lahko preprosto zaženete `mise i` v korenu tega projekta.

## Prednameščena orodja CLI

`uv`, Node.js in `playwright-cli` (da agenti z uporabo nameščenega brskalnika Chrome upravljajo brskalnik) so nameščeni kot paketi, `omarchy update` pa jih ohranja posodobljene skupaj s preostalim sistemom. [Hunk](https://github.com/modem-dev/hunk) ter orodja CLI za GitHub, Basecamp, Cloudflare in HEY so le eno izbiro stran pod _Install > CLI_, [kodirni agenti](17-ai.md) pa pod _Install > AI > CLI_.

mise upravlja samo izvajalna okolja, ki jih nastavite prek _Install > Development_; Omarchy prek njega sam ne namesti ničesar. Zaženite `omarchy update`, da jih posodobite skupaj s preostalim delom sistema Omarchy; vzdevek `mup` posodobi samo orodja, ki jih upravlja mise. Če želite svoji konfiguraciji dodati še kakšno orodje, uporabite `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) skoraj ne potrebuje predstavitve. Omogoča vam zagon izoliranih vsebnikov, Omarchy pa namesti vse, kar potrebujete za njegovo dobro delovanje, vključno s samim Dockerjem in [Docker Compose](https://docs.docker.com/compose/).

Privzeto vaš uporabnik *ni* v skupini `docker`. Ta skupina je dejansko root brez gesla — vse, kar je v njej, lahko zažene `docker run -v /:/host` in prevzame računalnik —, zato bi bil en sam zlonameren skript ali odvisnost, ki se izvaja kot vi, sicer le en ukaz stran od pravic root. Zato v ukazni vrstici Docker uporabljate s `sudo` (`sudo docker ps`, `sudo docker compose up`), grafična orodja, ki komunicirajo z demonom — Windows VM —, pa zaprosijo za avtorizacijo, ko jo potrebujejo. Če želite nazaj udobje nastavitve brez skupine in razumete kompromis, jo omogočite v **Setup > Security > Sudoless Docker** (ali zaženite `omarchy-setup-security-sudoless-docker`), kar vas po opozorilu doda v skupino `docker`; nato navadni `docker` in vzdevek `d` spet delujeta brez `sudo`.

Pogoste zbirke podatkov za lokalni razvoj v Dockerju lahko nastavite z _Install > Development > Docker DB_ v meniju Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh` za delo z repozitoriji, zadevami in zahtevki za združitev iz terminala. _Setup > Git_ ga namesti, ko se tam odločite za prijavo v GitHub: odpre GitHubovo stran za nov žeton z imenom vašega računalnika in že izpolnjenimi pravimi obsegi, tako da morate žeton samo ustvariti in ga prilepiti nazaj. Ali pa ga namestite posebej prek _Install > CLI > GitHub_. Nato `gh repo clone org/repo` klonira repozitorij; zaženite `gh --help` in raziščite njegove ukaze.

[Lazygit](https://github.com/jesseduffield/lazygit) je prednameščen za delo s samim Gitom.
