# Prichádzate z Macu alebo Windowsu

Ak ste strávili roky na macOS alebo Windowse, vaše prsty ovládajú sto vecí, na ktoré váš mozog už zabudol, že sa ich vôbec kedy naučil. Táto kapitola je prekladovou vrstvou: kam tieto inštinkty v Omarchy patria. Samotné funkcie sú podrobne popísané inde. Toto je len mapa.

### Super je stredom všetkého

Všetka svalová pamäť, ktorú ste si vybudovali okolo Cmd alebo klávesu Windows, sa prenáša na jeden kláves: Super. To je kláves Windows na PC klávesnici a je kotvou pre takmer každú klávesovú skratku v Omarchy.

Váš reflex na Spotlight, Raycast alebo ponuku Štart sa stáva `Super + Space`. Tým sa otvorí ponuka Omarchy, ktorá spúšťa aplikácie, mení nastavenia, inštaluje softvér, zachytáva obrazovku a robí takmer všetko ostatné. Stačí začať písať a môžete filtrovať. `Super + Alt + Space` zobrazí všetky aplikácie v jednej mriežke, tak ako to robí Launchpad. Pozrite si [okná a pracovné priestory](08-navigation.md).

### Žiadne ikony na ploche a dock sa drží bokom

Na ploche nie sú žiadne ikony, ktoré by ste museli usporadúvať. Dock tu je, ale hneď ako má pracovný priestor okno, skryje sa, kým neposuniete ukazovateľ k jeho okraju obrazovky (k spodnému, pokiaľ ho nepremiestnite). Pozrite si [dock](08-navigation.md#the-dock).

Aplikácie sa spúšťajú klávesovou skratkou alebo z ponuky: `Super + Return` pre terminál, `Super + Shift + Return` pre prehliadač a `Super + K` pre zoznam všetkého, čo je namapované.

Jediným trvalým prvkom používateľského rozhrania je [horný panel](09-the-top-bar.md), ktorý pokrýva to, čo pre vás predtým robili panel ponúk, systémová lišta a Notification Center. Takmer každý widget na ňom niečo robí pri kliknutí ľavým, pravým aj prostredným tlačidlom.

### Okná sa umiestňujú samy

Najväčší posun v myslení: okná neťaháte po obrazovke ani ich neprichytávate k poloviciam obrazovky. Otvoríte okno a zaberie celú obrazovku. Otvoríte druhé a obrazovku si rozdelia. Nikdy nemusíte loviť okno spod iného, pretože okná sa neprekrývajú.

Keď skutočne potrebujete plávajúce okno, `Super + T` prepne aktívne okno z dlaždicového usporiadania von (a späť). Najprv však dajte dlaždicovému usporiadaniu skutočnú šancu. Je srdcom celej veci. [Okná a pracovné priestory](08-navigation.md) vás ním prevedú.

Pracovné priestory vám budú povedomé: sú to macOS Spaces alebo virtuálne plochy vo Windowse, až na to, že ich budete skutočne používať, pretože `Super + 1/2/3/4` skočí priamo na jeden z nich a `Super + Shift + 1/2/3/4` tam pošle aktívne okno. Žiadne oneskorenie kvôli animácii, len okamžité skoky. To znamená, že možno nebudete potrebovať ani viac monitorov, ak ste na to boli predtým zvyknutí.

### Kopírovanie a vkladanie jednoducho funguje

Na Macu ste mali všade Cmd + C. Na Windowse ste mali všade Ctrl + C, okrem terminálu, kde vám to zabije program. Omarchy vám dáva `Super + C`, `Super + X` a `Super + V` a fungujú všade, vrátane terminálu. Pre shell sa nemusíte učiť žiadny samostatný reflex.

Ľudia z Windowsu: vaša história schránky z Win + V žije na `Super + Ctrl + V` a uchováva obrázky aj text. Pozrite si [schránku](11-unified-clipboard-history.md).

### Prekladová tabuľka

| Siahate po | V Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Start menu | `Super + Space`, ponuka Omarchy |
| AirDrop | LocalSend, cez `Super + Ctrl + S`. Pozrite si [desktopové aplikácie](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` alebo `Print Screen`. Pozrite si [snímky obrazovky a nahrávanie](14-screenshots-recording.md) |
| Zdieľanie obrazovky v hovore | Spustite ho z hovoru a potom vyberte obrazovku, okno alebo oblasť. Pozrite si [zdieľanie obrazovky](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printers & Scanners | _Print Settings_ v mriežke aplikácií (`Super + Alt + Space`). Pozrite si [ako pridám tlačiareň?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | História upozornení na `Super + Shift + Alt + ,` |
| Time Machine (pre systém) | Automatické [systémové snímky](48-system-snapshots.md) pri každej aktualizácii |
| App Store / sťahovanie inštalátora | _Install_ v ponuke alebo `omarchy pkg add`. Pozrite si [ďalšie balíčky](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ v ponuke, ktoré upravuje obyčajné konfiguračné súbory. Pozrite si [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, na `Super + Shift + F`. Pozrite si [desktopové aplikácie](20-guis.md#files) |
| Safari / Edge | Google Chrome na `Super + Shift + Return`; iný si vyberte v _Setup > Defaults > Browser_. Pozrite si [prehliadače](18-browsers.md) |
| Preview / Photos | Omaview pre obrázky, video a hudbu, Document Viewer pre PDF. Pozrite si [desktopové aplikácie](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, na `Super + Shift + N`; iný si vyberte v _Setup > Defaults > Editor_ |

### Niektoré veci sú naozaj iné

Veľa nastavení žije v textových súboroch, ktoré upravujete, nie v paneloch, cez ktoré sa preklikávate. Znie to primitívne, kým si neuvedomíte, že to znamená, že každú úpravu možno vidieť, skopírovať na váš ďalší počítač a dať pod správu verzií. Ponuka _Setup_ vás hodí priamo do správneho súboru a po dokončení reštartuje všetko, čo reštartovať treba.

Aktualizácie prichádzajú cez jeden príkaz, _Update > Omarchy_, ktorý aktualizuje samotné Omarchy aj každý balíček v systéme a najprv vytvorí snímku. Žiadne aktualizátory jednotlivých aplikácií, ktoré by vás otravovali v náhodných chvíľach. Pozrite si [aktualizácie](47-updates.md).

Softvér pochádza zo správcu balíčkov, nie zo stiahnutých inštalátorov. Pozrite si [ďalšie balíčky](17-other-packages.md).

A keď zatvoríte okno, aplikácia sa skutočne ukončí. Neexistuje žiadne macOS limbo, kde program beží ďalej bez okien. `Super + W` (alebo `Super + Q`, ak ste prišli s touto svalovou pamäťou prstov) znamená preč.

### Na hardvéri Mac

Omarchy beží dobre na Intel Macoch a na Macoch s M1, M2 a M3 s Omarchy for Apple Silicon. Pozrite si [podporu Macov](05-mac-support.md). A klávesnica je k vám milá: Omarchy nič nepremapováva a Linux zaobchádza s klávesom Command ako so Super, takže Super sedí presne tam, kde vždy bolo Cmd. Váš palec si tento presun ani nevšimne.

### Dajte tomu dva týždne

Inštinkty sa prenesú rýchlejšie, než by ste si mysleli. Raz si prebehnite kapitolu [klávesové skratky](10-hotkeys.md) a kedykoľvek vám vypadne nejaká skratka, stlačte `Super + K`. Ukáže vám ich všetky. To je jediná klávesová skratka, ktorú si skutočne musíte zapamätať.
