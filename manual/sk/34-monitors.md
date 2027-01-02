# Monitory

Takmer všetko o vašich obrazovkách sa nastavuje na jednom mieste: na paneli obrazovky v hornom paneli, ktorý otvoríte kliknutím na ikonu obrazovky alebo stlačením `Super + Ctrl + D`. Nastavuje škálovanie, jas, rozlíšenie, obnovovaciu frekvenciu, otočenie a polohu každého monitora, plus veľkosť textu pre celý desktop. Táto kapitola sa venuje panelu, súvisiacim klávesovým skratkám a konfiguračnému súboru pre tých pár vecí, na ktoré panel nestačí.

![Panel obrazovky s posuvníkom veľkosti textu, tlačidlami škálovania od 1x do 4x a rozložením dvoch monitorov](images/monitors-display-panel.webp)

### Škálovanie

Škálovanie určuje, ako veľké sa všetko vykresľuje. Omarchy necháva Hyprland vybrať škálovanie pre každý monitor, takže obrazovka s nižšou hustotou nie je nútená do 2x. Ak vám zvolená hodnota nevyhovuje, povedzme na 27" alebo 32" 4K, zmeňte ju:

- Vyberte škálovanie na paneli obrazovky (`Super + Ctrl + D`), alebo
- Prechádzajte hlavnými hodnotami (1x, 1.25x, 1.5x, 2x, 3x, 4x) pomocou `Super + /` smerom nahor a `Super + Alt + /` smerom nadol.

V oboch prípadoch sa zmena vzťahuje len na monitor, na ktorý ste práve zameraní, takže obrazovka notebooku a externá obrazovka môžu mať každá svoje vlastné škálovanie.

Vaše voľby na paneli sa ukladajú pre každý fyzický monitor do `~/.local/state/omarchy/monitors/settings`, takže prežijú reštart a monitor nasledujú aj do portu alebo doku, do ktorého ho pripojíte nabudúce.

#### Keď niektoré aplikácie vyzerajú priveľké

GTK a X11 aplikácie zdieľajú jedno škálovanie pre všetky obrazovky. Omarchy nastavuje `GDK_SCALE` podľa najnižšieho škálovania pripojeného monitora, zaokrúhleného na celé číslo, a to ešte predtým, než otvoríte panel obrazovky. Na dvoch rôznych obrazovkách môžu tieto aplikácie na tej hustejšej vyzerať trochu malé.

Ak je automatické škálovanie pre vašu obrazovku nesprávne, vyberte škálovanie na paneli a reštartujte aplikácie, ktoré vyzerajú zle. Ak aplikácie otvorené zo spúšťača stále používajú staršie škálovanie, odhláste sa a znova sa prihláste. `GDK_SCALE` môžete nastaviť aj riadkom ako `hl.env("GDK_SCALE", "1")` v `~/.config/hypr/monitors.lua`. Škálovanie uložené na paneli pre pripojený monitor má prednosť.

### Zväčšenie alebo zmenšenie textu

Škálovanie monitora mení veľkosť všetkého. Ak chcete len väčší alebo menší _text_, použite posuvník veľkosti textu na paneli obrazovky alebo príkaz, ktorý za ním stojí:

```
omarchy display text size 14
```

Berie veľkosť v pixeloch medzi 9 a 20 a posúva spolu shell Omarchy, GTK aplikácie aj váš terminál, takže celý desktop zostáva v správnych proporciách. Spustite ho bez argumentu, aby ste videli, kde práve ste, a `omarchy display text size reset` na návrat k predvolenej hodnote. Foot je jediný oneskorenec: nemá ako znova načítať svoju konfiguráciu, takže bežiace terminály si ponechajú starú veľkosť, kým neotvoríte nový.

### Ovládanie jasu

Jas monitora sa ovláda vyhradenými funkčnými klávesmi na zvýšenie/zníženie jasu. Podržte počas ich stláčania `Shift`, aby ste prešli na maximálny alebo minimálny jas. Klávesy ovládajú obrazovku, na ktorú ste zameraní, takže externé monitory sa nastavujú rovnako ako obrazovka notebooku, buď cez podsvietenie jadra, ktoré monitor sprístupňuje, alebo cez DDC/CI (štandard na ovládanie monitora cez jeho kábel).

### Rozšírenie a zrkadlenie obrazoviek notebooku

Keď k notebooku pripojíte externú obrazovku, obrazovka sa automaticky rozšíri. Namiesto toho to môžete zmeniť na zrkadlenie pomocou _Extend_ | _Mirror_ na paneli obrazovky, _Trigger > Hardware_ v menu Omarchy alebo `Super + Ctrl + Alt + Delete`. Je to obzvlášť užitočné, ak je tou externou obrazovkou projektor a chcete niečo ukazovať, zatiaľ čo pracujete.

Keď rozširujete, zatvorenie veka notebooku automaticky vypne internú obrazovku a otvorenie veka ju znova zapne. Môžete to ovládať aj ručne pomocou _Trigger > Hardware_ v menu Omarchy alebo `Super + Ctrl + Delete`.

Čo spraví zatvorenie veka, závisí od napájania a obrazoviek:

| Situácia | Zatvorenie veka |
| --- | --- |
| Pripojený k napájaniu, pripojená externá obrazovka | Notebook zostane prebudený, aj keď sa externá obrazovka nakrátko odpojí |
| Pripojený k napájaniu, žiadna externá obrazovka | Notebook sa zamkne, ale neuspí sa |
| Na batériu | Notebook sa uspí ako zvyčajne |

### Usporiadanie viacerých obrazoviek

Panel obrazovky kreslí vaše obrazovky tam, kde sedia: potiahnite jednu k strane druhej, aby ste ju tam presunuli, a usporiadanie sa uloží spolu s ostatnými nastaveniami každého monitora.

Pre čokoľvek, čo panel nepokrýva, pridajte položky `hl.monitor` do `~/.config/hypr/monitors.lua`. Súbor sa dodáva so zakomentovanými príkladmi, ako nechať monitor vypnutý, pre režimy, ktoré panel neponúka, 10-bitové farby a variabilnú obnovovaciu frekvenciu, a [dokumentácia monitorov Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) obsahuje zvyšok. Pozrite si aj [Hyprmon](https://github.com/erans/hyprmon/), ak by ste chceli TUI, ktoré vám pomôže s polohovaním viacerých obrazoviek.

Omarchy nikdy neupravuje `monitors.lua` a voľby urobené na paneli majú prednosť pred akýmkoľvek pravidlom pre ten istý monitor v ňom. Ak by ste si radšej nastavili monitory úplne v tomto súbore, pridajte doň `omarchy_monitor_panel_settings = false` a zmeny z panela vydržia len do chvíle, keď Hyprland znova načíta konfiguráciu.

### Presúvanie medzi obrazovkami

Klávesy so šípkami fungujú medzi monitormi, ktoré vo vašom rozložení zdieľajú hranu. Obrazovky, ktoré sa dotýkajú len v rohu alebo medzi ktorými je medzera, nie sú susedmi, takže na prechod medzi nimi použite `Ctrl + Alt + Tab`.

| Klávesová skratka | Medzi monitormi |
| --- | --- |
| `Super + Arrow` | Presunie zameranie na monitor na tej strane, keď už tým smerom nezostáva žiadne okno |
| `Super + Shift + Arrow` | Vymení sa s oknom na monitore na tej strane |
| `Super + Alt + Arrow` | Presunie okno do skupiny na monitore na tej strane |
| `Super + Shift + Ctrl + Arrow` | Presunie okno na monitor na tej strane, na pracovnú plochu, ktorú ukazuje |
| `Super + Shift + Alt + Arrow` | Presunie pracovnú plochu na monitor na tej strane, pričom si zachová svoje číslo, ak je voľné |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Presunie zameranie na ďalší alebo predchádzajúci monitor, bez ohľadu na rozloženie |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Zostanú na monitore, na ktorom ste |

### Pracovné plochy na každom monitore

Každý monitor má svojich vlastných pracovných plôch 1 až 10, takže `Super + 1` vždy znamená prvú pracovnú plochu monitora, na ktorom ste.

Zvyšok tohto potrebujete len vtedy, ak píšete [pravidlá pracovných plôch](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland alebo pravidlá okien pre konkrétny monitor. Hyprland v pozadí stále čísluje pracovné plochy naprieč všetkými monitormi: obrazovka vášho notebooku (alebo prvý monitor) dostane 1–10, ďalší monitor 11–20 atď. a každý monitor si svoj blok zachová pri každom pripojení. Používajte tieto čísla vo svojich pravidlách, takže pracovná plocha 12 je druhou pracovnou plochou vášho druhého monitora. `~/.local/state/omarchy/monitors/workspaces` uvádza, ktorý blok má každý monitor.

### Obrazovky Apple

Ak používate obrazovku Apple, bežné klávesové skratky na jas na klávesnici fungujú automaticky aj vtedy, keď ste na ňu zameraní. Deje sa to cez podsvietenie jadra, keď ho obrazovka sprístupňuje, a inak cez príkaz `asdcontrol`.

Na počítačoch Intel sa k obrazovkám Apple pripájajte bežným káblom Thunderbolt. Na iných počítačoch bez Thunderboltu budete zvyčajne musieť použiť [kábel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), aby to fungovalo. Tento kábel zároveň zabezpečí, že reproduktory a webkamera Studio Display budú fungovať spoľahlivo.

Ak používate obrazovku Apple 6K XDR, môžete vo výpise `hyprctl monitors` vidieť fantómovú obrazovku. Môžete ju vypnúť niečím ako `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

### Ktorý monitor si kúpiť

Omarchy je najlepší na obrazovke triedy retina s podporou 2x. Presne to potrebujete na tie pekné, ostré programátorské fonty a presne na to je optimalizovaná takmer každá nová prémiová obrazovka notebookov s vysokým rozlíšením. Na desktope to znamená 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) alebo 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
