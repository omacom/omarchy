# Fejlesztőeszközök

Az Omarchy programozáshoz készült. Ez a fejezet azokkal a szerkesztőkkel, nyelvi környezetekkel, Docker- és Git-eszközökkel foglalkozik, amelyek vagy már telepítve vannak, vagy egy választásra vannak az Omarchy menüben.

## Alternatív szerkesztők

Az Omarchy új telepítéseken a [Plain](20-guis.md#plain) szerkesztőt szállítja alapértelmezettként, előtelepített [Neovim](30-neovim.md) szerkesztővel, de ha valami kicsit mainstreamebbet és ismerősebbet szeretnél, nyisd meg az Omarchy menüt (`Super + Space`), és nézd meg a lehetőségeket az _Install > Editor_ alatt: VSCode, Grok Build (korábban Cursor), Zed, Sublime Text, Helix, Vim és Emacs.

Ha nem találod, amit keresel, nézz körül az _Install > Package_ alatt, van-e hozzá Arch csomag, ha pedig nincs, próbáld az _Install > AUR_ lehetőséget az AUR, a közösség által készített csomagok Arch User Repositoryjának ellenőrzéséhez. Lásd: [egyéb csomagok](17-other-packages.md).

Az eredeti `vi` szerkesztő is elérhető rögtön a dobozból. Futtasd a `vi filename` parancsot egy fájl terminálban történő szerkesztéséhez.

Témaillesztés érhető el a `VSCode`, a `Grok Build`, a `VSCodium` és a `Helix` esetében.

A rendszerszintű alapértelmezett szerkesztőt a _Setup > Defaults > Editor_ alatt állíthatod be.

## Környezet

Az Omarchy fejlesztői környezetek egész sorának beállítását támogatja az Omarchy menü (`Super + Space`) _Install > Development_ szakaszán keresztül. Természetesen megtalálod a _Ruby on Rails_ keretrendszert, de a JavaScript mindhárom fő futtatókörnyezetét is (Node.js, Bun, Deno), valamint népszerű PHP-keretrendszereket, mint a Laravel és a Symfony. Ó, és ott van a Go, a Rust, a Python, a Java, az Elixir (a Phoenixszel), a .NET, az OCaml, a Zig, a Clojure és a Scala is. Nagyon széles a választék!

Ezeknek a környezeteknek a többségét a [Mise](https://mise.jdx.dev/) kezeli. Ez egy eszköz, amellyel egy programozási nyelv több verzióját is telepítheted és futtathatod ugyanazon a gépen. Olyan, mint az rbenv vagy az rvm Rubyhoz, vagy a virtualenv Pythonhoz, de egy csomó különböző környezettel működik.

Ha például magad szeretnéd telepíteni a Rubyt, futtasd a `mise use -g ruby` parancsot, amely telepíti is a Rubyt, és be is állítja globális alapértelmezettnek. Ha pedig a projektedben van egy `.ruby-version` fájl, egyszerűen futtathatod a `mise i` parancsot annak a projektnek a gyökerében.

A Mise csak azokat a futtatókörnyezeteket kezeli, amelyeket az _Install > Development_ alatt vagy magad a `mise use` paranccsal állítasz be; az Omarchy saját maga semmit sem telepít rajta keresztül. Az `omarchy update` az Omarchy többi részével együtt frissíti őket, a `mup` alias pedig csak a Mise által kezelt eszközöket frissíti.

## Előtelepített CLI-eszközök

A `uv`, a Node.js és a `playwright-cli` (hogy az ágensek böngészőt vezéreljenek a telepített Chrome használatával) csomagként telepítve érkezik, és az `omarchy update` a rendszer többi részével együtt naprakészen tartja őket. A [Hunk](https://github.com/modem-dev/hunk) és a GitHub, a Basecamp, a Cloudflare és a HEY CLI-k egy választásra vannak az _Install > CLI_ alatt, a [kódoló ágensek](32-ai.md) pedig az _Install > AI > CLI_ alatt.

## Docker

A [Docker](https://www.docker.com/) aligha szorul bemutatásra. Lehetővé teszi elszigetelt konténerek futtatását, és az Omarchy mindent telepít, ami a jó működtetéséhez kell, beleértve magát a Dockert és a [Docker Compose](https://docs.docker.com/compose/) eszközt is.

A parancssorban a Dockert `sudo` használatával futtatod: `sudo docker ps`, `sudo docker compose up`. A Dockerrel kommunikáló grafikus eszközök, mint a [Windows VM](24-windows-vm.md), engedélyt kérnek, amikor szükségük van rá.

Ennek az az oka, hogy alapértelmezetten a felhasználód *nem* tagja a `docker` csoportnak. Ez a csoport gyakorlatilag jelszó nélküli root: bármi, ami benne van, futtathatja a `docker run -v /:/host` parancsot, és átveheti az uralmat a gép felett, így egyetlen, a nevedben futó rosszindulatú szkript vagy függőség egyébként egy parancsnyira lenne a roottól.

Ha szeretnéd azt a kényelmet, hogy a Dockert `sudo` nélkül futtathatod, és érted a kompromisszumot, engedélyezd a _Setup > Security > Sudoless Docker_ alatt (vagy futtasd az `omarchy security sudoless docker` parancsot), amely egy figyelmeztetés után hozzáad a `docker` csoporthoz. Ezután a sima `docker` és a `d` alias `sudo` nélkül működik.

A helyi fejlesztéshez használt gyakori adatbázisokat Dockerben az Omarchy menü _Install > Development > Docker DB_ pontjával állíthatod be.

## GitHub CLI

A [GitHub CLI](https://cli.github.com/) a `gh`, amellyel tárolókkal, issue-kkal és pull requestekkel dolgozhatsz a terminálból. A _Setup > Git_ telepíti, amikor ott a GitHubba való bejelentkezést választod: megnyitja a GitHub új tokenoldalát úgy, hogy a számítógéped neve és a megfelelő scope-ok már ki vannak töltve, így csak legenerálod a tokent, és visszamásolod. Vagy telepítsd önmagában az _Install > CLI > GitHub_ alatt. Ezután a `gh repo clone org/repo` klónoz egy tárolót; futtasd a `gh --help` parancsot a parancsai felfedezéséhez.

A [Lazygit](29-tuis.md#lazygit) elő van telepítve magával a Gittel való munkához.
