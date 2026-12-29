# Þróunartól

## Aðrir ritlar

Omarchy kemur með Plain sem sjálfgefnum ritli á nýjum uppsetningum og [Neovim](https://neovim.io/) foruppsettum, en ef þú vilt eitthvað aðeins meira hefðbundið og kunnuglegt getur þú keyrt Omarchy Menu (`Super + Space`) og skoðað valkostina undir _Install > Editor_. Þar eru VSCode, Grok Build (áður Cursor), Zed, Sublime Text, Helix, Vim og Emacs skráð. Ef þú finnur ekki það sem þú leitar að skaltu skoða _Install > Package_ og athuga hvort það sé ekki í Arch-pakka (og ef ekki, prófa _Install > AUR_ til að athuga AUR).

Upprunalegi `vi` ritillinn er líka fáanlegur beint úr kassanum. Keyrðu `vi filename` til að breyta skrá í terminalnum.

Þemasamsvörun er í boði fyrir `VSCode`, `Grok Build`, `VSCodium` og `Helix`.

Þú getur stillt sjálfgefinn ritil fyrir allt kerfið undir `Setup > Defaults > Editor`.

## Umhverfi

Omarchy styður að setja upp heilan helling af þróunarumhverfum í gegnum _Install > Development_ hlutann í Omarchy Menu (`Super + Space`). Þar finnur þú að sjálfsögðu _Ruby on Rails_, en líka öll þrjú helstu keyrsluumhverfin fyrir JavaScript (Node.js, Bun, Deno), sem og vinsæla PHP-ramma eins og Laravel og Symfony. Ó, og þar eru líka Go, Rust, Python, Java, Elixir (með Phoenix), .NET, OCaml, Zig, Clojure og Scala. Úrvalið er mjög breitt!

Flestum þessara umhverfa er stjórnað af [Mise](https://mise.jdx.dev/). Það er tól sem gerir þér kleift að setja upp og keyra margar útgáfur af forritunarmáli á sömu vélinni. Það er eins og rbenv eða rvm fyrir Ruby eða virtualenv fyrir Python, en það virkar fyrir fullt af mismunandi umhverfum.

Til að setja upp, segjum, Ruby keyrir þú `mise use -g ruby`, sem bæði setur Ruby upp og setur það sem altæka sjálfgefna útgáfu. Eða, ef verkefnið þitt er með .ruby-version skrá, getur þú bara keyrt `mise i` í rót þess verkefnis.

## Foruppsett CLI-tól

`uv`, Node.js og `playwright-cli` (fyrir agenta til að stjórna vafra með uppsettum Chrome) koma uppsett sem pakkar, og `omarchy update` heldur þeim uppfærðum með restinni af kerfinu. [Hunk](https://github.com/modem-dev/hunk) og CLI-tól GitHub, Basecamp, Cloudflare og HEY eru aðeins eitt val í burtu undir _Install > CLI_, og [kóðunaragentar](17-ai.md) undir _Install > AI > CLI_.

mise stjórnar aðeins keyrsluumhverfunum sem þú setur upp úr _Install > Development_; Omarchy setur ekkert upp í gegnum það á eigin vegum. Keyrðu `omarchy update` til að uppfæra þau með restinni af Omarchy; `mup` alias-ið uppfærir aðeins tól sem mise stjórnar. Til að bæta öðru tóli við þína eigin stillingu skaltu nota `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) þarf varla neina kynningu. Það gerir þér kleift að keyra einangraða gáma, og Omarchy setur upp allt sem þarf til að keyra það vel, þar á meðal Docker sjálft og [Docker Compose](https://docs.docker.com/compose/).

Sjálfgefið er notandinn þinn *ekki* í `docker` hópnum. Sá hópur er í raun root án lykilorðs — allt í honum getur keyrt `docker run -v /:/host` og tekið yfir vélina — svo eitt skaðlegt skript eða háð eining sem keyrir sem þú væri annars aðeins einni skipun frá root. Þess vegna keyrir þú Docker með `sudo` á skipanalínunni (`sudo docker ps`, `sudo docker compose up`), og myndrænu tólin sem tala við þjónustuna — Windows VM-ið — biðja um heimild þegar þau þurfa á henni að halda. Ef þú vilt þægindin við uppsetningu án hóps aftur og skilur málamiðlunina skaltu virkja það í **Setup > Security > Sudoless Docker** (eða keyra `omarchy-setup-security-sudoless-docker`), sem bætir þér í `docker` hópinn eftir viðvörun; þá virka venjulegt `docker` og `d` alias-ið aftur án `sudo`.

Þú getur sett upp algenga gagnagrunna fyrir staðbundna þróun í Docker með _Install > Development > Docker DB_ í Omarchy-valmyndinni.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) er `gh`, til að vinna með kóðageymslur, mál og pull request úr terminalnum. _Setup > Git_ setur það upp þegar þú velur að skrá þig inn á GitHub þar: það opnar síðu GitHub fyrir nýjan token með nafni tölvunnar þinnar og réttu umfangi heimilda þegar fylltu út, svo þú þarft aðeins að búa til token-ið og líma það til baka. Eða settu það upp sérstaklega úr _Install > CLI > GitHub_. Síðan klónar `gh repo clone org/repo` kóðageymslu; keyrðu `gh --help` til að skoða skipanir þess.

[Lazygit](https://github.com/jesseduffield/lazygit) er foruppsett til að vinna með Git sjálft.
