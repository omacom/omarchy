# Fejlesztőeszközök

Az Omarchy programozásra készült. Ez a fejezet azokat a szerkesztőket, nyelvi környezeteket, Docker- és Git-eszközöket tárgyalja, amelyek vagy már telepítve vannak, vagy egy választásra vannak az Omarchy menüben.

## Alternatív szerkesztők

Az Omarchy új telepítéseken a [Plain](20-guis.md#plain) szerkesztőt szállítja alapértelmezettként, és a [Neovim](30-neovim.md) is előre telepítve van, de ha valami egy kicsit elterjedtebbet és ismerősebbet szeretnél, nyisd meg az Omarchy menüt (`Super + Space`), és nézd meg a lehetőségeket az _Install > Editor_ alatt: VSCode, Grok Build (korábban Cursor), Zed, Sublime Text, Helix, Vim és Emacs.

Ha nem találod, amit keresel, nézd meg az _Install > Package_ menüpontot, hátha van hozzá Arch-csomag, ha pedig nincs, próbáld az _Install > AUR_ lehetőséget az AUR, az Arch közössége által készített csomagok tárházának ellenőrzéséhez. Lásd: [egyéb csomagok](17-other-packages.md).

Az eredeti `vi` szerkesztő is elérhető rögtön a dobozból. Futtasd a `vi filename` parancsot egy fájl terminálban történő szerkesztéséhez.

Témaegyeztetés érhető el a `VSCode`, a `Grok Build`, a `VSCodium` és a `Helix` esetén.

A rendszerszintű alapértelmezett szerkesztőt a _Setup > Defaults > Editor_ alatt állíthatod be.

## Környezet

Az Omarchy rengeteg fejlesztői környezet beállítását támogatja az Omarchy menü (`Super + Space`) _Install > Development_ szakaszán keresztül. Természetesen megtalálod a _Ruby on Rails_ keretrendszert, de mindhárom fő JavaScript-futtatókörnyezetet is (Node.js, Bun, Deno), valamint népszerű PHP-keretrendszereket, mint a Laravel és a Symfony. Ja, és van Go, Rust, Python, Java, Elixir (a Phoenixszel együtt), .NET, OCaml, Zig, Clojure és Scala is. Nagyon széles a választék!

Ezeknek a környezeteknek a többségét a [Mise](https://mise.jdx.dev/) kezeli. Ez egy olyan eszköz, amellyel egy programozási nyelv több verzióját is telepítheted és futtathatod ugyanazon a gépen. Olyan, mint az rbenv vagy az rvm Rubyhoz, vagy a virtualenv Pythonhoz, de egy csomó különböző környezettel működik.

Ha például magad szeretnéd telepíteni a Rubyt, futtasd a `mise use -g ruby` parancsot, amely egyrészt telepíti a Rubyt, másrészt beállítja globális alapértelmezettként. Ha pedig a projektedben van egy `.ruby-version` fájl, egyszerűen futtathatod a `mise i` parancsot annak a projektnek a gyökerében.

A Mise csak azokat a futtatókörnyezeteket kezeli, amelyeket az _Install > Development_ alól vagy magad a `mise use` paranccsal állítasz be; az Omarchy a saját kezdeményezésére semmit sem telepít rajta keresztül. Az `omarchy update` az Omarchy többi részével együtt frissíti őket, a `mup` alias pedig csak a Mise által kezelt eszközöket frissíti.

## Előre telepített CLI-eszközök

Az `uv`, a Node.js és a `playwright-cli` (arra szolgál, hogy az agentek böngészőt vezéreljenek a telepített Chrome használatával) csomagként telepítve érkezik, és az `omarchy update` a rendszer többi részével együtt naprakészen tartja őket. A [Hunk](https://github.com/modem-dev/hunk), valamint a GitHub, a Basecamp, a Cloudflare és a HEY CLI egy választásra van az _Install > CLI_ alatt, a [kódoló agentek](32-ai.md) pedig az _Install > AI > CLI_ alatt.

## Docker

A [Docker](https://www.docker.com/) aligha szorul bemutatásra. Lehetővé teszi elszigetelt konténerek futtatását, és az Omarchy mindent telepít, ami a jó működtetéséhez kell, beleértve magát a Dockert és a [Docker Compose](https://docs.docker.com/compose/) eszközt is.

A parancssorban a Dockert `sudo` használatával futtatod: `sudo docker ps`, `sudo docker compose up`. A Dockerrel kommunikáló grafikus eszközök, mint a [Windows VM](24-windows-vm.md), engedélyt kérnek, amikor szükségük van rá.

Ez azért van, mert a felhasználód alapértelmezetten *nincs* benne a `docker` csoportban. Ez a csoport gyakorlatilag jelszó nélküli root: bármi, ami benne van, futtathatja a `docker run -v /:/host` parancsot, és átveheti az uralmat a gép felett, így egyetlen, a nevedben futó rosszindulatú szkript vagy függőség egyébként egyetlen parancsra lenne a roottól.

Ha szeretnéd azt a kényelmet, hogy a Dockert `sudo` nélkül futtathasd, és megérted a kompromisszumot, engedélyezd a _Setup > Security > Sudoless Docker_ alatt (vagy futtasd az `omarchy setup security sudoless docker` parancsot), amely egy figyelmeztetés után hozzáad a `docker` csoporthoz. Ezután a sima `docker` és a `d` alias is működik `sudo` nélkül.

A helyi fejlesztéshez használt gyakori adatbázisokat Dockerben az Omarchy menü _Install > Development > Docker DB_ pontjával állíthatod be.

## GitHub CLI

A [GitHub CLI](https://cli.github.com/) a `gh`, repositorykkal, issue-kkal és pull requestekkel való munkához a terminálból. A _Setup > Git_ telepíti, amikor ott a GitHubba való bejelentkezést választod: megnyitja a GitHub új tokenoldalát, ahol a számítógéped neve és a megfelelő scope-ok már ki vannak töltve, így neked csak generálnod kell a tokent, és vissza kell illesztened. Vagy telepítsd önmagában az _Install > CLI > GitHub_ alól. Ezután a `gh repo clone org/repo` klónoz egy repositoryt; futtasd a `gh --help` parancsot a parancsai felfedezéséhez.

A [Lazygit](29-tuis.md#lazygit) előre telepítve van magával a Gittel való munkához.
