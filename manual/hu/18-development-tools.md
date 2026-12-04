# Fejlesztőeszközök

## Alternatív szerkesztők

Az Omarchy új telepítéseken a Plain szerkesztőt szállítja alapértelmezettként, és a [Neovim](https://neovim.io/) is előre telepítve van, de ha valami elterjedtebbet és ismerősebbet szeretnél, indítsd el az Omarchy Menu menüt (`Super + Space`), és nézd meg a lehetőségeket az _Install > Editor_ alatt. Ott szerepel a VSCode, a Grok Build (korábban Cursor), a Zed, a Sublime Text, a Helix, a Vim és az Emacs. Ha nem találod, amit keresel, nézz körül az _Install > Package_ alatt, és ellenőrizd, nincs-e meg egy Arch csomagban (ha pedig nincs, próbáld az _Install > AUR_ lehetőséget az AUR ellenőrzéséhez).

Az eredeti `vi` szerkesztő is elérhető rögtön a telepítés után. Futtasd a `vi filename` parancsot egy fájl terminálban történő szerkesztéséhez.

Témaillesztés érhető el a `VSCode`, a `Grok Build`, a `VSCodium` és a `Helix` esetében.

A rendszerszintű alapértelmezett szerkesztőt a `Setup > Defaults > Editor` alatt állíthatod be.

## Környezet

Az Omarchy rengeteg fejlesztői környezet beállítását támogatja az Omarchy Menu (`Super + Space`) _Install > Development_ részén keresztül. Természetesen megtalálod a _Ruby on Rails_ keretrendszert, de mindhárom fő JavaScript futtatókörnyezetet is (Node.js, Bun, Deno), valamint olyan népszerű PHP keretrendszereket, mint a Laravel és a Symfony. Ó, és van Go, Rust, Python, Java, Elixir (Phoenixszel), .NET, OCaml, Zig, Clojure és Scala is. Nagyon széles a választék!

E környezetek többségét a [Mise](https://mise.jdx.dev/) kezeli. Ez egy olyan eszköz, amellyel egy programozási nyelv több verzióját is telepítheted és futtathatod ugyanazon a gépen. Olyan, mint az rbenv vagy az rvm a Rubyhoz, vagy a virtualenv a Pythonhoz, de rengeteg különböző környezettel működik.

Ha például Rubyt szeretnél telepíteni, futtasd a `mise use -g ruby` parancsot, amely telepíti a Rubyt, és beállítja globális alapértelmezettként is. Vagy ha a projektedben van egy .ruby-version fájl, egyszerűen futtathatod a `mise i` parancsot annak a projektnek a gyökerében.

## Előre telepített CLI eszközök

A `uv`, a Node.js és a `playwright-cli` (hogy az agentek böngészőt vezérelhessenek a telepített Chrome használatával) csomagként telepítve érkezik, és az `omarchy update` naprakészen tartja őket a rendszer többi részével együtt. A [Hunk](https://github.com/modem-dev/hunk) és a GitHub, Basecamp, Cloudflare és HEY CLI-k egy választásnyira vannak az _Install > CLI_ alatt, a [kódoló agentek](17-ai.md) pedig az _Install > AI > CLI_ alatt.

A mise csak azokat a futtatókörnyezeteket kezeli, amelyeket az _Install > Development_ alatt állítasz be; az Omarchy magától semmit sem telepít rajta keresztül. Futtasd az `omarchy update` parancsot, hogy a rendszer többi részével együtt frissítsd őket; a `mup` alias csak a mise által kezelt eszközöket frissíti. Ha egy másik eszközt szeretnél hozzáadni a saját konfigurációdhoz, használd a `mise use -g <tool>` parancsot.

## Docker

A [Docker](https://www.docker.com/) aligha szorul bemutatásra. Lehetővé teszi elszigetelt konténerek futtatását, és az Omarchy mindent telepít, ami a megfelelő futtatásához kell, beleértve magát a Dockert és a [Docker Compose](https://docs.docker.com/compose/) eszközt is.

Alapértelmezés szerint a felhasználód *nem* tagja a `docker` csoportnak. Ez a csoport gyakorlatilag jelszó nélküli root — bármi, ami benne van, futtathatja a `docker run -v /:/host` parancsot, és átveheti az uralmat a gép felett —, így egyetlen, a nevedben futó rosszindulatú script vagy függőség egyébként egyetlen parancsnyira lenne a roottól. Ezért a parancssorban a Dockert `sudo` használatával futtatod (`sudo docker ps`, `sudo docker compose up`), a daemonnal kommunikáló grafikus eszközök — a Windows VM — pedig engedélyt kérnek, amikor szükségük van rá. Ha vissza szeretnéd kapni a csoport nélküli beállítás kényelmét, és tisztában vagy a kompromisszummal, engedélyezd a **Setup > Security > Sudoless Docker** alatt (vagy futtasd az `omarchy-setup-security-sudoless-docker` parancsot), amely egy figyelmeztetés után hozzáad téged a `docker` csoporthoz; ezután a sima `docker` és a `d` alias ismét `sudo` nélkül működik.

A helyi fejlesztéshez használt gyakori adatbázisokat Dockerben az Omarchy menü _Install > Development > Docker DB_ pontjával állíthatod be.

## GitHub CLI

A [GitHub CLI](https://cli.github.com/) a `gh`, amellyel repositorykkal, issue-kkal és pull requestekkel dolgozhatsz a terminálból. A _Setup > Git_ telepíti, amikor ott a GitHubba való bejelentkezést választod: megnyitja a GitHub új token oldalát a számítógéped nevével és a megfelelő scope-okkal kitöltve, így csak legenerálnod kell a tokent, és vissza kell illesztened. Vagy telepítsd önmagában az _Install > CLI > GitHub_ alól. Ezután a `gh repo clone org/repo` klónoz egy repositoryt; futtasd a `gh --help` parancsot a parancsai felfedezéséhez.

A [Lazygit](https://github.com/jesseduffield/lazygit) előre telepítve van magával a Gittel való munkához.
