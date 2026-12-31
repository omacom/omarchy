# Vytvorenie vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor farieb, `colors.toml`, ktorý Omarchy premení na zodpovedajúce konfigurácie pre každú aplikáciu, ktorú tematizuje. Pokiaľ je vaša téma vnútri tohto priečinka, je zahrnutá v menu výberu témy.

Existujú tri spôsoby, ako jednu vytvoriť:

- **S agentom.** Vyberte _Vibe Studios > Theme_ v paneli agentov, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio vykresľuje tému ako pracovnú plochu, zatiaľ čo na nej pracuje váš agent. Prepínajte ju medzi oknami, menu a panelmi a iba tapetou, sami zmeňte akúkoľvek farbu alebo tapetu a stlačte _Apply theme_, keď sa vám páči. Vyberte _Full theme_, ak chcete získať jednu so všetkým, čo téma môže obsahovať: svetlý a tmavý režim, rohy okien, medzery a okraje, animácie, priehľadné terminály, menu, kurzory a logá. _Add to this theme_ pridáva to, čo téme chýba, takže jednoduchá téma môže neskôr rásť.
- **Ručne.** Skopírujte jednu z existujúcich tém ako základ (pozrite sa do `/usr/share/omarchy/themes`), potom ju upravte podľa svojho vkusu.
- **S Aether.** Zahrnutá aplikácia Aether vám umožňuje vytvoriť novú tému pomocou pôvabného GUI na hranie sa s farbami a vyhľadávanie pozadí. Spustite ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čo tematizuje colors.toml

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Definuje súbor farieb, ktorý sa používa na generovanie konfigurácií pre:

- Celý shell Omarchy (horný panel, menu, notifikácie, OSD a uzamknutú obrazovku) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko nástrojov AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte `mode = "light"` na začiatku svojho `colors.toml`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj vloženie prázdneho súboru s názvom `light.mode` do koreňa vašej témy.)

### Obrazovky spúšťania a prihlásenia

Obrazovka, ktorá pri spúšťaní žiada heslo k disku, a prihlasovacia obrazovka kreslia logo Omarchy vo farbe `accent` vašej témy na jej `background`, s poľom na heslo vo farbe `foreground` a `red` pre nesprávne heslo. Nemusíte pre ne dodávať nič navyše, ale téma môže: `splash/unlock.png` nahradí logo a `splash/shutdown.png` ikonu obrazovky vypnutia. Malé obrázky do 320 na 200 pixelov sa považujú za pixel art a zväčšujú sa v celých krokoch; väčšie obrázky sa vykresľujú plynulo v plnom rozlíšení (do 1920 na 1200 pre odomknutie a 960 na 540 pre vypnutie). Ak chcete, aby sa jeden hýbal, pridajte vedľa neho jeho ďalšie snímky ako `unlock-2.png`, `unlock-3.png` atď. (alebo `shutdown-2.png`), až 16 rovnakej veľkosti: obrázok odomknutia sa prehráva, kým sa disk odomyká, a obrázok vypnutia, kým sa počítač nevypne. Súbor `unlock.png` alebo `preview-unlock.png` vedľa `colors.toml` sa nepoužíva. Na počítačoch Mac s Apple Silicon si obrazovka hesla k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Zvuk pri spustení

Téma vás môže pri prihlásení privítať zvukom. Pridajte `startup.mp3`, `startup.ogg` alebo `startup.wav` v dĺžke približne dvoch sekúnd do koreňa svojej témy; čokoľvek po dvoch a pol sekundách sa odreže. Zvuky pri spustení sú vypnuté, kým ich nezapnete v časti _Appearance > Sounds > Startup_, kde sa zároveň prehrá zvuk aktuálnej témy, aby ste si ho mohli vypočuť. Ak si ho chcete vypočuť znova, spustite `omarchy theme startup sound play`.

### Ikony, kurzory, šetrič obrazovky a písma

Téma môže ísť nad rámec farieb a priniesť si vlastné z každé z týchto vecí. Zobrazujú sa, keď je vaša téma zapnutá, a to, čo si ľudia vybrali sami, sa vráti s ďalšou témou:

- `icons/` obsahuje ikony aplikácií, rozložené ako [súbor ikon](39-themes.md). Ak chcete použiť súbor, ktorý Omarchy už má, pomenujte ho namiesto toho v `theme.toml`: `name = "Cutout"` pod `[icons]`. S oboma idú vaše ikony cez tento súbor.
- `cursors/` obsahuje kurzory myši, rozložené ako súbor kurzorov.
- `screensaver/` obsahuje `screensaver.mp4`, ktorý sa prehráva v slučke, alebo shader `screensaver.frag`, ktorý má kresliť grafická karta.
- `fonts/` obsahuje písma pre panel, menu a notifikácie. `family`, názov písma, a `file`, jeho súbor v priečinku, vyberajú jedno: pod `[font]` v `shell.toml` pre tému s `colors.toml` alebo pod `[shell.font]` pre tému s `theme.toml`, ktorý obsahuje celú tému a nahrádza `colors.toml`. Terminál si zachováva písmo, ktoré si ľudia vybrali, pokiaľ `theme.toml` nemá `font` pod `[terminal]`.

### Tematizácia aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy naučiť tematizovať ju sami pomocou šablóny. Vložte súbor do `~/.config/omarchy/themed/` pomenovaný podľa konfigurácie, ktorú generuje, plus príponu `.tpl`, a napíšte konfiguráciu s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyškom palety ako zástupnými symbolmi. Pri každom prepnutí témy sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku je plne okomentovaný súbor `alacritty.toml.tpl.sample`, z ktorého môžete kopírovať. Uvádza každú premennú, ktorú môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže to môžete použiť aj na prepísanie spôsobu, akým sa tematizuje vstavaná aplikácia.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Potom si ju ľudia môžu nainštalovať pomocou _Appearance > Theme > Install_ v menu Omarchy (`Super + Space`) s danou URL.

Pomenujte repozitár `omarchy-[themename]-theme` a téma sa po inštalácii v menu výberu témy správne zobrazí len ako `[themename]`. Toto `[themename]` sa stane názvom priečinka témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Čokoľvek iné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` aj `omarchy-c++-theme` sa nainštalujú bez problémov.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) odoslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Inštalácia cudzej témy má zmeniť vzhľad vašej pracovnej plochy, nikdy to, čo spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú si napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek, čo chcete. Je to váš počítač a váš súbor a Omarchy to všetko použije.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si zachová všetko, čo je farbou, a stratí tú hŕstku súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy vyhodí a prečo:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Pokiaľ téma nemá `theme.toml`, všetko ostatné stále funguje presne tak, ako to autor témy napísal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia, náhľady a všetky ikony, kurzory, šetrič obrazovky a písma zostávajú zachované. Iba to, čo bolo vyhodené, sa na vašom počítači znova vygeneruje z `colors.toml`. Takže ak distribuujete tému, nebudujte ju okolo týchto súborov. Namiesto toho vložte rovnaký vzhľad do `theme.toml` a bude fungovať pre každého, kto si ju nainštaluje.

Omarchy rozlišuje tieto dva druhy podľa toho, či má téma vnútri svoj vlastný git repozitár, čo je to, čo `omarchy theme install` zanechá po klonovaní.

## Jeden súbor pre celú tému

Súbor `theme.toml` môže obsahovať všetko: farby, mieru priehľadnosti terminálov, rozloženie okien, medzery, rohy, tiene, animácie, titulné pruhy a rámy obrázkov, panel, menu a panely, kurzory myši a logo v časti About. Môže tiež usporiadať panel, dock a ikony na pracovnej ploche a vaše sa vrátia, keď prepnete na inú tému. Potom vedľa neho sedia iba obrázky a staršie súbory sa ignorujú. Môže obsahovať aj svetlú a tmavú verziu témy:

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
