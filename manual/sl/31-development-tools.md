# Razvojna orodja

Omarchy je narejen za programiranje. To poglavje zajema urejevalnike, jezikovna okolja, Docker in orodja Git, ki so bodisi že nameščena bodisi le en izbor stran v meniju Omarchy.

## Alternativni urejevalniki

Omarchy je pri novih namestitvah privzeto opremljen z urejevalnikom [Plain](20-guis.md#plain) in ima vnaprej nameščen [Neovim](30-neovim.md), če pa želite nekaj nekoliko bolj običajnega in domačega, odprite meni Omarchy (`Super + Space`) in si oglejte možnosti pod _Install > Editor_: VSCode, Grok Build (nekdaj Cursor), Zed, Sublime Text, Helix, Vim in Emacs.

Če ne najdete, kar iščete, preverite _Install > Package_, ali je zanj na voljo paket Arch, če pa ga ni, poskusite _Install > AUR_ in preverite AUR, Arch User Repository skupnostnih paketov. Glejte [drugi paketi](17-other-packages.md).

Izvirni urejevalnik `vi` je prav tako na voljo takoj po namestitvi. Za urejanje datoteke v terminalu zaženite `vi filename`.

Ujemanje tem je na voljo za `VSCode`, `Grok Build`, `VSCodium` in `Helix`.

Privzeti urejevalnik za celoten sistem lahko nastavite pod _Setup > Defaults > Editor_.

## Okolje

Omarchy podpira nastavitev celotne vrste razvojnih okolij prek razdelka _Install > Development_ v meniju Omarchy (`Super + Space`). Tam boste seveda našli _Ruby on Rails_, pa tudi vse tri glavne izvajalne čase za JavaScript (Node.js, Bun, Deno) ter priljubljena ogrodja PHP, kot sta Laravel in Symfony. Oh, na voljo so tudi Go, Rust, Python, Java, Elixir (s Phoenix), .NET, OCaml, Zig, Clojure in Scala. Izbor je res zelo širok!

Večino teh okolij upravlja [Mise](https://mise.jdx.dev/). To je orodje, ki vam omogoča, da na istem računalniku namestite in poganjate več različic programskega jezika. Je kot rbenv ali rvm za Ruby ali virtualenv za Python, vendar deluje za vrsto različnih okolij.

Če želite, recimo, sami namestiti Ruby, zaženite `mise use -g ruby`, kar bo Ruby namestilo in ga nastavilo kot globalno privzeto različico. Če pa ima vaš projekt datoteko `.ruby-version`, lahko v korenu tega projekta preprosto zaženete `mise i`.

Mise upravlja samo izvajalne čase, ki jih nastavite pod _Install > Development_ ali sami z `mise use`; Omarchy prek njega sam ne namesti ničesar. `omarchy update` jih posodobi skupaj s preostalim Omarchyjem, vzdevek `mup` pa posodobi samo orodja, ki jih upravlja Mise.

## Vnaprej nameščena orodja CLI

`uv`, Node.js in `playwright-cli` (da agenti poganjajo brskalnik z nameščenim Chrome) so nameščeni kot paketi, `omarchy update` pa jih ohranja posodobljene skupaj s preostalim sistemom. [Hunk](https://github.com/modem-dev/hunk) ter CLI-ji za GitHub, Basecamp, Cloudflare in HEY so le en izbor stran pod _Install > CLI_, [kodirni agenti](32-ai.md) pa pod _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) skoraj ne potrebuje predstavitve. Omogoča vam poganjanje izoliranih vsebnikov, Omarchy pa namesti vse, kar potrebujete za njegovo dobro delovanje, vključno s samim Dockerjem in [Docker Compose](https://docs.docker.com/compose/).

V ukazni vrstici Docker poganjate s `sudo`: `sudo docker ps`, `sudo docker compose up`. Grafična orodja, ki komunicirajo z Dockerjem, kot je [Windows VM](24-windows-vm.md), po potrebi zaprosijo za avtorizacijo.

To je zato, ker vaš uporabnik privzeto *ni* v skupini `docker`. Ta skupina je dejansko root brez gesla: vse v njej lahko zažene `docker run -v /:/host` in prevzame računalnik, zato bi bil en sam zlonameren skript ali odvisnost, ki teče pod vašim uporabnikom, sicer le en ukaz oddaljena od roota.

Če želite priročnost poganjanja Dockerja brez `sudo` in razumete kompromis, to omogočite pod _Setup > Security > Sudoless Docker_ (ali zaženite `omarchy setup security sudoless docker`), kar vas po opozorilu doda v skupino `docker`. Nato navadni `docker` in vzdevek `d` delujeta brez `sudo`.

Običajne podatkovne baze za lokalni razvoj v Dockerju lahko nastavite z _Install > Development > Docker DB_ v meniju Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh` za delo z repozitoriji, zadevami in zahtevki za združitev iz terminala. _Setup > Git_ ga namesti, ko se tam odločite za prijavo v GitHub: odpre GitHubovo stran za nov žeton z imenom vašega računalnika in že izpolnjenimi pravimi obsegi dovoljenj, zato morate žeton samo ustvariti in ga prilepiti nazaj. Ali pa ga namestite samostojno pod _Install > CLI > GitHub_. Nato `gh repo clone org/repo` klonira repozitorij; zaženite `gh --help`, da raziščete njegove ukaze.

[Lazygit](29-tuis.md#lazygit) je vnaprej nameščen za delo s samim Gitom.
