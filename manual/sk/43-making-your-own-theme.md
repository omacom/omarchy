# Tvorba vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor farieb, `colors.toml`, z ktorého Omarchy robí zodpovedajúce konfigurácie pre každú aplikáciu, ktorej vzhľad prispôsobuje. Pokiaľ je vaša téma v tomto priečinku, objaví sa v ponuke výberu témy.

Existujú tri spôsoby, ako ju vytvoriť:

- **S agentom.** Vyberte _Vibe Studios > Theme_ v paneli agentov, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio vykresľuje tému ako pracovnú plochu, kým na nej váš agent pracuje. Kliknite na pracovnú plochu, aby ste videli tapetu bez okien, sami zmeňte ľubovoľnú farbu alebo tapetu a keď sa vám bude páčiť, stlačte _Apply theme_.
- **Ručne.** Skopírujte si jednu z existujúcich tém ako základ (pozrite sa do `/usr/share/omarchy/themes`) a potom si ju dolaďte, ako sa vám páči.
- **S Aether.** Priložená aplikácia Aether vám umožňuje vytvoriť novú tému pomocou príjemného GUI, v ktorom sa môžete hrať s farbami a hľadať pozadia. Spustíte ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čo mení colors.toml

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celý shell Omarchy (horná lišta, ponuka, oznámenia, OSD a uzamykacia obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko nástrojov AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak tvoríte tému so svetlým režimom, nastavte na začiatok svojho `colors.toml` `mode = "light"`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj to, keď do koreňa témy vložíte prázdny súbor s názvom `light.mode`.)

### Obrazovky zavádzania a prihlásenia

Obrazovka, ktorá pri zavádzaní žiada heslo k disku, a prihlasovacia obrazovka vykresľujú logo Omarchy vo farbe `accent` vašej témy na jej `background`, pričom pole pre heslo je v jej `foreground` a `red` označuje nesprávne heslo. Netreba pre ne dodávať nič navyše a súbory `unlock.png` ani `preview-unlock.png` témy sa nepoužívajú. Na počítačoch Mac s Apple Silicon si obrazovka hesla k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Vzhľad aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy naučiť prispôsobovať jej vzhľad sami pomocou šablóny. Vložte do `~/.config/omarchy/themed/` súbor pomenovaný podľa konfigurácie, ktorú generuje, plus príponu `.tpl`, a konfiguráciu napíšte s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a so zvyškom palety ako zástupnými symbolmi. Pri každom prepnutí témy sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku nájdete plne okomentovaný súbor `alacritty.toml.tpl.sample`, z ktorého môžete vychádzať. Uvádza každú premennú, ktorú môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže ich môžete použiť aj na prepísanie spôsobu, akým sa prispôsobuje vzhľad vstavanej aplikácie.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný server git, napríklad GitHub. Ľudia si ju potom môžu nainštalovať pomocou _Appearance > Theme > Install_ v ponuke Omarchy (`Super + Space`) s danou URL.

Repozitár pomenujte `omarchy-[themename]-theme` a téma sa po inštalácii v ponuke výberu témy správne zobrazí len ako `[themename]`. Z tohto `[themename]` sa stane názov adresára témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Všetko ostatné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` aj `omarchy-c++-theme` sa všetky nainštalujú bez problémov.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) tak, že pošlete pull request do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Inštalácia cudzej témy má zmeniť vzhľad vašej pracovnej plochy, nikdy nie to, čo sa na nej spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú si napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si zachová všetko, čo sa týka farieb, a príde o tú hŕstku súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy vyhodí a prečo:

| Súbor | Prečo sa vyhodí |
| --- | --- |
| Ľubovoľný súbor `.lua` | `hyprland.lua` témy je Lua, ktorú váš kompozitor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu udáva program, ktorý váš terminál spúšťa |
| `vscode.json` | Udáva rozšírenie VSCode, ktoré sa má nainštalovať |

Pokiaľ téma nemá `theme.toml`, všetko ostatné naďalej funguje presne tak, ako to autor témy napísal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia aj náhľady zostávajú zachované. Znova sa z `colors.toml` na vašom počítači vygeneruje len to, čo bolo vyhodené. Ak teda tému distribuujete, nestavajte ju na týchto súboroch. Rovnaký vzhľad radšej vložte do `theme.toml` a bude fungovať každému, kto si ju nainštaluje.

Omarchy tieto dva druhy rozlišuje podľa toho, či má téma vo vnútri vlastný repozitár git, čo je to, čo `omarchy theme install` po sebe zanechá pri klonovaní.

## Jeden súbor pre celú tému

`theme.toml` môže obsahovať všetko: farby, priehľadnosť terminálov, rozloženie okien, medzery, rohy, tiene a animácie, lištu, ponuku a panely, kurzory myši a logo v časti About. Potom vedľa neho sedia už len obrázky a staršie súbory sa ignorujú. Môže obsahovať aj svetlú a tmavú verziu témy:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Prepínajte medzi nimi pomocou `omarchy theme mode light` a `omarchy theme mode dark`. [Každé nastavenie je uvedené tu](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
