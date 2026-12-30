# Vytvorenie vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor farieb, `colors.toml`, ktorý Omarchy premení na zodpovedajúce konfigurácie pre každú aplikáciu, ktorej vzhľad určuje. Pokiaľ je vaša téma v tomto priečinku, objaví sa v ponuke výberu tém.

Existujú tri spôsoby, ako ju vytvoriť:

- **S agentom.** Vyberte _Vibe Studios > Theme_ v paneli agentov, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio vykresľuje tému ako pracovnú plochu, kým na nej váš agent pracuje. Kliknutím na pracovnú plochu zobrazíte ponuku a panely a ďalším kliknutím iba tapetu, sami zmeňte ľubovoľnú farbu alebo tapetu a keď sa vám bude páčiť, stlačte _Apply theme_. Začiarknite _A full theme_, ak chcete tému so všetkým, čo téma môže obsahovať: svetlý a tmavý režim, rohy okien, medzery a okraje, animácie, priehľadné terminály, ponuky, kurzory a logá. _In this theme_ ukazuje, čo téma má, a pridáva to, čo jej chýba, takže jednoduchá téma môže neskôr rásť.
- **Ručne.** Skopírujte jednu z existujúcich tém ako základ (pozrite si `/usr/share/omarchy/themes`) a potom ju upravte podľa vlastnej chuti.
- **S aplikáciou Aether.** Priložená aplikácia Aether vám umožňuje vytvoriť novú tému pomocou príjemného GUI, v ktorom sa môžete hrať s farbami a vyhľadávať pozadia. Spustíte ju zo siete aplikácií pomocou `Super + Alt + Space`.

### Čo určuje colors.toml

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celý shell systému Omarchy (horný panel, ponuka, oznámenia, OSD a uzamknutá obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko nástrojov AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte `mode = "light"` na začiatku súboru `colors.toml`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj to, ak do koreňového priečinka témy vložíte prázdny súbor s názvom `light.mode`.)

### Obrazovky zavádzania a prihlásenia

Obrazovka, ktorá pri zavádzaní žiada heslo k disku, a prihlasovacia obrazovka kreslia logo Omarchy vo farbe `accent` vašej témy na jej pozadí `background`, pričom pole pre heslo je vo farbe `foreground` a `red` pri nesprávnom hesle. Nemusíte pre ne dodávať nič navyše, ale téma môže: `splash/unlock.png` nahradí logo a `splash/shutdown.png` ikonu obrazovky vypnutia. Malé obrázky do rozmerov 320 na 200 pixelov sa považujú za pixel art a zväčšujú sa v celých krokoch; väčšie obrázky sa vykresľujú plynulo v plnom rozlíšení (až 1920 na 1200 pri odomykaní a 960 na 540 pri vypnutí). Ak chcete, aby sa obrázok hýbal, pridajte vedľa neho ďalšie snímky ako `unlock-2.png`, `unlock-3.png` atď. (alebo `shutdown-2.png`), až 16 snímok rovnakej veľkosti: obrázok odomykania sa prehráva, kým sa disk odomyká, a obrázok vypnutia dovtedy, kým sa počítač nevypne. Súbor `unlock.png` alebo `preview-unlock.png` vedľa `colors.toml` sa nepoužíva. Na počítačoch Mac s Apple Silicon si obrazovka hesla k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Zvuk pri spustení

Téma vás môže pri prihlásení privítať zvukom. Pridajte do koreňového priečinka témy súbor `startup.mp3`, `startup.ogg` alebo `startup.wav` s dĺžkou približne dve sekundy; všetko po dvoch a pol sekundách sa odreže. Zvuky pri spustení sú vypnuté, kým ich nezapnete v časti _Appearance > Sounds > Startup_, kde sa zároveň prehrá zvuk aktuálnej témy, aby ste si ho mohli vypočuť. Ak si ho chcete vypočuť znova, spustite `omarchy theme startup sound play`.

### Ikony, kurzory, šetrič obrazovky a písma

Téma môže ísť nad rámec farieb a priniesť si vlastné verzie každého z nich. Zobrazujú sa, kým je vaša téma aktívna, a to, čo si ľudia vybrali sami, sa vráti s ďalšou témou:

- `icons/` obsahuje ikony aplikácií, usporiadané ako [sada ikon](39-themes.md).
- `cursors/` obsahuje kurzory myši, usporiadané ako sada kurzorov.
- `screensaver/` obsahuje súbor `screensaver.mp4`, ktorý sa prehráva v slučke, alebo shader `screensaver.frag`, ktorý vykresľuje grafická karta.
- `fonts/` obsahuje písma pre panel, ponuky a oznámenia. `family`, názov písma, a `file`, jeho súbor v priečinku, vyberajú jedno písmo: v časti `[font]` v súbore `shell.toml` pri téme so súborom `colors.toml` alebo v časti `[shell.font]` pri téme so súborom `theme.toml`, ktorý obsahuje celú tému a nahrádza `colors.toml`. Terminál si zachová písmo, ktoré si ľudia vybrali, pokiaľ `theme.toml` neobsahuje `font` v časti `[terminal]`.

### Nastavenie vzhľadu aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy sami naučiť určovať jej vzhľad pomocou šablóny. Vložte do priečinka `~/.config/omarchy/themed/` súbor pomenovaný podľa konfigurácie, ktorú generuje, s príponou `.tpl` a napíšte konfiguráciu pomocou zástupných symbolov `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyšku palety. Pri každej zmene témy sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku sa nachádza plne komentovaný súbor `alacritty.toml.tpl.sample`, z ktorého môžete vychádzať. Uvádza všetky premenné, ktoré môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže ich môžete použiť aj na prepísanie spôsobu, akým sa určuje vzhľad vstavanej aplikácie.

### Šírenie vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný server git, napríklad GitHub. Ľudia si ju potom môžu nainštalovať pomocou položky _Appearance > Theme > Install_ v ponuke Omarchy (`Super + Space`) s danou adresou URL.

Repozitár pomenujte `omarchy-[themename]-theme` a téma sa po inštalácii v ponuke výberu tém správne zobrazí len ako `[themename]`. Z tohto `[themename]` sa stane názov priečinka témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Všetko ostatné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` aj `omarchy-c++-theme` sa nainštalujú bez problémov.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) tak, že pošlete pull request do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Inštalácia cudzej témy by mala zmeniť vzhľad vašej pracovnej plochy, nikdy nie to, čo spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú si napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si zachová všetko, čo sa týka farieb, a stratí hŕstku súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy odstráni a prečo:

| Súbor | Prečo sa odstráni |
| --- | --- |
| Ľubovoľný súbor `.lua` | Súbor `hyprland.lua` témy je Lua, ktorú váš kompozitor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu pomenúva program, ktorý váš terminál spúšťa |
| `vscode.json` | Pomenúva rozšírenie VSCode, ktoré sa má nainštalovať |

Pokiaľ téma nemá `theme.toml`, všetko ostatné naďalej funguje presne tak, ako to autor témy napísal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia, ukážky a všetky ikony, kurzory, šetrič obrazovky a písma zostávajú zachované. Iba to, čo sa odstránilo, sa na vašom počítači znova vygeneruje zo súboru `colors.toml`. Ak teda tému šírite, nestavajte ju na týchto súboroch. Rovnaký vzhľad namiesto toho vložte do súboru `theme.toml` a bude fungovať pre každého, kto si ju nainštaluje.

Omarchy tieto dva druhy rozlišuje podľa toho, či má téma vo vnútri vlastný repozitár git, čo je to, čo `omarchy theme install` zanechá po klonovaní.

## Jeden súbor pre celú tému

Súbor `theme.toml` môže obsahovať všetko: farby, priehľadnosť terminálov, rozloženie okien, medzery, rohy, tiene, animácie, titulkové pruhy a rámy obrázkov, panel, ponuku a panely, kurzory myši a logo v časti About. Môže tiež usporiadať panel, dok a ikony na pracovnej ploche a vaše usporiadanie sa vráti, keď prepnete na inú tému. Potom vedľa neho sedia iba obrázky a staršie súbory sa ignorujú. Môže obsahovať aj svetlú a tmavú verziu témy:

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

Medzi nimi prepínajte pomocou `omarchy theme mode light` a `omarchy theme mode dark`. [Každé nastavenie je uvedené tu](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
