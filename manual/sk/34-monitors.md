# Monitory

Takmer všetko o vašich obrazovkách nastavíte na jednom mieste: na paneli zobrazenia v hornom paneli, ktorý otvoríte kliknutím na ikonu zobrazenia alebo stlačením `Super + Ctrl + D`. Nastavuje mierku, jas, rozlíšenie, obnovovaciu frekvenciu, otočenie a polohu každého monitora, plus veľkosť textu pre celú pracovnú plochu. Táto kapitola sa venuje panelu, klávesovým skratkám, ktoré s ním súvisia, a konfiguračnému súboru pre tých pár vecí, na ktoré panel nestačí.

![Panel zobrazenia s posuvníkom veľkosti textu, tlačidlami mierky od 1x do 4x a rozložením dvoch monitorov](images/monitors-display-panel.webp)

### Škálovanie

Mierka určuje, ako veľké sa všetko vykresľuje. Omarchy necháva Hyprland, aby vybral mierku pre každý monitor, takže displej s nižšou hustotou nie je nútený do 2x. Ak vám výber nevyhovuje, povedzme na 27" alebo 32" 4K, zmeňte ho:

- Vyberte mierku na paneli zobrazenia (`Super + Ctrl + D`), alebo
- Prechádzajte hlavnými mierkami (1x, 1.25x, 1.5x, 2x, 3x, 4x) pomocou `Super + /` smerom nahor a `Super + Alt + /` smerom nadol.

Tak či onak sa zmena vzťahuje len na monitor, na ktorý ste práve zameraní, takže obrazovka notebooku a externý displej môžu mať každý vlastnú mierku.

Vaše voľby na paneli sa ukladajú pre každý fyzický monitor do `~/.local/state/omarchy/monitors/settings`, takže vydržia aj po reštarte a nasledujú monitor do ktoréhokoľvek portu alebo doku, do ktorého ho nabudúce zapojíte.

#### Keď niektoré aplikácie vychádzajú príliš veľké

GTK a X11 aplikácie sú výnimkou zo škálovania pre jednotlivé monitory. Zdieľajú jednu mierku pre všetky obrazovky, nastavenú premennou prostredia s názvom `GDK_SCALE`, a kým si na paneli zobrazenia nevyberiete mierku, začínajú vykreslené pre 2x displej. Na 1080p alebo 1440p displeji preto môžu vychádzať príliš veľké.

Opravíte to tak, že pre daný monitor vyberiete na paneli 1x a potom príliš veľké aplikácie ukončíte a znova otvoríte, pretože zmena sa dostane len do aplikácií spustených po nej. (Všetky okná môžete zavrieť naraz pomocou `Ctrl + Alt + Del`!)

Keď si mierku vyberiete, `GDK_SCALE` nasleduje monitor s najnižšou mierkou, takže pri dvoch rôznych obrazovkách vychádzajú tieto aplikácie na tej hustejšej trochu malé, namiesto aby na tej druhej vychádzali príliš veľké.

### Zväčšenie alebo zmenšenie textu

Škálovanie monitora mení veľkosť všetkého. Ak chcete len väčší alebo menší _text_, použite posuvník veľkosti textu na paneli zobrazenia alebo príkaz, ktorý za ním stojí:

```
omarchy display text size 14
```

Ten berie veľkosť v pixeloch medzi 9 a 20 a posúva shell Omarchy, GTK aplikácie a váš terminál spolu, takže celá pracovná plocha zostáva v proporcii. Spustite ho bez argumentu, aby ste videli, kde ste, a `omarchy display text size reset` na návrat k predvolenej hodnote. Foot je jediný oneskorenec: nemá spôsob, ako znova načítať svoju konfiguráciu, takže spustené terminály si zachovajú starú veľkosť, kým neotvoríte nový.

### Ovládanie jasu

Jas monitora sa ovláda vyhradenými funkčnými klávesmi pre zvýšenie/zníženie jasu. Podržte `Shift` počas ich stláčania, aby ste prešli na maximálny alebo minimálny jas. Klávesy ovládajú displej, na ktorý ste zameraní, takže externé monitory sa nastavujú rovnako ako obrazovka notebooku, buď cez podsvietenie jadra, ktoré monitor sprístupňuje, alebo cez DDC/CI (štandard na ovládanie monitora cez jeho kábel).

### Rozšírenie a zrkadlenie displejov notebooku

Keď k notebooku pripojíte externú obrazovku, displej sa automaticky rozšíri. Namiesto toho to môžete zmeniť na zrkadlenie pomocou _Extend_ | _Mirror_ na paneli zobrazenia, _Trigger > Hardware_ v menu Omarchy alebo `Super + Ctrl + Alt + Delete`. Toto je obzvlášť užitočné, ak je tou externou obrazovkou projektor a chcete niečo ukazovať, zatiaľ čo pracujete.

Keď rozširujete, zatvorenie veka notebooku automaticky vypne internú obrazovku a otvorenie veka ju znova zapne. Môžete to ovládať aj ručne pomocou _Trigger > Hardware_ v menu Omarchy alebo `Super + Ctrl + Delete`.

To, čo zatvorenie veka urobí, závisí od napájania a obrazoviek:

| Situácia | Zatvorenie veka |
| --- | --- |
| Zapojené do siete, pripojená externá obrazovka | Notebook zostáva bdelý, aj keď sa externá obrazovka krátko odpojí |
| Zapojené do siete, žiadna externá obrazovka | Notebook sa zamkne, ale nezaspí |
| Na batériu | Notebook sa ako zvyčajne uspí |

### Usporiadanie viacerých obrazoviek

Panel zobrazenia kreslí vaše obrazovky tam, kde sedia: potiahnite jednu k strane druhej, aby ste ju tam presunuli, a usporiadanie sa uloží spolu s ostatnými nastaveniami každého monitora.

Pre čokoľvek, čo panel nepokrýva, pridajte položky `hl.monitor` do `~/.config/hypr/monitors.lua`. Súbor sa dodáva s komentovanými príkladmi pre ponechanie monitora vypnutého, režimy, ktoré panel neponúka, 10-bitovú farbu a variabilnú obnovovaciu frekvenciu a [dokumentácia Hyprland k monitorom](https://wiki.hypr.land/Configuring/Basics/Monitors/) má zvyšok. Môžete si tiež pozrieť [Hyprmon](https://github.com/erans/hyprmon/), ak by ste chceli TUI, ktoré vám pomôže s umiestnením viacerých obrazoviek.

Omarchy nikdy neupravuje `monitors.lua` a voľby urobené na paneli majú prednosť pred akýmkoľvek pravidlom pre ten istý monitor v ňom. Ak by ste si radšej nastavili monitory výlučne v tom súbore, pridajte doň `omarchy_monitor_panel_settings = false` a zmeny panela vydržia len do chvíle, kým Hyprland znova nenačíta konfiguráciu.

### Presúvanie medzi obrazovkami

Klávesy so šípkami fungujú medzi monitormi, ktoré zdieľajú hranu vo vašom rozložení. Obrazovky, ktoré sa dotýkajú len v rohu alebo medzi ktorými je medzera, nie sú susedmi, takže na prechod medzi nimi použite `Ctrl + Alt + Tab`.

| Klávesová skratka | Medzi monitormi |
| --- | --- |
| `Super + Arrow` | Presunie zameranie na monitor na tej strane, keď už v tom smere nezostáva žiadne okno |
| `Super + Shift + Arrow` | Vymení s oknom na monitore na tej strane |
| `Super + Alt + Arrow` | Presunie okno do skupiny na monitore na tej strane |
| `Super + Shift + Ctrl + Arrow` | Presunie okno na monitor na tej strane, na pracovnú plochu, ktorú zobrazuje |
| `Super + Shift + Alt + Arrow` | Presunie pracovnú plochu na monitor na tej strane, pričom zachová jej číslo, ak je voľné |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Presunie zameranie na ďalší alebo predchádzajúci monitor, bez ohľadu na rozloženie |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Zostanú na monitore, na ktorom ste |

### Pracovné plochy na každom monitore

Každý monitor má vlastné pracovné plochy 1 až 10, takže `Super + 1` vždy znamená prvú pracovnú plochu monitora, na ktorom ste.

Zvyšok potrebujete len vtedy, ak píšete [pravidlá pracovných plôch](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland alebo pravidlá okien pre konkrétny monitor. V pozadí Hyprland stále čísluje pracovné plochy naprieč všetkými monitormi: obrazovka vášho notebooku (alebo prvý monitor) dostane 1–10, ďalší monitor 11–20 a tak ďalej a každý monitor si svoj blok zachová pri každom zapojení. Používajte tieto čísla vo svojich pravidlách, takže pracovná plocha 12 je druhou pracovnou plochou vášho druhého monitora. `~/.local/state/omarchy/monitors/workspaces` uvádza, ktorý blok má každý monitor.

### Apple displeje

Ak používate Apple displej, bežné klávesy jasu na klávesnici fungujú automaticky aj vtedy, keď ste naň zameraní. Robí sa to cez podsvietenie jadra, keď ho displej sprístupňuje, a inak cez príkaz `asdcontrol`.

Na počítačoch Intel sa k Apple displejom pripájajte bežným káblom Thunderbolt. Na iných počítačoch bez Thunderboltu budete zvyčajne musieť použiť [kábel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), aby to fungovalo. Ten kábel je tiež tým, čo zabezpečí, aby reproduktory a webkamera Studio Display fungovali spoľahlivo.

Ak používate Apple 6K XDR displej, môžete vo výpise `hyprctl monitors` vidieť fantómovú obrazovku. Môžete ju vypnúť niečím ako `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

### Ktorý monitor si kúpiť

Omarchy je najlepší na displeji triedy retina schopnom 2x. To je to, čo potrebujete, aby ste získali tie pekné, ostré programátorské fonty, a je to to, na čo sú optimalizované takmer všetky nové prémiové notebooky s obrazovkami s vysokým rozlíšením. Na desktope to znamená 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) alebo 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
