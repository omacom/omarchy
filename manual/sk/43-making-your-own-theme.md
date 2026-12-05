# Vytvorenie vlastnej témy

Vlastné témy môžete pridať do `~/.config/omarchy/themes`. Stačí skopírovať jednu z existujúcich ako základ (pozrite sa do `/usr/share/omarchy/themes`) a potom si ju upraviť podľa svojich predstáv. Pokiaľ je vaša téma v tomto priečinku, bude zaradená do ponuky na výber témy.

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Ten definuje sadu farieb, ktorá sa potom použije na generovanie konfigurácií pre terminál (Foot/Alacritty/Ghostty/Kitty), btop, Chrome a ďalšie prehliadače Chromium, Hyprland, Neovim, Helix, VSCode, Obsidian, aplikácie Qt, podsvietenie klávesnice, metódu vstupu, výber zdieľania obrazovky, ikony aplikácií, niekoľko nástrojov AI (Claude, Pi, Hermes, T3 Code, Herdr) a celé prostredie Omarchy (horný panel, ponuka, oznámenia, OSD a uzamykacia obrazovka).

Na vytvorenie novej témy môžete použiť aj priloženú aplikáciu Aether s príjemným rozhraním GUI, v ktorom sa môžete hrať s farbami a vyhľadávať pozadia. Stačí ju spustiť z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čo môže obsahovať nainštalovaná téma

Téma, ktorú si sami napíšete v `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete — je to váš počítač a váš súbor a Omarchy použije všetko.

Téma, ktorú si nainštalujete z cudzieho repozitára pomocou `omarchy theme install`, si zachová všetko, čo je farba, a stratí tú hŕstku súborov, ktoré by na vašom počítači spúšťali kód: akýkoľvek súbor `.lua`, konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) a `vscode.json`. Súbor `hyprland.lua` témy je Lua, ktorú váš kompozitor spúšťa pri prihlásení, konfigurácia terminálu udáva program, ktorý váš terminál spúšťa, a `vscode.json` udáva rozšírenie VSCode, ktoré sa má nainštalovať. Inštalácia cudzej témy má zmeniť vzhľad vašej pracovnej plochy, nikdy nie to, čo sa na nej spúšťa.

Všetko ostatné stále funguje presne tak, ako to autor témy napísal — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia a náhľady sa zachovajú všetky. Len to, čo bolo zahodené, sa znova vygeneruje z `colors.toml` na vašom počítači.

Omarchy ich od seba rozlišuje podľa toho, či má téma vo vnútri vlastný git repozitár, ktorý tam `omarchy theme install` zanechá pri klonovaní. Takže téma, ktorú ste napísali, zostáva vaša a téma, ktorú ste stiahli z internetu, zostáva farbami.

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte na začiatku súboru `colors.toml` hodnotu `mode = "light"`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Starý spôsob, teda vloženie prázdneho súboru s názvom `light.mode` do koreňového priečinka témy, stále funguje tiež.)

### Obrazovky zavádzania a prihlásenia

Obrazovka, ktorá pri zavádzaní žiada heslo k disku, a prihlasovacia obrazovka vykresľujú logo Omarchy vo farbe `accent` vašej témy na jej pozadí `background`, pričom pole pre heslo je vo farbe `foreground` a farba `red` sa použije pri nesprávnom hesle. Nemusíte pre ne dodávať nič navyše: Omarchy už nepoužíva súbory `unlock.png` ani `preview-unlock.png` témy. Na počítačoch Mac s Apple Silicon si obrazovka s heslom k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Témovanie aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je v tomto zozname, môžete Omarchy naučiť, ako ju témovať, pomocou šablóny. Vložte súbor do `~/.config/omarchy/themed/` pomenovaný podľa konfigurácie, ktorú generuje, plus prípona `.tpl` a napíšte konfiguráciu s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyškom palety ako zástupnými symbolmi. Pri každom prepnutí témy sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku je na skopírovanie plne okomentovaný súbor `alacritty.toml.tpl.sample` — uvádza všetky premenné, ktoré môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred šablónami Omarchy, takže ich môžete použiť aj na prepísanie spôsobu, akým sa témuje vstavaná aplikácia.

### Distribúcia vašej témy

Ak chcete distribuovať svoju tému, aby ju mohli používať ostatní, musíte ju umiestniť na verejný git server, napríklad GitHub. Potom si ju ľudia môžu nainštalovať pomocou _Inštalácia > Štýl > Téma_ v ponuke Omarchy pomocou tejto adresy URL. Odporúča sa dodržiavať konvenciu pomenovania `omarchy-[themename]-theme`, pretože téma sa po inštalácii v ponuke na výber témy správne zobrazí len ako `[themename]`.

To zvyšné `[themename]` sa stane názvom adresára témy, takže musí byť také, ktoré Omarchy môže bezpečne odovzdávať ďalej: musí začínať písmenom, číslicou alebo podčiarkovníkom a zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`. Veľké písmená sa za vás prevedú na malé, ale čokoľvek iné — medzera, úvodzovka, neanglický znak — sa pri inštalácii odmietne, namiesto toho, aby sa zmenilo na názov adresára. Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` aj `omarchy-c++-theme` sa nainštalujú bez problémov.

Pamätajte, že po nainštalovaní z repozitára sa zahodia všetky súbory `.lua`, konfigurácia terminálu alebo `vscode.json`, ktoré téma obsahuje, takže tému okolo nich nebudujte.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) odoslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).
