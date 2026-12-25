# Vytvorenie vlastnej témy

Téma je priečinok v `~/.config/omarchy/themes`. Jej srdcom je jeden súbor farieb, `colors.toml`, ktorý Omarchy premení na zodpovedajúce konfigurácie pre každú aplikáciu, ktorej nastavuje tému. Kým je vaša téma v tomto priečinku, objaví sa v menu výberu témy.

Existujú tri spôsoby, ako ju vytvoriť:

- **S agentom.** V paneli agentov vyberte _Vytvoriť niečo cool > Téma_, otvorte Theme Studio zo spúšťača aplikácií alebo spustite `omarchy studio theme` a opíšte vzhľad, náladu alebo miesto. Theme Studio vykresľuje tému ako pracovnú plochu, kým na nej váš agent pracuje. Kliknite na pracovnú plochu, aby ste videli tapetu bez okien, sami si zmeňte ľubovoľnú farbu alebo tapetu a stlačte _Použiť tému_, keď sa vám bude páčiť.
- **Ručne.** Skopírujte jednu z existujúcich tém ako základ (hľadajte v `/usr/share/omarchy/themes`), potom si ju dolaďte podľa vlastnej chuti.
- **Cez Aether.** Priložená aplikácia Aether vám umožní vytvoriť novú tému pomocou príjemného GUI, v ktorom sa môžete hrať s farbami a hľadať pozadia. Spustíte ju z mriežky aplikácií pomocou `Super + Alt + Space`.

### Čomu nastavuje tému colors.toml

Hlavný súbor, ktorý musíte upraviť, je `colors.toml`. Definuje sadu farieb, ktorá sa používa na generovanie konfigurácií pre:

- Celý shell Omarchy (horná lišta, menu, notifikácie, OSD a zamknutá obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a ďalšie prehliadače Chromium
- Neovim, Helix, VSCode a Obsidian
- Qt aplikácie, ikony aplikácií, metódu vstupu a výber zdieľania obrazovky
- Podsvietenie klávesnice
- Niekoľko AI nástrojov (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetlý režim

Ak vytvárate tému so svetlým režimom, nastavte `mode = "light"` na začiatok vášho `colors.toml`. Potom sa automaticky spáruje so svetlým režimom pre všetky aplikácie. (Funguje aj to, keď do koreňa vašej témy vložíte prázdny súbor s názvom `light.mode`.)

### Obrazovky spúšťania a prihlásenia

Obrazovka, ktorá pri spúšťaní žiada heslo k disku, a prihlasovacia obrazovka vykresľujú logo Omarchy vo farbe `accent` vašej témy na jej `background`, pričom pole pre heslo je v jej `foreground` a `red` pre nesprávne heslo. Nemusíte pre ne dodávať nič navyše a súbor `unlock.png` alebo `preview-unlock.png` témy sa nepoužíva. Na počítačoch Mac s Apple Silicon si obrazovka s heslom k disku zachová predvolený vzhľad Omarchy bez ohľadu na tému.

### Nastavenie témy pre aplikácie, ktoré Omarchy nepokrýva

Ak používate aplikáciu, ktorá nie je vo vyššie uvedenom zozname, môžete Omarchy sami naučiť, ako jej nastaviť tému, pomocou šablóny. Vložte do `~/.config/omarchy/themed/` súbor pomenovaný podľa konfigurácie, ktorú generuje, plus príponu `.tpl` a konfiguráciu napíšte s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zvyškom palety ako zástupnými symbolmi. Zakaždým, keď prepnete témy, súbor sa znova vygeneruje s farbami danej témy.

V tom priečinku nájdete plne okomentovaný súbor `alacritty.toml.tpl.sample`, z ktorého môžete vychádzať. Uvádza každú premennú, ktorú môžete použiť, plus modifikátory `_strip` a `_rgb` pre aplikácie, ktoré chcú svoje farby bez `#` alebo ako desiatkové RGB. Vaše šablóny majú prednosť pred vlastnými šablónami Omarchy, takže to môžete použiť aj na prepísanie toho, ako sa nastavuje téma vstavanej aplikácie.

### Distribúcia vašej témy

Ak chcete svoju tému zdieľať, umiestnite ju na verejný git server, napríklad GitHub. Ľudia si ju potom môžu nainštalovať pomocou _Vzhľad > Téma > Inštalovať_ v menu Omarchy (`Super + Space`) zadaním tej URL.

Pomenujte repozitár `omarchy-[themename]-theme` a téma sa po inštalácii v menu výberu témy správne zobrazí len ako `[themename]`. Z toho `[themename]` sa stane názov priečinka témy, takže preň platia pravidlá:

- Musí začínať písmenom, číslicou alebo podčiarkovníkom.
- Zvyšok môže obsahovať písmená, číslice, `.`, `_`, `+` a `-`.
- Veľké písmená sa za vás prevedú na malé.
- Čokoľvek iné, napríklad medzera, úvodzovka alebo neanglický znak, sa pri inštalácii odmietne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` aj `omarchy-c++-theme` sa všetky nainštalujú bez problémov.

Vašu tému môžete nechať pridať na [stránku s ďalšími témami](https://omarchy.org/themes/) zaslaním pull requestu do [repozitára omarchy-site](https://github.com/omacom-io/omarchy-site).

### Čo môže obsahovať nainštalovaná téma

Nainštalovanie cudzej témy má zmeniť to, ako vaša pracovná plocha vyzerá, nikdy nie to, čo spúšťa. Omarchy preto zaobchádza s týmito dvoma druhmi tém odlišne:

- **Téma, ktorú si sami napíšete** v `~/.config/omarchy/themes`, môže obsahovať čokoľvek chcete. Je to váš počítač a váš súbor a Omarchy použije všetko z nej.
- **Téma nainštalovaná z cudzieho repozitára** pomocou `omarchy theme install` si zachová všetko, čo je farbou, a stratí tú hŕstku súborov, ktoré by na vašom počítači spúšťali kód.

Čo sa z nainštalovanej témy zahadzuje a prečo:

| Súbor | Prečo sa zahadzuje |
| --- | --- |
| Ľubovoľný súbor `.lua` | Súbor `hyprland.lua` témy je Lua, ktorý váš kompozítor spúšťa pri prihlásení |
| Konfigurácie terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurácia terminálu uvádza program, ktorý váš terminál spúšťa |
| `vscode.json` | Uvádza rozšírenie VSCode, ktoré sa má nainštalovať |

Všetko ostatné stále funguje presne tak, ako to autor témy napísal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadia aj náhľady zostávajú zachované. Iba to, čo bolo zahodené, sa na vašom počítači znova vygeneruje z `colors.toml`. Takže ak tému distribuujete, nestavajte ju na týchto súboroch.

Omarchy tieto dva druhy rozoznáva podľa toho, či má téma vo vnútri vlastný git repozitár, čo je to, čo `omarchy theme install` po sebe zanechá pri klonovaní.
