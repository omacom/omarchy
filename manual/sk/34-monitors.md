# Monitory

Takmer všetko o vašich obrazovkách sa nastavuje na jednom mieste: na paneli displeja v hornom paneli, ktorý otvoríte kliknutím na ikonu displeja alebo stlačením `Super + Ctrl + D`. Nastavuje mierku, jas, rozlíšenie, obnovovaciu frekvenciu, otočenie a polohu každého monitora a k tomu veľkosť textu pre celé pracovné prostredie. Táto kapitola sa venuje panelu, klávesovým skratkám, ktoré k nemu patria, a konfiguračnému súboru pre tých pár vecí, na ktoré panel nedosiahne.

![Panel displeja s posuvníkom veľkosti textu, tlačidlami mierky od 1x do 4x a rozložením dvoch monitorov](images/monitors-display-panel.webp)

### Škálovanie

Mierka určuje, aké veľké sa všetko vykresľuje. Omarchy necháva Hyprland vybrať mierku pre každý monitor, takže displej s nižšou hustotou nie je nútený do 2x. Ak vám výber nevyhovuje, povedzme na 27" alebo 32" 4K, zmeňte ho:

- Vyberte mierku na paneli displeja (`Super + Ctrl + D`), alebo
- Prechádzajte hlavnými mierkami (1x, 1.25x, 1.6x, 2x, 3x, 4x) pomocou `Super + /` smerom nahor a `Super + Alt + /` smerom nadol.

V oboch prípadoch sa zmena vzťahuje len na monitor, na ktorý ste práve zameraní, takže obrazovka notebooku a externý displej môžu mať každý vlastnú mierku.

Vaše voľby na paneli sa ukladajú pre každý fyzický monitor do `~/.local/state/omarchy/monitors/settings`, takže prežijú reštart a monitor nasledujú do ktoréhokoľvek portu alebo doku, do ktorého ho nabudúce zapojíte.

#### Keď niektoré aplikácie vychádzajú príliš veľké

Aplikácie GTK a X11 sú výnimkou z per-monitor škálovania. Zdieľajú jednu mierku pre všetky obrazovky, nastavenú premennou prostredia s názvom `GDK_SCALE`, a kým si na paneli displeja nevyberiete mierku, vykresľujú sa na začiatku pre 2x displej. Na displeji s rozlíšením 1080p alebo 1440p preto môžu vychádzať príliš veľké.

Opravíte to tak, že pre daný monitor na paneli vyberiete 1x, a potom príliš veľké aplikácie ukončíte a znova otvoríte, pretože zmena dosiahne len aplikácie spustené po nej. (Všetky okná môžete zavrieť naraz pomocou `Ctrl + Alt + Del`!)

Keď si mierku vyberiete, `GDK_SCALE` nasleduje monitor s najnižšou mierkou, takže pri dvoch rôznych obrazovkách tieto aplikácie vychádzajú na tej hustejšej trochu malé, a nie príliš veľké na tej druhej.

### Zväčšenie alebo zmenšenie textu

Škálovanie monitora mení veľkosť všetkého. Ak chcete len väčší alebo menší _text_, použite posuvník veľkosti textu na paneli displeja alebo príkaz, ktorý za ním stojí:

```
omarchy display text size 14
```

Ten prijíma veľkosť v pixeloch od 9 do 20 a posúva spolu shell Omarchy, aplikácie GTK a váš terminál, takže celé pracovné prostredie zostáva v proporciách. Spustite ho bez argumentu, aby ste videli, kde práve ste, a `omarchy display text size reset`, aby ste sa vrátili k predvolenej hodnote. Foot je jediný oneskorenec: nemá spôsob, ako znova načítať svoju konfiguráciu, takže spustené terminály si ponechajú starú veľkosť, kým neotvoríte nový.

### Ovládanie jasu

Jas monitora sa ovláda vyhradenými funkčnými klávesmi na zvýšenie/zníženie jasu. Podržte počas ich stláčania `Shift`, aby ste prešli na maximálny alebo minimálny jas. Klávesy ovládajú displej, na ktorý ste zameraní, takže externé monitory sa nastavujú rovnako ako obrazovka notebooku, buď cez kernel backlight, ktoré monitor sprístupňuje, alebo cez DDC/CI (štandard na ovládanie monitora cez jeho kábel).

### Rozšírenie a zrkadlenie displejov notebooku

Keď k notebooku pripojíte externú obrazovku, displej sa automaticky rozšíri. Na zrkadlenie to namiesto toho môžete zmeniť pomocou _Extend_ | _Mirror_ na paneli displeja, _Trigger > Hardware_ v menu Omarchy alebo `Super + Ctrl + Alt + Delete`. To je obzvlášť užitočné, ak je tou externou obrazovkou projektor a chcete niečo ukazovať, zatiaľ čo pracujete.

Keď rozširujete, zatvorenie veka notebooku automaticky vypne internú obrazovku a otvorenie veka ju znova zapne. Ovládať to môžete aj ručne pomocou _Trigger > Hardware_ v menu Omarchy alebo `Super + Ctrl + Delete`.

Čo urobí zatvorenie veka, závisí od napájania a obrazoviek:

| Situácia | Zatvorenie veka |
| --- | --- |
| Zapojený do siete, pripojená externá obrazovka | Notebook zostáva bdelý, aj keď sa externá obrazovka nakrátko odpojí |
| Zapojený do siete, žiadna externá obrazovka | Notebook sa zamkne, ale neuspí sa |
| Na batériu | Notebook sa uspí ako zvyčajne |

### Usporiadanie viacerých obrazoviek

Panel displeja kreslí vaše obrazovky tam, kde sedia: potiahnite jednu k strane druhej, aby ste ju tam presunuli, a usporiadanie sa uloží spolu s ostatnými nastaveniami každého monitora.

Pre čokoľvek, čo panel nepokrýva, pridajte položky `hl.monitor` do `~/.config/hypr/monitors.lua`. Súbor sa dodáva s komentovanými príkladmi na ponechanie monitora vypnutého, režimy, ktoré panel neponúka, 10-bitovú farbu a variabilnú obnovovaciu frekvenciu a [dokumentácia Hyprland k monitorom](https://wiki.hypr.land/Configuring/Basics/Monitors/) obsahuje zvyšok. Pozrieť si môžete aj [Hyprmon](https://github.com/erans/hyprmon/), ak by ste chceli TUI, ktoré vám pomôže s polohovaním viacerých obrazoviek.

Omarchy nikdy neupravuje `monitors.lua` a voľby urobené na paneli majú prednosť pred akýmkoľvek pravidlom pre ten istý monitor v ňom. Ak by ste si radšej monitory nastavili celé v tomto súbore, pridajte doň `omarchy_monitor_panel_settings = false` a zmeny z panela vydržia len dovtedy, kým Hyprland znova nenačíta konfiguráciu.

### Presúvanie medzi obrazovkami

Klávesy so šípkami fungujú naprieč monitormi, ktoré vo vašom rozložení zdieľajú hranu. Obrazovky, ktoré sa dotýkajú len v rohu alebo majú medzi sebou medzeru, nie sú susedmi, takže na prechod medzi nimi použite `Ctrl + Alt + Tab`.

| Klávesová skratka | Naprieč monitormi |
| --- | --- |
| `Super + Arrow` | Presunie zameranie na monitor na danej strane, keď už v danom smere nezostane žiadne okno |
| `Super + Shift + Arrow` | Vymení s oknom na monitore na danej strane |
| `Super + Alt + Arrow` | Presunie okno do skupiny na monitore na danej strane |
| `Super + Shift + Ctrl + Arrow` | Presunie okno na monitor na danej strane, na pracovnú plochu, ktorú zobrazuje |
| `Super + Shift + Alt + Arrow` | Presunie pracovnú plochu na monitor na danej strane, pričom si ponechá svoje číslo, ak je voľné |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Presunie zameranie na ďalší alebo predchádzajúci monitor, bez ohľadu na rozloženie |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Zostanú na monitore, na ktorom ste |

### Pracovné plochy na každom monitore

Každý monitor má vlastné pracovné plochy 1 až 10, takže `Super + 1` vždy znamená prvú pracovnú plochu monitora, na ktorom ste.

Zvyšok tohto potrebujete len vtedy, ak píšete [pravidlá pracovných plôch](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprlandu alebo pravidlá okien pre konkrétny monitor. V pozadí Hyprland stále čísluje pracovné plochy naprieč všetkými monitormi: obrazovka vášho notebooku (alebo prvý monitor) dostane 1–10, ďalší monitor 11–20 a tak ďalej a každý monitor si svoj blok ponechá pri každom zapojení. Tieto čísla používajte vo svojich pravidlách, takže pracovná plocha 12 je druhou pracovnou plochou vášho druhého monitora. `~/.local/state/omarchy/monitors/workspaces` uvádza, ktorý blok má každý monitor.

### Displeje Apple

Ak používate displej Apple, bežné klávesy jasu na klávesnici fungujú automaticky aj vtedy, keď ste naň zameraní. Robí sa to cez kernel backlight, keď displej nejaké sprístupňuje, a inak cez príkaz `asdcontrol`.

Na počítačoch Intel sa k displejom Apple pripájajte bežným káblom Thunderbolt. Na ostatných počítačoch bez Thunderboltu budete zvyčajne musieť použiť [kábel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), aby to fungovalo. Tento kábel je aj tým, vďaka čomu spoľahlivo fungujú reproduktory a webkamera Studio Display.

Ak používate displej Apple 6K XDR, môžete vo výpise `hyprctl monitors` vidieť fantómovú obrazovku. Vypnúť ju môžete niečím ako `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

### Ktorý monitor si kúpiť

Omarchy je najlepší na displeji triedy retina schopnom 2x. To potrebujete, aby ste získali tie pekné, ostré programátorské fonty, a na to je optimalizovaná takmer väčšina nových prémiových notebookov s obrazovkami s vysokým rozlíšením. Na desktope to znamená 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) alebo 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
