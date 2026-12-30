# Bežné úpravy

Toto sú drobné zmeny, ktoré ľudia najčastejšie robia vo vzhľade Omarchy. Kde sa konfiguračné súbory nachádzajú a ako fungujú, nájdete v časti [konfiguračné súbory](44-dotfiles.md).

Občas musí aktualizácia systému obnoviť konfiguráciu do pôvodného stavu. Ak sa to stane, vaše zmeny sa nestratia, ale uložia sa do súboru `.bak.<timestamp>` vedľa pôvodného súboru.

Ak niečo pokazíte, jednotlivú konfiguráciu môžete obnoviť cez _Aktualizácia > Konfigurácia_ v ponuke Omarchy (`Super + Space`). Ak _naozaj_ pokazíte všetko, pozrite si časť [obnovenie predvolených nastavení](44-dotfiles.md#resetting-to-the-defaults).

### Zobrazenie všetkých ikon v oznamovacej oblasti po celý čas

Predvolene sú ikony v oznamovacej oblasti, ako napríklad Dropbox, 1Password alebo Steam, skryté za rozbaľovacou šípkou oznamovacej oblasti v hornom paneli, ktorá ich zobrazí, keď na ňu presuniete kurzor. Ak ich chcete mať zobrazené po celý čas, kliknite pravým tlačidlom myši na rozbaľovaciu šípku, čím otvoríte správcu ikon v oznamovacej oblasti, a potom pripnite ikony, ktoré chcete mať stále viditeľné. Môžete tiež skryť tie, ktoré nechcete vidieť nikdy.

### Zaoblené rohy okien

Omarchy má v predvolenom návrhu hranaté rohy, ale ak to chcete trochu zjemniť, vyberte _Vzhľad > Okná > Rohy > Zaoblené_ v ponuke Omarchy alebo spustite `omarchy hyprland corners rounded`. Možnosť _Téma_ sa vráti k tomu, čo používa téma.

Ak si chcete vybrať vlastný polomer, zostaňte pri možnosti _Téma_ (`omarchy hyprland corners theme`), pretože možnosti Zaoblené a Ostré sa načítajú po vašej konfigurácii a prepíšu ju. Potom zrušte zakomentovanie zaoblenia v súbore `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Odstránenie medzier medzi oknami

Na displejoch notebookov niektorí ľudia radšej nemrhajú žiadnymi pixelmi na medzery medzi oknami (alebo dokonca na horný panel, ktorý môžete vypnúť pomocou `Super + Shift + Space`). Všetky medzery a okraje vypnete pomocou _Vzhľad > Okná > Medzery vypnuté_ v ponuke Omarchy alebo pomocou `Super + Shift + Backspace`. Zostanú vypnuté, kým ich znova nezapnete.

### Zlepšenie viditeľnosti

Omarchy má niekoľko nastavení pre prípady, keď sa obrazovka ťažko číta alebo je príliš rušná:

- **Priblíženie celej obrazovky.** Klávesová skratka `Super + Ctrl + Z` priblíži oblasť, kde sa nachádza kurzor, a pohľad sleduje kurzor, keď ním pohybujete. Ďalším stlačením priblíženie ešte zväčšíte a pomocou `Super + Ctrl + Alt + Z` sa vrátite úplne späť.
- **Väčší text všade.** Panel displeja v hornom paneli má nastavenie veľkosti textu, ktoré mení veľkosť textu vo vlastných ponukách a paneloch Omarchy, v aplikáciách a v termináloch bez toho, aby zväčšovalo všetko ostatné. Z terminálu to urobíte príkazom `omarchy display text size 16` a príkaz `omarchy display text size reset` nastavenie vráti späť.
- **Väčšie všetko.** Klávesová skratka `Super + /` zvyšuje mierku zobrazenia o krok a `Super + Alt + /` ju o krok znižuje. Pozrite si časť [monitory](34-monitors.md).
- **Žiadny pohyb.** Možnosť _Vzhľad > Animácie vypnuté_ v ponuke Omarchy vypne animácie, rozmazanie a tiene.
- **Nepriehľadné okná.** Možnosť _Vzhľad > Okná > Nepriehľadnosť > Nepriehľadné_ zabráni tomu, aby čokoľvek presvitalo spoza toho, čo práve čítate.
- **Diktovanie namiesto písania.** Podržte `Right Alt` a hovorte. Pozrite si časť [diktovanie](15-text-extraction-dictation.md).

Omarchy sa nedodáva s čítačkou obrazovky, klávesnicou na obrazovke ani s lepkavými klávesmi.
