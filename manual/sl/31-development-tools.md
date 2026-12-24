# Razvojna orodja

Omarchy je narejen za programiranje. To poglavje obravnava urejevalnike, jezikovna okolja, Docker in orodja Git, ki so že nameščena ali pa so v meniju Omarchy na dosegu enega klika.

## Alternativni urejevalniki

Omarchy je pri novih namestitvah privzeto opremljen z urejevalnikom [Plain](20-guis.md#plain), vnaprej nameščen pa je tudi [Neovim](30-neovim.md), če pa želite nekaj bolj običajnega in domačega, odprite meni Omarchy (`Super + Space`) in si oglejte možnosti pod _Install > Editor_: VSCode, Grok Build (prej Cursor), Zed, Sublime Text, Helix, Vim in Emacs.

Če ne najdete, kar iščete, pod _Install > Package_ preverite, ali zanj obstaja paket Arch, če ga pa ni, pod _Install > AUR_ preverite AUR, uporabniški repozitorij skupnosti Arch. Glejte [druge pakete](17-other-packages.md).

Izvirni urejevalnik `vi` je prav tako na voljo takoj po namestitvi. Za urejanje datoteke v terminalu zaženite `vi filename`.

Ujemanje tem je na voljo za `VSCode`, `Grok Build`, `VSCodium` in `Helix`.

Privzeti urejevalnik za celoten sistem lahko nastavite pod _Setup > Defaults > Editor_.

## Okolja

Omarchy omogoča nastavitev celotne vrste razvojnih okolij prek razdelka _Install > Development_ v meniju Omarchy (`Super + Space`). Seveda boste našli _Ruby on Rails_, pa tudi vsa tri glavna izvajalna okolja za JavaScript (Node.js, Bun, Deno) ter priljubljeni ogrodji PHP, kot sta Laravel in Symfony. Aja, na voljo so tudi Go, Rust, Python, Java, Elixir (s Phoenixom), .NET, OCaml, Zig, Clojure in Scala. Izbira je res zelo široka!

Večino teh okolij upravlja [Mise](https://mise.jdx.dev/). To je orodje, ki vam omogoča namestitev in poganjanje več različic programskega jezika na istem računalniku. Je kot rbenv ali rvm za Ruby ali virtualenv za Python, le da deluje za cel kup različnih okolij.

Če želite, recimo, sami namestiti Ruby, zaženete `mise use -g ruby`, kar Ruby hkrati namesti in nastavi kot globalno privzeto različico. Če pa ima vaš projekt datoteko `.ruby-version`, lahko v korenu tega projekta preprosto zaženete `mise i`.

Mise upravlja samo izvajalna okolja, ki jih nastavite pod _Install > Development_ ali sami z ukazom `mise use`; Omarchy prek njega sam ne namesti ničesar. Ukaz `omarchy update` jih posodobi skupaj s preostalim sistemom Omarchy, vzdevek `mup` pa posodobi samo orodja, ki jih upravlja Mise.

## Vnaprej nameščena orodja CLI

`uv`, Node.js in `playwright-cli` (da lahko agenti upravljajo brskalnik z nameščenim brskalnikom Chrome) so nameščeni kot paketi, `omarchy update` pa jih ohranja posodobljene skupaj s preostalim sistemom. [Hunk](https://github.com/modem-dev/hunk) ter orodja CLI za GitHub, Basecamp, Cloudflare in HEY so na dosegu enega klika pod _Install > CLI_, [kodirni agenti](32-ai.md) pa pod _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) skorajda ne potrebuje predstavitve. Omogoča vam poganjanje izoliranih vsebnikov, Omarchy pa namesti vse, kar potrebujete za njegovo dobro delovanje, vključno s samim Dockerjem in orodjem [Docker Compose](https://docs.docker.com/compose/).

V ukazni vrstici Docker poganjate s `sudo`: `sudo docker ps`, `sudo docker compose up`. Grafična orodja, ki komunicirajo z Dockerjem, kot je [Windows VM](24-windows-vm.md), zaprosijo za pooblastilo, kadar ga potrebujejo.

Razlog je v tem, da vaš uporabnik privzeto *ni* v skupini `docker`. Ta skupina je dejansko root brez gesla: vse v njej lahko zažene `docker run -v /:/host` in prevzame računalnik, zato bi bil en sam zlonamerni skript ali odvisnost, ki se izvaja kot vi, sicer le en ukaz oddaljen od pravic root.

Če želite priročnost poganjanja Dockerja brez `sudo` in razumete kompromis, to omogočite pod _Setup > Security > Sudoless Docker_ (ali zaženite `omarchy security sudoless docker`), kar vas po opozorilu doda v skupino `docker`. Nato navadni `docker` in vzdevek `d` delujeta brez `sudo`.

Pogoste podatkovne zbirke za lokalni razvoj v Dockerju lahko nastavite z možnostjo _Install > Development > Docker DB_ v meniju Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh` za delo z repozitoriji, zadevami in pull requesti iz terminala. Možnost _Setup > Git_ ga namesti, ko se tam odločite za prijavo v GitHub: odpre GitHubovo stran za nov žeton z že vpisanim imenom vašega računalnika in pravimi obsegi dovoljenj, tako da morate žeton samo ustvariti in ga prilepiti nazaj. Ali pa ga namestite samostojno pod _Install > CLI > GitHub_. Nato ukaz `gh repo clone org/repo` klonira repozitorij; za raziskovanje njegovih ukazov zaženite `gh --help`.

[Lazygit](29-tuis.md#lazygit) je vnaprej nameščen za delo s samim Gitom.
