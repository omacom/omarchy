# Mga Tool para sa Development

## Mga Alternatibong Editor

Kasama ng Omarchy ang Plain bilang default na editor sa mga bagong install at naka-preinstall na ang [Neovim](https://neovim.io/), pero kung gusto mo ng medyo mas mainstream at pamilyar, patakbuhin mo ang Omarchy Menu (`Super + Space`) at tingnan ang mga opsyon sa ilalim ng _Install > Editor_. Nandoon sa listahan ang VSCode, Cursor, Zed, Sublime Text, Helix, Vim, at Emacs. Kung hindi mo makita ang hinahanap mo, tingnan ang _Install > Package_, at alamin kung wala ito sa isang Arch package (at kung wala pa rin, subukan ang _Install > AUR_ para tingnan ang AUR).

Available din agad ang orihinal na `vi` editor. Patakbuhin ang `vi filename` para mag-edit ng file sa terminal.

Iniaalok ang pagtutugma ng tema para sa `VSCode`, `Cursor`, `VSCodium`, at `Helix`.

Maaari mong itakda ang default na editor para sa buong sistema sa ilalim ng `Setup > Defaults > Editor`.

## Mga Environment

Sinusuportahan ng Omarchy ang pag-setup ng napakaraming development environment sa pamamagitan ng seksyong _Install > Development_ ng Omarchy Menu (`Super + Space`). Siyempre, makikita mo roon ang _Ruby on Rails_, pero pati ang lahat ng tatlong pangunahing runtime para sa JavaScript (Node.js, Bun, Deno), pati na rin ang mga sikat na PHP framework tulad ng Laravel at Symfony. Oh, at may Go, Rust, Python, Java, Elixir (kasama ang Phoenix), .NET, OCaml, Zig, Clojure, at Scala rin. Napakalawak talaga ng pagpipilian!

Pinamamahalaan ng [Mise](https://mise.jdx.dev/) ang karamihan sa mga environment na ito. Isa itong tool na hinahayaan kang mag-install at magpatakbo ng maraming bersyon ng isang programming language sa iisang machine. Para itong rbenv o rvm para sa Ruby o virtualenv para sa Python, pero gumagana ito para sa napakaraming iba't ibang environment.

Para mag-install, sabihin nating Ruby, patakbuhin mo ang `mise use -g ruby`, na mag-i-install ng Ruby at itatakda rin ito bilang global default. O, kung may .ruby-version file ang proyekto mo, patakbuhin mo lang ang `mise i` sa root ng proyektong iyon.

## Mga Preinstalled na CLI Tool

Kasamang naka-install bilang mga package ang `uv`, Node.js, at `playwright-cli` (para mapatakbo ng mga agent ang isang browser, gamit ang naka-install na Chrome), at pinapanatili silang napapanahon ng `omarchy update` kasama ng iba pang bahagi ng sistema. Isang pili lang ang layo ng [Hunk](https://github.com/modem-dev/hunk) at ng mga CLI ng GitHub, Basecamp, Cloudflare at HEY sa ilalim ng _Install > CLI_, at ng [mga coding agent](17-ai.md) sa ilalim ng _Install > AI > CLI_.

Pinamamahalaan lang ng mise ang mga runtime na ise-setup mo mula sa _Install > Development_; wala ang Omarchy na ini-install sa pamamagitan nito nang kusa. Patakbuhin ang `omarchy update` para i-update ang mga ito kasama ng iba pang bahagi ng Omarchy; ina-update lang ng `mup` alias ang mga tool na pinamamahalaan ng mise. Para magdagdag ng ibang tool sa sarili mong configuration, gamitin ang `mise use -g <tool>`.

## Docker

Halos hindi na kailangan ng [Docker](https://www.docker.com/) ng anumang pagpapakilala. Hinahayaan ka nitong magpatakbo ng mga nakahiwalay na container, at ini-install ng Omarchy ang lahat ng kailangan para mapatakbo ito nang maayos, kabilang ang Docker mismo at ang [Docker Compose](https://docs.docker.com/compose/).

Bilang default, *hindi* kabilang ang user mo sa `docker` group. Ang grupong iyon ay epektibong root na walang password — maaaring magpatakbo ang anumang nasa loob nito ng `docker run -v /:/host` at agawin ang machine — kaya ang isang rogue na script o dependency na tumatakbo bilang ikaw ay isang command na lang sana ang layo mula sa root. Kaya sa command line, pinapatakbo mo ang Docker gamit ang `sudo` (`sudo docker ps`, `sudo docker compose up`), at humihingi ng awtorisasyon ang mga graphical tool na nakikipag-usap sa daemon — ang Windows VM — kapag kailangan nila ito. Kung gusto mong maibalik ang kaginhawahan ng setup na hindi kailangan ng grupo at naiintindihan mo ang kapalit nito, i-enable ito mula sa **Setup > Security > Sudoless Docker** (o patakbuhin ang `omarchy-setup-security-sudoless-docker`), na magdaragdag sa iyo sa `docker` group pagkatapos ng babala; pagkatapos ay gagana ulit ang simpleng `docker` at ang `d` alias nang walang `sudo`.

Maaari mong i-setup ang mga karaniwang database para sa lokal na development sa Docker gamit ang _Install > Development > Docker DB_ sa menu ng Omarchy.

## GitHub CLI

Ang [GitHub CLI](https://cli.github.com/) ay ang `gh`, para sa pagtatrabaho sa mga repository, issue, at pull request mula sa terminal. Ini-install ito ng _Setup > Git_ kapag pinili mong mag-sign in sa GitHub doon: binubuksan nito ang bagong token page ng GitHub na napunan na ng pangalan ng computer mo at ng tamang mga scope, kaya bubuuin mo lang ang token at ididikit ito pabalik. O i-install ito nang mag-isa mula sa _Install > CLI > GitHub_. Pagkatapos, iko-clone ng `gh repo clone org/repo` ang isang repository; patakbuhin ang `gh --help` para tuklasin ang mga command nito.

Naka-preinstall ang [Lazygit](https://github.com/jesseduffield/lazygit) para sa pagtatrabaho sa Git mismo.
