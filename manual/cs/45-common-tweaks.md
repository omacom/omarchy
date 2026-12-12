# Běžné úpravy

Tohle jsou drobné změny vzhledu Omarchy, které lidé dělají nejčastěji. Kde konfigurační soubory najdete a jak fungují, se dočtete v [konfigurační soubory](44-dotfiles.md).

Občas musí aktualizace systému vrátit konfiguraci do původního stavu. Pokud se to stane, vaše změny se neztratí, ale uloží se do souboru `.bak.<timestamp>` vedle původního.

Pokud něco pokazíte, můžete jednotlivou konfiguraci obnovit přes _Update > Config_ v menu Omarchy (`Super + Space`). Pokud to _opravdu_ všechno pokazíte, podívejte se na [obnovení výchozího nastavení](44-dotfiles.md#resetting-to-the-defaults).

### Zobrazovat všechny ikony v oznamovací oblasti pořád

Ve výchozím nastavení jsou ikony v oznamovací oblasti, jako Dropbox, 1Password nebo Steam, schované za šipkou pro rozbalení oznamovací oblasti v horní liště, která je odhalí, když na ni najedete myší. Pokud je chcete mít odhalené pořád, klikněte pravým tlačítkem na šipku pro rozbalení, čímž otevřete správce ikon v oznamovací oblasti, a pak připněte ikony, které chcete mít viditelné. Můžete také skrýt ty, které nechcete vidět nikdy.

### Zaoblené rohy oken

Výchozí design Omarchy sází na ostré rohy, ale pokud to chcete trochu zjemnit, vyberte _Appearance > Windows > Window Corners > Rounded Corners_ v menu Omarchy, nebo spusťte `omarchy hyprland corners rounded`. _Theme Corners_ se vrátí k tomu, co používá téma.

Pokud si chcete zvolit vlastní poloměr, zůstaňte u _Theme Corners_ (`omarchy hyprland corners theme`), protože Rounded a Sharp se načítají až po vaší konfiguraci a přepíšou ji. Pak odkomentujte zaoblení v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Odstranění mezer mezi okny

Na displejích notebooků někteří lidé raději neplýtvají ani pixelem na mezery mezi okny (nebo dokonce na horní lištu, kterou můžete vypnout pomocí `Super + Shift + Space`). Všechny mezery a okraje vypnete přes _Appearance > Windows > Window Gaps Off_ v menu Omarchy, nebo `Super + Shift + Backspace`. Zůstanou vypnuté, dokud je znovu nezapnete.

### Aby bylo všechno lépe vidět

Omarchy má pár nastavení pro chvíle, kdy se obrazovka špatně čte nebo je příliš rušná:

- **Přiblížení celé obrazovky.** `Super + Ctrl + Z` přiblíží místo, kde je ukazatel, a pohled následuje ukazatel, jak se pohybujete. Stiskněte to znovu pro větší přiblížení a `Super + Ctrl + Alt + Z` pro úplné oddálení zpět.
- **Větší text všude.** Panel displeje v horní liště má nastavení velikosti textu, které škáluje text ve vlastních menu a panelech Omarchy, v aplikacích a v terminálech, aniž by zvětšovalo všechno ostatní. `omarchy display text size 16` to udělá z terminálu a `omarchy display text size reset` se vrátí zpět.
- **Větší všechno.** `Super + /` zvyšuje škálování displeje po krocích a `Super + Alt + /` ho snižuje. Viz [monitory](34-monitors.md).
- **Žádný pohyb.** _Appearance > Animations Off_ v menu Omarchy vypne animace, rozmazání a stíny.
- **Neprůhledná okna.** _Appearance > Windows > Window Opacity > Opaque Windows_ zabrání tomu, aby za tím, co čtete, prosvítalo cokoli jiného.
- **Diktování místo psaní.** Podržte `Right Alt` a mluvte. Viz [diktování](15-text-extraction-dictation.md).

Omarchy nedodává čtečku obrazovky, klávesnici na obrazovce ani lepící klávesy.
