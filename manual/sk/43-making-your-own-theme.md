# Vytvorenie vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor farieb, `colors.toml`, ktorý Omarchy premení na zodpovedajúce konfigurácie pre každú aplikáciu, ktorej vzhľad upravuje. Pokiaľ je vaša téma v tomto priečinku, je zahrnutá v ponuke výberu tém.

Existujú tri spôsoby, ako si jednu vytvoriť:

- **S agentom.** Vyberte _Vibe Studios > Theme_ v paneli agentov, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio nakreslí tému ako pracovnú plochu, zatiaľ čo na nej váš agent pracuje. Kliknite na pracovnú plochu, ak chcete vidieť ponuku a panely, a znova, ak chcete vidieť iba tapetu, sami zmeňte ľubovoľnú farbu alebo tapetu a stlačte _Použiť tému_, keď sa vám bude páčiť. Začiarknite _Úplná téma_, ak chcete získať tému so všetkým, čo téma môže obsahovať: svetlý a tmavý režim, rohy okien, medzery a okraje, animácie, priehľadné terminály, ponuky, kurzory a logá. _V tejto téme_ ukazuje, čo téma má, a pridáva to, čo jej chýba, takže jednoduchá téma môže neskôr narásť.
- **Ručne.** Skopírujte jednu z existujúcich tém ako základ (pozrite sa do `/usr/share/omarchy/themes`) a potom ju upravujte podľa svojho vkusu.
- **S aplikáciou Aether.** Priložená aplikácia Aether vám umožňuje vytvoriť novú tému pomocou pôvabného GUI, v ktorom sa môžete hrať s farbami a vyhľadávať pozadia. Spustite ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čo ovplyvňuje colors.toml

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Definuje súpravu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celé prostredie Omarchy (horná lišta, ponuka, oznámenia, OSD a uzamknutá obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko nástrojov AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte na začiatku svojho súboru `colors.toml` hodnotu `mode = "light"`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj to, ak do koreňového priečinka svojej témy vložíte prázdny súbor s názvom `light.mode`.)

### Obrazovky zavádzania a prihlásenia

Obrazovka, ktorá pri zavádzaní žiada heslo k disku, a prihlasovacia obrazovka kreslia logo Omarchy vo farbe `accent` vašej témy na jej pozadí `background`, pričom pole pre heslo je vo farbe `foreground` a farba `red` označuje nesprávne heslo. Nemusíte pre ne dodávať nič navyše, ale téma môže: súbor `splash/unlock.png` nahradí logo a súbor `splash/shutdown.png` ikonu obrazovky vypnutia. Nakreslite ich ako pixel art s veľkosťou najviac 320 na 200 pixelov a 16 farieb. Väčšie sa zmenšia na túto veľkosť. Súbor `unlock.png` alebo `preview-unlock.png` vedľa súboru `colors.toml` sa nepoužíva. Na počítačoch Mac s Apple Silicon si obrazovka hesla k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Zvuk pri spustení

Téma vás môže pri prihlásení privítať zvukom. Pridajte do koreňového priečinka svojej témy súbor `startup.mp3`, `startup.ogg` alebo `startup.wav` s dĺžkou približne dve sekundy; všetko po dvoch a pol sekundách sa odreže. Zvuky pri spustení sú vypnuté, kým ich nezapnete v časti _Vzhľad > Zvuky > Pri spustení_, ktorá zároveň prehrá zvuk aktuálnej témy, aby ste si ho mohli vypočuť. Ak si ho chcete vypočuť znova, spustite `omarchy theme startup sound play`.

### Ikony, kurzory, šetrič obrazovky a písma

Téma môže ísť nad rámec farieb a priniesť si vlastné položky z každého z nich. Zobrazia sa, keď je vaša téma zapnutá, a to, čo si ľudia vybrali sami, sa vráti s ďalšou témou:

- `icons/` obsahuje ikony aplikácií, usporiadané ako [súprava ikon](39-themes.md).
- `cursors/` obsahuje kurzory myši, usporiadané ako súprava kurzorov.
- `screensaver/` obsahuje súbor `screensaver.mp4`, ktorý sa prehráva v slučke, alebo shader `screensaver.frag`, ktorý má kresliť grafická karta.
- `fonts/` obsahuje písma pre lištu, ponuky a oznámenia. `family`, názov písma, a `file`, jeho súbor v priečinku, vyberajú jedno písmo: v časti `[font]` v súbore `shell.toml` pre tému so súborom `colors.toml` alebo v časti `[shell.font]` pre tému so súborom `theme.toml`, ktorý obsahuje celú tému a nahrádza súbor `colors.toml`. Terminál si zachová písmo, ktoré si ľudia vybrali.

### Úprava vzhľadu aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy naučiť upravovať jej vzhľad sami pomocou šablóny. Vložte súbor do priečinka `~/.config/omarchy/themed/` pomenovaný podľa konfigurácie, ktorú generuje, plus príponu `.tpl`, a napíšte konfiguráciu so zástupnými symbolmi `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a so zvyškom palety. Pri každom prepnutí tém sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku nájdete plne okomentovaný súbor `alacritty.toml.tpl.sample`, z ktorého môžete vychádzať pri kopírovaní. Uvádza každú premennú, ktorú môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez znaku `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže to môžete použiť aj na prepísanie spôsobu, akým sa upravuje vzhľad vstavanej aplikácie.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Potom si ju ľudia môžu nainštalovať pomocou položky _Vzhľad > Téma > Inštalovať_ v ponuke Omarchy (`Super + Space`) s danou URL.

Repozitár pomenujte `omarchy-[themename]-theme` a téma sa po inštalácii v ponuke výberu tém správne zobrazí len ako `[themename]`. Tento názov `[themename]` sa stane názvom priečinka témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Čokoľvek iné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` a `omarchy-c++-theme` sa všetky nainštalujú bez problémov.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) odoslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Inštalácia cudzej témy by mala zmeniť vzhľad vašej pracovnej plochy, nikdy nie to, čo sa na nej spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú si napíšete sami** v priečinku `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko z neho.
- **Téma nainštalovaná z cudzieho repozitára** pomocou príkazu `omarchy theme install` si zachová všetko, čo sa týka farieb, a stratí niekoľko súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy vyradí a prečo:

| Súbor | Prečo sa vyradí |
| --- | --- |
| Ľubovoľný súbor `.lua` | Súbor `hyprland.lua` témy je Lua, ktorú váš kompozitor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu pomenúva program, ktorý váš terminál spúšťa |
| `vscode.json` | Pomenúva rozšírenie VSCode, ktoré sa má nainštalovať |

Pokiaľ téma nemá súbor `theme.toml`, všetko ostatné stále funguje presne tak, ako to autor témy napísal: súbory `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia, náhľady a všetky ikony, kurzory, šetrič obrazovky a písma sa zachovajú. Iba to, čo bolo vyradené, sa na vašom počítači znova vygeneruje zo súboru `colors.toml`. Ak teda tému distribuujete, nestavajte ju na týchto súboroch. Rovnaký vzhľad namiesto toho vložte do súboru `theme.toml` a bude fungovať pre každého, kto si ju nainštaluje.

Omarchy tieto dva druhy rozlišuje podľa toho, či má téma vo vnútri svoj vlastný git repozitár, čo je to, čo po sebe zanechá príkaz `omarchy theme install`, keď ho naklonuje.

## Jeden súbor pre celú tému

Súbor `theme.toml` môže obsahovať všetko: farby, priehľadnosť terminálov, rozloženie okien, medzery, rohy, tiene, animácie, titulkové lišty a rámy obrázkov, lištu, ponuku a panely, kurzory myši a logo v časti About. Potom vedľa neho sedia iba obrázky a staršie súbory sa ignorujú. Môže obsahovať aj svetlú a tmavú verziu témy:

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

Prepínajte medzi nimi pomocou príkazov `omarchy theme mode light` a `omarchy theme mode dark`. [Každé nastavenie je uvedené tu](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
