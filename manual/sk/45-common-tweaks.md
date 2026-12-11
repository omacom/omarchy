# Bežné úpravy

Toto sú drobné zmeny, ktoré ľudia najčastejšie robia vo vzhľade Omarchy. Kde sa konfiguračné súbory nachádzajú a ako fungujú, nájdete v časti [konfiguračné súbory](44-dotfiles.md).

Občas musí aktualizácia systému obnoviť konfiguráciu do pôvodného stavu. Ak sa to stane, vaše zmeny sa nestratia, ale uložia sa do súboru `.bak.<timestamp>` vedľa pôvodného súboru.

Ak niečo pokazíte, jednotlivú konfiguráciu môžete obnoviť cez _Aktualizácia > Konfigurácia_ v ponuke Omarchy (`Super + Space`). Ak to _naozaj_ všetko pokazíte, pozrite si časť [obnovenie predvolených nastavení](44-dotfiles.md#resetting-to-the-defaults).

### Vždy zobrazovať všetky ikony v oznamovacej oblasti

Ikony v oznamovacej oblasti, ako napríklad Dropbox, 1Password alebo Steam, sú predvolene skryté za šípkou na rozbalenie oznamovacej oblasti v hornom paneli, ktorá ich zobrazí, keď na ňu prejdete kurzorom. Ak ich chcete mať zobrazené neustále, kliknite pravým tlačidlom na šípku na rozbalenie, čím otvoríte správcu ikon oznamovacej oblasti, a potom pripnite ikony, ktoré chcete mať stále viditeľné. Tie, ktoré nechcete vidieť nikdy, môžete aj skryť.

### Zaoblené rohy okien

Predvolený dizajn Omarchy používa hranaté rohy, ale ak ho chcete trochu zjemniť, vyberte v ponuke Omarchy možnosť _Vzhľad > Okná > Rohy okien > Zaoblené rohy_ alebo spustite príkaz `omarchy hyprland corners rounded`. Možnosť _Rohy podľa témy_ sa vráti k tomu, čo používa téma.

Ak si chcete zvoliť vlastný polomer, zostaňte pri možnosti _Rohy podľa témy_ (`omarchy hyprland corners theme`), pretože možnosti Zaoblené a Ostré sa načítajú po vašej konfigurácii a prepíšu ju. Potom odkomentujte zaoblenie v súbore `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Odstránenie medzier medzi oknami

Na displejoch notebookov niektorí ľudia radšej nemrhajú žiadnymi pixelmi na medzery medzi oknami (ani na horný panel, ktorý môžete vypnúť klávesmi `Super + Shift + Space`). Všetky medzery a okraje vypnete možnosťou _Vzhľad > Okná > Medzery medzi oknami vypnuté_ v ponuke Omarchy alebo klávesmi `Super + Shift + Backspace`. Zostanú vypnuté, kým ich znova nezapnete.

### Ako si uľahčiť pozeranie

Omarchy má niekoľko nastavení pre prípady, keď je obrazovka ťažko čitateľná alebo príliš preplnená:

- **Priblíženie celej obrazovky.** `Super + Ctrl + Z` priblíži miesto, kde sa nachádza kurzor, a zobrazenie sleduje kurzor pri jeho pohybe. Opätovným stlačením priblížite ešte viac a klávesmi `Super + Ctrl + Alt + Z` sa vrátite úplne späť.
- **Väčší text všade.** Panel displeja v hornom paneli má nastavenie veľkosti textu, ktoré škáluje text vo vlastných ponukách a paneloch Omarchy, v aplikáciách a v termináloch bez toho, aby zväčšovalo všetko ostatné. Z terminálu to urobíte príkazom `omarchy display text size 16` a príkazom `omarchy display text size reset` sa vrátite späť.
- **Všetko väčšie.** `Super + /` zvyšuje škálovanie displeja o jeden krok a `Super + Alt + /` ho o jeden krok znižuje. Pozrite si časť [monitory](34-monitors.md).
- **Žiadny pohyb.** Možnosť _Vzhľad > Animácie vypnuté_ v ponuke Omarchy vypne animácie, rozmazanie a tiene.
- **Nepriehľadné okná.** Možnosť _Vzhľad > Okná > Nepriehľadnosť okien > Nepriehľadné okná_ zabráni tomu, aby čokoľvek presvitalo za tým, čo práve čítate.
- **Diktovanie namiesto písania.** Podržte `Right Alt` a hovorte. Pozrite si časť [diktovanie](15-text-extraction-dictation.md).

Omarchy sa nedodáva s čítačkou obrazovky, klávesnicou na obrazovke ani funkciou lepkavých klávesov.
