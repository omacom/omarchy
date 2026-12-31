# Vytvorenie vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor farieb, `colors.toml`, ktorý Omarchy premení na zodpovedajúce konfigurácie pre každú aplikáciu, ktorej nastavuje vzhľad. Pokiaľ je vaša téma v tomto priečinku, objaví sa v ponuke výberu tém.

Existujú tri spôsoby, ako jednu vytvoriť:

- **S agentom.** Vyberte _Vibe Studios > Theme_ v paneli agentov, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio vykresľuje tému ako plochu, zatiaľ čo na nej váš agent pracuje. Kliknite na plochu, ak chcete vidieť ponuku a panely, a znova, ak chcete vidieť iba tapetu, zmeňte si sami ľubovoľnú farbu alebo tapetu a stlačte _Apply theme_, keď sa vám bude páčiť. Začiarknite _A full theme_, ak chcete získať tému so všetkým, čo téma môže obsahovať: svetlý a tmavý režim, rohy okien, medzery a okraje, animácie, priehľadné terminály, ponuky, kurzory a logá. _In this theme_ ukazuje, čo téma obsahuje, a dopĺňa, čo jej chýba, takže jednoduchá téma môže neskôr rásť.
- **Ručne.** Skopírujte jednu z existujúcich tém ako základ (pozrite sa do `/usr/share/omarchy/themes`), potom si ju upravte podľa svojho gusta.
- **S Aether.** Priložená aplikácia Aether vám umožňuje vytvoriť novú tému pomocou príjemného GUI, v ktorom si môžete hrať s farbami a vyhľadávať pozadia. Spustíte ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čomu nastavuje vzhľad colors.toml

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celé prostredie Omarchy (horná lišta, ponuka, oznámenia, OSD a zamknutá obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko nástrojov AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte `mode = "light"` na začiatku svojho súboru `colors.toml`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj to, ak do koreňového priečinka svojej témy vložíte prázdny súbor s názvom `light.mode`.)

### Spúšťacia a prihlasovacia obrazovka

Obrazovka, ktorá pri spúšťaní žiada heslo k disku, a prihlasovacia obrazovka vykresľujú logo Omarchy vo farbe `accent` vašej témy na jej pozadí `background`, s poľom pre heslo vo farbe `foreground` a farbou `red` pre nesprávne heslo. Nemusíte pre ne dodávať nič navyše, ale téma môže: súbor `splash/unlock.png` nahradí logo a súbor `splash/shutdown.png` ikonu obrazovky vypnutia. Malé obrázky do veľkosti 320 na 200 pixelov sa považujú za pixel art a zväčšujú sa v celých krokoch; väčšie obrázky sa vykresľujú plynulo v plnom rozlíšení (až do 1920 na 1200 pre odomknutie a 960 na 540 pre vypnutie). Ak chcete, aby sa niektorý pohyboval, pridajte vedľa neho jeho ďalšie snímky ako `unlock-2.png`, `unlock-3.png` a tak ďalej (alebo `shutdown-2.png`), až 16 s rovnakou veľkosťou: obrázok odomknutia sa prehráva, kým sa disk odomyká, a obrázok vypnutia, kým sa počítač nevypne. Súbor `unlock.png` alebo `preview-unlock.png` vedľa súboru `colors.toml` sa nepoužíva. Na počítačoch Mac s Apple Silicon si obrazovka hesla k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Zvuk pri spustení

Téma vás môže pri prihlásení privítať zvukom. Pridajte do koreňového priečinka svojej témy súbor `startup.mp3`, `startup.ogg` alebo `startup.wav` s dĺžkou približne dve sekundy; všetko po dvoch a pol sekundách sa odreže. Zvuky pri spustení sú vypnuté, kým ich nezapnete v časti _Appearance > Sounds > Startup_, kde sa tiež prehrá zvuk aktuálnej témy, aby ste si ho mohli vypočuť. Ak si ho chcete vypočuť znova, spustite `omarchy theme startup sound play`.

### Ikony, kurzory, šetrič obrazovky a písma

Téma môže ísť nad rámec farieb a priniesť si vlastné z každého z nich. Zobrazujú sa, keď je vaša téma aktívna, a to, čo si ľudia vybrali sami, sa vráti s ďalšou témou:

- `icons/` obsahuje ikony aplikácií, usporiadané ako [sada ikon](39-themes.md). Ak chcete použiť sadu, ktorú už Omarchy má, namiesto toho ju uveďte v súbore `theme.toml`: `name = "Cutout"` v časti `[icons]`.
- `cursors/` obsahuje kurzory myši, usporiadané ako sada kurzorov.
- `screensaver/` obsahuje súbor `screensaver.mp4`, ktorý sa prehráva v slučke, alebo shader `screensaver.frag`, ktorý vykresľuje grafická karta.
- `fonts/` obsahuje písma pre lištu, ponuky a oznámenia. Jedno vyberú `family`, názov písma, a `file`, jeho súbor v priečinku: v časti `[font]` v súbore `shell.toml` pre tému so súborom `colors.toml`, alebo v časti `[shell.font]` pre tému so súborom `theme.toml`, ktorý obsahuje celú tému a nahrádza súbor `colors.toml`. Terminál si zachová písmo, ktoré si ľudia vybrali, pokiaľ súbor `theme.toml` nemá `font` v časti `[terminal]`.

### Nastavovanie vzhľadu aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy naučiť nastavovať jej vzhľad sami pomocou šablóny. Vložte do `~/.config/omarchy/themed/` súbor pomenovaný podľa konfigurácie, ktorú generuje, plus príponu `.tpl`, a napíšte konfiguráciu s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyškom palety ako zástupnými symbolmi. Zakaždým, keď prepnete tému, súbor sa znova vygeneruje s farbami danej témy.

V tomto priečinku je plne okomentovaný súbor `alacritty.toml.tpl.sample`, z ktorého môžete kopírovať. Uvádza každú premennú, ktorú môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže ich môžete použiť aj na prepísanie toho, ako sa nastavuje vzhľad vstavanej aplikácie.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Potom si ju ľudia môžu nainštalovať pomocou _Appearance > Theme > Install_ v ponuke Omarchy (`Super + Space`) s danou URL.

Pomenujte repozitár `omarchy-[themename]-theme` a téma sa po inštalácii v ponuke výberu tém správne zobrazí len ako `[themename]`. Toto `[themename]` sa stane názvom priečinka témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Čokoľvek iné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` a `omarchy-c++-theme` sa všetky nainštalujú bez problémov.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) odoslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Inštalácia niečej témy by mala zmeniť vzhľad vašej plochy, nikdy nie to, čo spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko z neho.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si zachová všetko, čo sa týka farieb, a stratí hŕstku súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy zahodí a prečo:

| Súbor | Prečo sa zahodí |
| --- | --- |
| Ľubovoľný súbor `.lua` | Súbor `hyprland.lua` témy je Lua, ktorú váš kompozitor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu uvádza program, ktorý váš terminál spúšťa |
| `vscode.json` | Uvádza rozšírenie VSCode, ktoré sa má nainštalovať |

Pokiaľ téma nemá súbor `theme.toml`, všetko ostatné stále funguje presne tak, ako to autor témy napísal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia, náhľady a všetky ikony, kurzory, šetrič obrazovky a písma zostanú zachované. Iba to, čo bolo zahodené, sa na vašom počítači znova vygeneruje zo súboru `colors.toml`. Takže ak distribuujete tému, nestavajte ju na týchto súboroch. Namiesto toho vložte rovnaký vzhľad do súboru `theme.toml` a bude fungovať pre každého, kto si ju nainštaluje.

Omarchy tieto dva druhy odlišuje podľa toho, či má téma vo vnútri vlastný git repozitár, čo je to, čo `omarchy theme install` po sebe zanechá, keď klonuje.

## Jeden súbor pre celú tému

Súbor `theme.toml` môže obsahovať všetko: farby, mieru priehľadnosti terminálov, rozloženie okien, medzery, rohy, tiene, animácie, titulkové lišty a rámy obrázkov, lištu, ponuku a panely, kurzory myši a logo v časti About. Môže tiež usporiadať lištu, dok a ikony na ploche a vaše sa vrátia, keď prepnete na inú tému. Vtedy vedľa neho sedia iba obrázky a staršie súbory sa ignorujú. Môže obsahovať aj svetlú a tmavú verziu témy:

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
