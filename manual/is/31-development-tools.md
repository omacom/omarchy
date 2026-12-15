# Þróunartól

Omarchy er gert fyrir forritun. Þessi kafli fjallar um ritlana, tungumálaumhverfin, Docker og Git-tólin sem eru annaðhvort þegar uppsett eða aðeins einu vali frá í Omarchy-valmyndinni.

## Aðrir ritlar

Omarchy kemur með [Plain](20-guis.md#plain) sem sjálfgefnum ritli í nýjum uppsetningum og [Neovim](30-neovim.md) foruppsettum, en ef þú vilt eitthvað aðeins algengara og kunnuglegra skaltu opna Omarchy-valmyndina (`Super + Space`) og skoða valkostina undir _Install > Editor_: VSCode, Grok Build (áður Cursor), Zed, Sublime Text, Helix, Vim og Emacs.

Ef þú finnur ekki það sem þú leitar að skaltu athuga _Install > Package_ til að sjá hvort til sé Arch-pakki fyrir það, og ef ekki skaltu prófa _Install > AUR_ til að athuga AUR, Arch User Repository með pökkum frá samfélaginu. Sjá [aðra pakka](17-other-packages.md).

Upprunalegi `vi`-ritillinn er líka fáanlegur beint úr kassanum. Keyrðu `vi filename` til að breyta skrá í útstöðinni.

Þemasamsvörun er í boði fyrir `VSCode`, `Grok Build`, `VSCodium` og `Helix`.

Þú getur stillt sjálfgefinn ritil fyrir allt kerfið undir _Setup > Defaults > Editor_.

## Umhverfi

Omarchy styður uppsetningu á heilum fjölda þróunarumhverfa í gegnum _Install > Development_ hlutann í Omarchy-valmyndinni (`Super + Space`). Þú finnur auðvitað _Ruby on Rails_, en líka öll þrjú helstu keyrsluumhverfin fyrir JavaScript (Node.js, Bun, Deno), sem og vinsæl PHP-rammaverk á borð við Laravel og Symfony. Ó, og það er líka Go, Rust, Python, Java, Elixir (með Phoenix), .NET, OCaml, Zig, Clojure og Scala. Þetta er mjög breitt úrval!

Flestum þessara umhverfa er stýrt af [Mise](https://mise.jdx.dev/). Það er tól sem gerir þér kleift að setja upp og keyra margar útgáfur af forritunarmáli á sömu vélinni. Það er eins og rbenv eða rvm fyrir Ruby eða virtualenv fyrir Python, en það virkar fyrir fullt af mismunandi umhverfum.

Til að setja upp, segjum, Ruby sjálfur myndir þú keyra `mise use -g ruby`, sem bæði setur upp Ruby og stillir það sem altækt sjálfgefið. Eða, ef verkefnið þitt er með `.ruby-version` skrá, geturðu bara keyrt `mise i` í rót þess verkefnis.

Mise stýrir aðeins keyrsluumhverfunum sem þú setur upp úr _Install > Development_ eða með `mise use` sjálfur; Omarchy setur ekkert upp í gegnum það á eigin spýtur. `omarchy update` uppfærir þau með restinni af Omarchy, og `mup`-samnefnið uppfærir aðeins tól sem Mise stýrir.

## Foruppsett CLI-tól

`uv`, Node.js og `playwright-cli` (fyrir umboðsmenn til að stýra vafra með uppsetta Chrome) koma uppsett sem pakkar, og `omarchy update` heldur þeim uppfærðum með restinni af kerfinu. [Hunk](https://github.com/modem-dev/hunk) og GitHub-, Basecamp-, Cloudflare- og HEY-CLI-in eru aðeins einu vali frá undir _Install > CLI_, og [forritunarumboðsmenn](32-ai.md) undir _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) þarf varla neina kynningu. Það gerir þér kleift að keyra einangraða gáma, og Omarchy setur upp allt sem þarf til að keyra það vel, þar á meðal Docker sjálft og [Docker Compose](https://docs.docker.com/compose/).

Í skipanalínunni keyrir þú Docker með `sudo`: `sudo docker ps`, `sudo docker compose up`. Grafísku tólin sem tala við Docker, eins og [Windows VM](24-windows-vm.md), biðja um heimild þegar þau þurfa á henni að halda.

Það er vegna þess að sjálfgefið er notandinn þinn *ekki* í `docker`-hópnum. Sá hópur er í raun root án lykilorðs: allt sem er í honum getur keyrt `docker run -v /:/host` og tekið yfir vélina, þannig að eitt svikaskript eða háði sem keyrir sem þú væri annars aðeins einni skipun frá root.

Ef þú vilt þægindin við að keyra Docker án `sudo` og skilur málamiðlunina skaltu virkja það úr _Setup > Security > Sudoless Docker_ (eða keyra `omarchy security sudoless docker`), sem bætir þér í `docker`-hópinn eftir viðvörun. Þá virka venjulegt `docker` og `d`-samnefnið án `sudo`.

Þú getur sett upp algengu gagnagrunnana fyrir staðbundna þróun í Docker með _Install > Development > Docker DB_ í Omarchy-valmyndinni.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) er `gh`, til að vinna með kóðasöfn, mál og pull requests úr útstöðinni. _Setup > Git_ setur það upp þegar þú velur að skrá þig inn á GitHub þar: það opnar nýju token-síðu GitHub með nafni tölvunnar þinnar og réttum umföngum þegar útfylltum, svo þú þarft aðeins að búa til tokenið og líma það til baka. Eða settu það upp sérstaklega úr _Install > CLI > GitHub_. Síðan klónar `gh repo clone org/repo` kóðasafn; keyrðu `gh --help` til að skoða skipanir þess.

[Lazygit](29-tuis.md#lazygit) er foruppsett til að vinna með Git sjálft.
