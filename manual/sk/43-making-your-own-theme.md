# Tvorba vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor farieb, `colors.toml`, ktorý Omarchy premení na zodpovedajúce konfigurácie pre každú aplikáciu, ktorú tematizuje. Pokiaľ je vaša téma vnútri tohto priečinka, je zahrnutá v menu výberu témy.

Existujú tri spôsoby, ako jednu vytvoriť:

- **S agentom.** Vyberte _Vibe Studios > Theme_ v paneli agentov, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio kreslí tému ako pracovnú plochu, zatiaľ čo na nej pracuje váš agent. Kliknite na pracovnú plochu, aby ste videli menu a panely, a znova, aby ste videli iba tapetu, zmeňte si sami ľubovoľnú farbu alebo tapetu a stlačte _Apply theme_, keď sa vám páči. Začiarknite _A full theme_, aby ste získali tému so všetkým, čo téma môže obsahovať: svetlé a tmavé prevedenie, rohy okien, medzery a okraje, animácie, priehľadné terminály, menu, kurzory a logá. _In this theme_ ukazuje, čo téma má, a pridáva, čo jej chýba, takže jednoduchá téma môže neskôr narásť.
- **Ručne.** Skopírujte jednu z existujúcich tém ako základ (pozrite sa do `/usr/share/omarchy/themes`), potom ju dolaďte podľa svojho gusta.
- **S Aether.** Priložená aplikácia Aether vám umožňuje vytvoriť novú tému pomocou príjemného GUI, v ktorom sa môžete hrať s farbami a vyhľadávať pozadia. Spustite ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čo tematizuje colors.toml

Hlavný súbor, ktorý musíte doladiť, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celý shell Omarchy (horná lišta, menu, notifikácie, OSD a uzamknutá obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Qt aplikácie, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko AI nástrojov (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte `mode = "light"` na začiatok svojho `colors.toml`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj vloženie prázdneho súboru s názvom `light.mode` do koreňa vašej témy.)

### Obrazovky spustenia a prihlásenia

Obrazovka, ktorá pri spustení žiada heslo k disku, a prihlasovacia obrazovka kreslia logo Omarchy vo farbe `accent` vašej témy na jej `background`, s poľom pre heslo v jej `foreground` a `red` pre nesprávne heslo. Nemusíte pre ne dodávať nič navyše, ale téma môže: `splash/unlock.png` nahradí logo a `splash/shutdown.png` ikonu obrazovky vypnutia. Nakreslite ich ako pixel art s veľkosťou až 320 na 200 pixelov a 16 farieb. Väčšie sa zmenšia na túto veľkosť. `unlock.png` alebo `preview-unlock.png` vedľa `colors.toml` sa nepoužíva. Na počítačoch Apple Silicon Mac si obrazovka hesla k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Zvuk pri spustení

Téma vás môže pri prihlásení privítať zvukom. Pridajte `startup.mp3`, `startup.ogg` alebo `startup.wav` s dĺžkou približne dve sekundy do koreňa svojej témy; čokoľvek po dvoch a pol sekundách sa odreže. Zvuky pri spustení sú vypnuté, kým ich nezapnete v _Appearance > Sounds > Startup_, kde sa zároveň prehrá zvuk aktuálnej témy, aby ste si ho mohli vypočuť. Ak si ho chcete vypočuť znova, spustite `omarchy theme startup sound play`.

### Ikony, kurzory, šetrič obrazovky a písma

Téma môže ísť nad rámec farieb a priniesť si vlastné prevedenie každého z nich. Zobrazujú sa, kým je vaša téma zapnutá, a to, čo si ľudia vybrali sami, sa vráti s tou ďalšou:

- `icons/` obsahuje ikony aplikácií, usporiadané ako [sada ikon](39-themes.md).
- `cursors/` obsahuje kurzory myši, usporiadané ako sada kurzorov.
- `screensaver/` obsahuje `screensaver.mp4`, ktorý sa prehráva v slučke, alebo shader `screensaver.frag`, ktorý má kresliť grafická karta.
- `fonts/` obsahuje písma pre lištu, menu a notifikácie. `family`, názov písma, a `file`, jeho súbor v priečinku, vyberajú jedno: pod `[font]` v `shell.toml` pre tému s `colors.toml` alebo pod `[shell.font]` pre tému s `theme.toml`, ktorý obsahuje celú tému a nahrádza `colors.toml`. Terminál si zachováva písmo, ktoré si ľudia vybrali.

### Tematizovanie aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy naučiť tematizovať ju sami pomocou šablóny. Vložte súbor do `~/.config/omarchy/themed/` pomenovaný podľa konfigurácie, ktorú generuje, plus prípona `.tpl`, a napíšte konfiguráciu s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyškom palety ako zástupnými symbolmi. Pri každom prepnutí tém sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku je plne okomentovaný súbor `alacritty.toml.tpl.sample`, z ktorého môžete kopírovať. Uvádza každú premennú, ktorú môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže to môžete použiť aj na prepísanie spôsobu, akým sa tematizuje vstavaná aplikácia.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Potom si ju ľudia môžu nainštalovať pomocou _Appearance > Theme > Install_ v menu Omarchy (`Super + Space`) s tou URL.

Pomenujte repo `omarchy-[themename]-theme` a téma sa po inštalácii v menu výberu témy správne zobrazí len ako `[themename]`. To `[themename]` sa stane názvom adresára témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Čokoľvek iné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` a `omarchy-c++-theme` sa všetky nainštalujú bez problémov.

Svoju tému môžete pridať na [stránku extra tém](https://omarchy.org/themes/) zaslaním pull requestu do [repa omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Inštalácia cudzej témy má zmeniť, ako vyzerá vaša pracovná plocha, nikdy nie to, čo spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú si napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek, čo chcete. Je to váš počítač a váš súbor a Omarchy použije všetko z nej.
- **Téma nainštalovaná z cudzieho repa** pomocou `omarchy theme install` si zachová všetko, čo je farba, a stratí hŕstku súborov, ktoré by na vašom počítači spustili kód.

Čo sa z nainštalovanej témy zahadzuje a prečo:

| Súbor | Prečo sa zahadzuje |
| --- | --- |
| Ľubovoľný súbor `.lua` | `hyprland.lua` témy je Lua, ktorú váš kompozítor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu pomenúva program, ktorý váš terminál spúšťa |
| `vscode.json` | Pomenúva rozšírenie VSCode, ktoré sa má nainštalovať |

Pokiaľ téma nemá `theme.toml`, všetko ostatné stále funguje presne tak, ako to autor témy napísal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia, náhľady a všetky ikony, kurzory, šetrič obrazovky a písma zostávajú zachované. Len to, čo bolo zahodené, sa na vašom počítači znova vygeneruje z `colors.toml`. Takže ak distribuujete tému, nestavajte ju na týchto súboroch. Vložte rovnaký vzhľad namiesto toho do `theme.toml` a budú fungovať pre každého, kto si ju nainštaluje.

Omarchy rozlišuje tieto dva druhy podľa toho, či má téma vnútri vlastné git repo, čo je to, čo `omarchy theme install` zanecháva, keď klonuje.

## Jeden súbor pre celú tému

`theme.toml` môže obsahovať všetko: farby, priehľadnosť terminálov, rozloženie okien, medzery, rohy, tiene a animácie, lištu, menu a panely, kurzory myši a logo v časti About. Potom vedľa neho sedia už len obrázky a staršie súbory sa ignorujú. Môže obsahovať aj svetlú a tmavú verziu témy:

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
