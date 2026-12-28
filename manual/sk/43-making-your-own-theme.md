# Vytvorenie vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor farieb, `colors.toml`, ktorý Omarchy premení na zodpovedajúce konfigurácie pre každú aplikáciu, ktorej vzhľad upravuje. Pokiaľ je vaša téma vnútri tohto priečinka, je zaradená do ponuky výberu tém.

Existujú tri spôsoby, ako jednu vytvoriť:

- **S agentom.** Vyberte _Vibe Studios > Téma_ v paneli agentov, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio vykreslí tému ako pracovnú plochu, zatiaľ čo na nej váš agent pracuje. Kliknite na pracovnú plochu, aby ste videli ponuku a panely, a znova, aby ste videli iba tapetu, zmeňte si sami akúkoľvek farbu alebo tapetu a stlačte _Použiť tému_, keď sa vám bude páčiť. Začiarknite _Úplná téma_, aby ste dostali tému so všetkým, čo téma môže obsahovať: svetlý a tmavý režim, rohy okien, medzery a okraje, animácie, priehľadné terminály, ponuky, kurzory a logá. _V tejto téme_ ukazuje, čo téma má, a pridáva to, čo jej chýba, takže jednoduchá téma môže neskôr rásť.
- **Ručne.** Skopírujte jednu z existujúcich tém ako základ (hľadajte v `/usr/share/omarchy/themes`) a potom si ju dolaďte podľa svojho vkusu.
- **S Aether.** Priložená aplikácia Aether vám umožňuje vytvoriť novú tému pomocou príjemného GUI, v ktorom sa môžete hrať s farbami a vyhľadávať pozadia. Spustite ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čo upravuje `colors.toml`

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celé prostredie Omarchy (horný panel, ponuka, oznámenia, OSD a uzamykacia obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko nástrojov AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte `mode = "light"` na začiatku svojho súboru `colors.toml`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj vloženie prázdneho súboru s názvom `light.mode` do koreňa vašej témy.)

### Obrazovky zavádzania a prihlásenia

Obrazovka, ktorá pri zavádzaní žiada heslo k disku, a prihlasovacia obrazovka kreslia logo Omarchy vo farbe `accent` vašej témy na jej `background`, s poľom pre heslo vo farbe `foreground` a s farbou `red` pre nesprávne heslo. Pre ne nemusíte dodávať nič navyše, ale téma môže: súbor `splash/unlock.png` nahradí logo a súbor `splash/shutdown.png` nahradí ikonu obrazovky vypnutia. Nakreslite ich ako pixel art s rozmermi maximálne 320 na 200 pixelov a 16 farieb. Väčšie obrázky sa zmenšia na túto veľkosť. Súbor `unlock.png` alebo `preview-unlock.png` vedľa `colors.toml` sa nepoužíva. Na počítačoch Mac s Apple Silicon si obrazovka hesla k disku zachová predvolený vzhľad Omarchy bez ohľadu na tému.

### Zvuk pri spustení

Téma vás môže pri prihlásení privítať zvukom. Pridajte súbor `startup.mp3`, `startup.ogg` alebo `startup.wav` s dĺžkou približne dve sekundy do koreňa svojej témy; čokoľvek po dvoch a pol sekundách sa odreže. Zvuky pri spustení sú vypnuté, kým ich nezapnete v časti _Vzhľad > Zvuky > Pri spustení_, kde sa zároveň prehrá zvuk aktuálnej témy, aby ste si ho mohli vypočuť. Ak si ho chcete vypočuť znova, spustite `omarchy theme startup sound play`.

### Ikony, kurzory, šetrič obrazovky a písma

Téma môže ísť nad rámec farieb a priniesť si vlastné položky z každého z nich. Zobrazia sa, keď je vaša téma aktívna, a to, čo si ľudia vybrali sami, sa vráti s ďalšou témou:

- `icons/` obsahuje ikony aplikácií, usporiadané ako [sada ikon](39-themes.md).
- `cursors/` obsahuje kurzory myši, usporiadané ako sada kurzorov.
- `screensaver/` obsahuje súbor `screensaver.mp4`, ktorý sa prehráva v slučke, alebo shader `screensaver.frag`, ktorý má vykresliť grafická karta.
- `fonts/` obsahuje písma pre panel, ponuky a oznámenia. `family`, názov písma, a `file`, jeho súbor v priečinku, vyberajú jedno: pod `[font]` v súbore `shell.toml` pre tému so súborom `colors.toml` alebo pod `[shell.font]` pre tému so súborom `theme.toml`, ktorý obsahuje celú tému a nahrádza `colors.toml`. Terminál si zachová písmo, ktoré si ľudia vybrali, pokiaľ `theme.toml` nemá `font` pod `[terminal]`.

### Úprava vzhľadu aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy sami naučiť upravovať jej vzhľad pomocou šablóny. Vložte súbor do `~/.config/omarchy/themed/` pomenovaný podľa konfigurácie, ktorú generuje, plus prípona `.tpl`, a napíšte konfiguráciu s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a so zvyškom palety ako zástupnými symbolmi. Pri každom prepnutí tém sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku je plne okomentovaný súbor `alacritty.toml.tpl.sample`, z ktorého môžete kopírovať. Uvádza každú premennú, ktorú môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez znaku `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže ich môžete použiť aj na prepísanie spôsobu, akým sa upravuje vzhľad vstavanej aplikácie.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Potom si ju ľudia môžu nainštalovať pomocou položky _Vzhľad > Téma > Inštalovať_ v ponuke Omarchy (`Super + Space`) s danou URL.

Pomenujte repozitár `omarchy-[themename]-theme` a téma sa po inštalácii v ponuke výberu tém správne zobrazí len ako `[themename]`. Toto `[themename]` sa stane názvom priečinka témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Čokoľvek iné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` a `omarchy-c++-theme` sa všetky nainštalujú bez problémov.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) odoslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Inštalácia cudzej témy by mala zmeniť vzhľad vašej pracovnej plochy, nikdy nie to, čo spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú si napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko z nej.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si ponechá všetko, čo je farba, a stratí hŕstku súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy vyradí a prečo:

| Súbor | Prečo sa vyradí |
| --- | --- |
| Akýkoľvek súbor `.lua` | Súbor `hyprland.lua` témy je Lua, ktorú váš kompozitor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu pomenúva program, ktorý váš terminál spúšťa |
| `vscode.json` | Pomenúva rozšírenie VSCode, ktoré sa má nainštalovať |

Pokiaľ téma nemá `theme.toml`, všetko ostatné stále funguje presne tak, ako to autor témy napísal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia, náhľady a akékoľvek ikony, kurzory, šetrič obrazovky a písma sa zachovajú. Iba to, čo bolo vyradené, sa na vašom počítači znova vygeneruje z `colors.toml`. Ak teda distribuujete tému, nestavajte ju na týchto súboroch. Rovnaký vzhľad namiesto toho vložte do súboru `theme.toml` a bude fungovať pre každého, kto si ju nainštaluje.

Omarchy rozlišuje tieto dva druhy podľa toho, či má téma vo vnútri vlastný git repozitár, čo je to, čo po sebe zanechá `omarchy theme install`, keď klonuje.

## Jeden súbor pre celú tému

Súbor `theme.toml` môže obsahovať všetko: farby, priehľadnosť terminálov, rozloženie okien, medzery, rohy, tiene, animácie, titulkové lišty a rámy obrázkov, panel, ponuku a panely, kurzory myši a logo v časti About. Môže tiež usporiadať panel, dock a ikony na pracovnej ploche a vaše usporiadanie sa vráti, keď prepnete na inú tému. Potom vedľa neho sedia iba obrázky a staršie súbory sa ignorujú. Môže obsahovať aj svetlú a tmavú verziu témy:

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
