# Běžné úpravy

Tohle jsou drobné změny, které lidé v Omarchy dělají nejčastěji. Kde konfigurační soubory najdete a jak fungují, popisují [konfigurační soubory](44-dotfiles.md).

Občas musí aktualizace systému vrátit konfiguraci do původního stavu. Když se to stane, vaše změny se neztratí, ale uloží se do souboru `.bak.<timestamp>` vedle původního souboru.

Když něco pokazíte, jednotlivou konfiguraci obnovíte přes _Aktualizace > Konfigurace_ v nabídce Omarchy (`Super + Space`). Když to pokazíte _opravdu_ všechno, podívejte se na [obnovení výchozího nastavení](44-dotfiles.md#resetting-to-the-defaults).

### Vždy zobrazovat všechny ikony v systémové liště

Ve výchozím nastavení se ikony v systémové liště, třeba Dropbox, 1Password nebo Steam, schovávají za šipkou pro rozbalení lišty v horní liště, která je ukáže, když na ni najedete myší. Pokud je chcete mít odkryté neustále, klikněte pravým tlačítkem na šipku pro rozbalení, čímž otevřete správce ikon systémové lišty, a pak připněte ikony, které chcete mít stále viditelné. Ty, které nechcete vidět nikdy, můžete také skrýt.

### Zaoblené rohy oken

Výchozí design Omarchy má ostré rohy, ale pokud ho chcete trochu zjemnit, vyberte v nabídce Omarchy _Vzhled > Okna > Rohy > Zaoblené_, nebo spusťte `omarchy hyprland corners rounded`. _Téma_ se vrátí k tomu, co používá téma.

Pokud si chcete zvolit vlastní poloměr, zůstaňte u volby _Téma_ (`omarchy hyprland corners theme`), protože Zaoblené a Ostré se načítají až po vaší konfiguraci a přepíšou ji. Pak odkomentujte zaoblení v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Odstranění mezer kolem oken

Na displejích notebooků někteří lidé raději žádnými pixely neplýtvají na mezery kolem oken (ani na horní lištu, kterou můžete vypnout pomocí `Super + Shift + Space`). Všechny mezery a okraje vypnete volbou _Vzhled > Okna > Mezery vypnuty_ v nabídce Omarchy, nebo pomocí `Super + Shift + Backspace`. Zůstanou vypnuté, dokud je znovu nezapnete.

### Usnadnění zobrazení

Omarchy má několik nastavení pro chvíle, kdy se obrazovka špatně čte nebo je příliš rušná:

- **Přiblížení celé obrazovky.** `Super + Ctrl + Z` přiblíží místo, kde se nachází ukazatel, a pohled se při pohybu posouvá za ukazatelem. Dalším stisknutím přiblížíte ještě víc a `Super + Ctrl + Alt + Z` pohled úplně oddálí zpátky.
- **Větší text všude.** Panel displeje v horní liště má nastavení velikosti textu, které mění měřítko textu ve vlastních nabídkách a panelech Omarchy, v aplikacích i v terminálech, aniž by zvětšovalo všechno ostatní. Z terminálu to uděláte příkazem `omarchy display text size 16` a `omarchy display text size reset` nastavení vrátí zpět.
- **Větší všechno.** `Super + /` zvyšuje měřítko displeje po krocích a `Super + Alt + /` ho po krocích snižuje. Viz [monitory](34-monitors.md).
- **Žádný pohyb.** Volba _Vzhled > Animace vypnuty_ v nabídce Omarchy vypne animace, rozmazání a stíny.
- **Neprůhledná okna.** Volba _Vzhled > Okna > Krytí > Neprůhledné_ zabrání tomu, aby za tím, co čtete, cokoli prosvítalo.
- **Diktování místo psaní.** Podržte `Right Alt` a mluvte. Viz [diktování](15-text-extraction-dictation.md).

Omarchy se nedodává se čtečkou obrazovky, klávesnicí na obrazovce ani s lepicími klávesami.

### Jazyk a oblast

Omarchy mluví 50 jazyky, stejnou sadou jako omarchy.org, a výchozí je angličtina. Pro přepnutí otevřete nabídku Omarchy a přejděte na _Nastavení > Oblast > Jazyk_, nebo v terminálu spusťte `omarchy language <code>` (příkaz `omarchy language list` zobrazí kódy). Nabídka, plocha a vlastní oznámení Omarchy změní jazyk okamžitě a každá aplikace, kterou otevřete poté, je následuje. Aplikace, které už byly otevřené, se přepnou po jejich restartování.

![Nabídka Omarchy při přepínání mezi angličtinou, katalánštinou, řečtinou, polštinou a sinhálštinou](images/language-menu.webp)

Pokud chcete jazyk zachovat, ale data, časy, čísla, peníze, jednotky a formáty papíru psát tak, jak se to dělá v jiné oblasti (třeba angličtinu s evropskými daty a 24hodinovými hodinami), vyberte oblast v _Nastavení > Oblast > Formáty_, kde každá volba ukazuje ukázku, nebo spusťte `omarchy region formats <code>` (příkaz `omarchy region formats list` zobrazí kódy). Volba _Stejné jako jazyk_ se vrátí k formátům vlastním danému jazyku. Stejně jako přepnutí jazyka se změna projeví v aplikacích, které otevřete poté.

Omarchy se dodává ve dvou edicích. Čínská edice má čínská zrcadla Omarchy (servery, ze kterých se stahují aktualizace) a aplikace, které fungují v pevninské Číně, místo těch zablokovaných, včetně jejich klávesových zkratek. Globální edice je vše ostatní. Instalační program vybere čínskou edici podle časového pásma pevninské Číny.

Pro přepnutí vyberte _Čína_ nebo _Globální_ v _Nastavení > Oblast > Edice_, nebo spusťte `omarchy region set cn` nebo `omarchy region set global`. Edice okamžitě přidá své aplikace a klávesové zkratky a aktualizuje systém ze svých zrcadel; vývojářské nástroje jako npm, pip a Go se přizpůsobí po vašem příštím restartu.
