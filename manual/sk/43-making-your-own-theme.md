# Vytvorenie vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor farieb, `colors.toml`, ktorý Omarchy premieňa na zodpovedajúce konfigurácie pre každú aplikáciu, ktorej nastavuje tému. Pokiaľ sa vaša téma nachádza v tomto priečinku, je zahrnutá v ponuke na výber tém.

Sú tri spôsoby, ako si jednu vytvoriť:

- **S agentom.** Vyberte _Vytvorte niečo cool > Téma_ na paneli agentov, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio tému vykresľuje ako pracovnú plochu, zatiaľ čo na nej váš agent pracuje. Kliknutím na pracovnú plochu si zobrazíte tapetu bez okien, sami si môžete zmeniť ľubovoľnú farbu alebo tapetu a stlačiť _Použiť tému_, keď sa vám bude páčiť.
- **Ručne.** Skopírujte jednu z existujúcich tém ako základ (nájdete ich v `/usr/share/omarchy/themes`) a potom si ju upravte podľa vlastnej chuti.
- **Pomocou Aether.** Zahrnutá aplikácia Aether vám umožní vytvoriť novú tému pomocou príjemného GUI, v ktorom sa môžete hrať s farbami a vyhľadávať pozadia. Spustíte ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Na čo sa vzťahuje colors.toml

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celé prostredie Omarchy (horná lišta, ponuka, oznámenia, OSD a uzamknutá obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikácie Qt, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko nástrojov AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte na začiatku súboru `colors.toml` položku `mode = "light"`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj vloženie prázdneho súboru s názvom `light.mode` do koreňového priečinka vašej témy.)

### Obrazovky zavádzania a prihlásenia

Obrazovka, ktorá pri zavádzaní žiada heslo k disku, a prihlasovacia obrazovka kreslia logo Omarchy vo farbe `accent` vašej témy na jej pozadí `background`, pričom pole pre heslo je vo farbe `foreground` a farba `red` slúži pre nesprávne heslo. Na tieto obrazovky nemusíte dodávať nič navyše a súbory `unlock.png` ani `preview-unlock.png` témy sa nepoužívajú. Na počítačoch Mac s Apple Silicon si obrazovka s heslom k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Nastavovanie tém aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy sami naučiť, ako jej nastaviť tému, pomocou šablóny. Vložte súbor do `~/.config/omarchy/themed/`, pomenujte ho podľa konfigurácie, ktorú generuje, plus prípona `.tpl`, a konfiguráciu napíšte s použitím `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyšku palety ako zástupných symbolov. Pri každom prepnutí témy sa súbor znova vygeneruje s farbami danej témy.

V tomto priečinku sa nachádza plne okomentovaná ukážka `alacritty.toml.tpl.sample`, z ktorej môžete vychádzať. Uvádza všetky premenné, ktoré môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez znaku `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže ich môžete použiť aj na prepísanie spôsobu, akým sa nastavuje téma zabudovanej aplikácie.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Ľudia si ju potom môžu nainštalovať pomocou položky _Inštalovať > Štýl > Téma_ v ponuke Omarchy (`Super + Space`) zadaním tejto URL.

Repozitár pomenujte `omarchy-[themename]-theme` a téma sa po inštalácii v ponuke na výber tém správne zobrazí len ako `[themename]`. Z tohto `[themename]` sa stane názov adresára témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Čokoľvek iné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` aj `omarchy-c++-theme` sa nainštalujú bez problémov.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) odoslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Inštalácia cudzej témy má zmeniť vzhľad vašej pracovnej plochy, nikdy nie to, čo sa na nej spúšťa. Omarchy preto s týmito dvoma druhmi tém zaobchádza rozdielne:

- **Téma, ktorú si napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať, čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si zachová všetko, čo sa týka farieb, a stratí tú hŕstku súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy zahadzuje a prečo:

| Súbor | Prečo sa zahadzuje |
| --- | --- |
| Ľubovoľný súbor `.lua` | Súbor `hyprland.lua` témy je Lua, ktorú váš kompozitor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu uvádza program, ktorý váš terminál spúšťa |
| `vscode.json` | Uvádza rozšírenie VSCode, ktoré sa má nainštalovať |

Všetko ostatné naďalej funguje presne tak, ako to autor témy napísal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia aj ukážky zostávajú zachované. Len to, čo bolo zahodené, sa na vašom počítači znova vygeneruje zo súboru `colors.toml`. Ak teda distribuujete tému, nestavajte ju na týchto súboroch.

Omarchy tieto dva druhy rozlišuje podľa toho, či má téma vo vnútri svoj vlastný git repozitár, čo je to, čo po sebe zanechá `omarchy theme install` pri klonovaní.
