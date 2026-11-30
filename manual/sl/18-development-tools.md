# Razvojna orodja

## Alternativni urejevalniki

Omarchy je na novih namestitvah dobavljen s Plain kot privzetim urejevalnikom in prednameščenim [Neovim](https://neovim.io/), če pa bi radi nekaj bolj razširjenega in domačega, lahko odprete Omarchy Menu (`Super + Space`) in si ogledate možnosti pod _Install > Editor_. Tam so navedeni VSCode, Cursor, Zed, Sublime Text, Helix, Vim in Emacs. Če ne najdete, kar iščete, poglejte pod _Install > Package_ in preverite, ali ni morda na voljo kot paket Arch (če ni, poskusite z _Install > AUR_ in preverite AUR).

Prvotni urejevalnik `vi` je prav tako na voljo takoj po namestitvi. Zaženite `vi filename`, da uredite datoteko v terminalu.

Ujemanje teme je na voljo za `VSCode`, `Cursor`, `VSCodium` in `Helix`.

Sistemsko privzeti urejevalnik lahko nastavite pod `Setup > Defaults > Editor`.

## Okolje

Omarchy podpira namestitev cele vrste razvojnih okolij prek razdelka _Install > Development_ v Omarchy Menu (`Super + Space`). Tam boste seveda našli _Ruby on Rails_, pa tudi vsa tri glavna izvajalna okolja za JavaScript (Node.js, Bun, Deno) ter priljubljeni ogrodji za PHP, kot sta Laravel in Symfony. Aja, na voljo so tudi Go, Rust, Python, Java, Elixir (s Phoenix), .NET, OCaml, Zig, Clojure in Scala. Izbira je res zelo široka!

Večino teh okolij upravlja [Mise](https://mise.jdx.dev/). To je orodje, ki vam omogoča namestitev in zagon več različic programskega jezika na istem računalniku. Je kot rbenv ali rvm za Ruby ali virtualenv za Python, le da deluje za cel kup različnih okolij.

Če želite namestiti, recimo, Ruby, zaženete `mise use -g ruby`, kar bo Ruby namestilo in ga nastavilo kot globalno privzetega. Če pa ima vaš projekt datoteko .ruby-version, lahko v korenu tega projekta preprosto zaženete `mise i`.

## Prednameščena orodja CLI

`uv`, Node.js in `playwright-cli` (da lahko agenti upravljajo brskalnik z nameščenim Chrome) so nameščeni kot paketi, `omarchy update` pa jih ohranja posodobljene skupaj s preostalim sistemom. [Hunk](https://github.com/modem-dev/hunk) ter CLI-ji za GitHub, Basecamp, Cloudflare in HEY so le eno izbiro stran pod _Install > CLI_, [agenti za kodiranje](17-ai.md) pa pod _Install > AI > CLI_.

mise upravlja samo izvajalna okolja, ki jih nastavite iz _Install > Development_; Omarchy prek njega sam ne namesti ničesar. Zaženite `omarchy update`, da jih posodobite skupaj s preostalim delom Omarchyja; vzdevek `mup` posodobi samo orodja, ki jih upravlja mise. Če želite v svojo konfiguracijo dodati še kakšno orodje, uporabite `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) skoraj ne potrebuje predstavitve. Omogoča vam zagon izoliranih vsebnikov, Omarchy pa namesti vse, kar potrebujete za njegovo dobro delovanje, vključno s samim Dockerjem in [Docker Compose](https://docs.docker.com/compose/).

Vaš uporabnik privzeto *ni* v skupini `docker`. Ta skupina je dejansko root brez gesla — vse, kar je v njej, lahko zažene `docker run -v /:/host` in prevzame računalnik — zato bi bil en sam zlonameren skript ali odvisnost, ki se izvaja pod vašim računom, sicer le en ukaz oddaljen od root dostopa. Zato v ukazni vrstici Docker poganjate s `sudo` (`sudo docker ps`, `sudo docker compose up`), grafična orodja, ki se pogovarjajo z demonom — Windows VM — pa zahtevajo avtorizacijo, ko jo potrebujejo. Če želite nazaj udobje nastavitve brez skupine in razumete kompromis, jo omogočite v **Setup > Security > Sudoless Docker** (ali zaženite `omarchy-setup-security-sudoless-docker`), kar vas po opozorilu doda v skupino `docker`; nato navadni `docker` in vzdevek `d` spet delujeta brez `sudo`.

Pogoste podatkovne zbirke za lokalni razvoj lahko v Dockerju nastavite z _Install > Development > Docker DB_ v meniju Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh`, orodje za delo z repozitoriji, težavami in pull requesti iz terminala. _Setup > Git_ ga namesti, ko se tam odločite za prijavo v GitHub: odpre GitHubovo stran za nov žeton z imenom vašega računalnika in že izpolnjenimi ustreznimi obsegi dovoljenj, tako da morate žeton samo ustvariti in ga prilepiti nazaj. Ali pa ga namestite samostojno iz _Install > CLI > GitHub_. Nato `gh repo clone org/repo` klonira repozitorij; zaženite `gh --help`, da raziščete njegove ukaze.

[Lazygit](https://github.com/jesseduffield/lazygit) je prednameščen za delo s samim Gitom.
