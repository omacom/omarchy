# Přicházíte z Macu nebo Windows

Pokud jste strávili roky na macOS nebo Windows, vaše prsty znají stovku věcí, u kterých váš mozek už zapomněl, že se je vůbec kdy učil. Tahle kapitola je překladová vrstva: kam tyhle instinkty v Omarchy míří. Samotné funkce jsou do hloubky popsané jinde. Tohle je jen mapa.

### Super je středem všeho

Veškerá svalová paměť, kterou jste si vybudovali kolem Cmd nebo klávesy Windows, se přenáší na jedinou klávesu: Super. Je to klávesa Windows na PC klávesnici a je kotvou pro téměř každou klávesovou zkratku v Omarchy.

Váš reflex na Spotlight, Raycast nebo nabídku Start se stává `Super + Space`. To otevře nabídku Omarchy, která spouští aplikace, mění nastavení, instaluje software, zachytává obrazovku a dělá skoro všechno ostatní. Začněte psát a filtrujete. `Super + Alt + Space` zobrazí všechny aplikace v jedné mřížce, tak jako to dělá Launchpad. Viz [okna a pracovní plochy](08-navigation.md).

### Žádné ikony na ploše a dock se drží stranou

Na ploše nejsou žádné ikony k uspořádávání. Dock tu je, ale jakmile má pracovní plocha okno, skryje se, dokud nenatlačíte ukazatel k jeho okraji obrazovky (ke spodnímu, pokud ho nepřesunete). Viz [dock](08-navigation.md#the-dock).

Aplikace se spouštějí klávesovou zkratkou nebo z nabídky: `Super + Return` pro terminál, `Super + Shift + Return` pro prohlížeč a `Super + K` pro seznam všeho, co je namapované.

Jediným trvalým prvkem uživatelského rozhraní je [horní lišta](09-the-top-bar.md), která pokrývá to, co pro vás dřív dělaly lišta nabídek, systémová lišta a Notification Center. Téměř každý widget na ní něco dělá při kliknutí levým, pravým i prostředním tlačítkem.

### Okna se umisťují sama

Největší změna v myšlení: okna nepřetahujete ani nepřichytáváte k polovinám obrazovky. Otevřete okno a zabere celou obrazovku. Otevřete druhé a obrazovku si rozdělí. Nikdy nelovíte okno zpod jiného, protože okna se nepřekrývají.

Když opravdu potřebujete plovoucí okno, `Super + T` přepne aktivní okno z dlaždicového režimu ven (a zase zpět). Ale dejte dlaždicím nejdřív pořádnou šanci. Je to srdce celé věci. [Okna a pracovní plochy](08-navigation.md) vás tím provedou.

Pracovní plochy vám budou povědomé: jsou to Spaces z macOS nebo virtuální plochy z Windows, jen je budete skutečně používat, protože `Super + 1/2/3/4` skočí rovnou na jednu z nich a `Super + Shift + 1/2/3/4` tam pošle aktivní okno. Žádné zpoždění animace, jen okamžité skoky. To znamená, že možná ani nebudete potřebovat víc monitorů, pokud jste na to byli dřív zvyklí.

### Kopírování a vkládání prostě funguje

Na Macu jste měli všude Cmd + C. Na Windows jste měli všude Ctrl + C, kromě terminálu, kde vám to zabije program. Omarchy vám dává `Super + C`, `Super + X` a `Super + V` a fungují všude, včetně terminálu. Nemusíte se pro shell učit žádný zvláštní reflex.

Lidi z Windows: vaše historie schránky z Win + V žije na `Super + Ctrl + V` a ukládá kromě textu i obrázky. Viz [schránka](11-unified-clipboard-history.md).

### Překladová tabulka

| Po čem saháte | V Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / nabídka Start | `Super + Space`, nabídka Omarchy |
| AirDrop | LocalSend, přes `Super + Ctrl + S`. Viz [desktopové aplikace](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` nebo `Print Screen`. Viz [snímky obrazovky a nahrávání](14-screenshots-recording.md) |
| Sdílení obrazovky v hovoru | Spusťte ho z hovoru a pak vyberte obrazovku, okno nebo oblast. Viz [sdílení obrazovky](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Tiskárny a skenery | _Print Settings_ v mřížce aplikací (`Super + Alt + Space`). Viz [jak přidám tiskárnu?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Historie oznámení na `Super + Shift + Alt + ,` |
| Time Machine (pro systém) | Automatické [snímky systému](48-system-snapshots.md) při každé aktualizaci |
| App Store / stahování instalátoru | _Install_ v nabídce, nebo `omarchy pkg add`. Viz [další balíčky](17-other-packages.md) |
| Nastavení systému / Ovládací panely | _Setup_ v nabídce, které upravuje obyčejné konfigurační soubory. Viz [dotfiles](44-dotfiles.md) |
| Finder / Průzkumník souborů | Files, na `Super + Shift + F`. Viz [desktopové aplikace](20-guis.md#files) |
| Safari / Edge | Google Chrome na `Super + Shift + Return`; jiný vyberete v _Setup > Defaults > Browser_. Viz [prohlížeče](18-browsers.md) |
| Preview / Fotky | Omaview pro obrázky, video a hudbu, Document Viewer pro PDF. Viz [desktopové aplikace](20-guis.md#omaview) |
| TextEdit / Poznámkový blok | Plain, na `Super + Shift + N`; jiný vyberete v _Setup > Defaults > Editor_ |

### Některé věci jsou opravdu jiné

Spousta nastavení žije v textových souborech, které upravujete, ne v panelech, kterými se proklikáváte. Zní to primitivně, dokud si neuvědomíte, že to znamená, že každou úpravu můžete vidět, zkopírovat na svůj další stroj a dát do správy verzí. Nabídka _Setup_ vás hodí rovnou do správného souboru a po dokončení restartuje, co restart potřebuje.

Aktualizace přicházejí přes jediný příkaz, _Update > Omarchy_, který aktualizuje samotné Omarchy i každý balíček v systému a nejdřív pořídí snímek. Žádné aktualizační nástroje jednotlivých aplikací, které by vás otravovaly v náhodnou chvíli. Viz [aktualizace](47-updates.md).

Software pochází ze správce balíčků, ne ze stažených instalátorů. Viz [další balíčky](17-other-packages.md).

A když okno zavřete, aplikace se skutečně ukončí. Neexistuje žádné limbo z macOS, kde program běží dál bez oken. `Super + W` (nebo `Super + Q`, pokud jste s touhle prstovou pamětí přišli) znamená pryč.

### Na hardwaru Mac

Omarchy běží dobře na Macích s Intelem a na Macích M1, M2 a M3 s Omarchy for Apple Silicon. Viz [podpora Maců](05-mac-support.md). A klávesnice je na vás hodná: Omarchy nic nepřemapovává a Linux zachází s klávesou Command jako se Super, takže Super sedí přesně tam, kde vždycky bylo Cmd. Váš palec si přesunu nevšimne.

### Dejte tomu dva týdny

Ty instinkty se přenesou rychleji, než byste čekali. Jednou si prolétněte kapitolu [klávesové zkratky](10-hotkeys.md) a kdykoli vám nějaká vazba vypadne, stiskněte `Super + K`. Ukáže vám je všechny. To je jediná klávesová zkratka, kterou si skutečně musíte zapamatovat.
