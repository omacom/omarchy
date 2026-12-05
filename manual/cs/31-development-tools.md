# Vývojářské nástroje

Omarchy je dělané pro programování. Tato kapitola se věnuje editorům, jazykovým prostředím, Dockeru a nástrojům pro Git, které už jsou nainstalované, nebo je máte na jeden výběr v nabídce Omarchy.

## Alternativní editory

Omarchy se na nových instalacích dodává s [Plain](20-guis.md#plain) jako výchozím editorem a s předinstalovaným [Neovim](30-neovim.md), ale pokud chcete něco běžnějšího a známějšího, otevřete nabídku Omarchy (`Super + Space`) a podívejte se na možnosti v _Instalace > Editor_: VSCode, Grok Build (dříve Cursor), Zed, Sublime Text, Helix, Vim a Emacs.

Pokud nenajdete, co hledáte, podívejte se do _Instalace > Balíček_, jestli pro to existuje balíček Archu, a pokud ne, zkuste _Instalace > AUR_ a zkontrolujte AUR, Arch User Repository s balíčky od komunity. Viz [další balíčky](17-other-packages.md).

Původní editor `vi` je také k dispozici hned po instalaci. Soubor v terminálu upravíte spuštěním `vi filename`.

Přizpůsobení motivu se nabízí pro `VSCode`, `Grok Build`, `VSCodium` a `Helix`.

Systémově výchozí editor můžete nastavit v _Nastavení > Výchozí > Editor_.

## Prostředí

Omarchy podporuje nastavení celé řady vývojových prostředí v části _Instalace > Vývoj_ nabídky Omarchy (`Super + Space`). Najdete tam samozřejmě _Ruby on Rails_, ale také všechny tři hlavní běhová prostředí pro JavaScript (Node.js, Bun, Deno) a populární PHP frameworky jako Laravel a Symfony. Jo, a je tam také Go, Rust, Python, Java, Elixir (s Phoenix), .NET, OCaml, Zig, Clojure a Scala. Je to opravdu široký výběr!

Většinu těchto prostředí spravuje [Mise](https://mise.jdx.dev/). Je to nástroj, který vám umožní nainstalovat a spouštět více verzí programovacího jazyka na stejném počítači. Je to jako rbenv nebo rvm pro Ruby nebo virtualenv pro Python, ale funguje pro spoustu různých prostředí.

Pokud si chcete sami nainstalovat třeba Ruby, spustíte `mise use -g ruby`, čímž Ruby nainstalujete a zároveň nastavíte jako globální výchozí. Nebo pokud má váš projekt soubor `.ruby-version`, stačí v kořenu tohoto projektu spustit `mise i`.

Mise spravuje pouze běhová prostředí, která si nastavíte v _Instalace > Vývoj_ nebo sami pomocí `mise use`; Omarchy přes ni samo o sobě nic neinstaluje. `omarchy update` je aktualizuje spolu se zbytkem Omarchy a alias `mup` aktualizuje pouze nástroje spravované přes Mise.

## Předinstalované nástroje CLI

`uv`, Node.js a `playwright-cli` (aby agenti mohli ovládat prohlížeč pomocí nainstalovaného Chrome) jsou nainstalované jako balíčky a `omarchy update` je udržuje aktuální spolu se zbytkem systému. [Hunk](https://github.com/modem-dev/hunk) a CLI pro GitHub, Basecamp, Cloudflare a HEY máte na jeden výběr v _Instalace > CLI_ a [programovací agenty](32-ai.md) v _Instalace > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) sotva potřebuje představovat. Umožňuje spouštět izolované kontejnery a Omarchy nainstaluje vše potřebné, aby dobře fungoval, včetně samotného Dockeru a [Docker Compose](https://docs.docker.com/compose/).

Na příkazovém řádku spouštíte Docker pomocí `sudo`: `sudo docker ps`, `sudo docker compose up`. Grafické nástroje, které s Dockerem komunikují, jako [Windows VM](24-windows-vm.md), si vyžádají oprávnění, když je potřebují.

Je to proto, že váš uživatel ve výchozím nastavení *není* ve skupině `docker`. Tato skupina je v podstatě root bez hesla: cokoli v ní může spustit `docker run -v /:/host` a převzít počítač, takže jediný škodlivý skript nebo závislost běžící pod vaším uživatelem by jinak měla ke rootu jen jeden příkaz.

Pokud chcete pohodlí spouštět Docker bez `sudo` a rozumíte kompromisu, zapněte to v _Nastavení > Zabezpečení > Docker bez sudo_ (nebo spusťte `omarchy setup security sudoless docker`), čímž vás to po varování přidá do skupiny `docker`. Pak prosté `docker` i alias `d` fungují bez `sudo`.

Běžné databáze pro místní vývoj v Dockeru si můžete nastavit pomocí _Instalace > Vývoj > Docker DB_ v nabídce Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh` pro práci s repozitáři, issues a pull requesty z terminálu. _Nastavení > Git_ ho nainstaluje, když se tam rozhodnete přihlásit ke GitHubu: otevře stránku GitHubu pro nový token s názvem vašeho počítače a správnými oprávněními už vyplněnými, takže token jen vygenerujete a vložíte zpět. Nebo si ho nainstalujte samostatně v _Instalace > CLI > GitHub_. Potom `gh repo clone org/repo` naklonuje repozitář; příkazem `gh --help` prozkoumáte jeho příkazy.

[Lazygit](29-tuis.md#lazygit) je předinstalovaný pro práci se samotným Gitem.
