# Monitory

Takmer všetko o vašich obrazovkách sa nastavuje na jednom mieste: v paneli displeja v hornom paneli, ktorý otvoríte kliknutím na ikonu displeja alebo stlačením `Super + Ctrl + D`. Nastavuje mierku, jas, rozlíšenie, obnovovaciu frekvenciu, otočenie a polohu každého monitora, plus veľkosť textu pre celý desktop. Táto kapitola sa venuje panelu, klávesovým skratkám, ktoré k nemu patria, a konfiguračnému súboru pre tých pár vecí, na ktoré panel nestačí.

![Panel displeja s posuvníkom veľkosti textu, tlačidlami mierky od 1x do 4x a rozložením dvoch monitorov](images/monitors-display-panel.webp)

### Škálovanie

Mierka určuje, ako veľké sa všetko vykresľuje. Omarchy necháva Hyprland vybrať mierku pre každý monitor, takže displej s nižšou hustotou nie je nútený do 2x. Ak vám výber nevyhovuje, povedzme na 27" alebo 32" 4K, zmeňte ho:

- Vyberte mierku v paneli displeja (`Super + Ctrl + D`), alebo
- Prechádzajte hlavnými mierkami (1x, 1.25x, 1.6x, 2x, 3x, 4x) pomocou `Super + /` smerom nahor a `Super + Alt + /` smerom nadol.

Tak či onak, zmena platí len pre monitor, na ktorý ste práve zameraní, takže obrazovka notebooku a externý displej môžu mať každý vlastnú mierku.

Vaše voľby v paneli sa ukladajú pre každý fyzický monitor do `~/.local/state/omarchy/monitors/settings`, takže prežijú reštart a sledujú monitor do ktoréhokoľvek portu alebo doku, do ktorého ho nabudúce zapojíte.

#### Keď sú niektoré aplikácie zobrazené príliš veľké

Aplikácie GTK a X11 sú výnimkou zo škálovania pre jednotlivé monitory. Zdieľajú jednu mierku pre všetky obrazovky, nastavenú premennou prostredia s názvom `GDK_SCALE`, a kým si v paneli displeja nevyberiete mierku, vykresľujú sa na začiatku pre 2x displej. Na displeji s rozlíšením 1080p alebo 1440p tak môžu byť zobrazené príliš veľké.

Opravíte to tak, že pre daný monitor vyberiete v paneli 1x a potom príliš veľké aplikácie ukončíte a znova otvoríte, pretože zmena sa dostane len k aplikáciám spusteným po nej. (Všetky okná môžete zavrieť naraz pomocou `Ctrl + Alt + Del`!)

Keď si mierku vyberiete, `GDK_SCALE` sa riadi monitorom s najnižšou mierkou, takže pri dvoch rôznych obrazovkách budú tieto aplikácie na tej hustejšej trochu malé, namiesto toho, aby boli na druhej príliš veľké.

### Zväčšenie alebo zmenšenie textu

Škálovanie monitora mení veľkosť všetkého. Ak chcete len väčší alebo menší _text_, použite posuvník veľkosti textu v paneli displeja alebo príkaz, ktorý za ním stojí:

```
omarchy display text size 14
```

Ten berie veľkosť v pixeloch medzi 9 a 20 a posúva spolu shell Omarchy, aplikácie GTK a váš terminál, takže celý desktop zostáva v správnych proporciách. Spustite ho bez argumentu, aby ste videli, na čom ste, a `omarchy display text size reset`, ak sa chcete vrátiť k predvolenej hodnote. Foot je jediný oneskorenec: nemá spôsob, ako znova načítať svoju konfiguráciu, takže spustené terminály si zachovajú starú veľkosť, kým neotvoríte nový.

### Ovládanie jasu

Jas monitora sa ovláda vyhradenými funkčnými klávesmi na zvýšenie/zníženie jasu. Podržte počas ich stláčania `Shift`, aby ste prešli na maximálny alebo minimálny jas. Klávesy ovládajú displej, na ktorý ste zameraní, takže externé monitory, ktoré hovoria DDC/CI (štandard na ovládanie monitora cez jeho kábel), sa nastavujú rovnako ako obrazovka notebooku.

### Rozšírenie a zrkadlenie displejov notebooku

Keď k notebooku pripojíte externú obrazovku, displej sa automaticky rozšíri. Namiesto toho to môžete zmeniť na zrkadlenie pomocou _Extend_ | _Mirror_ v paneli displeja, _Trigger > Hardware_ v menu Omarchy alebo `Super + Ctrl + Alt + Delete`. To je obzvlášť užitočné, ak je tou externou obrazovkou projektor a chcete niečo ukazovať, zatiaľ čo pracujete.

Keď rozširujete, zatvorenie veka notebooku automaticky vypne internú obrazovku a otvorenie veka ju znova zapne. Môžete to ovládať aj ručne pomocou _Trigger > Hardware_ v menu Omarchy alebo `Super + Ctrl + Delete`.

To, čo zatvorenie veka urobí, závisí od napájania a obrazoviek:

| Situácia | Zatvorenie veka |
| --- | --- |
| Pripojený k napájaniu, pripojená externá obrazovka | Notebook zostane bdelý, aj keď sa externá obrazovka nakrátko odpojí |
| Pripojený k napájaniu, bez externej obrazovky | Notebook sa zamkne, ale neuspí |
| Na batériu | Notebook sa uspí ako zvyčajne |

### Usporiadanie viacerých obrazoviek

Panel displeja kreslí vaše obrazovky tam, kde sedia: potiahnite jednu k boku druhej, aby ste ju tam presunuli, a usporiadanie sa uloží spolu s ostatnými nastaveniami každého monitora.

Na všetko, čo panel nepokrýva, pridajte položky `hl.monitor` do `~/.config/hypr/monitors.lua`. Súbor sa dodáva s komentovanými príkladmi na ponechanie monitora vypnutého, režimy, ktoré panel neponúka, 10-bitovú farbu a variabilnú obnovovaciu frekvenciu a zvyšok má [dokumentácia Hyprland k monitorom](https://wiki.hypr.land/Configuring/Basics/Monitors/). Pozrieť si môžete aj [Hyprmon](https://github.com/erans/hyprmon/), ak by ste chceli TUI, ktoré vám pomôže s polohovaním viacerých obrazoviek.

Omarchy nikdy neupravuje `monitors.lua` a voľby urobené v paneli majú prednosť pred akýmkoľvek pravidlom pre ten istý monitor v ňom. Ak chcete radšej nastaviť svoje monitory celé v tom súbore, pridajte doň `omarchy_monitor_panel_settings = false` a zmeny panela vydržia len do chvíle, kým Hyprland znova nenačíta konfiguráciu.

### Presun medzi obrazovkami

Klávesy so šípkami fungujú medzi monitormi, ktoré vo vašom rozložení zdieľajú hranu. Obrazovky, ktoré sa dotýkajú len v rohu alebo medzi ktorými je medzera, nie sú susedmi, takže na prechod medzi nimi použite `Ctrl + Alt + Tab`.

| Klávesová skratka | Medzi monitormi |
| --- | --- |
| `Super + Arrow` | Presunie zameranie na monitor na tej strane, keď už tým smerom nezostáva žiadne okno |
| `Super + Shift + Arrow` | Vymení s oknom na monitore na tej strane |
| `Super + Alt + Arrow` | Presunie okno do skupiny na monitore na tej strane |
| `Super + Shift + Ctrl + Arrow` | Presunie okno na monitor na tej strane, na pracovnú plochu, ktorú zobrazuje |
| `Super + Shift + Alt + Arrow` | Presunie pracovnú plochu na monitor na tej strane, pričom si zachová svoje číslo, ak je voľné |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Presunie zameranie na ďalší alebo predchádzajúci monitor, bez ohľadu na rozloženie |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Zostanete na monitore, na ktorom ste |

### Pracovné plochy na každom monitore

Každý monitor má vlastné pracovné plochy 1 až 10, takže `Super + 1` vždy znamená prvú pracovnú plochu monitora, na ktorom ste.

Zvyšok potrebujete len vtedy, ak píšete [pravidlá pracovných plôch](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprlandu alebo pravidlá okien pre konkrétny monitor. Za scénou Hyprland stále čísluje pracovné plochy naprieč všetkými monitormi: obrazovka vášho notebooku (alebo prvý monitor) dostane 1–10, ďalší monitor 11–20 a tak ďalej a každý monitor si svoj blok zachová pri každom zapojení. Používajte tieto čísla vo svojich pravidlách, takže pracovná plocha 12 je druhou pracovnou plochou vášho druhého monitora. `~/.local/state/omarchy/monitors/workspaces` uvádza, ktorý blok má každý monitor.

### Displeje Apple

Ak používate displej Apple, bežné klávesy na jas na klávesnici fungujú automaticky aj vtedy, keď ste naň zameraní. Robí sa to prostredníctvom príkazu `asdcontrol`.

Na počítačoch Intel sa k displejom Apple pripájajte pomocou bežného kábla Thunderbolt. Na iných počítačoch bez Thunderboltu budete zvyčajne musieť použiť [kábel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), aby to fungovalo. Ten kábel je tiež to, vďaka čomu spoľahlivo fungujú reproduktory a webkamera Studio Display.

Ak používate displej Apple 6K XDR, môžete vo výpise `hyprctl monitors` vidieť fantómovú obrazovku. Môžete ju vypnúť niečím ako `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

### Aký monitor si kúpiť

Omarchy je najlepší na displeji triedy retina s podporou 2x. Práve to potrebujete na tie pekné, ostré programátorské fonty a práve na to sú optimalizované takmer všetky nové prémiové notebooky s obrazovkami s vysokým rozlíšením. Na desktop to znamená 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) alebo 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
