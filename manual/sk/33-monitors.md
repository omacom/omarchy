# Monitory

Omarchy je najlepší na displeji triedy retina s podporou 2x. Práve to potrebujete na tie pekné, ostré programátorské fonty. Práve na to je optimalizovaný takmer každý nový prémiový laptop s obrazovkou s vysokým rozlíšením. Práve to by ste chceli prevádzkovať na 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) alebo 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy necháva Hyprland vybrať mierku pre každý monitor, takže displej s nižšou hustotou nie je nútený do 2x. Ak vám výber nesedí, povedzme na 27" alebo 32" 4K, vyberte zlomkovú mierku z panela displeja v hornom paneli (`Super + Ctrl + D`), alebo nastavte predvolenú hodnotu pre každý monitor otvorením `~/.config/hypr/monitors.lua` a prepnutím na odporúčanie pre danú kombináciu:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK a X11 aplikácie sú výnimkou: spočiatku sa vykresľujú pre 2x displej, kým si v paneli displeja nevyberiete mierku. Ak používate 1080p alebo 1440p displej a vychádzajú príliš veľké, vyberte v paneli 1x, alebo si to nastavte sami:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Zmeny `GDK_SCALE` sa vzťahujú na aplikácie spustené po zmene (a GTK rešpektuje len celé čísla, takže ho držte na najbližšom celom čísle vašej mierky monitora). Takže po zmene určite ukončite okná, ktoré máte príliš veľké (alebo zatvorte všetky okná pomocou `Ctrl + Alt + Del`!).

Môžete tiež rýchlo prechádzať hlavnými pomermi škálovania monitora (1x, 1.25x, 1.6x, 2x, 3x, 4x) pomocou `Super + /` na zvýšenie a `Super + Alt + /` na zníženie, alebo si jeden vybrať z panela displeja v hornom paneli. Tieto menia len monitor, na ktorý ste zameraní, takže obrazovka laptopu a externý displej môžu mať každý vlastnú mierku. Panel tiež nastavuje jas, rozlíšenie, obnovovaciu frekvenciu a otočenie každého monitora a má posuvník veľkosti textu opísaný nižšie. Vaše voľby sa pre daný fyzický monitor ukladajú do `~/.local/state/omarchy/monitors/settings`, takže pretrvajú aj po reštarte a nasledujú monitor do ktoréhokoľvek portu alebo doku, do ktorého ho nabudúce zapojíte. Majú prednosť pred akýmkoľvek pravidlom pre ten istý monitor v `~/.config/hypr/monitors.lua`, ktoré Omarchy nikdy neupravuje. Ak si radšej nastavíte monitory úplne v tom súbore, pridajte doň `omarchy_monitor_panel_settings = false` a zmeny z panela vydržia len do opätovného načítania Hyprland. Keďže `GDK_SCALE` je jedna hodnota pre všetky obrazovky, zvolená mierka ho nastaví podľa monitora s najnižšou mierkou, takže X11 aplikácie vychádzajú na hustejšej obrazovke trochu malé, a nie príliš veľké na tej druhej.

### Zväčšenie alebo zmenšenie textu

Škálovanie monitora mení veľkosť všetkého. Ak chcete len väčší alebo menší _text_, existuje na to jediný ovládací prvok:

```
omarchy display text size 14
```

Berie veľkosť v pixeloch medzi 9 a 20 a posúva spolu shell Omarchy, GTK aplikácie a váš terminál, takže celý desktop zostáva v pomere. Spustite ho bez argumentu, aby ste videli, kde ste, a `omarchy display text size reset` na návrat k predvolenej hodnote. Foot je jediný oneskorenec: nemá ako znova načítať svoju konfiguráciu, takže bežiace terminály si ponechajú starú veľkosť, kým neotvoríte nový.

### Rozšírenie a zrkadlenie displejov laptopu

Keď k laptopu pripojíte externú obrazovku, displej sa automaticky rozšíri. To však môžete zmeniť na zrkadlenie pomocou _Extend_ | _Mirror_ v paneli displeja v hornom paneli, _Trigger > Hardware_ v menu Omarchy alebo `Super + Ctrl + Alt + Delete`. To je obzvlášť užitočné, ak je tou externou obrazovkou projektor a chcete niečo ukázať, zatiaľ čo pracujete.

Keď používate rozšírenie, zatvorenie veka laptopu automaticky vypne internú obrazovku. Otvorenie veka ju znova zapne. Môžete to ovládať aj ručne pomocou _Trigger > Hardware_ v menu Omarchy alebo `Super + Ctrl + Delete`.

Kým je laptop pripojený do siete, zatvorenie veka ho nikdy neuspí, takže dokovaný laptop zostane bdelý, aj keď sa externá obrazovka na chvíľu odpojí. Bez pripojenej externej obrazovky zatvorenie veka pri napájaní zo siete ho len uzamkne. Na batériu zatvorenie veka uspáva ako zvyčajne.

### Usporiadanie viacerých obrazoviek

Hyprland funguje skvele s viacerými obrazovkami. Panel displeja v hornom paneli ich kreslí tam, kde sedia: potiahnite jeden k boku druhého, aby ste ho tam presunuli, a usporiadanie sa uloží spolu s ostatnými nastaveniami každého monitora. Čokoľvek, čo panel nepokrýva, si prečítajte viac o tom, ako ich rozložiť, v [dokumentácii Hyprland k monitorom](https://wiki.hypr.land/Configuring/Basics/Monitors/). V Omarchy patria do `~/.config/hypr/monitors.lua` ako položky `hl.monitor` — súbor sa dodáva so zakomentovanými príkladmi pre ponechanie monitora vypnutého, režimy, ktoré panel neponúka, 10-bitové farby a variabilnú obnovovaciu frekvenciu.

Každý monitor má vlastné pracovné plochy 1 až 10, takže `Super + 1` vždy znamená prvú pracovnú plochu monitora, na ktorom ste. V pozadí Hyprland stále čísluje pracovné plochy naprieč všetkými monitormi: obrazovka vášho laptopu (alebo prvý monitor) dostane 1–10, ďalší monitor 11–20 a tak ďalej a každý monitor si svoj blok ponechá pri každom zapojení. Tieto čísla použite, ak píšete [pravidlá pracovných plôch](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) alebo pravidlá okien pre konkrétny monitor, takže pracovná plocha 12 je druhou pracovnou plochou vášho druhého monitora. `~/.local/state/omarchy/monitors/workspaces` uvádza, ktorý blok má každý monitor.

Klávesy so šípkami fungujú naprieč monitormi, ktoré zdieľajú hranu vo vašom rozložení. Obrazovky, ktoré sa dotýkajú len v rohu alebo majú medzi sebou medzeru, nie sú susedmi, takže na prechod medzi nimi použite `Ctrl + Alt + Tab`.

| Klávesová skratka | Naprieč monitormi |
| --- | --- |
| `Super + Arrow` | Presunie zameranie na monitor na tej strane, keď už v tom smere nezostane žiadne okno |
| `Super + Shift + Arrow` | Vymení sa s oknom na monitore na tej strane |
| `Super + Alt + Arrow` | Presunie okno do skupiny na monitore na tej strane |
| `Super + Shift + Ctrl + Arrow` | Presunie okno na monitor na tej strane, na pracovnú plochu, ktorú zobrazuje |
| `Super + Shift + Alt + Arrow` | Presunie pracovnú plochu na monitor na tej strane a ponechá jej číslo, ak je voľné |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Presunie zameranie na ďalší alebo predchádzajúci monitor bez ohľadu na rozloženie |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Zostanú na monitore, na ktorom ste |

Môžete si tiež pozrieť [Hyprmon](https://github.com/erans/hyprmon/), ak by ste chceli TUI, ktoré vám pomôže s umiestnením viacerých obrazoviek.

### Ovládanie jasu

Jas monitora sa ovláda vyhradenými funkčnými klávesmi pre zvýšenie/zníženie jasu. Ak pri ich stláčaní podržíte shift, prejdete na maximálny alebo minimálny jas. Klávesy ovládajú displej, na ktorý ste zameraní, takže externé monitory, ktoré hovoria DDC/CI, sa nastavujú rovnako ako obrazovka laptopu.

### Displeje Apple

Ak používate displej Apple, bežné klávesy jasu na klávesnici budú tiež automaticky fungovať, ak ste zameraní na displej Apple. Robí sa to prostredníctvom príkazu `asdcontrol`.

Upozorňujeme, že ak používate displej Apple 6K XDR, môžete v zozname `hyprctl monitors` vidieť fantómovú obrazovku. Môžete ju vypnúť niečím ako `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

Na počítačoch Intel by ste sa k displejom Apple mali pripájať bežným káblom Thunderbolt. Na iných počítačoch bez Thunderboltu budete zvyčajne musieť použiť [kábel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), aby to fungovalo.
