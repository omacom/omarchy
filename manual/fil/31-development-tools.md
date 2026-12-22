# Mga Tool sa Development

Ginawa ang Omarchy para sa programming. Saklaw ng kabanatang ito ang mga editor, language environment, Docker, at mga tool sa Git na naka-install na o isang pili lang ang layo sa menu ng Omarchy.

## Mga Alternatibong Editor

Kasama na sa Omarchy ang [Plain](20-guis.md#plain) bilang default na editor sa mga bagong install at naka-preinstall ang [Neovim](30-neovim.md), pero kung gusto mo ng medyo mas mainstream at pamilyar, buksan ang menu ng Omarchy (`Super + Space`) at tingnan ang mga opsyon sa ilalim ng _Install > Editor_: VSCode, Grok Build (dating Cursor), Zed, Sublime Text, Helix, Vim, at Emacs.

Kung hindi mo makita ang hinahanap mo, tingnan ang _Install > Package_ para makita kung may Arch package para rito, at kung wala, subukan ang _Install > AUR_ para tingnan ang AUR, ang Arch User Repository ng mga package na ginawa ng komunidad. Tingnan ang [iba pang mga package](17-other-packages.md).

Available din agad ang orihinal na editor na `vi`. Patakbuhin ang `vi filename` para mag-edit ng file sa terminal.

Iniaalok ang pagtutugma ng tema para sa `VSCode`, `Grok Build`, `VSCodium`, at `Helix`.

Maaari mong itakda ang default na editor para sa buong sistema sa ilalim ng _Setup > Defaults > Editor_.

## Mga Environment

Sinusuportahan ng Omarchy ang pag-set up ng napakaraming development environment sa pamamagitan ng seksyong _Install > Development_ ng menu ng Omarchy (`Super + Space`). Siyempre, makikita mo roon ang _Ruby on Rails_, pero pati ang lahat ng tatlong pangunahing runtime para sa JavaScript (Node.js, Bun, Deno), pati ang mga sikat na PHP framework tulad ng Laravel at Symfony. Oh, at may Go, Rust, Python, Java, Elixir (kasama ang Phoenix), .NET, OCaml, Zig, Clojure, at Scala rin. Napakalawak ng pagpipilian!

Karamihan sa mga environment na ito ay pinamamahalaan ng [Mise](https://mise.jdx.dev/). Isa itong tool na hinahayaan kang mag-install at magpatakbo ng maraming bersyon ng isang programming language sa iisang makina. Para itong rbenv o rvm para sa Ruby o virtualenv para sa Python, pero gumagana ito para sa napakaraming iba't ibang environment.

Halimbawa, para ikaw mismo ang mag-install ng Ruby, patatakbuhin mo ang `mise use -g ruby`, na mag-i-install ng Ruby at magtatakda rito bilang global na default. O, kung may `.ruby-version` file ang proyekto mo, maaari mo na lang patakbuhin ang `mise i` sa root ng proyektong iyon.

Pinamamahalaan lang ng Mise ang mga runtime na ise-set up mo mula sa _Install > Development_ o gamit ang `mise use` nang ikaw mismo; walang ini-install ang Omarchy sa pamamagitan nito nang kusa. Ina-update sila ng `omarchy update` kasama ng iba pang bahagi ng Omarchy, at ina-update ng alias na `mup` ang mga tool na pinamamahalaan ng Mise lang.

## Mga naka-preinstall na CLI tool

Ang `uv`, Node.js, at `playwright-cli` (para mapatakbo ng mga agent ang isang browser, gamit ang naka-install na Chrome) ay kasama nang naka-install bilang mga package, at pinapanatili silang updated ng `omarchy update` kasama ng iba pang bahagi ng sistema. Ang [Hunk](https://github.com/modem-dev/hunk) at ang mga CLI ng GitHub, Basecamp, Cloudflare at HEY ay isang pili lang ang layo sa ilalim ng _Install > CLI_, at ang [mga coding agent](32-ai.md) sa ilalim ng _Install > AI > CLI_.

## Docker

Halos hindi na kailangan ng pagpapakilala ang [Docker](https://www.docker.com/). Hinahayaan ka nitong magpatakbo ng mga nakahiwalay na container, at ini-install ng Omarchy ang lahat ng kailangan para mapatakbo ito nang maayos, kabilang ang Docker mismo at ang [Docker Compose](https://docs.docker.com/compose/).

Sa command line, pinapatakbo mo ang Docker gamit ang `sudo`: `sudo docker ps`, `sudo docker compose up`. Ang mga graphical na tool na nakikipag-ugnayan sa Docker, tulad ng [Windows VM](24-windows-vm.md), ay humihingi ng awtorisasyon kapag kailangan nila ito.

Iyon ay dahil, bilang default, ang user mo ay *hindi* kabilang sa grupong `docker`. Ang grupong iyon ay epektibong root na walang password: anumang nasa loob nito ay maaaring magpatakbo ng `docker run -v /:/host` at sakupin ang makina, kaya ang isang rogue na script o dependency na tumatakbo bilang ikaw ay isang command lang ang layo mula sa pagiging root kung hindi.

Kung gusto mo ang kaginhawahan ng pagpapatakbo ng Docker nang walang `sudo` at naiintindihan mo ang kapalit nito, i-enable ito mula sa _Setup > Security > Sudoless Docker_ (o patakbuhin ang `omarchy security sudoless docker`), na magdaragdag sa iyo sa grupong `docker` pagkatapos ng isang babala. Pagkatapos ay gagana na ang simpleng `docker` at ang alias na `d` nang walang `sudo`.

Maaari mong i-set up ang mga karaniwang database para sa lokal na development sa Docker gamit ang _Install > Development > Docker DB_ sa menu ng Omarchy.

## GitHub CLI

Ang [GitHub CLI](https://cli.github.com/) ay `gh`, para sa pagtatrabaho sa mga repository, issue, at pull request mula sa terminal. Ini-install ito ng _Setup > Git_ kapag pinili mong mag-sign in sa GitHub roon: binubuksan nito ang bagong token page ng GitHub na nakalagay na ang pangalan ng computer mo at ang tamang mga scope, kaya bubuuin mo na lang ang token at ipe-paste pabalik. O i-install ito nang mag-isa mula sa _Install > CLI > GitHub_. Pagkatapos, iki-clone ng `gh repo clone org/repo` ang isang repository; patakbuhin ang `gh --help` para tuklasin ang mga command nito.

Naka-preinstall ang [Lazygit](29-tuis.md#lazygit) para sa pagtatrabaho sa Git mismo.
