# Tvorba vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor s farbami, `colors.toml`, z ktorého Omarchy vytvorí zodpovedajúce konfigurácie pre každú aplikáciu, na ktorú aplikuje tému. Pokiaľ je vaša téma v tomto priečinku, objaví sa v menu na výber témy.

Tému môžete vytvoriť tromi spôsobmi:

- **Pomocou agenta.** Vyberte _Vibe Studios > Téma_ v paneli agentov, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio vykreslí tému ako pracovnú plochu, zatiaľ čo na nej váš agent pracuje. Kliknite na pracovnú plochu, aby ste videli menu a panely, a znova kliknite, aby ste videli iba tapetu, sami zmeňte ľubovoľnú farbu alebo tapetu a stlačte _Použiť tému_, keď sa vám bude páčiť. Začiarknite _Úplná téma_, aby ste získali tému so všetkým, čo téma môže obsahovať: svetlý a tmavý režim, rohy okien, medzery a okraje, animácie, priehľadné terminály, menu, kurzory a logá. Položka _V tejto téme_ ukazuje, čo téma obsahuje, a pridáva to, čo jej chýba, takže jednoduchá téma môže neskôr narásť.
- **Ručne.** Skopírujte jednu z existujúcich tém ako základ (pozrite sa do `/usr/share/omarchy/themes`), potom si ju upravte podľa svojej chuti.
- **Pomocou Aether.** Priložená aplikácia Aether vám umožní vytvoriť novú tému pomocou príjemného GUI na hranie sa s farbami a vyhľadávanie pozadí. Spustíte ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čo ovplyvňuje colors.toml

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celý shell Omarchy (horná lišta, menu, oznámenia, OSD a zamykacia obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ostatné prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko AI nástrojov (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte na začiatku svojho súboru `colors.toml` hodnotu `mode = "light"`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Rovnako funguje aj prázdny súbor s názvom `light.mode` v koreni vašej témy.)

### Obrazovky pri štarte a prihlásení

Obrazovka, ktorá pri štarte žiada heslo k disku, a prihlasovacia obrazovka kreslia logo Omarchy vo farbe `accent` vašej témy na jej pozadí `background`, pričom pole pre heslo je vo farbe `foreground` a nesprávne heslo vo farbe `red`. Nemusíte pre ne dodávať nič navyše, ale téma môže: súbor `splash/unlock.png` nahradí logo a súbor `splash/shutdown.png` ikonu na obrazovke vypnutia. Nakreslite ich ako pixel art s veľkosťou najviac 320 na 200 pixelov a 16 farieb. Väčšie sa na túto veľkosť zmenšia. Súbor `unlock.png` alebo `preview-unlock.png` vedľa `colors.toml` sa nepoužíva. Na počítačoch Mac s Apple Silicon si obrazovka s heslom k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Zvuk pri spustení

Téma vás môže pri prihlásení privítať zvukom. Pridajte do koreňa svojej témy súbor `startup.mp3`, `startup.ogg` alebo `startup.wav` s dĺžkou približne dve sekundy; všetko po dvoch a pol sekundách sa odreže. Zvuky pri spustení sú vypnuté, kým ich nezapnete v časti _Vzhľad > Zvuky > Spustenie_, kde sa tiež prehrá zvuk aktuálnej témy, aby ste si ho mohli vypočuť. Ak si ho chcete vypočuť znova, spustite `omarchy theme startup sound play`.

### Ikony, kurzory, šetrič obrazovky a písma

Téma môže ísť nad rámec farieb a priniesť si vlastné položky z každého druhu. Zobrazujú sa, keď je vaša téma aktívna, a to, čo si ľudia vybrali sami, sa vráti s ďalšou témou:

- `icons/` obsahuje ikony aplikácií, usporiadané ako [sada ikon](39-themes.md).
- `cursors/` obsahuje kurzory myši, usporiadané ako sada kurzorov.
- `screensaver/` obsahuje súbor `screensaver.mp4`, ktorý sa prehráva v slučke, alebo shader `screensaver.frag`, ktorý má vykresliť grafická karta.
- `fonts/` obsahuje písma pre lištu, menu a oznámenia. Jedno vyberiete pomocou `family`, názvu písma, a `file`, jeho súboru v priečinku: pod `[font]` v súbore `shell.toml` pri téme so súborom `colors.toml`, alebo pod `[shell.font]` pri téme so súborom `theme.toml`, ktorý obsahuje celú tému a nahrádza `colors.toml`. Terminál si zachová písmo, ktoré si ľudia vybrali sami, pokiaľ `theme.toml` neobsahuje `font` pod `[terminal]`.

### Aplikovanie tém na aplikácie, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy sami naučiť aplikovať na ňu tému pomocou šablóny. Vložte do `~/.config/omarchy/themed/` súbor pomenovaný podľa konfigurácie, ktorú generuje, s príponou `.tpl` a konfiguráciu napíšte s použitím zástupných symbolov `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyšku palety. Pri každom prepnutí témy sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku nájdete na skopírovanie plne okomentovaný súbor `alacritty.toml.tpl.sample`. Uvádza každú premennú, ktorú môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez znaku `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže to môžete použiť aj na prepísanie spôsobu, akým sa aplikuje téma na vstavanú aplikáciu.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Ľudia si ju potom môžu nainštalovať pomocou položky _Vzhľad > Téma > Inštalovať_ v menu Omarchy (`Super + Space`) s použitím tejto URL adresy.

Repozitár pomenujte `omarchy-[themename]-theme` a téma sa po inštalácii v menu na výber témy správne zobrazí len ako `[themename]`. Tento názov `[themename]` sa stane názvom adresára témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Všetko ostatné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` aj `omarchy-c++-theme` sa nainštalujú bez problémov.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) odoslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Inštalácia cudzej témy by mala zmeniť vzhľad vašej pracovnej plochy, nikdy nie to, čo spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú si napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko z neho.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si zachová všetko, čo sa týka farieb, a stratí hŕstku súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy zahadzuje a prečo:

| Súbor | Prečo sa zahadzuje |
| --- | --- |
| Každý súbor `.lua` | Súbor `hyprland.lua` témy je Lua, ktoré váš kompozitor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu určuje program, ktorý váš terminál spúšťa |
| `vscode.json` | Určuje rozšírenie VSCode, ktoré sa má nainštalovať |

Pokiaľ téma nemá súbor `theme.toml`, všetko ostatné stále funguje presne tak, ako to autor témy napísal: súbory `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia, náhľady a všetky ikony, kurzory, šetrič obrazovky a písma sa zachovajú. Iba to, čo bolo zahodené, sa na vašom počítači znova vygeneruje zo súboru `colors.toml`. Ak teda distribuujete tému, nestavajte ju na týchto súboroch. Vložte rovnaký vzhľad namiesto toho do súboru `theme.toml` a bude fungovať každému, kto si ju nainštaluje.

Omarchy rozlišuje tieto dva druhy podľa toho, či má téma vo vnútri vlastný git repozitár, čo je to, čo po sebe zanechá `omarchy theme install`, keď ho naklonuje.

## Jeden súbor pre celú tému

Súbor `theme.toml` môže obsahovať všetko: farby, priehľadnosť terminálov, rozloženie okien, medzery, rohy, tiene, animácie, titulkové lišty a rámčeky obrázkov, lištu, menu a panely, kurzory myši a logo v časti O aplikácii. Potom vedľa neho sedia už len obrázky a staršie súbory sa ignorujú. Môže obsahovať aj svetlú a tmavú verziu témy:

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
