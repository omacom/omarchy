# Funkce shellu

Omarchy přichází se sadou funkcí shellu: krátkými příkazy, které zadáte do terminálu a které zjednodušují běžné úkoly a balí do sebe spletitá volání s parametry.

## Komprese

- `compress [file/dir]`: Vytvoří archiv tar.gz z daného souboru/adresáře.
- `decompress [file.tar.gz]`: Rozbalí soubor tar.gz.

## Disky

- `iso2sd [image.iso]`: Vytvoří bootovací disk na SD kartě pomocí odkazovaného souboru iso a interaktivního výběru disku.
- `format-drive [device] [name]`: Naformátuje celý disk jedním oddílem exFAT (který funguje i na Windows a macOS). Spusťte ho bez argumentů, abyste viděli dostupné disky. Opatrně!

## Vývojová rozvržení

Okamžitá vývojová rozvržení s více panely pro Tmux. Jak každé z nich vypadá, najdete v části [Funkce rozvržení Tmux](25-terminal.md#tmux-layout-functions).

- `tdl [ai]`: Vytvoří Tmux Dev Layout s vaším editorem, AI agentem a terminálem. Používejte aliasy agentů, jako je `tdl c` pro opencode nebo `tdl cx` pro Claude Code, nebo předejte druhého agenta, aby běželi oba, jako `tdl c cx`. Nastavte si terminálový editor, jako je Neovim, v _Nastavení > Výchozí > Editor_, abyste ho měli v levém panelu; Plain se otevře ve vlastním okně.
- `tds`: Vytvoří Tmux Dev Square s Neovim, sledováním diffu (přes `hunk diff --watch`), terminálem a opencode. Nejprve nainstalujte Hunk z _Instalace > CLI_ a OpenCode z _Instalace > AI > CLI_.
- `tdlm [ai]`: Vytvoří okno `tdl` pro každý podadresář v aktuálním adresáři.
- `tsl [count] [command]`: Vytvoří roj panelů uspořádaných do mřížky, ve kterých všechny běží stejný příkaz (skvělé pro AI agenty).

Stejná rozvržení jsou k dispozici i pro [Herdr](29-tuis.md#herdr) jako `hdl`, `hds`, `hdlm` a `hsl`.

## Git worktrees

Worktree je druhý checkout stejného repozitáře ve vlastním adresáři, takže můžete pracovat na dvou větvích najednou.

- `ga [branch]`: Vytvoří nový worktree a větev vedle aktuálního repozitáře a přeskočí do něj.
- `gd`: Odstraní aktuální worktree a jeho větev (nejprve požádá o potvrzení).

## Watchery pro Rsync

- `rsw [source] [destination]`: Spustí na pozadí watcher, který rsyncuje zdroj do cíle, kdykoli se něco změní. Cílem může být vzdálený host, jako `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Vypíše všechny aktivní watchery.
- `dsw`: Zastaví všechny aktivní watchery.

## Přesměrování portů přes SSH

Ideální pro webový vývoj s oprávněními secure-context pro localhost vůči vzdálenému stroji.

- `fip`: Přesměruje jeden nebo více portů ze vzdáleného hosta na localhost přes SSH.
- `dip`: Odpojí jeden nebo více přesměrovaných portů.
- `lip`: Vypíše všechna aktivní přesměrování portů přes SSH.

Řekněme, že spustíte vývojový server na portu `3000` na stroji dostupném jako `nyc-dev`, pak můžete spustit `fip nyc-dev 3000` a ten port přesměrovat, takže `localhost:3000` ve skutečnosti dosáhne na `nyc-dev:3000`, ale bez potřeby SSL certifikátů k vytvoření secure contextu potřebného pro testování web socketů a podobně.

## Opětovné připojování SSH

Samotné `ssh` je zabalené do funkce, která uklidí terminál, pokud spojení zemře, zatímco si ho nárokuje vzdálený Tmux, Herdr nebo editor, a poté se automaticky znovu připojí, když interaktivní relace spadne (`Ctrl + C` zastaví smyčku opakování).
