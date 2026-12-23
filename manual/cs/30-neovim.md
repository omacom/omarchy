# Neovim

[Neovim](https://neovim.io/) je textový editor ovládaný klávesnicí, který běží v terminálu. Na nových instalacích není výchozím editorem (tím je [Plain](20-guis.md#plain)), ale je nainstalovaný s kompletním nastavením, balíčkem `omarchy-nvim`, které bylo s láskou vyladěné tak, aby hned po instalaci předvedlo to nejlepší, co je možné. Aniž byste museli napsat jediný řádek konfigurace! Je postavené na [LazyVim](https://www.lazyvim.org/), distribuci pluginů a konfigurací pro Neovim. Je to skvělé.

Neovim je moderní implementace [editoru vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>), který Bill Joy vytvořil už v roce 1976. Je to modální editor, kde jsou režim vkládání a příkazový režim oddělené, a jakmile se naučíte byť jen část neuvěřitelně rozsáhlé sady klávesových příkazů, je to tak trochu superschopnost. Ale taky si to žádá pořádnou křivku učení!

## Spuštění Neovimu

Neovim se obvykle nejsnáze ovládá z terminálu tak, že přejdete do adresáře, ve kterém chcete pracovat, a napíšete `n`. `n` je alias pro `nvim`, který ve výchozím nastavení otevře aktuální adresář. Jednotlivý soubor otevřete příkazem `n myfile.txt`.

`Super + Shift + N` spustí váš výchozí editor, kterým je na nových instalacích Plain. Pokud chcete, aby se místo něj spouštěl Neovim, vyberte Neovim v _Nastavení > Výchozí > Editor_.

## Učení vimu

Pokud jste ve stylu úprav ve vimu úplní nováčci, doporučuji vám podívat se na [sérii Vim As Your Editor od ThePrimeagena](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) na YouTube. Ta vás naučí základy. Jen vězte, že na rozdíl od známějších běžných editorů vám bude trvat déle, než ve vimu získáte základní jistotu. Jakmile se to ale stane, odměna je taky větší.

Pokud se chcete naučit základní jazyk vimu, napsal jsem o [třídílné syntaxi](https://world.hey.com/dhh/wonderful-vi-a1d034d3) a o tom, jak provádět ty parádní komba!

Neovim je v podstatě nekonečně konfigurovatelný. Pokud se do toho chcete opravdu pustit naplno, můžete si vytvořit vlastní konfiguraci Neovimu od nuly. Existuje skvělý kurz od [Typecraft o nastavení Neovimu od nuly](https://www.youtube.com/watch?v=zHTeCSVAFNY). A [ThePrimeagen má jeden taky](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Základy LazyVimu

V tomto krátkém úvodu vás nebudu učit vim, ale můžu vám ukázat pár základů LazyVimu a jak se v něm pohybovat.

Nejdřív: Neovim má pojem leader klávesy. To je v podstatě brána ke všem příkazům. LazyVim ji nastavil na `Space`. Takže ji prostě stiskněte, chvíli počkejte a uvidíte spoustu možností vysvětlených přímo na místě.

Tady je pár základních příkazů, které používám pořád:

- `Space Space` - Fuzzy vyhledávání libovolného souboru v aktuálním adresáři.
- `Space S G` - Hledání ve všech souborech pomocí grepu s náhledem.
- `Space E` - Zapnutí/vypnutí stromu souborů.
- `Ctrl + W W` - Přeskakování mezi stromem souborů a editorem tam a zpět.
- `Shift + H` - Přesun doleva mezi otevřenými kartami (vim jim říká buffery).
- `Shift + L` - Přesun doprava mezi otevřenými kartami.
- `Space B D` - Zavření karty.
- `Space B O` - Zavření všech ostatních karet kromě aktuální.
- `Space G G` - Spuštění LazyGitu v plovoucím panelu z aktuálního adresáře.
- `Space U W` - Přepnutí měkkého zalamování.

Když jste ve stromu souborů (`Space E` pro jeho zobrazení, `Ctrl + W W` pro přesun tam), můžete pomocí `a` přidat nový soubor nebo pomocí `A` nový adresář. Stisknutím `?` ve stromu zobrazíte všechny příkazy.

Všechny možné příkazy uvidíte na [stránce LazyVim Keymaps](https://www.lazyvim.org/keymaps) a ty výše uvedené jsou taky v přehledu [klávesových zkratek](10-hotkeys.md#neovim-w-lazyvim).

## Použití Neovimu pro úpravy přes sudo

Pokud potřebujete upravit soubory, které můžete měnit pouze jako správce (root), spusťte `sudoedit /etc/sudoers.d/00-sudo-only-file`. Otevře se váš výchozí editor, takže pokud tam Neovim chcete mít se všemi svými pluginy, nastavte ho v _Nastavení > Výchozí > Editor_.
