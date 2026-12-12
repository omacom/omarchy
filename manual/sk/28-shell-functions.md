# Funkcie shellu

Omarchy prichádza so sadou funkcií shellu: krátkymi príkazmi, ktoré zadávate v termináli a ktoré zjednodušujú bežné úlohy a zabaľujú zložité volania parametrov.

## Kompresia

- `compress [file/dir]`: Vytvorí archív tar.gz zo súboru/adresára.
- `decompress [file.tar.gz]`: Rozbalí súbor tar.gz.

## Jednotky

- `iso2sd [image.iso]`: Vytvorí bootovateľnú jednotku na SD karte pomocou odkazovaného súboru iso a interaktívneho výberu jednotky.
- `format-drive [device] [name]`: Naformátuje celý disk s jedným oddielom exFAT (ktorý funguje aj vo Windows a macOS). Spustite ho bez argumentov, aby ste videli dostupné jednotky. Opatrne!

## Vývojárske rozloženia

Okamžité viacpanelové vývojárske rozloženia pre Tmux. Ako každé z nich vyzerá, nájdete v časti [Funkcie rozloženia Tmux](25-terminal.md#tmux-layout-functions).

- `tdl [ai]`: Vytvorí Tmux Dev Layout s vaším editorom, AI agentom a terminálom. Použite aliasy agentov, napríklad `tdl c` pre opencode alebo `tdl cx` pre Claude Code, alebo zadajte aj druhého agenta, ak chcete spustiť oboch, napríklad `tdl c cx`. Nastavte si terminálový editor ako Neovim v časti _Nastavenie > Predvolené > Editor_, aby ste ho mali v ľavom paneli; Plain sa otvorí vo vlastnom okne.
- `tds`: Vytvorí Tmux Dev Square s Neovim, sledovaním diffu (cez `hunk diff --watch`), terminálom a opencode. Najprv si nainštalujte Hunk z _Inštalácia > CLI_ a OpenCode z _Inštalácia > AI > CLI_.
- `tdlm [ai]`: Vytvorí okno `tdl` pre každý podadresár v aktuálnom adresári.
- `tsl [count] [command]`: Vytvorí roj panelov usporiadaných do mriežky, pričom všetky spúšťajú rovnaký príkaz (skvelé pre AI agentov).

Rovnaké rozloženia sú dostupné pre [Herdr](29-tuis.md#herdr) ako `hdl`, `hds`, `hdlm` a `hsl`.

## Worktree v Gite

Worktree je druhý checkout toho istého repozitára vo vlastnom adresári, takže môžete pracovať na dvoch vetvách naraz.

- `ga [branch]`: Vytvorí nový worktree a vetvu vedľa aktuálneho repozitára a preskočí doň.
- `gd`: Odstráni aktuálny worktree a jeho vetvu (najprv si vyžiada potvrdenie).

## Sledovače Rsync

- `rsw [source] [destination]`: Spustí sledovač na pozadí, ktorý rsyncuje zdroj do cieľa vždy, keď sa niečo zmení. Cieľom môže byť vzdialený host, napríklad `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Vypíše všetky aktívne sledovače.
- `dsw`: Zastaví všetky aktívne sledovače.

## Presmerovanie portov cez SSH

Ideálne na vývoj webu s oprávneniami secure-context pre localhost voči vzdialenému stroju.

- `fip`: Presmeruje jeden alebo viac portov zo vzdialeného hosta na localhost cez SSH.
- `dip`: Odpojí jeden alebo viac presmerovaných portov.
- `lip`: Vypíše všetky aktívne presmerovania portov cez SSH.

Povedzme, že spustíte vývojový server na porte `3000` na stroji dostupnom ako `nyc-dev`, potom môžete spustiť `fip nyc-dev 3000` na presmerovanie tohto portu, takže `localhost:3000` v skutočnosti dosiahne `nyc-dev:3000`, ale bez potreby certifikátov SSL na vytvorenie bezpečného kontextu potrebného na testovanie web socketov a podobne.

## Opätovné pripojenie cez SSH

Samotné `ssh` je zabalené do funkcie, ktorá vyčistí terminál, ak spojenie zanikne, zatiaľ čo si ho nárokuje vzdialený Tmux, Herdr alebo editor, a potom sa automaticky znova pripojí, keď interaktívna relácia vypadne (`Ctrl + C` zastaví cyklus opätovných pokusov).
