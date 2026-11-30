# Vývojářské nástroje

## Alternativní editory

Omarchy se na nových instalacích dodává s editorem Plain jako výchozím a s předinstalovaným [Neovim](https://neovim.io/), ale pokud chcete něco trochu běžnějšího a povědomějšího, můžete spustit Omarchy Menu (`Super + Space`) a podívat se na možnosti v nabídce _Install > Editor_. Najdete tam VSCode, Cursor, Zed, Sublime Text, Helix, Vim a Emacs. Pokud nenajdete, co hledáte, podívejte se do _Install > Package_ a zjistěte, jestli to není v některém balíčku pro Arch (a pokud ne, zkuste _Install > AUR_ a zkontrolujte AUR).

Původní editor `vi` je také k dispozici hned po instalaci. Soubor v terminálu upravíte spuštěním `vi filename`.

Sladění motivu se nabízí pro `VSCode`, `Cursor`, `VSCodium` a `Helix`.

Systémově výchozí editor můžete nastavit v nabídce `Setup > Defaults > Editor`.

## Prostředí

Omarchy podporuje nastavení celé řady vývojových prostředí prostřednictvím sekce _Install > Development_ v Omarchy Menu (`Super + Space`). Samozřejmě tam najdete _Ruby on Rails_, ale také všechny tři hlavní běhová prostředí pro JavaScript (Node.js, Bun, Deno) a populární PHP frameworky jako Laravel a Symfony. A je tam také Go, Rust, Python, Java, Elixir (s Phoenixem), .NET, OCaml, Zig, Clojure a Scala. Je to opravdu široký výběr!

Většinu těchto prostředí spravuje [Mise](https://mise.jdx.dev/). Je to nástroj, který vám umožní nainstalovat a spouštět více verzí programovacího jazyka na stejném počítači. Je to jako rbenv nebo rvm pro Ruby nebo virtualenv pro Python, ale funguje pro celou řadu různých prostředí.

Pokud si chcete nainstalovat třeba Ruby, spustíte `mise use -g ruby`, čímž Ruby nainstalujete a zároveň nastavíte jako globální výchozí. Nebo pokud má váš projekt soubor .ruby-version, stačí v kořenovém adresáři daného projektu spustit `mise i`.

## Předinstalované nástroje CLI

`uv`, Node.js a `playwright-cli` (aby agenti mohli ovládat prohlížeč pomocí nainstalovaného Chrome) se dodávají nainstalované jako balíčky a `omarchy update` je udržuje aktuální spolu se zbytkem systému. [Hunk](https://github.com/modem-dev/hunk) a CLI pro GitHub, Basecamp, Cloudflare a HEY máte na dosah v nabídce _Install > CLI_ a [programovací agenty](17-ai.md) v nabídce _Install > AI > CLI_.

mise spravuje pouze běhová prostředí, která si nastavíte v nabídce _Install > Development_; Omarchy přes něj sama nic neinstaluje. Spuštěním `omarchy update` je aktualizujete spolu se zbytkem Omarchy; alias `mup` aktualizuje pouze nástroje spravované přes mise. Pokud chcete do vlastní konfigurace přidat další nástroj, použijte `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) snad ani nepotřebuje představovat. Umožňuje vám spouštět izolované kontejnery a Omarchy nainstaluje vše, co potřebujete, aby dobře fungoval, včetně samotného Dockeru a [Docker Compose](https://docs.docker.com/compose/).

Ve výchozím nastavení váš uživatel *není* ve skupině `docker`. Tato skupina je v podstatě root bez hesla — cokoli v ní může spustit `docker run -v /:/host` a převzít kontrolu nad počítačem — takže jeden zákeřný skript nebo závislost běžící pod vaším uživatelem by jinak byly od rootu vzdálené jediný příkaz. Na příkazovém řádku proto Docker spouštíte pomocí `sudo` (`sudo docker ps`, `sudo docker compose up`) a grafické nástroje, které komunikují s démonem — VM s Windows — si v případě potřeby vyžádají autorizaci. Pokud chcete zpět pohodlí nastavení bez `sudo` a rozumíte kompromisu, zapněte ho v nabídce **Setup > Security > Sudoless Docker** (nebo spusťte `omarchy-setup-security-sudoless-docker`), což vás po varování přidá do skupiny `docker`; pak prosté `docker` i alias `d` opět fungují bez `sudo`.

Běžné databáze pro místní vývoj v Dockeru můžete nastavit pomocí _Install > Development > Docker DB_ v nabídce Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh` pro práci s repozitáři, issues a pull requesty z terminálu. Nabídka _Setup > Git_ ho nainstaluje, když se tam rozhodnete přihlásit ke GitHubu: otevře stránku GitHubu pro nový token s předem vyplněným názvem vašeho počítače a správnými oprávněními, takže token jen vygenerujete a vložíte zpět. Nebo si ho nainstalujte samostatně z nabídky _Install > CLI > GitHub_. Příkaz `gh repo clone org/repo` pak naklonuje repozitář; jeho příkazy prozkoumáte spuštěním `gh --help`.

Pro práci se samotným Gitem je předinstalovaný [Lazygit](https://github.com/jesseduffield/lazygit).
