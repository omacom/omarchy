# Funkce shellu

Omarchy obsahuje sadu funkcí shellu, které zjednodušují běžné úkoly a zapouzdřují složitá volání s parametry.

## Komprese

- `compress [file/dir]`: Vytvoří archiv tar.gz ze souboru/adresáře.
- `decompress [file.tar.gz]`: Rozbalí soubor tar.gz.

## Disky

- `iso2sd [image.iso]`: Vytvoří z odkazovaného souboru iso bootovatelný disk na SD kartě, přičemž disk vyberete interaktivně.
- `format-drive [device] [name]`: Naformátuje celý disk jediným oddílem exFAT (který funguje i na Windows a macOS). Spusťte ho bez argumentů a zobrazí se dostupné disky. Opatrně!

## Rozvržení pro vývoj

Okamžitá vícepanelová vývojářská rozvržení pro tmux:

- `tdl [ai]`: Vytvoří Tmux Dev Layout s vaším editorem, AI agentem a terminálem. Použijte aliasy agentů, třeba `tdl c` pro opencode nebo `tdl cx` pro Claude Code, nebo předejte druhého agenta a spusťte oba, třeba `tdl c cx`. Nastavte si terminálový editor jako Neovim v _Setup > Defaults > Editor_, abyste ho měli v levém panelu; Plain se otevře ve vlastním okně.
- `tds`: Vytvoří Tmux Dev Square s Neovim, sledováním diffů (přes `hunk diff --watch`), terminálem a opencode. Nainstalujte si nejprve Hunk z _Install > CLI_ a OpenCode z _Install > AI > CLI_.
- `tdlm [ai]`: Vytvoří okno `tdl` pro každý podadresář v aktuálním adresáři.
- `tsl [count] [command]`: Vytvoří roj panelů uspořádaných do mřížky, ve všech běží stejný příkaz (skvělé pro AI agenty).

Stejná rozvržení jsou k dispozici pro Herdr jako `hdl`, `hds`, `hdlm` a `hsl`.

## Worktree v Gitu

- `ga [branch]`: Vytvoří nový worktree a větev vedle aktuálního repozitáře a rovnou do něj přejde.
- `gd`: Odstraní aktuální worktree a jeho větev (nejprve požádá o potvrzení).

## Hlídače rsyncu

- `rsw [source] [destination]`: Spustí na pozadí hlídač, který synchronizuje zdroj do cíle přes rsync, kdykoli se něco změní. Cílem může být vzdálený hostitel, třeba `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Vypíše všechny aktivní hlídače.
- `dsw`: Zastaví všechny aktivní hlídače.

## Přesměrování portů přes SSH

Ideální pro vývoj webu, kdy vůči vzdálenému stroji získáte výsady zabezpečeného kontextu localhost.

- `fip`: Přesměruje jeden nebo více portů ze vzdáleného hostitele na localhost přes SSH.
- `dip`: Odpojí jeden nebo více přesměrovaných portů.
- `lip`: Vypíše všechna aktivní přesměrování portů přes SSH.

Řekněme, že spustíte vývojový server na portu `3000` na stroji dostupném jako `nyc-dev`. Pak můžete spustit `fip nyc-dev 3000` a ten port přesměrovat, takže `localhost:3000` ve skutečnosti míří na `nyc-dev:3000`, ale bez potřeby certifikátů SSL pro vytvoření zabezpečeného kontextu potřebného třeba pro testování websocketů a podobně.

## Opětovné připojování SSH

Samotné `ssh` je obalené funkcí, která dá terminál do pořádku, pokud spojení spadne ve chvíli, kdy si ho zabral vzdálený tmux, Herdr nebo editor, a poté se automaticky znovu připojí, když interaktivní relace spadne (smyčku opakování zastaví Ctrl-C).
