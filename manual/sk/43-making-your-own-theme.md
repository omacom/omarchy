# Vytvorenie vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor s farbami, `colors.toml`, ktorý Omarchy premieňa na zodpovedajúce konfigurácie pre každú aplikáciu, ktorej prideľuje tému. Pokiaľ sa vaša téma nachádza v tomto priečinku, bude zahrnutá v ponuke na výber témy.

Môžete ju vytvoriť dvoma spôsobmi:

- **Ručne.** Skopírujte si jednu z existujúcich tém ako základ (nájdete ich v `/usr/share/omarchy/themes`) a potom ju upravujte podľa svojich predstáv.
- **Pomocou Aether.** Priložená aplikácia Aether vám umožňuje vytvárať nové témy pomocou príjemného GUI, v ktorom sa môžete hrať s farbami a vyhľadávať pozadia. Spustíte ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čomu prideľuje tému colors.toml

Hlavný súbor, ktorý musíte upravovať, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celý shell Omarchy (hornú lištu, ponuku, oznámenia, OSD a obrazovku uzamknutia) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a nástroj na výber zdieľania obrazovky
- Podsvietenie klávesnice
- Viaceré nástroje AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte na začiatok svojho `colors.toml` hodnotu `mode = "light"`. Potom bude automaticky spárovaná so svetlým režimom pre všetky aplikácie. (Funguje to aj tak, že do koreňového priečinka témy vložíte prázdny súbor s názvom `light.mode`.)

### Obrazovky spustenia a prihlásenia

Obrazovka, ktorá pri spustení žiada heslo k disku, a prihlasovacia obrazovka vykresľujú logo Omarchy vo farbe `accent` vašej témy na jej pozadí `background`, pričom pole pre heslo je v jej farbe `foreground` a farba `red` sa použije pri nesprávnom hesle. Nie je potrebné pre ne dodávať nič navyše a súbor témy `unlock.png` ani `preview-unlock.png` sa nepoužíva. Na počítačoch Apple Silicon Mac si obrazovka s heslom k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Prideľovanie tém aplikáciám, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy sami naučiť, ako jej prideľovať tému, pomocou šablóny. Vložte súbor do `~/.config/omarchy/themed/` a pomenujte ho podľa konfigurácie, ktorú generuje, plus s príponou `.tpl`, a konfiguráciu napíšte s použitím `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyšku palety ako zástupných symbolov. Pri každom prepnutí témy sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku nájdete úplne okomentovaný súbor `alacritty.toml.tpl.sample`, z ktorého môžete vychádzať. Uvádza každú premennú, ktorú môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré požadujú svoje farby bez `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže to môžete použiť aj na prepísanie spôsobu, akým sa vstavanej aplikácii prideľuje téma.

### Šírenie vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, ako je GitHub. Ľudia si ju potom môžu nainštalovať pomocou _Install > Style > Theme_ v ponuke Omarchy (`Super + Space`) pomocou tejto URL.

Repozitár pomenujte `omarchy-[themename]-theme` a téma sa po nainštalovaní správne zobrazí v ponuke na výber témy len ako `[themename]`. Toto `[themename]` sa stane názvom priečinka témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Čokoľvek iné, napríklad medzera, úvodzovka alebo neanglický znak, bude pri inštalácii odmietnuté.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` aj `omarchy-c++-theme` sa nainštalujú bez problémov.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) odoslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Nainštalovanie cudzej témy by malo zmeniť, ako vaša pracovná plocha vyzerá, nikdy nie to, čo sa na nej spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú si napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko z toho.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si zachová všetko, čo sa týka farieb, a stratí hŕstku súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy vyradí a prečo:

| File | Why it's dropped |
| --- | --- |
| Akýkoľvek súbor `.lua` | Súbor `hyprland.lua` témy je Lua, ktorú váš kompozitor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu pomenúva program, ktorý váš terminál spúšťa |
| `vscode.json` | Pomenúva rozšírenie VSCode, ktoré sa má nainštalovať |

Všetko ostatné naďalej funguje presne tak, ako to autor témy napísal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia aj náhľady zostávajú zachované. Iba to, čo bolo vyradené, sa na vašom počítači znova vygeneruje z `colors.toml`. Ak teda šírite tému, nestavajte ju na týchto súboroch.

Omarchy tieto dva druhy rozoznáva podľa toho, či má téma vo vnútri vlastný git repozitár, čo je to, čo `omarchy theme install` zanecháva, keď klonuje.
