# Vytvorenie vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor s farbami, `colors.toml`, ktorý Omarchy premení na zodpovedajúce konfigurácie pre každú aplikáciu, ktorej určuje tému. Pokiaľ je vaša téma v tomto priečinku, je zahrnutá v menu na výber témy.

Sú tri spôsoby, ako ju vytvoriť:

- **S agentom.** Vyberte _Vibe Studios > Theme_ v paneli agentov, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio vykreslí tému ako plochu, zatiaľ čo na nej váš agent pracuje. Kliknite na plochu, aby ste videli menu a panely, a znovu, aby ste videli iba tapetu, sami zmeňte ľubovoľnú farbu alebo tapetu a stlačte _Apply theme_, keď sa vám bude páčiť. Začiarknite _A full theme_, aby ste získali tému so všetkým, čo téma môže obsahovať: svetlý a tmavý režim, rohy okien, medzery a okraje, animácie, priehľadné terminály, menu, kurzory a logá. _In this theme_ ukazuje, čo téma má, a pridáva, čo jej chýba, takže jednoduchá téma môže neskôr rásť.
- **Ručne.** Skopírujte jednu z existujúcich tém ako základ (pozrite sa do `/usr/share/omarchy/themes`) a potom ju upravte podľa svojho vkusu.
- **S aplikáciou Aether.** Priložená aplikácia Aether vám umožní vytvoriť novú tému pomocou pôvabného GUI, v ktorom sa môžete hrať s farbami a vyhľadávať pozadia. Spustite ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Na čo sa vzťahuje colors.toml

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celé prostredie Omarchy (horná lišta, menu, notifikácie, OSD a zamknutá obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko nástrojov AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte `mode = "light"` na začiatku svojho `colors.toml`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj to, keď do koreňa svojej témy vložíte prázdny súbor s názvom `light.mode`.)

### Obrazovky pri spustení a prihlásení

Obrazovka, ktorá pri spustení žiada heslo k disku, a prihlasovacia obrazovka vykresľujú logo Omarchy vo farbe `accent` vašej témy na jej `background`, s poľom na heslo vo farbe `foreground` a `red` pri nesprávnom hesle. Netreba pre ne dodávať nič navyše a súbory `unlock.png` ani `preview-unlock.png` témy sa nepoužívajú. Na počítačoch Mac s Apple Silicon si obrazovka s heslom k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Zvuk pri spustení

Téma vás môže pri prihlásení privítať zvukom. Pridajte do koreňa svojej témy `startup.mp3`, `startup.ogg` alebo `startup.wav` s dĺžkou približne dve sekundy; všetko po dvoch a pol sekundách sa odreže. Zvuky pri spustení sú vypnuté, kým ich nezapnete v _Appearance > Sounds > Startup_, kde sa tiež prehrá zvuk aktuálnej témy, aby ste si ho mohli vypočuť. Ak si ho chcete vypočuť znova, spustite `omarchy theme startup sound play`.

### Ikony, kurzory, šetrič obrazovky a písma

Téma môže ísť nad rámec farieb a priniesť si vlastné položky z každého druhu. Zobrazujú sa, kým je vaša téma zapnutá, a to, čo si ľudia vybrali sami, sa vráti s ďalšou témou:

- `icons/` obsahuje ikony aplikácií, usporiadané ako [sada ikon](39-themes.md).
- `cursors/` obsahuje kurzory myši, usporiadané ako sada kurzorov.
- `screensaver/` obsahuje `screensaver.mp4`, ktorý sa prehráva v slučke, alebo shader `screensaver.frag`, ktorý vykreslí grafická karta.
- `fonts/` obsahuje písma pre lištu, menu a notifikácie. `family`, názov písma, a `file`, jeho súbor v priečinku, vyberajú jedno písmo: v časti `[font]` v `shell.toml` pri téme s `colors.toml`, alebo v časti `[shell.font]` pri téme s `theme.toml`, ktorý obsahuje celú tému a nahrádza `colors.toml`. Terminál si ponecháva písmo, ktoré si ľudia vybrali sami.

### Témovanie aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy naučiť určovať jej tému sami pomocou šablóny. Vložte do `~/.config/omarchy/themed/` súbor pomenovaný podľa konfigurácie, ktorú generuje, plus príponu `.tpl`, a napíšte konfiguráciu s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyškom palety ako zástupnými symbolmi. Pri každom prepnutí témy sa súbor znovu vygeneruje s farbami danej témy.

V tomto priečinku je plne okomentovaný súbor `alacritty.toml.tpl.sample`, z ktorého môžete vychádzať. Uvádza každú premennú, ktorú môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže toto môžete použiť aj na prepísanie spôsobu, akým sa určuje téma vstavanej aplikácie.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Potom si ju ľudia môžu nainštalovať pomocou _Appearance > Theme > Install_ v menu Omarchy (`Super + Space`) s danou URL.

Pomenujte repozitár `omarchy-[themename]-theme` a téma sa po inštalácii v menu na výber témy správne zobrazí len ako `[themename]`. Toto `[themename]` sa stane názvom priečinka témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Všetko ostatné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` a `omarchy-c++-theme` sa všetky nainštalujú bez problémov.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) odoslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Inštalácia cudzej témy by mala zmeniť, ako vaša plocha vyzerá, nikdy nie to, čo spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko z nej.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si zachová všetko, čo je farba, a stratí hŕstku súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy vynecháva a prečo:

| Súbor | Prečo sa vynecháva |
| --- | --- |
| Akýkoľvek súbor `.lua` | `hyprland.lua` témy je Lua, ktorú váš kompozitor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu určuje program, ktorý váš terminál spúšťa |
| `vscode.json` | Určuje rozšírenie VSCode, ktoré sa má nainštalovať |

Pokiaľ téma nemá `theme.toml`, všetko ostatné stále funguje presne tak, ako to autor témy napísal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia, náhľady a akékoľvek ikony, kurzory, šetrič obrazovky a písma sa zachovajú. Iba to, čo sa vynechalo, sa na vašom počítači znovu vygeneruje z `colors.toml`. Ak teda distribuujete tému, nebudujte ju na týchto súboroch. Vložte rovnaký vzhľad namiesto toho do `theme.toml` a bude fungovať každému, kto si ju nainštaluje.

Omarchy tieto dva druhy rozlišuje podľa toho, či má téma v sebe vlastný git repozitár, čo je to, čo `omarchy theme install` zanechá pri klonovaní.

## Jeden súbor pre celú tému

`theme.toml` môže obsahovať všetko: farby, mieru priehľadnosti terminálov, rozloženie okien, medzery, rohy, tiene a animácie, lištu, menu a panely, kurzory myši a logo v časti About. Potom vedľa neho sedia iba obrázky a staršie súbory sa ignorujú. Môže obsahovať aj svetlú a tmavú verziu témy:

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
