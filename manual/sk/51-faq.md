# Časté otázky

Krátke odpovede na otázky, ktoré ľudia kladú v prvých týždňoch, s odkazom na kapitolu, kde nájdeš celý príbeh. Ak je niečo skôr pokazené než neznáme, pozri si [Riešenie problémov](50-troubleshooting.md).

## Prvý deň

### Ako otvorím ponuku alebo spustím aplikáciu?

Stlač `Super + Space`. Tým otvoríš ponuku Omarchy, ktorá slúži aj ako spúšťač aplikácií: začni písať názov aplikácie a stlač `Enter`. `Super + Alt + Space` zobrazí všetky aplikácie ako mriežku. Pozri si [okná a pracovné priestory](08-navigation.md).

### Ako zatvorím okno?

`Super + W`. Presúvanie, zmenu veľkosti a zvyšok nájdeš v časti [okná a pracovné priestory](08-navigation.md).

### Ako zobrazím všetky klávesové skratky?

`Super + K` zobrazí všetky hlavné priamo na obrazovke. Úplný prehľad nájdeš v časti [klávesové skratky](10-hotkeys.md).

### Ako nainštalujem aplikáciu?

V ponuke Omarchy vyber _Install > Package_ a napíš jej názov. Ak tam nie je, skús _Install > AUR_. Pozri si [inštalácia a odstraňovanie softvéru](17-other-packages.md).

### Ako sa zbavím všetkého softvéru navyše?

Ak nechceš programy ako Obsidian alebo LibreOffice ani nič z ďalšieho predinštalovaného softvéru, odstrániš ich veľmi jednoducho:

- **Po jednom balíku:** spusti _Remove > Package_ a uvidíš každý nainštalovaný balík. Pomocou `Tab` vyber tie, ktoré chceš odstrániť, a potom pomocou `Return` odstráň všetko vybrané.
- **Webové aplikácie:** pomocou _Remove > Web App_ odstráň predinštalované webové aplikácie, ktoré nechceš.
- **Všetko naraz:** spusti _Remove > Preinstalls_ a jedným ťahom vymetieš všetky predinštalované doplnky (webové aplikácie, TUI a voliteľné aplikácie). Klávesové skratky, ktoré ich spúšťali, zmiznú spolu s nimi, takže ti zostane čistý štít väzieb, ktorý si môžeš naplniť vlastnými pod _Setup > Keyboard > Keybindings_.

### Ako vrátim aktualizáciu, ktorá sa pokazila?

Nabootuj späť do snímky, ktorú Omarchy vytvorilo pred aktualizáciou. Pozri si [snímky systému](48-system-snapshots.md).

### Ako zmením svoje heslo?

_Update > Password_ v ponuke Omarchy zmení tvoje prihlasovacie heslo a heslo disku spoločne. Pozri si [bezpečnosť](49-security.md#changing-your-passwords).

### Ako spustím Omarchy popri Windowse?

Pozri si [dual boot s Windowsom](04-dual-boot-install.md). Ak chceš namiesto toho spustiť Windows vnútri Omarchy, pozri si [Windows VM](24-windows-vm.md).

## Klávesnica, hodiny a región

### Ako prepínam medzi rozloženiami klávesnice?

Rozloženia, ktoré chceš, si vyber v ponuke Omarchy pod _Setup > Keyboard > Keyboard Inputs_, potom medzi nimi prepínaj stláčaním `Super + I` a späť sa vrátiš pomocou `Super + Shift + I`. Horná lišta zobrazí tvoje aktuálne rozloženie, keď ich máš viac než jedno, a prepínať môžeš aj kliknutím naň. Pozri si [Klávesnica, myš, trackpad](35-keyboard-mouse-trackpad.md).

### Ako zmením formát hodín na 12-hodinový?

Klikni pravým tlačidlom na hodiny v hornej lište a prepínaj medzi bežnými formátmi vrátane 12-hodinových. Formát môžeš nastaviť aj priamo:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Toto zobrazí nedeľa 10:55 AM.

### Ako zmením svoje časové pásmo?

Spusti _Setup > Region > Timezone_ v ponuke Omarchy a vyber si zo zoznamu. Ak je časové pásmo správne, ale hodiny samotné sa rozbehli, _Update > Time_ za teba reštartuje synchronizáciu času.

## Sieť a disky

### Ako zmením svoje DNS, zdieľam svoju Wi-Fi alebo skontrolujem rýchlosť pripojenia?

DNS nájdeš pod _Setup > Network > DNS_, _Setup > Network > QR Code_ zobrazí kód, ktorý môže telefón naskenovať a pripojiť sa k tvojej Wi-Fi, a _Trigger > Speed Test > Network Speed Test_ zmeria tvoje pripojenie. Pozri si [sieť](36-networking.md).

### Ako skontrolujem, aký rýchly je môj disk?

_Trigger > Speed Test > Disk Speed Test_ meria živú rýchlosť čítania a zápisu na tvojom disku, alebo `omarchy disk speedtest` z terminálu.

## Tlačiarne a displeje

### Ako pridám tlačiareň?

Tlač je nastavená a beží hneď po vybalení, ale tlačiarne v sieti sa nezobrazia samy, takže každú pridávaš sám:

1. Otvor _Print Settings_ z mriežky aplikácií (`Super + Alt + Space`).
2. Vyber _Add_ a daj tomu chvíľku na hľadanie. Tlačiareň pripojenú cez USB a väčšinu sieťových tlačiarní to nájde za teba.
3. Ak tvoja v zozname nie je, vyber _Network Printer > Internet Printing Protocol (ipp)_ a zadaj jej adresu. Vlastný displej tlačiarne alebo jej webová stránka ti povedia, čo to je, zvyčajne niečo ako `192.168.1.50` s frontom `ipp/print`.
4. Vyber _Forward_ a zvoľ ovládač. Moderná tlačiareň funguje najlepšie na bezovládačovom profile _IPP Everywhere_ a staršia chce vlastný ovládač daného modelu.

Klikni pravým tlačidlom na tlačiareň a vyber _Set as Default_, ak chceš určiť, po ktorej budú tvoje aplikácie siahať ako prvej, a _Properties_, ak chceš nastaviť veľkosť papiera, duplex a kvalitu.

Tlač do súboru PDF funguje aj úplne bez tlačiarne.

### Ako rozbehnem reproduktory + webkameru na mojom Apple Studio Display?

Človek by si myslel, že to všetko bude fungovať len pripojením USB-C, ale bohužiaľ to tak nie je. Riešenie, ktoré som našiel, aby to fungovalo spoľahlivo, je použiť [kábel WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Potom reproduktory aj webkamera fungujú ako hodinky.

Ovládanie jasu pre displeje Apple (Studio aj XDR) je zabudované, na bežných klávesoch jasu na klávesnici. Pozri si [monitory](34-monitors.md#apple-displays).

## Súbory

### Ako zmením, kam sa ukladajú snímky obrazovky alebo nahrávky obrazovky?

Uložené snímky obrazovky idú predvolene do `~/Pictures/Screenshots`. Ak chceš použiť iný adresár, pridaj toto do súboru pod `~/.config/uwsm/env.d/` (napríklad `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

To isté môžeš urobiť pre nahrávky obrazovky pomocou `OMARCHY_SCREENRECORD_DIR`.

Omasnap, nástroj na snímky obrazovky, si svoj adresár snímok obrazovky vytvorí automaticky. Adresár nahrávok obrazovky si vytvor sám, potom reštartuj Omarchy, aby ktorákoľvek zmena nadobudla účinnosť.
