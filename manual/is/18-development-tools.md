# Þróunarverkfæri

## Aðrir ritlar

Omarchy kemur með Plain sem sjálfgefnum ritli á nýjum uppsetningum og [Neovim](https://neovim.io/) foruppsettum, en ef þú vilt eitthvað aðeins algengara og kunnuglegra geturðu keyrt Omarchy Menu (`Super + Space`) og séð valkostina undir _Install > Editor_. Við höfum VSCode, Cursor, Zed, Sublime Text, Helix, Vim og Emacs þar á listanum. Ef þú finnur ekki það sem þú ert að leita að skaltu skoða _Install > Package_ og sjá hvort það sé ekki í Arch-pakka (og ef ekki, prófaðu _Install > AUR_ til að athuga AUR).

Upprunalegi `vi` ritillinn er líka tiltækur beint úr kassanum. Keyrðu `vi filename` til að breyta skrá í terminal.

Þemasamræming er í boði fyrir `VSCode`, `Cursor`, `VSCodium` og `Helix`.

Þú getur stillt sjálfgefinn ritil fyrir allt kerfið undir `Setup > Defaults > Editor`.

## Umhverfi

Omarchy styður uppsetningu á heilum fjölda þróunarumhverfa í gegnum _Install > Development_ hlutann í Omarchy Menu (`Super + Space`). Þú finnur auðvitað _Ruby on Rails_, en líka öll þrjú helstu keyrsluumhverfin fyrir JavaScript (Node.js, Bun, Deno), auk vinsælla PHP-ramma á borð við Laravel og Symfony. Ó, og það er líka Go, Rust, Python, Java, Elixir (með Phoenix), .NET, OCaml, Zig, Clojure og Scala. Þetta er mjög breitt úrval!

Meirihluta þessara umhverfa er stýrt af [Mise](https://mise.jdx.dev/). Það er verkfæri sem gerir þér kleift að setja upp og keyra margar útgáfur af forritunarmáli á sömu vélinni. Það er eins og rbenv eða rvm fyrir Ruby eða virtualenv fyrir Python, en það virkar fyrir fullt af mismunandi umhverfum.

Til að setja upp, segjum, Ruby, myndirðu keyra `mise use -g ruby`, sem bæði setur upp Ruby og stillir það sem altækt sjálfgefið. Eða, ef verkefnið þitt er með .ruby-version skrá, geturðu bara keyrt `mise i` í rót þess verkefnis.

## Foruppsett CLI-verkfæri

`uv`, Node.js og `playwright-cli` (fyrir agent til að stýra vafra, með uppsettum Chrome) koma uppsett sem pakkar, og `omarchy update` heldur þeim uppfærðum með restinni af kerfinu. [Hunk](https://github.com/modem-dev/hunk) og GitHub, Basecamp, Cloudflare og HEY CLI eru í einum smelli fjarlægð undir _Install > CLI_, og [kóðunaragent](17-ai.md) undir _Install > AI > CLI_.

mise stýrir aðeins keyrsluumhverfunum sem þú setur upp úr _Install > Development_; Omarchy setur ekkert upp í gegnum það sjálft. Keyrðu `omarchy update` til að uppfæra þau með restinni af Omarchy; `mup` alias uppfærir aðeins verkfæri sem mise stýrir. Til að bæta öðru verkfæri við þína eigin stillingu skaltu nota `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) þarf varla neina kynningu. Hann gerir þér kleift að keyra einangraða gáma, og Omarchy setur upp allt sem þarf til að keyra hann vel, þar á meðal Docker sjálfan og [Docker Compose](https://docs.docker.com/compose/).

Sjálfgefið er notandinn þinn *ekki* í `docker` hópnum. Sá hópur er í raun root án lykilorðs — allt í honum getur `docker run -v /:/host` og tekið yfir vélina — þannig að eitt spilliforrit eða háður pakki sem keyrir sem þú væri annars aðeins einni skipun frá root. Þannig að á skipanalínunni keyrir þú Docker með `sudo` (`sudo docker ps`, `sudo docker compose up`), og myndrænu verkfærin sem tala við púkann — Windows VM — biðja um heimild þegar þau þurfa á henni að halda. Ef þú vilt þægindin við uppsetningu án hóps aftur og skilur málamiðlunina skaltu virkja hana í **Setup > Security > Sudoless Docker** (eða keyra `omarchy-setup-security-sudoless-docker`), sem bætir þér í `docker` hópinn eftir aðvörun; þá virka venjulegt `docker` og `d` alias aftur án `sudo`.

Þú getur sett upp algenga gagnagrunna fyrir staðbundna þróun í Docker með _Install > Development > Docker DB_ í Omarchy valmyndinni.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) er `gh`, til að vinna með repo, issue og pull request úr terminal. _Setup > Git_ setur hann upp þegar þú velur að skrá þig inn á GitHub þar: hann opnar nýju token-síðu GitHub með nafni tölvunnar þinnar og réttum heimildum útfylltum, svo þú þarft aðeins að búa til tokenið og líma það til baka. Eða settu hann upp sérstaklega úr _Install > CLI > GitHub_. Þá klónar `gh repo clone org/repo` repo; keyrðu `gh --help` til að skoða skipanir hans.

[Lazygit](https://github.com/jesseduffield/lazygit) er foruppsett til að vinna með Git sjálft.
