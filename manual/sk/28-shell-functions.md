# Funkcie shellu

Omarchy prináša sadu funkcií shellu, ktoré zjednodušujú bežné úlohy a zapuzdrujú zložité volania s parametrami.

## Kompresia

- `compress [file/dir]`: Vytvorí archív tar.gz zo súboru/adresára.
- `decompress [file.tar.gz]`: Rozbalí súbor tar.gz.

## Disky

- `iso2sd [image.iso]`: Vytvorí bootovateľný disk na SD karte pomocou uvedeného súboru iso a interaktívneho výberu disku.
- `format-drive [device] [name]`: Naformátuje celý disk jedinou exFAT partíciou (ktorá funguje aj vo Windows a macOS). Spustite ho bez argumentov, aby ste videli dostupné disky. Opatrne!

## Rozloženia na vývoj

Okamžité viacpanelové vývojárske rozloženia pre tmux:

- `tdl [ai]`: Vytvorí Tmux Dev Layout s vaším editorom, AI agentom a terminálom. Použite aliasy agentov, napríklad `tdl c` pre opencode alebo `tdl cx` pre Claude Code, alebo zadajte druhého agenta, aby bežali obaja, napríklad `tdl c cx`. Nastavte si terminálový editor ako Neovim v _Setup > Defaults > Editor_, aby ste ho mali v ľavom paneli; Plain sa otvorí vo vlastnom okne.
- `tds`: Vytvorí Tmux Dev Square s Neovim, sledovaním diffu (cez `hunk diff --watch`), terminálom a opencode. Najprv nainštalujte Hunk z _Install > CLI_ a OpenCode z _Install > AI > CLI_.
- `tdlm [ai]`: Vytvorí okno `tdl` pre každý podadresár v aktuálnom adresári.
- `tsl [count] [command]`: Vytvorí roj panelov usporiadaných do mriežky, vo všetkých beží rovnaký príkaz (skvelé pre AI agentov).

Rovnaké rozloženia sú dostupné pre Herdr ako `hdl`, `hds`, `hdlm` a `hsl`.

## Git worktrees

- `ga [branch]`: Vytvorí nový worktree a vetvu vedľa aktuálneho repozitára a preskočí doň.
- `gd`: Odstráni aktuálny worktree a jeho vetvu (najprv si vyžiada potvrdenie).

## Sledovače rsync

- `rsw [source] [destination]`: Spustí na pozadí sledovač, ktorý synchronizuje zdroj do cieľa cez rsync vždy, keď sa niečo zmení. Cieľom môže byť vzdialený hostiteľ, napríklad `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Zobrazí všetky aktívne sledovače.
- `dsw`: Zastaví všetky aktívne sledovače.

## Presmerovanie portov cez SSH

Ideálne na vývoj webu s oprávneniami secure-context pre localhost voči vzdialenému stroju.

- `fip`: Presmeruje jeden alebo viac portov zo vzdialeného hostiteľa na localhost cez SSH.
- `dip`: Odpojí jeden alebo viac presmerovaných portov.
- `lip`: Zobrazí všetky aktívne presmerovania portov cez SSH.

Povedzme, že spustíte vývojový server na porte `3000` na počítači dostupnom ako `nyc-dev`, potom môžete spustiť `fip nyc-dev 3000` na presmerovanie tohto portu, takže `localhost:3000` v skutočnosti dosiahne `nyc-dev:3000`, ale bez potreby SSL certifikátov na vytvorenie secure context potrebného na testovanie web socketov a podobne.

## Opätovné pripojenie cez SSH

Samotné `ssh` je obalené funkciou, ktorá uprace terminál, ak spojenie padne, kým si ho nárokuje vzdialený tmux, Herdr alebo editor, a potom sa automaticky znova pripojí, keď interaktívna relácia spadne (Ctrl-C zastaví slučku opakovaných pokusov).
