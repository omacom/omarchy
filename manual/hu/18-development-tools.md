# Fejlesztőeszközök

## Alternatív szerkesztők

Az Omarchy új telepítéseken alapértelmezett szerkesztőként a Plaint szállítja, a [Neovim](https://neovim.io/) pedig előre telepítve van, de ha valami elterjedtebbre és ismerősebbre vágysz, megnyithatod az Omarchy Menut (`Super + Space`), és megnézheted a lehetőségeket az _Install > Editor_ alatt. Ott megtalálod a VSCode-ot, a Cursort, a Zedet, a Sublime Textet, a Helixet, a Vimet és az Emacset. Ha nem találod, amit keresel, nézd meg az _Install > Package_ lehetőséget, és ellenőrizd, nincs-e benne egy Arch csomagban (ha pedig nincs, az AUR ellenőrzéséhez próbáld ki az _Install > AUR_ lehetőséget).

Az eredeti `vi` szerkesztő szintén elérhető rögtön az induláskor. Egy fájl terminálban történő szerkesztéséhez használd a `vi filename` parancsot.

A `VSCode`, a `Cursor`, a `VSCodium` és a `Helix` esetében témához illesztés is elérhető.

A rendszerszintű alapértelmezett szerkesztőt a `Setup > Defaults > Editor` alatt állíthatod be.

## Környezet

Az Omarchy rengeteg fejlesztői környezet beállítását támogatja az Omarchy Menu (`Super + Space`) _Install > Development_ részén keresztül. Természetesen megtalálod ott a _Ruby on Rails_-t, de a JavaScript mindhárom fő futtatókörnyezetét is (Node.js, Bun, Deno), valamint az olyan népszerű PHP keretrendszereket, mint a Laravel és a Symfony. Ja, és ott van még a Go, a Rust, a Python, a Java, az Elixir (a Phoenixszel), a .NET, az OCaml, a Zig, a Clojure és a Scala is. Nagyon széles a választék!

Ezeknek a környezeteknek a többségét a [Mise](https://mise.jdx.dev/) kezeli. Ez egy olyan eszköz, amely lehetővé teszi, hogy egy programozási nyelv több verzióját telepítsd és futtasd ugyanazon a gépen. Olyan, mint a Rubyhoz az rbenv vagy az rvm, vagy a Pythonhoz a virtualenv, de rengeteg különböző környezettel működik.

Ha például a Rubyt szeretnéd telepíteni, a `mise use -g ruby` parancsot futtatod, amely telepíti a Rubyt, és globális alapértelmezettként is beállítja. Ha pedig a projekted tartalmaz egy .ruby-version fájlt, egyszerűen futtathatod a `mise i` parancsot az adott projekt gyökerében.

## Előre telepített CLI eszközök

Az `uv`, a Node.js és a `playwright-cli` (amellyel az agentek a telepített Chrome segítségével böngészőt tudnak vezérelni) csomagként telepítve érkeznek, az `omarchy update` pedig a rendszer többi részével együtt naprakészen tartja őket. A [Hunk](https://github.com/modem-dev/hunk) és a GitHub, Basecamp, Cloudflare és HEY CLI-k karnyújtásnyira vannak az _Install > CLI_ alatt, a [kódoló agentek](17-ai.md) pedig az _Install > AI > CLI_ alatt találhatók.

A mise csak azokat a futtatókörnyezeteket kezeli, amelyeket az _Install > Development_ részben állítasz be; az Omarchy önmagától semmit sem telepít rajta keresztül. A `omarchy update` futtatásával frissítheted őket az Omarchy többi részével együtt; a `mup` alias csak a mise által kezelt eszközöket frissíti. Ha egy másik eszközt szeretnél hozzáadni a saját konfigurációdhoz, használd a `mise use -g <tool>` parancsot.

## Docker

A [Docker](https://www.docker.com/) aligha szorul bemutatásra. Segítségével elszigetelt konténereket futtathatsz, az Omarchy pedig mindent telepít, ami a megfelelő működéséhez szükséges, beleértve magát a Dockert és a [Docker Compose](https://docs.docker.com/compose/) eszközt is.

Alapértelmezés szerint a felhasználód *nem* tagja a `docker` csoportnak. Ez a csoport gyakorlatilag jelszó nélküli root jogosultságot jelent — bármi, ami a tagja, futtathatja a `docker run -v /:/host` parancsot, és átveheti az irányítást a gép felett —, így egyetlen, a nevedben futó rosszindulatú script vagy függőség egyébként egyetlen parancsra lenne a root jogosultságtól. A parancssorban ezért a Dockert `sudo` segítségével futtatod (`sudo docker ps`, `sudo docker compose up`), a daemonnal kommunikáló grafikus eszközök — a Windows VM — pedig engedélyt kérnek, amikor szükségük van rá. Ha vissza szeretnéd kapni a csoport nélküli használat kényelmét, és tisztában vagy a kompromisszummal, engedélyezd a **Setup > Security > Sudoless Docker** alatt (vagy futtasd az `omarchy-setup-security-sudoless-docker` parancsot), amely egy figyelmeztetés után felvesz a `docker` csoportba; ezután a sima `docker` és a `d` alias ismét működik `sudo` nélkül.

A helyi fejlesztéshez gyakran használt adatbázisokat Dockerben az Omarchy menü _Install > Development > Docker DB_ pontjával állíthatod be.

## GitHub CLI

A [GitHub CLI](https://cli.github.com/) a `gh`, amely repositorykkal, issue-kkal és pull requestekkel való munkára szolgál a terminálból. A _Setup > Git_ telepíti, amikor ott úgy döntesz, hogy bejelentkezel a GitHubra: megnyitja a GitHub új tokenoldalát úgy, hogy a számítógéped neve és a megfelelő scope-ok már ki vannak töltve, így csak létre kell hoznod a tokent, és vissza kell illesztened. Vagy telepítsd önállóan az _Install > CLI > GitHub_ alól. Ezután a `gh repo clone org/repo` parancs klónoz egy repositoryt; a parancsok felfedezéséhez futtasd a `gh --help` parancsot.

A [Lazygit](https://github.com/jesseduffield/lazygit) előre telepítve érkezik, hogy magával a Gittel dolgozhass.
