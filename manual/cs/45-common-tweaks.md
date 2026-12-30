# Běžné úpravy

Tohle jsou drobné změny, které lidé na vzhledu Omarchy dělají nejčastěji. Kde konfigurační soubory najdete a jak fungují, se dozvíte na stránce [konfigurační soubory](44-dotfiles.md).

Občas musí aktualizace systému obnovit nějakou konfiguraci do původního stavu. Pokud k tomu dojde, vaše změny se neztratí, jen se uloží do souboru `.bak.<timestamp>` vedle původního.

Pokud něco zvoráte, můžete jednotlivou konfiguraci obnovit přes _Update > Config_ v nabídce Omarchy (`Super + Space`). Pokud _fakt_ zvoráte všechno, podívejte se na [obnovení výchozího nastavení](44-dotfiles.md#resetting-to-the-defaults).

### Zobrazování všech ikon v oznamovací oblasti pořád

Ve výchozím nastavení jsou ikony v oznamovací oblasti, jako je Dropbox, 1Password nebo Steam, schované za šipkou pro rozbalení oznamovací oblasti v horní liště, která je zobrazí, když na ni najedete. Pokud je chcete mít odkryté pořád, klikněte pravým tlačítkem na šipku pro rozbalení, čímž otevřete správce ikon v oznamovací oblasti, a pak připněte ikony, které chcete mít pořád viditelné. Můžete také skrýt ty, které nechcete vidět nikdy.

### Zaoblené rohy oken

Výchozí design Omarchy staví na ostrých rozích, ale pokud to chcete trochu změkčit, vyberte v nabídce Omarchy _Appearance > Windows > Corners > Rounded_, nebo spusťte `omarchy hyprland corners rounded`. Možnost _Theme_ se vrací k tomu, co používá dané téma.

Pokud si chcete zvolit vlastní poloměr, zůstaňte u _Theme_ (`omarchy hyprland corners theme`), protože Rounded a Sharp se načítají až po vaší konfiguraci a přepíšou ji. Pak v souboru `~/.config/hypr/looknfeel.lua` odkomentujte rounding:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Odstranění mezer mezi okny

Na displejích notebooků někteří lidé raději nemarní žádné pixely na mezery mezi okny (ani na horní lištu, kterou můžete vypnout pomocí `Super + Shift + Space`). Všechny mezery a okraje vypnete přes _Appearance > Windows > Gaps Off_ v nabídce Omarchy, nebo pomocí `Super + Shift + Backspace`. Zůstanou vypnuté, dokud je znovu nezapnete.

### Aby bylo všechno lépe vidět

Omarchy má pár nastavení pro chvíle, kdy je obrazovka špatně čitelná nebo příliš přeplněná:

- **Přiblížení celé obrazovky.** `Super + Ctrl + Z` přiblíží místo, kde je ukazatel, a pohled sleduje ukazatel, jak se pohybujete. Dalším stisknutím přiblížíte ještě víc a `Super + Ctrl + Alt + Z` všechno zase úplně oddálí.
- **Větší text všude.** Panel zobrazení v horní liště má nastavení velikosti textu, které škáluje text ve vlastních nabídkách a panelech Omarchy, v aplikacích i v terminálech, aniž by zvětšovalo všechno ostatní. Z terminálu to uděláte příkazem `omarchy display text size 16` a `omarchy display text size reset` to vrátí zpět.
- **Větší všechno.** `Super + /` po krocích zvyšuje škálování displeje a `Super + Alt + /` ho po krocích snižuje. Viz [monitory](34-monitors.md).
- **Žádný pohyb.** _Appearance > Animations Off_ v nabídce Omarchy vypne animace, rozmazání a stíny.
- **Neprůhledná okna.** _Appearance > Windows > Opacity > Opaque_ zabrání tomu, aby za tím, co právě čtete, cokoli prosvítalo.
- **Diktování místo psaní.** Podržte `Right Alt` a mluvte. Viz [diktování](15-text-extraction-dictation.md).

Omarchy nedodává čtečku obrazovky, klávesnici na obrazovce ani lepivé klávesy.
