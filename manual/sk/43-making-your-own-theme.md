# Vytvorte si vlastnú tému

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor farieb, `colors.toml`, z ktorého Omarchy vytvorí zodpovedajúce konfigurácie pre každú aplikáciu, ktorej vzhľad spravuje. Pokiaľ je vaša téma v tomto priečinku, bude zahrnutá v ponuke výberu tém.

Existujú tri spôsoby, ako si jednu vytvoriť:

- **Pomocou agenta.** V paneli agentov vyberte _Vibe Studios > Theme_, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio tému vykresľuje ako plochu, zatiaľ čo na nej váš agent pracuje. Kliknutím na plochu si zobrazíte tapetu bez okien, sami si zmeňte ľubovoľnú farbu alebo tapetu a stlačte _Apply theme_, keď sa vám bude páčiť.
- **Ručne.** Skopírujte si niektorú z existujúcich tém ako základ (hľadajte v `/usr/share/omarchy/themes`) a potom si ju dolaďte podľa seba.
- **Pomocou Aether.** Priložená aplikácia Aether vám umožní vytvoriť novú tému pomocou príjemného GUI, v ktorom sa môžete hrať s farbami a hľadať pozadia. Spustíte ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čo všetko `colors.toml` upravuje

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celý shell Omarchy (horná lišta, ponuka, oznámenia, OSD a uzamknutá obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Qt aplikácie, ikony aplikácií, metódu vstupu a nástroj na výber zdieľanej obrazovky
- Podsvietenie klávesnice
- Niekoľko AI nástrojov (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte na začiatku svojho `colors.toml` hodnotu `mode = "light"`. Potom sa pre všetky aplikácie automaticky spáruje so svetlým režimom. (Funguje to aj tak, že do koreňa vašej témy umiestnite prázdny súbor s názvom `light.mode`.)

### Obrazovky zavádzania a prihlásenia

Obrazovka, ktorá pri zavádzaní pýta heslo k disku, a prihlasovacia obrazovka vykresľujú logo Omarchy vo farbe `accent` vašej témy na jej pozadí `background`, s poľom na heslo vo farbe `foreground` a s farbou `red` pri nesprávnom hesle. Nemusíte pre ne dodávať nič navyše a súbory témy `unlock.png` ani `preview-unlock.png` sa nepoužívajú. Na Macoch s Apple Silicon si obrazovka s heslom k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

### Úprava vzhľadu aplikácií, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy naučiť upravovať jej vzhľad sami pomocou šablóny. Vložte do `~/.config/omarchy/themed/` súbor pomenovaný podľa konfigurácie, ktorú generuje, plus príponu `.tpl` a napíšte konfiguráciu pomocou zástupných symbolov `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyšku palety. Pri každej zmene témy sa súbor znova vygeneruje s farbami danej témy.

V tom priečinku nájdete plne okomentovaný súbor `alacritty.toml.tpl.sample`, z ktorého môžete vychádzať. Uvádza každú premennú, ktorú môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú farby bez znaku `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže ich môžete použiť aj na prepísanie toho, ako sa upravuje vzhľad vstavanej aplikácie.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Potom si ju ľudia môžu nainštalovať pomocou položky _Appearance > Theme > Install_ v ponuke Omarchy (`Super + Space`) s použitím danej URL.

Repozitár pomenujte `omarchy-[themename]-theme` a téma sa po nainštalovaní v ponuke výberu tém správne zobrazí len ako `[themename]`. Tento názov `[themename]` sa stane názvom adresára témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Všetko ostatné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže témy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` a `omarchy-c++-theme` sa všetky nainštalujú bez problémov.

Svoju tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) odoslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže nainštalovaná téma obsahovať

Nainštalovanie niečej témy by malo zmeniť, ako vaša plocha vyzerá, nikdy nie to, čo spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú si napíšete sami** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si zachová všetko, čo sa týka farieb, a príde o hŕstku súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy vyradí a prečo:

| Súbor | Prečo sa vyradí |
| --- | --- |
| Ľubovoľný súbor `.lua` | Súbor `hyprland.lua` témy je Lua, ktorú váš kompozitor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu uvádza program, ktorý váš terminál spúšťa |
| `vscode.json` | Uvádza rozšírenie VSCode, ktoré sa má nainštalovať |

Všetko ostatné naďalej funguje presne tak, ako to autor témy napísal: súbory `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia aj náhľady zostávajú zachované. Len to, čo bolo vyradené, sa na vašom počítači znova vygeneruje z `colors.toml`. Ak teda tému distribuujete, nestavajte ju na týchto súboroch.

Omarchy rozlišuje tieto dva druhy podľa toho, či má téma vo vnútri vlastný git repozitár, čo je to, čo po sebe zanechá `omarchy theme install`, keď tému klonuje.
