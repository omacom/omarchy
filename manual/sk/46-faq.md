# FAQ

### Ako prepínať medzi rozloženiami klávesnice?

Vyberte si požadované rozloženia v ponuke Omarchy v časti _Setup > Keyboard > Keyboard Inputs_, potom stláčaním `Super + I` medzi nimi prepínate dopredu a stláčaním `Super + Shift + I` dozadu. Panel zobrazí vaše aktuálne rozloženie, keď ich máte viac než jedno, a prepínať môžete aj kliknutím naň. Viac nájdete v časti [Klávesnica, myš, trackpad](34-keyboard-mouse-trackpad.md).

### Ako zmeniť formát hodín na 12-hodinový?

Kliknite pravým tlačidlom na hodiny na paneli a budete prepínať medzi bežnými formátmi vrátane 12-hodinových. Formát môžete nastaviť aj priamo:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Takto sa zobrazí Nedeľa 10:55 AM.

### Ako zmeniť časové pásmo?

Spustite _Setup > Region > Timezone_ v ponuke Omarchy a vyberte zo zoznamu. Ak je časové pásmo správne, ale hodiny samotné sa rozchádzajú, _Update > Time_ za vás reštartuje synchronizáciu času.

### Ako zmeniť DNS, zdieľať Wi-Fi alebo skontrolovať rýchlosť pripojenia?

To všetko nájdete v časti venovanej [sieťam](35-networking.md).

### Ako skontrolovať, aký rýchly je môj disk?

_Trigger > Speed Test > Disk Speed Test_ meria aktuálnu rýchlosť čítania a zápisu na vašom disku, alebo `omarchy disk speedtest` z terminálu.

### Ako pridať tlačiareň?

Tlač je nastavená a beží hneď po inštalácii a každú tlačiareň si pridáte sami z _Print Settings_ v spúšťači aplikácií (`Super + Alt + Space`).

Vyberte _Add_ a dajte tomu chvíľu na vyhľadanie: tlačiareň pripojená cez USB a väčšina sieťových tlačiarní sa nájde za vás. Ak vaša v zozname nie je, vyberte _Network Printer > Internet Printing Protocol (ipp)_ a zadajte jej adresu — nájdete ju na vlastnom displeji tlačiarne alebo na jej webovej stránke, zvyčajne niečo ako `192.168.1.50` s frontom `ipp/print`. _Forward_ potom ponúkne ovládač, pričom moderná tlačiareň funguje najlepšie s bezovládačovým profilom _IPP Everywhere_ a staršia chce vlastný ovládač daného modelu.

Kliknite pravým tlačidlom na tlačiareň a vyberte _Set as Default_, ak chcete určiť, ktorú tlačiareň majú aplikácie používať ako prvú, a _Properties_ na nastavenie veľkosti papiera, obojstrannej tlače a kvality.

Automatické vyhľadávanie, pri ktorom sa tlačiarne v sieti objavia bez pridávania, je dočasne vypnuté, kým sa prepracúva, a preto je prvý krok vyššie na vás, nie automatický. Tlač do súboru PDF funguje aj úplne bez tlačiarne.

### Ako zmeniť, kam sa ukladajú snímky obrazovky alebo nahrávky obrazovky?

Uložené snímky obrazovky idú predvolene do `~/Pictures/Screenshots`. Ak chcete použiť iný adresár, pridajte do súboru v `~/.config/uwsm/env.d/` (napríklad `~/.config/uwsm/env.d/capture`) toto:

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

To isté môžete urobiť pre nahrávky obrazovky pomocou `OMARCHY_SCREENRECORD_DIR`.

Omasnap si adresár pre snímky obrazovky vytvorí automaticky. Adresár pre nahrávky obrazovky si vytvorte sami a potom reštartujte Omarchy, aby sa ktorákoľvek zmena prostredia prejavila.

### Ako rozbehnúť reproduktory + webkameru na mojom Apple Studio Display?

Človek by čakal, že všetko bude fungovať len po pripojení cez USB C, ale bohužiaľ to tak nie je. Riešenie, ktoré som našiel a funguje spoľahlivo, je použitie [kábla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Potom reproduktory a webkamera fungujú ako po masle.

Nezabúdajte, že v Omarchy máte vstavané ovládanie jasu pre Apple displeje (Studio aj XDR) pomocou bežných klávesov na ovládanie jasu na klávesnici.

### Ako sa zbaviť všetkého prebytočného softvéru?

Ak nechcete programy ako Obsidian alebo LibreOffice ani iný predinštalovaný balast, veľmi jednoducho ho odstránite.

Spustite _Remove > Package_, kde uvidíte každý nainštalovaný balík. Potom môžete pomocou tab vybrať ktorýkoľvek balík, ktorý chcete odstrániť, a pomocou return začať odstraňovať všetko, čo ste vybrali.

A pomocou _Remove > Web App_ z ponuky Omarchy môžete odstrániť ktorúkoľvek z predinštalovaných webových aplikácií, ktoré nechcete.

Alebo spustite _Remove > Preinstalls_, čím jedným razom vymetiete všetky predinštalované doplnky — webové aplikácie, TUI a voliteľné aplikácie. Klávesové skratky, ktoré ich spúšťali, zmiznú spolu s nimi, takže vám zostane čistý štít väzieb, ktorý si môžete zaplniť vlastnými v `~/.config/hypr/bindings.lua`.

---

Pri chybách a pokazených veciach pozrite [časť Riešenie problémov](45-troubleshooting.md).
