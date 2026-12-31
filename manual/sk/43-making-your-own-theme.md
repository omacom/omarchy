# Vytvorenie vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor farieb, `colors.toml`, ktorý Omarchy premení na zodpovedajúce konfigurácie pre každú aplikáciu, ktorej vzhľad spravuje. Pokiaľ je vaša téma vnútri tohto priečinka, je zaradená do ponuky výberu tém.

Existujú tri spôsoby, ako jednu vytvoriť:

- **S agentom.** Vyberte _Vibe Studios > Theme_ v paneli agentov, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio vykresľuje tému ako pracovnú plochu, zatiaľ čo na nej váš agent pracuje. Kliknite na pracovnú plochu, aby ste videli ponuku a panely, a znova, aby ste videli iba tapetu, zmeňte si sami ľubovoľnú farbu alebo tapetu a stlačte _Apply theme_, keď sa vám páči. Začiarknite _A full theme_, ak chcete získať tému so všetkým, čo téma môže obsahovať: svetlý a tmavý režim, rohy okien, medzery a okraje, animácie, priehľadné terminály, ponuky, kurzory a logá. _In this theme_ ukazuje, čo téma obsahuje, a pridáva to, čo jej chýba, takže jednoduchá téma môže neskôr rásť.
- **Ručne.** Skopírujte si jednu z existujúcich tém ako základ (pozrite sa do `/usr/share/omarchy/themes`), potom si ju upravte podľa vlastnej chuti.
- **Pomocou Aether.** Priložená aplikácia Aether vám umožňuje vytvoriť novú tému pomocou príjemného GUI, v ktorom sa môžete hrať s farbami a vyhľadávať pozadia. Spustíte ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Na čo sa vzťahuje colors.toml

Hlavný súbor, ktorý musíte upravovať, je `colors.toml`. Definuje súbor farieb, ktorý sa používa na generovanie konfigurácií pre:

- Celý shell Omarchy (horná lišta, ponuka, oznámenia, OSD a uzamykacia obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ostatné prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko nástrojov AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte `mode = "light"` na začiatku svojho `colors.toml`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj to, keď do koreňa vašej témy vložíte prázdny súbor s názvom `light.mode`.)

### Obrazovky zavádzania a prihlásenia

Obrazovka, ktorá pri zavádzaní systému žiada heslo k disku, a prihlasovacia obrazovka vykresľujú logo Omarchy vo farbe `accent` vašej témy na jej `background`, pričom pole pre heslo je v jej `foreground` a nesprávne heslo je vo `red`. Nemusíte pre ne dodávať nič navyše, ale téma môže: `splash/unlock.png` nahradí logo a `splash/shutdown.png` ikonu obrazovky vypnutia. Malé obrázky s veľkosťou až 320 na 200 pixelov sa považujú za pixel art a zväčšujú sa v celých krokoch; väčšie obrázky sa vykresľujú plynule v plnom rozlíšení (až 1920 na 1200 pre odomknutie a 960 na 540 pre vypnutie). Ak chcete, aby sa niektorý pohyboval, pridajte vedľa neho jeho ďalšie snímky ako `unlock-2.png`, `unlock-3.png` atď. (alebo `shutdown-2.png`), až 16 snímok rovnakej veľkosti: obrázok odomknutia sa prehráva počas odomykania disku a obrázok vypnutia dovtedy, kým sa počítač nevypne. `unlock.png` alebo `preview-unlock.png` vedľa `colors.toml` sa nepoužíva. Na počítačoch Mac s Apple Silicon si obrazovka hesla k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Zvuk pri spustení

Téma vás môže pri prihlásení privítať zvukom. Pridajte `startup.mp3`, `startup.ogg` alebo `startup.wav` s dĺžkou približne dvoch sekúnd do koreňa vašej témy; všetko po dvoch a pol sekundách sa odreže. Zvuky pri spustení sú vypnuté, kým ich nezapnete v časti _Appearance > Sounds > Startup_, kde sa zároveň prehrá zvuk aktuálnej témy, aby ste si ho mohli vypočuť. Ak si ho chcete vypočuť znova, spustite `omarchy theme startup sound play`.

### Ikony, kurzory, šetrič obrazovky a písma

Téma môže ísť nad rámec farieb a priniesť si vlastné z každého z týchto prvkov. Zobrazujú sa, keď je vaša téma zapnutá, a to, čo si ľudia vybrali sami, sa vráti s ďalšou témou:

- `icons/` obsahuje ikony aplikácií, rozložené ako [súprava ikon](39-themes.md). Ak chcete použiť súpravu, ktorú už Omarchy má, namiesto toho ju pomenujte v `theme.toml`: `name = "Cutout"` pod `[icons]`. Ak máte oboje, vaše ikony idú nad túto súpravu.
- `cursors/` obsahuje kurzory myši, rozložené ako súprava kurzorov.
- `screensaver/` obsahuje súbor `screensaver.mp4`, ktorý sa prehráva v slučke, alebo shader `screensaver.frag`, ktorý vykresľuje grafická karta.
- `fonts/` obsahuje písma pre lištu, ponuky a oznámenia. `family`, názov písma, a `file`, jeho súbor v priečinku, vyberajú jedno: pod `[font]` v `shell.toml` pre tému s `colors.toml`, alebo pod `[shell.font]` pre tému s `theme.toml`, ktorý obsahuje celú tému a nahrádza `colors.toml`. V termináli zostáva písmo, ktoré si ľudia vybrali, pokiaľ `theme.toml` nemá `font` pod `[terminal]`.

### Nastavovanie vzhľadu aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy sami naučiť, ako jej nastavovať vzhľad, pomocou šablóny. Vložte súbor do `~/.config/omarchy/themed/` pomenovaný podľa konfigurácie, ktorú generuje, plus prípona `.tpl`, a zapíšte konfiguráciu s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyškom palety ako zástupnými symbolmi. Pri každom prepnutí tém sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku je na skopírovanie plne okomentovaný súbor `alacritty.toml.tpl.sample`. Uvádza každú premennú, ktorú môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže to môžete použiť aj na prepísanie spôsobu, akým sa nastavuje vzhľad vstavanej aplikácie.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Potom si ju ľudia môžu nainštalovať pomocou _Appearance > Theme > Install_ v ponuke Omarchy (`Super + Space`) s danou URL.

Pomenujte repozitár `omarchy-[themename]-theme` a téma sa po inštalácii v ponuke výberu tém správne zobrazí len ako `[themename]`. Toto `[themename]` sa stane názvom priečinka témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Čokoľvek iné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` a `omarchy-c++-theme` sa všetky nainštalujú bez problémov.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) zaslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Inštalácia cudzej témy má zmeniť vzhľad vašej pracovnej plochy, nikdy nie to, čo spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú si napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko z nej.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si zachováva všetko, čo sa týka farieb, a stráca hŕstku súborov, ktoré by na vašom počítači spustili kód.

Čo sa z nainštalovanej témy zahadzuje a prečo:

| Súbor | Prečo sa zahadzuje |
| --- | --- |
| Ľubovoľný súbor `.lua` | `hyprland.lua` témy je Lua, ktorú váš kompozitor spustí pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu pomenúva program, ktorý váš terminál spúšťa |
| `vscode.json` | Pomenúva rozšírenie VSCode, ktoré sa má nainštalovať |

Pokiaľ téma nemá `theme.toml`, všetko ostatné stále funguje presne tak, ako to autor témy napísal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia, ukážky a všetky ikony, kurzory, šetrič obrazovky a písma zostávajú zachované. Iba to, čo bolo zahodené, sa na vašom počítači znova vygeneruje z `colors.toml`. Ak teda distribuujete tému, nestavajte ju na týchto súboroch. Namiesto toho vložte rovnaký vzhľad do `theme.toml` a bude fungovať každému, kto si ju nainštaluje.

Omarchy rozlišuje tieto dva druhy podľa toho, či má téma vnútri vlastný git repozitár, čo je to, čo `omarchy theme install` zanechá, keď ju naklonuje.

## Jeden súbor pre celú tému

`theme.toml` môže obsahovať všetko: farby, priehľadnosť terminálov, rozloženie okien, medzery, rohy, tiene, animácie, záhlavia okien a rámy obrázkov, lištu, ponuku a panely, kurzory myši a logo v časti About. Môže tiež usporiadať lištu, dock a ikony na pracovnej ploche a vaše usporiadanie sa vráti, keď prejdete na inú tému. Potom vedľa neho sedia iba obrázky a staršie súbory sa ignorujú. Môže obsahovať aj svetlú a tmavú verziu témy:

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
