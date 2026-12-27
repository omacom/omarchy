# Vytvorenie vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor farieb, `colors.toml`, ktorý Omarchy premieňa na zodpovedajúce konfigurácie pre každú aplikáciu, ktorej nastavuje tému. Pokiaľ je vaša téma vnútri tohto priečinka, je zahrnutá v menu výberu témy.

Existujú tri spôsoby, ako jednu vytvoriť:

- **S agentom.** Vyberte _Vibe Studios > Téma_ v paneli agentov, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio vykresľuje tému ako pracovnú plochu, zatiaľ čo na nej váš agent pracuje. Kliknite na pracovnú plochu, aby ste videli menu a panely, a znova, aby ste videli iba tapetu, sami zmeňte akúkoľvek farbu alebo tapetu a stlačte _Použiť tému_, keď sa vám bude páčiť. Začiarknite _Úplná téma_, aby ste získali tému so všetkým, čo téma môže obsahovať: svetlý a tmavý režim, rohy okien, medzery a okraje, animácie, priehľadné terminály, menu, kurzory a logá. _V tejto téme_ ukazuje, čo téma má, a pridáva to, čo jej chýba, takže jednoduchá téma môže neskôr narásť.
- **Ručne.** Skopírujte jednu z existujúcich tém ako základ (pozrite sa do `/usr/share/omarchy/themes`) a potom ju upravte podľa svojho vkusu.
- **S Aether.** Zahrnutá aplikácia Aether vám umožňuje vytvoriť novú tému pomocou príjemného GUI, v ktorom sa môžete hrať s farbami a vyhľadávať pozadia. Spustite ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čomu nastavuje tému colors.toml

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celý shell Omarchy (horná lišta, menu, oznámenia, OSD a uzamykacia obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko nástrojov AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte `mode = "light"` na začiatok svojho `colors.toml`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj vloženie prázdneho súboru s názvom `light.mode` do koreňa vašej témy.)

### Obrazovky zavádzania a prihlásenia

Obrazovka, ktorá pri zavádzaní žiada heslo k disku, a prihlasovacia obrazovka vykresľujú logo Omarchy vo farbe `accent` vašej témy na jej `background`, pričom pole pre heslo je vo farbe `foreground` a `red` pre nesprávne heslo. Netreba pre ne dodávať nič navyše a súbor `unlock.png` alebo `preview-unlock.png` témy sa nepoužíva. Na počítačoch Apple Silicon Mac si obrazovka s heslom k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Zvuk pri spustení

Téma vás môže pri prihlásení privítať zvukom. Pridajte `startup.mp3`, `startup.ogg` alebo `startup.wav` s dĺžkou približne dvoch sekúnd do koreňa svojej témy; čokoľvek po dvoch a pol sekundách sa odreže. Zvuky pri spustení sú vypnuté, kým ich nezapnete v _Vzhľad > Zvuky > Pri spustení_, kde sa zároveň prehrá zvuk aktuálnej témy, aby ste si ho mohli vypočuť. Ak si ho chcete vypočuť znova, spustite `omarchy theme startup sound play`.

### Nastavenie témy pre aplikácie, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy naučiť nastavovať jej tému sami pomocou šablóny. Vložte súbor do `~/.config/omarchy/themed/` pomenovaný podľa konfigurácie, ktorú generuje, plus prípona `.tpl`, a napíšte konfiguráciu s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyškom palety ako zástupnými symbolmi. Zakaždým, keď prepnete témy, sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku je na skopírovanie plne okomentovaný súbor `alacritty.toml.tpl.sample`. Uvádza každú premennú, ktorú môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže to môžete použiť aj na prepísanie spôsobu, akým sa nastavuje téma vstavanej aplikácie.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Potom si ju ľudia môžu nainštalovať pomocou _Vzhľad > Téma > Inštalovať_ v menu Omarchy (`Super + Space`) s danou URL.

Pomenujte repozitár `omarchy-[themename]-theme` a téma sa po inštalácii v menu výberu témy správne zobrazí len ako `[themename]`. Toto `[themename]` sa stáva názvom adresára témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa pre vás prevedú na malé.
- Čokoľvek iné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` a `omarchy-c++-theme` sa všetky nainštalujú bez problémov.

Svoju tému môžete pridať na [stránku ďalších tém](https://omarchy.org/themes/) odoslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže nainštalovaná téma obsahovať

Inštalácia cudzej témy má zmeniť vzhľad vašej pracovnej plochy, nikdy to, čo spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú si napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko z neho.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si zachová všetko, čo je farbou, a stratí hŕstku súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy vynecháva a prečo:

| File | Why it's dropped |
| --- | --- |
| Akýkoľvek súbor `.lua` | Súbor `hyprland.lua` témy je Lua, ktorú váš kompozitor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu pomenúva program, ktorý váš terminál spúšťa |
| `vscode.json` | Pomenúva rozšírenie VSCode, ktoré sa má nainštalovať |

Pokiaľ téma nemá `theme.toml`, všetko ostatné stále funguje presne tak, ako to autor témy napísal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia a náhľady sa všetky zachovajú. Iba to, čo bolo vynechané, sa na vašom počítači znova vygeneruje z `colors.toml`. Ak teda tému distribuujete, nestavajte ju na týchto súboroch. Vložte rovnaký vzhľad namiesto toho do `theme.toml` a bude fungovať každému, kto si ju nainštaluje.

Omarchy tieto dva druhy rozlišuje podľa toho, či má téma vnútri vlastný git repozitár, čo je to, čo `omarchy theme install` zanecháva, keď klonuje.

## Jeden súbor pre celú tému

Súbor `theme.toml` môže obsahovať všetko: farby, mieru priehľadnosti terminálov, rozloženie okien, medzery, rohy, tiene a animácie, lištu, menu a panely, kurzory myši a logo v časti About. Potom vedľa neho sedia iba obrázky a staršie súbory sa ignorujú. Môže obsahovať aj svetlú a tmavú verziu témy:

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
