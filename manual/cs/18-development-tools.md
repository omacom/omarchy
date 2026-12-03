# Vývojářské nástroje

## Alternativní editory

Omarchy se u nových instalací dodává s Plain jako výchozím editorem a s předinstalovaným [Neovim](https://neovim.io/), ale pokud byste chtěli něco trochu mainstreamovějšího a povědomějšího, můžete spustit Omarchy Menu (`Super + Space`) a podívat se na možnosti v nabídce _Install > Editor_. Najdete tam uvedené VSCode, Grok Build (dříve Cursor), Zed, Sublime Text, Helix, Vim a Emacs. Pokud nenajdete, co hledáte, podívejte se do _Install > Package_ a zjistěte, jestli to není v nějakém balíčku Arch (a pokud ne, zkuste _Install > AUR_ a zkontrolujte AUR).

Původní editor `vi` je také k dispozici hned po vybalení. Soubor v terminálu upravíte spuštěním `vi filename`.

Slaďování vzhledu se nabízí pro `VSCode`, `Grok Build`, `VSCodium` a `Helix`.

Celosystémový výchozí editor můžete nastavit v nabídce `Setup > Defaults > Editor`.

## Prostředí

Omarchy podporuje nastavení celé řady vývojových prostředí prostřednictvím sekce _Install > Development_ v Omarchy Menu (`Super + Space`). Samozřejmě tam najdete _Ruby on Rails_, ale také všechny tři hlavní běhová prostředí pro JavaScript (Node.js, Bun, Deno) a také oblíbené PHP frameworky jako Laravel a Symfony. Jo, a je tam také Go, Rust, Python, Java, Elixir (s Phoenix), .NET, OCaml, Zig, Clojure a Scala. Je to opravdu široký výběr!

Většinu těchto prostředí spravuje [Mise](https://mise.jdx.dev/). Je to nástroj, který vám umožňuje nainstalovat a spouštět více verzí programovacího jazyka na stejném počítači. Je jako rbenv nebo rvm pro Ruby nebo virtualenv pro Python, ale funguje pro celou řadu různých prostředí.

Chcete-li si nainstalovat například Ruby, spustíte `mise use -g ruby`, čímž se Ruby nainstaluje a zároveň nastaví jako globální výchozí. Nebo pokud má váš projekt soubor .ruby-version, stačí v kořenovém adresáři daného projektu spustit `mise i`.

## Předinstalované nástroje CLI

`uv`, Node.js a `playwright-cli` (aby agenti mohli ovládat prohlížeč pomocí nainstalovaného Chrome) jsou nainstalovány jako balíčky a `omarchy update` je udržuje aktuální spolu se zbytkem systému. [Hunk](https://github.com/modem-dev/hunk) a CLI pro GitHub, Basecamp, Cloudflare a HEY máte na dosah jednoho výběru v nabídce _Install > CLI_ a [programovací agenty](17-ai.md) v nabídce _Install > AI > CLI_.

mise spravuje pouze běhová prostředí, která si nastavíte z nabídky _Install > Development_; Omarchy přes ni sama od sebe nic neinstaluje. Spusťte `omarchy update`, abyste je aktualizovali společně se zbytkem Omarchy; alias `mup` aktualizuje pouze nástroje spravované přes mise. Chcete-li do své vlastní konfigurace přidat další nástroj, použijte `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) sotva potřebuje představovat. Umožňuje vám spouštět izolované kontejnery a Omarchy nainstaluje vše potřebné k jeho bezproblémovému provozu, včetně samotného Dockeru a [Docker Compose](https://docs.docker.com/compose/).

Ve výchozím nastavení váš uživatel *není* ve skupině `docker`. Tato skupina je v podstatě root bez hesla — cokoli v ní může spustit `docker run -v /:/host` a převzít kontrolu nad počítačem — takže jediný podvodný skript nebo závislost běžící pod vaším účtem by jinak byly od roota vzdálené jen jeden příkaz. Na příkazové řádce proto spouštíte Docker pomocí `sudo` (`sudo docker ps`, `sudo docker compose up`) a grafické nástroje, které komunikují s démonem — VM s Windows — si vyžádají autorizaci, když ji potřebují. Pokud chcete zpět pohodlí nastavení bez skupiny a chápete kompromis, který to obnáší, aktivujte ho v nabídce **Setup > Security > Sudoless Docker** (nebo spusťte `omarchy-setup-security-sudoless-docker`), což vás po zobrazení varování přidá do skupiny `docker`; pak prosté `docker` a alias `d` opět fungují bez `sudo`.

Běžné databáze pro lokální vývoj v Dockeru si můžete nastavit pomocí nabídky _Install > Development > Docker DB_ v nabídce Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh` pro práci s repozitáři, issues a pull requesty z terminálu. Nainstaluje ho nabídka _Setup > Git_, když se tam rozhodnete přihlásit ke GitHubu: otevře stránku GitHubu pro vytvoření nového tokenu s vyplněným názvem vašeho počítače a správnými oprávněními, takže token jen vygenerujete a vložíte ho zpět. Nebo si ho nainstalujte samostatně z nabídky _Install > CLI > GitHub_. Poté příkaz `gh repo clone org/repo` naklonuje repozitář; jeho příkazy prozkoumáte spuštěním `gh --help`.

[Lazygit](https://github.com/jesseduffield/lazygit) je předinstalovaný pro práci se samotným Gitem.
