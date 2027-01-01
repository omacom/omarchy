# Vývojářské nástroje

Omarchy je stvořené pro programování. Tato kapitola se věnuje editorům, jazykovým prostředím, Dockeru a nástrojům pro Git, které jsou buď už nainstalované, nebo je máte na jeden výběr v nabídce Omarchy.

## Alternativní editory

Omarchy se na nových instalacích dodává s [Plain](20-guis.md#plain) jako výchozím editorem a s předinstalovaným [Neovim](30-neovim.md), ale pokud chcete něco trochu mainstreamovějšího a povědomějšího, otevřete nabídku Omarchy (`Super + Space`) a podívejte se na možnosti v části _Instalace > Editor_: VSCode, Grok Build (dříve Cursor), Zed, Sublime Text, Helix, Vim a Emacs.

Pokud nenajdete, co hledáte, podívejte se do _Instalace > Balíček_, jestli pro to neexistuje balíček Arch, a pokud ne, zkuste _Instalace > AUR_ a podívejte se do AUR, tedy Arch User Repository s balíčky od komunity. Viz [další balíčky](17-other-packages.md).

Původní editor `vi` je také k dispozici hned po instalaci. Soubor v terminálu upravíte příkazem `vi filename`.

Přizpůsobení motivu se nabízí pro `VSCode`, `Grok Build`, `VSCodium` a `Helix`.

Výchozí editor pro celý systém můžete nastavit v části _Nastavení > Výchozí > Editor_.

## Prostředí

Omarchy umožňuje nastavit celou řadu vývojových prostředí prostřednictvím části _Instalace > Vývoj_ v nabídce Omarchy (`Super + Space`). Samozřejmě tam najdete _Ruby on Rails_, ale také všechny tři hlavní běhová prostředí pro JavaScript (Node.js, Bun, Deno) i populární frameworky pro PHP jako Laravel a Symfony. Jo, a je tam taky Go, Rust, Python, Java, Elixir (s Phoenixem), .NET, OCaml, Zig, Clojure a Scala. Je to opravdu široký výběr!

Většinu těchto prostředí spravuje [Mise](https://mise.jdx.dev/). Je to nástroj, který vám umožňuje nainstalovat a spouštět více verzí programovacího jazyka na stejném počítači. Je to jako rbenv nebo rvm pro Ruby nebo virtualenv pro Python, ale funguje pro spoustu různých prostředí.

Pokud si chcete sami nainstalovat třeba Ruby, spustíte `mise use -g ruby`, čímž Ruby nainstalujete a zároveň nastavíte jako globální výchozí. Nebo pokud má váš projekt soubor `.ruby-version`, můžete prostě spustit `mise i` v kořenovém adresáři daného projektu.

Mise spravuje pouze běhová prostředí, která si nastavíte v části _Instalace > Vývoj_ nebo sami příkazem `mise use`; Omarchy přes něj samo o sobě nic neinstaluje. `omarchy update` je aktualizuje spolu se zbytkem Omarchy a alias `mup` aktualizuje pouze nástroje spravované přes Mise.

## Předinstalované nástroje CLI

`uv`, Node.js a `playwright-cli` (aby agenti mohli ovládat prohlížeč, s využitím nainstalovaného Chrome) jsou nainstalované jako balíčky a `omarchy update` je udržuje aktuální spolu se zbytkem systému. [Hunk](https://github.com/modem-dev/hunk) a nástroje CLI pro GitHub, Basecamp, Cloudflare a HEY jsou na jeden výběr v části _Instalace > CLI_ a [agenti pro programování](32-ai.md) v části _Instalace > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) skoro nepotřebuje žádné představování. Umožňuje vám spouštět izolované kontejnery a Omarchy nainstaluje vše, co je potřeba k jeho dobrému provozu, včetně samotného Dockeru a [Docker Compose](https://docs.docker.com/compose/).

V příkazové řádce spouštíte Docker přes `sudo`: `sudo docker ps`, `sudo docker compose up`. Grafické nástroje, které s Dockerem komunikují, jako je [Windows VM](24-windows-vm.md), si o oprávnění požádají, když ho potřebují.

Je to proto, že váš uživatel ve výchozím nastavení *není* ve skupině `docker`. Tato skupina je v podstatě root bez hesla: cokoli v ní může spustit `docker run -v /:/host` a převzít kontrolu nad počítačem, takže jediný škodlivý skript nebo závislost běžící pod vaším účtem by jinak měla k rootovi jediný příkaz.

Pokud chcete pohodlí spouštět Docker bez `sudo` a rozumíte kompromisu, zapněte to v části _Nastavení > Zabezpečení > Docker bez sudo_ (nebo spusťte `omarchy security sudoless docker`), čímž budete po varování přidáni do skupiny `docker`. Pak prosté `docker` i alias `d` fungují bez `sudo`.

Běžné databáze pro lokální vývoj v Dockeru si můžete nastavit v nabídce Omarchy v části _Instalace > Vývoj > Docker DB_.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh` pro práci s repozitáři, issues a pull requesty z terminálu. _Nastavení > Git_ ho nainstaluje, když se tam rozhodnete přihlásit ke GitHubu: otevře stránku GitHubu pro nový token s předvyplněným názvem vašeho počítače a správnými oprávněními, takže token jen vygenerujete a vložíte zpět. Nebo ho nainstalujte samostatně v části _Instalace > CLI > GitHub_. Příkaz `gh repo clone org/repo` pak naklonuje repozitář; příkazem `gh --help` prozkoumáte jeho příkazy.

[Lazygit](29-tuis.md#lazygit) je předinstalovaný pro práci se samotným Gitem.
