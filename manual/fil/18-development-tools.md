# Mga Tool sa Development

## Mga Alternatibong Editor

May Plain ang Omarchy bilang default na editor sa mga bagong install at naka-preinstall ang [Neovim](https://neovim.io/), pero kung gusto mo ng medyo mas mainstream at pamilyar, maaari mong patakbuhin ang Omarchy Menu (`Super + Space`) at tingnan ang mga opsyon sa ilalim ng _Install > Editor_. Nakalista roon ang VSCode, Grok Build (dating Cursor), Zed, Sublime Text, Helix, Vim, at Emacs. Kung hindi mo makita ang hinahanap mo, tingnan ang _Install > Package_, at alamin kung wala ito sa isang Arch package (at kung wala, subukan ang _Install > AUR_ para tingnan ang AUR).

Available din agad ang orihinal na `vi` editor. Patakbuhin ang `vi filename` para mag-edit ng isang file sa terminal.

Inaalok ang theme matching para sa `VSCode`, `Grok Build`, `VSCodium`, at `Helix`.

Maaari mong i-set ang system-wide na default editor sa ilalim ng `Setup > Defaults > Editor`.

## Kapaligiran

Sinusuportahan ng Omarchy ang pag-set up ng napakaraming development environment sa pamamagitan ng seksyong _Install > Development_ ng Omarchy Menu (`Super + Space`). Siyempre, makikita mo roon ang _Ruby on Rails_, pero naroon din ang lahat ng tatlong pangunahing runtime para sa JavaScript (Node.js, Bun, Deno), pati ang mga sikat na PHP framework tulad ng Laravel at Symfony. Ah, at mayroon ding Go, Rust, Python, Java, Elixir (kasama ang Phoenix), .NET, OCaml, Zig, Clojure, at Scala. Napakalawak ng pagpipilian!

Ang karamihan sa mga environment na ito ay pinamamahalaan ng [Mise](https://mise.jdx.dev/). Isa itong tool na hinahayaan kang mag-install at magpatakbo ng maraming bersyon ng isang programming language sa iisang makina. Para itong rbenv o rvm para sa Ruby o virtualenv para sa Python, pero gumagana ito para sa maraming iba't ibang environment.

Para mag-install, halimbawa, ng Ruby, patakbuhin mo ang `mise use -g ruby`, na mag-i-install sa Ruby at magse-set din dito bilang global na default. O, kung may .ruby-version file ang proyekto mo, maaari mo na lang patakbuhin ang `mise i` sa root ng proyektong iyon.

## Mga Preinstalled na CLI Tool

Kasama nang naka-install bilang mga package ang `uv`, Node.js, at `playwright-cli` (para mapatakbo ng mga agent ang isang browser, gamit ang naka-install na Chrome), at pinapanatiling up-to-date ng `omarchy update` ang mga ito kasama ng iba pang bahagi ng sistema. Isang pili na lang ang layo ng [Hunk](https://github.com/modem-dev/hunk) at ng mga CLI ng GitHub, Basecamp, Cloudflare at HEY sa ilalim ng _Install > CLI_, at ng [mga coding agent](17-ai.md) sa ilalim ng _Install > AI > CLI_.

Ang mga runtime lang na ise-set up mo mula sa _Install > Development_ ang pinamamahalaan ng mise; walang ini-install ang Omarchy sa pamamagitan nito nang mag-isa. Patakbuhin ang `omarchy update` para i-update ang mga ito kasama ng iba pang bahagi ng Omarchy; ang `mup` alias ang nag-a-update lang sa mga tool na pinamamahalaan ng mise. Para magdagdag ng isa pang tool sa sarili mong configuration, gamitin ang `mise use -g <tool>`.

## Docker

Hindi na halos kailangan ng pagpapakilala ang [Docker](https://www.docker.com/). Hinahayaan ka nitong magpatakbo ng mga isolated na container, at ini-install ng Omarchy ang lahat ng kailangan para mapatakbo ito nang maayos, kasama ang Docker mismo at ang [Docker Compose](https://docs.docker.com/compose/).

Bilang default, *wala* ang user mo sa `docker` group. Ang group na iyon ay epektibong passwordless root — anumang nasa loob nito ay maaaring magpatakbo ng `docker run -v /:/host` at sakupin ang makina — kaya ang isang rogue na script o dependency na tumatakbo bilang ikaw ay isang command na lang ang layo mula sa root kung hindi ganoon. Kaya sa command line, pinapatakbo mo ang Docker gamit ang `sudo` (`sudo docker ps`, `sudo docker compose up`), at ang mga graphical na tool na nakikipag-usap sa daemon — ang Windows VM — ay humihingi ng authorization kapag kailangan nila ito. Kung gusto mong ibalik ang kaginhawahan ng setup na walang group at naiintindihan mo ang kapalit nito, i-enable ito mula sa **Setup > Security > Sudoless Docker** (o patakbuhin ang `omarchy-setup-security-sudoless-docker`), na magdadagdag sa iyo sa `docker` group pagkatapos ng isang babala; pagkatapos niyon, gagana na ulit ang simpleng `docker` at ang `d` alias nang walang `sudo`.

Maaari mong i-setup ang mga karaniwang database para sa local development sa Docker gamit ang _Install > Development > Docker DB_ sa Omarchy menu.

## GitHub CLI

Ang [GitHub CLI](https://cli.github.com/) ay `gh`, para sa pagtatrabaho sa mga repository, issue, at pull request mula sa terminal. Ini-install ito ng _Setup > Git_ kapag pinili mong mag-sign in sa GitHub doon: binubuksan nito ang bagong token page ng GitHub na nakalagay na ang pangalan ng computer mo at ang tamang mga scope, kaya bubuuin mo na lang ang token at ipe-paste mo ito pabalik. O i-install ito nang mag-isa mula sa _Install > CLI > GitHub_. Pagkatapos, iko-clone ng `gh repo clone org/repo` ang isang repository; patakbuhin ang `gh --help` para tuklasin ang mga command nito.

Naka-preinstall ang [Lazygit](https://github.com/jesseduffield/lazygit) para sa pagtatrabaho sa Git mismo.
