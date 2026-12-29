# Vytvorenie vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor farieb, `colors.toml`, ktorý Omarchy premení na zodpovedajúce konfigurácie pre každú aplikáciu, ktorej vzhľad upravuje. Pokiaľ je vaša téma v tomto priečinku, objaví sa v ponuke výberu tém.

Existujú tri spôsoby, ako ju vytvoriť:

- **S agentom.** V paneli agentov vyberte _Vibe Studios > Theme_, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio nakreslí tému ako pracovnú plochu, zatiaľ čo na nej pracuje váš agent. Kliknutím na pracovnú plochu zobrazíte ponuku a panely, ďalším kliknutím iba tapetu, sami môžete zmeniť ľubovoľnú farbu alebo tapetu a keď sa vám výsledok páči, stlačte _Apply theme_. Začiarknutím _A full theme_ získate tému so všetkým, čo téma môže obsahovať: svetlý a tmavý režim, rohy okien, medzery a okraje, animácie, priehľadné terminály, ponuky, kurzory a logá. _In this theme_ ukazuje, čo téma obsahuje, a pridáva to, čo jej chýba, takže jednoduchá téma môže neskôr rásť.
- **Ručne.** Skopírujte jednu z existujúcich tém ako základ (pozrite sa do `/usr/share/omarchy/themes`) a potom ju upravujte podľa svojho vkusu.
- **Pomocou Aether.** Priložená aplikácia Aether vám umožní vytvoriť novú tému pomocou príjemného GUI, v ktorom si môžete hrať s farbami a vyhľadávať pozadia. Spustíte ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čo upravuje `colors.toml`

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celé prostredie Omarchy (horná lišta, ponuka, oznámenia, OSD a uzamykacia obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko nástrojov AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte na začiatku svojho súboru `colors.toml` hodnotu `mode = "light"`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj umiestnenie prázdneho súboru s názvom `light.mode` do koreňového priečinka vašej témy.)

### Zavádzacia a prihlasovacia obrazovka

Obrazovka, ktorá pri zavádzaní systému žiada heslo k disku, a prihlasovacia obrazovka kreslia logo Omarchy vo farbe `accent` vašej témy na jej pozadí `background`, pričom pole pre heslo je vo farbe `foreground` a nesprávne heslo je označené farbou `red`. Nemusíte pre ne dodávať nič navyše, ale téma môže: súbor `splash/unlock.png` nahradí logo a súbor `splash/shutdown.png` ikonu na obrazovke vypnutia. Malé obrázky do veľkosti 320 x 200 pixelov sa považujú za pixel art a zväčšujú sa v celých krokoch; väčšie obrázky sa vykresľujú plynulo v plnom rozlíšení (až do 1920 x 1200 pre odomknutie a 960 x 540 pre vypnutie). Súbor `unlock.png` alebo `preview-unlock.png` vedľa súboru `colors.toml` sa nepoužíva. Na počítačoch Mac s Apple Silicon si obrazovka s heslom k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Zvuk pri spustení

Téma vás môže pri prihlásení privítať zvukom. Pridajte do koreňového priečinka svojej témy súbor `startup.mp3`, `startup.ogg` alebo `startup.wav` s dĺžkou približne dve sekundy; všetko po dvoch a pol sekundách sa odreže. Zvuky pri spustení sú vypnuté, kým ich nezapnete v časti _Appearance > Sounds > Startup_, kde sa zároveň prehrá zvuk aktuálnej témy, aby ste si ho mohli vypočuť. Ak si ho chcete vypočuť znova, spustite príkaz `omarchy theme startup sound play`.

### Ikony, kurzory, šetrič obrazovky a písma

Téma môže ísť nad rámec farieb a priniesť si vlastné verzie každého z týchto prvkov. Zobrazujú sa, kým je vaša téma zapnutá, a to, čo si ľudia vybrali sami, sa vráti s ďalšou témou:

- `icons/` obsahuje ikony aplikácií, usporiadané ako [súbor ikon](39-themes.md).
- `cursors/` obsahuje kurzory myši, usporiadané ako súbor kurzorov.
- `screensaver/` obsahuje súbor `screensaver.mp4`, ktorý sa prehráva v slučke, alebo shader `screensaver.frag`, ktorý vykresľuje grafická karta.
- `fonts/` obsahuje písma pre lištu, ponuky a oznámenia. Písmo vyberajú `family`, názov písma, a `file`, jeho súbor v priečinku: pri téme so súborom `colors.toml` v časti `[font]` v súbore `shell.toml`, alebo pri téme so súborom `theme.toml` v časti `[shell.font]`, pričom `theme.toml` obsahuje celú tému a nahrádza súbor `colors.toml`. Terminál si zachová písmo, ktoré si ľudia vybrali, pokiaľ súbor `theme.toml` nemá `font` v časti `[terminal]`.

### Úprava vzhľadu aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy sami naučiť upravovať jej vzhľad pomocou šablóny. Vložte súbor do priečinka `~/.config/omarchy/themed/` s názvom podľa konfigurácie, ktorú generuje, plus príponou `.tpl`, a konfiguráciu napíšte pomocou zástupných symbolov `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyšku palety. Pri každom prepnutí témy sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku nájdete plne okomentovaný súbor `alacritty.toml.tpl.sample`, z ktorého môžete vychádzať pri kopírovaní. Uvádza všetky premenné, ktoré môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez znaku `#` alebo ako desiatkové hodnoty RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže ich môžete použiť aj na prepísanie spôsobu, akým sa upravuje vzhľad vstavanej aplikácie.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Ľudia si ju potom môžu nainštalovať pomocou ponuky Omarchy v časti _Appearance > Theme > Install_ (`Super + Space`) zadaním tejto URL adresy.

Repozitár pomenujte `omarchy-[themename]-theme` a téma sa po inštalácii v ponuke výberu tém správne zobrazí len ako `[themename]`. Tento názov `[themename]` sa stane názvom priečinka témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa pre vás prevedú na malé.
- Čokoľvek iné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže témy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` a `omarchy-c++-theme` sa všetky nainštalujú bez problémov.

Svoju tému môžete pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) odoslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Inštalácia cudzej témy má zmeniť vzhľad vašej pracovnej plochy, nikdy nie to, čo sa na nej spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú si napíšete sami** v priečinku `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko z neho.
- **Téma nainštalovaná z cudzieho repozitára** pomocou príkazu `omarchy theme install` si zachová všetko, čo sa týka farieb, a stratí niekoľko súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy odstráni a prečo:

| Súbor | Prečo sa odstraňuje |
| --- | --- |
| Akýkoľvek súbor `.lua` | Súbor `hyprland.lua` témy je kód v jazyku Lua, ktorý váš kompozítor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu uvádza program, ktorý váš terminál spúšťa |
| `vscode.json` | Uvádza rozšírenie VSCode, ktoré sa má nainštalovať |

Pokiaľ téma nemá súbor `theme.toml`, všetko ostatné funguje presne tak, ako to autor témy napísal: súbory `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia, náhľady a všetky ikony, kurzory, šetrič obrazovky a písma zostávajú zachované. Iba to, čo bolo odstránené, sa na vašom počítači znova vygeneruje zo súboru `colors.toml`. Ak teda distribuujete tému, nebudujte ju na týchto súboroch. Rovnaký vzhľad namiesto toho vložte do súboru `theme.toml` a bude fungovať pre každého, kto si ju nainštaluje.

Omarchy rozlišuje tieto dva druhy podľa toho, či má téma vo vnútri vlastný git repozitár, čo je to, čo po sebe zanechá príkaz `omarchy theme install` pri klonovaní.

## Jeden súbor pre celú tému

Súbor `theme.toml` môže obsahovať všetko: farby, priehľadnosť terminálov, rozloženie okien, medzery, rohy, tiene, animácie, titulkové lišty a rámy obrázkov, lištu, ponuku a panely, kurzory myši a logo v časti About. Môže tiež usporiadať lištu, dock a ikony na pracovnej ploche a vaše usporiadanie sa vráti, keď prepnete na inú tému. Potom vedľa neho sedia iba obrázky a staršie súbory sa ignorujú. Môže obsahovať aj svetlú a tmavú verziu témy:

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

Prepínajte medzi nimi pomocou príkazov `omarchy theme mode light` a `omarchy theme mode dark`. [Všetky nastavenia sú uvedené tu](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
