# Vytvorenie vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor s farbami, `colors.toml`, ktorý Omarchy premení na zodpovedajúce konfigurácie pre každú aplikáciu, ktorej vzhľad upravuje. Pokiaľ je vaša téma v tomto priečinku, objaví sa v ponuke na výber témy.

Existujú tri spôsoby, ako ju vytvoriť:

- **S agentom.** Vyberte _Vibe Studios > Theme_ na paneli agentov, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio vykresľuje tému ako pracovnú plochu, zatiaľ čo na nej váš agent pracuje. Kliknutím na pracovnú plochu zobrazíte pozadie bez okien, sami môžete zmeniť ľubovoľnú farbu alebo pozadie a keď sa vám výsledok páči, stlačte _Apply theme_.
- **Ručne.** Skopírujte jednu z existujúcich tém ako základ (hľadajte v `/usr/share/omarchy/themes`) a potom ju upravte podľa svojho vkusu.
- **Pomocou Aether.** Priložená aplikácia Aether vám umožní vytvoriť novú tému pomocou príjemného GUI, v ktorom si môžete hrať s farbami a vyhľadávať pozadia. Spustite ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čo upravuje `colors.toml`

Hlavným súborom, ktorý musíte upraviť, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celé prostredie Omarchy (horná lišta, ponuka, oznámenia, OSD a uzamykacia obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko nástrojov AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte `mode = "light"` na začiatku svojho `colors.toml`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj vloženie prázdneho súboru s názvom `light.mode` do koreňového priečinka vašej témy.)

### Obrazovky zavádzania a prihlásenia

Obrazovka, ktorá pri zavádzaní systému žiada heslo k disku, a prihlasovacia obrazovka vykresľujú logo Omarchy vo farbe `accent` vašej témy na jej pozadí `background`, pričom pole pre heslo je vo farbe `foreground` a farba `red` sa použije pri nesprávnom hesle. Nemusíte pre ne dodávať nič navyše a súbory témy `unlock.png` ani `preview-unlock.png` sa nepoužívajú. Na počítačoch Mac s Apple Silicon si obrazovka s heslom k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Zvuk pri spustení

Téma vás môže pri prihlásení privítať zvukom. Pridajte do koreňového priečinka svojej témy súbor `startup.mp3`, `startup.ogg` alebo `startup.wav` s dĺžkou približne dve sekundy; všetko po dvoch a pol sekundách sa odreže. Zvuky pri spustení sú vypnuté, kým ich nezapnete v časti _Appearance > Sounds > Startup_, kde sa zároveň prehrá zvuk aktuálnej témy, aby ste si ho mohli vypočuť. Ak si ho chcete vypočuť znova, spustite `omarchy theme startup sound play`.

### Úprava vzhľadu aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy naučiť upravovať jej vzhľad sami pomocou šablóny. Vložte do `~/.config/omarchy/themed/` súbor pomenovaný podľa konfigurácie, ktorú generuje, s príponou `.tpl`, a konfiguráciu napíšte s použitím `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyšku palety ako zástupných symbolov. Pri každom prepnutí témy sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku nájdete plne okomentovaný súbor `alacritty.toml.tpl.sample`, z ktorého môžete vychádzať. Uvádza všetky premenné, ktoré môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez znaku `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže ich môžete použiť aj na prepísanie spôsobu, akým sa upravuje vzhľad vstavanej aplikácie.

### Šírenie vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Ľudia si ju potom môžu nainštalovať pomocou _Appearance > Theme > Install_ v ponuke Omarchy (`Super + Space`) s použitím danej URL.

Pomenujte repozitár `omarchy-[themename]-theme` a téma sa po inštalácii v ponuke na výber témy správne zobrazí len ako `[themename]`. Z tohto `[themename]` sa stane názov priečinka témy, preto preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Čokoľvek iné, napríklad medzera, úvodzovka alebo znak mimo anglickej abecedy, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` aj `omarchy-c++-theme` sa nainštalujú bez problémov.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) odoslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Inštalácia cudzej témy má zmeniť vzhľad vašej pracovnej plochy, nikdy nie to, čo sa na nej spúšťa. Omarchy preto pristupuje k obom druhom tém odlišne:

- **Téma, ktorú si napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si zachová všetko, čo sa týka farieb, a príde o hŕstku súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy odstráni a prečo:

| Súbor | Prečo sa odstraňuje |
| --- | --- |
| Akýkoľvek súbor `.lua` | `hyprland.lua` témy je Lua, ktorú váš kompozitor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu uvádza program, ktorý váš terminál spúšťa |
| `vscode.json` | Uvádza rozšírenie VSCode, ktoré sa má nainštalovať |

Pokiaľ téma nemá `theme.toml`, všetko ostatné stále funguje presne tak, ako to autor témy napísal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia aj náhľady zostávajú zachované. Iba to, čo bolo odstránené, sa na vašom počítači znova vygeneruje z `colors.toml`. Ak teda tému šírite, nestavajte ju na týchto súboroch. Rovnaký vzhľad namiesto toho vložte do `theme.toml` a bude fungovať každému, kto si ju nainštaluje.

Omarchy rozlišuje tieto dva druhy podľa toho, či má téma vo vnútri vlastný git repozitár, čo je to, čo `omarchy theme install` zanechá po klonovaní.

## Jeden súbor pre celú tému

Súbor `theme.toml` môže obsahovať všetko: farby, priehľadnosť terminálov, rozloženie okien, medzery, rohy, tiene a animácie, lištu, ponuku a panely, kurzory myši a logo v časti About. Vedľa neho potom sedia už len obrázky a staršie súbory sa ignorujú. Môže obsahovať aj svetlú a tmavú verziu témy:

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
