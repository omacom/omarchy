# Bežné úpravy

Toto sú malé zmeny, ktoré ľudia v Omarchy robia najčastejšie. Kde sa konfiguračné súbory nachádzajú a ako fungujú, nájdete v časti [konfiguračné súbory](44-dotfiles.md).

Príležitostne musí aktualizácia systému obnoviť konfiguráciu do pôvodného stavu. Ak sa to stane, vaše zmeny sa nestratia, ale uložia sa do súboru `.bak.<timestamp>` vedľa originálu.

Ak niečo pokazíte, jednotlivú konfiguráciu obnovíte cez _Update > Config_ v menu Omarchy (`Super + Space`). Ak to pokazíte _naozaj_ všetko, pozrite si [obnovenie predvolených nastavení](44-dotfiles.md#resetting-to-the-defaults).

### Trvalo zobraziť všetky ikony systémovej lišty

V predvolenom nastavení sú ikony systémovej lišty, napríklad Dropbox, 1Password alebo Steam, skryté za šípkou na rozbalenie lišty v hornom paneli, ktorá ich zobrazí, keď na ňu presuniete kurzor. Ak ich chcete mať zobrazené neustále, kliknite pravým tlačidlom na šípku na rozbalenie, čím otvoríte správcu ikon systémovej lišty, a potom pripnite ikony, ktoré chcete mať stále viditeľné. Tie, ktoré nechcete vidieť nikdy, môžete aj skryť.

### Zaoblené rohy okien

Predvolený dizajn Omarchy používa ostré rohy, ale ak ho chcete trochu zjemniť, vyberte v menu Omarchy _Appearance > Windows > Corners > Rounded_ alebo spustite `omarchy hyprland corners rounded`. Voľba _Theme_ sa vráti k tomu, čo používa téma.

Ak chcete vlastný polomer zaoblenia, zostaňte pri _Theme_ (`omarchy hyprland corners theme`), pretože Rounded a Sharp sa načítajú po vašej konfigurácii a prepíšu ju. Potom odkomentujte zaoblenie v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Odstránenie medzier medzi oknami

Na displejoch notebookov niektorí ľudia radšej neplytvajú žiadnymi pixelmi na medzery medzi oknami (alebo dokonca na horný panel, ktorý môžete vypnúť pomocou `Super + Shift + Space`). Všetky medzery a okraje vypnete cez _Appearance > Windows > Gaps Off_ v menu Omarchy alebo pomocou `Super + Shift + Backspace`. Zostanú vypnuté, kým ich znova nezapnete.

### Ako si veci lepšie zobraziť

Omarchy má niekoľko nastavení pre prípady, keď sa obrazovka ťažko číta alebo pôsobí príliš rušivo:

- **Priblíženie celej obrazovky.** `Super + Ctrl + Z` priblíži miesto, kde sa nachádza kurzor, a zobrazenie sleduje kurzor pri jeho pohybe. Ďalším stlačením priblížite ešte viac a pomocou `Super + Ctrl + Alt + Z` sa vrátite úplne späť.
- **Väčší text všade.** Panel displeja v hornom paneli má nastavenie veľkosti textu, ktoré škáluje text vo vlastných menu a paneloch Omarchy, v aplikáciách a v termináloch bez toho, aby zväčšovalo všetko ostatné. Z terminálu to urobíte príkazom `omarchy display text size 16` a príkaz `omarchy display text size reset` nastavenie vráti späť.
- **Väčšie všetko.** `Super + /` zvyšuje mierku zobrazenia a `Super + Alt + /` ju znižuje. Pozrite si [monitory](34-monitors.md).
- **Žiadny pohyb.** _Appearance > Animations Off_ v menu Omarchy vypne animácie, rozmazanie a tiene.
- **Nepriesvitné okná.** _Appearance > Windows > Opacity > Opaque_ zabráni tomu, aby čokoľvek presvitalo za tým, čo práve čítate.
- **Diktovanie namiesto písania.** Podržte `Right Alt` a hovorte. Pozrite si [diktovanie](15-text-extraction-dictation.md).

Omarchy sa nedodáva s čítačkou obrazovky, klávesnicou na obrazovke ani lepkavými klávesmi.

### Jazyk a región

Omarchy hovorí 50 jazykmi, rovnakou sadou ako omarchy.org, a predvoleným jazykom je angličtina. Ak chcete jazyk prepnúť, otvorte menu Omarchy a prejdite do _Setup > Region > Language_ alebo v termináli spustite `omarchy language <code>` (`omarchy language list` zobrazí kódy). Menu, pracovná plocha a vlastné upozornenia Omarchy zmenia jazyk okamžite a každá aplikácia, ktorú potom otvoríte, sa prispôsobí tiež. Aplikácie, ktoré už boli otvorené, sa prepnú po ich reštartovaní.

![Menu Omarchy prepínajúce medzi angličtinou, katalánčinou, gréčtinou, poľštinou a sinhalčinou](images/language-menu.webp)

Ak si chcete jazyk ponechať, ale dátumy, časy, čísla, peniaze, jednotky a formáty papiera písať tak, ako to robí iný región (napríklad angličtinu s európskymi dátumami a 24-hodinovým formátom času), vyberte región v časti _Setup > Region > Formats_, kde každá voľba zobrazuje ukážku, alebo spustite `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). Voľba _Same as language_ sa vráti k vlastným formátom daného jazyka. Podobne ako pri prepnutí jazyka sa zmena prejaví v aplikáciách, ktoré otvoríte potom.

Omarchy sa dodáva v dvoch edíciách. Čínska edícia má čínske zrkadlá Omarchy (servery, z ktorých sa sťahujú aktualizácie) a aplikácie, ktoré fungujú v kontinentálnej Číne namiesto zablokovaných, vrátane ich klávesových skratiek. Globálna edícia je všetko ostatné. Inštalátor vyberie čínsku edíciu na základe časového pásma kontinentálnej Číny.

Ak chcete edíciu prepnúť, vyberte _China_ alebo _Global_ v časti _Setup > Region > Edition_ alebo spustite `omarchy region set cn` alebo `omarchy region set global`. Okamžite sa pridajú aplikácie a klávesové skratky danej edície a systém sa aktualizuje z jej zrkadiel; vývojárske nástroje ako npm, pip a Go sa prispôsobia po vašom ďalšom reštarte.
