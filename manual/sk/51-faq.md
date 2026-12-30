# Často kladené otázky

Krátke odpovede na otázky, ktoré ľudia kladú v prvých týždňoch, s odkazom na kapitolu, kde nájdete celý príbeh. Ak je niečo skôr pokazené než neznáme, pozrite si [Riešenie problémov](50-troubleshooting.md).

## Prvý deň

### Ako otvorím ponuku alebo spustím aplikáciu?

Stlačte `Super + Space`. Tým sa otvorí ponuka Omarchy, ktorá slúži aj ako spúšťač aplikácií: začnite písať názov aplikácie a stlačte `Enter`. `Super + Alt + Space` zobrazí všetky aplikácie ako mriežku. Pozrite si [okná a pracovné plochy](08-navigation.md).

### Ako zatvorím okno?

`Super + W`. Presúvanie, zmenu veľkosti a zvyšok nájdete v časti [okná a pracovné plochy](08-navigation.md).

### Ako zobrazím všetky klávesové skratky?

`Super + K` zobrazí všetky hlavné skratky na obrazovke. Úplný prehľad nájdete v časti [klávesové skratky](10-hotkeys.md).

### Ako nainštalujem aplikáciu?

V ponuke Omarchy vyberte _Install > Package_ a zadajte jej názov. Ak tam nie je, skúste _Install > AUR_. Pozrite si [inštalácia a odstraňovanie softvéru](17-other-packages.md).

### Ako sa zbavím všetkého softvéru navyše?

Ak nechcete programy ako Obsidian alebo LibreOffice ani nič z ďalšieho predinštalovaného softvéru, môžete ho veľmi jednoducho odstrániť:

- **Jeden balík po druhom:** spustite _Remove > Package_, aby ste videli každý nainštalovaný balík. Pomocou `Tab` vyberte tie, ktoré chcete odstrániť, a potom pomocou `Return` odstráňte všetko vybrané.
- **Webové aplikácie:** pomocou _Remove > Web App_ odstráňte predinštalované webové aplikácie, ktoré nechcete.
- **Všetko naraz:** spustite _Remove > Preinstalls_, čím jedným ťahom vymažete všetky predinštalované doplnky (webové aplikácie, TUI a voliteľné aplikácie). Klávesové skratky, ktoré ich spúšťali, s nimi zmiznú, takže vám zostane čistý štít väzieb, ktorý si môžete naplniť vlastnými v časti _Setup > Keyboard > Keybindings_.

### Ako vrátim aktualizáciu, ktorá sa nepodarila?

Spustite systém späť zo snímky, ktorú Omarchy vytvorilo pred aktualizáciou. Pozrite si [snímky systému](48-system-snapshots.md).

### Ako zmením svoje heslo?

_Update > Password_ v ponuke Omarchy zmení vaše prihlasovacie heslo a heslo disku naraz. Pozrite si [bezpečnosť](49-security.md#changing-your-passwords).

### Ako spustím Omarchy popri Windowse?

Pozrite si [duálne spustenie s Windowsom](04-dual-boot-install.md). Ak chcete Windows spustiť radšej vnútri Omarchy, pozrite si [Windows VM](24-windows-vm.md).

## Klávesnica, hodiny a región

### Ako prepínam medzi rozloženiami klávesnice?

Vyberte si požadované rozloženia v ponuke Omarchy v časti _Setup > Keyboard > Layouts_, potom ich prepínajte stláčaním `Super + I` a späť prejdete pomocou `Super + Shift + I`. Horný panel zobrazí vaše aktuálne rozloženie, keď ich máte viac než jedno, a prepínať môžete aj kliknutím naň. Pozrite si [Klávesnica, myš, trackpad](35-keyboard-mouse-trackpad.md).

### Ako zmením formát hodín na 12-hodinový?

Kliknite pravým tlačidlom na hodiny v hornom paneli a prepínajte medzi bežnými formátmi vrátane 12-hodinových. Formát môžete nastaviť aj priamo:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Zobrazí sa nedeľa 10:55 AM.

### Ako zmením svoje časové pásmo?

Spustite _Setup > Region > Timezone_ v ponuke Omarchy a vyberte zo zoznamu. Ak je časové pásmo správne, ale hodiny samotné sa rozchádzajú, _Update > Time_ za vás reštartuje synchronizáciu času.

## Sieť a disky

### Ako zmením DNS, zdieľam Wi-Fi alebo skontrolujem rýchlosť pripojenia?

DNS nájdete v časti _Setup > Network > DNS_, _Setup > Network > QR Code_ zobrazí kód, ktorý môže telefón naskenovať a pripojiť sa k vašej Wi-Fi, a _Trigger > Speed Test > Network_ zmeria vaše pripojenie. Pozrite si [sieť](36-networking.md).

### Ako skontrolujem, aký rýchly je môj disk?

_Trigger > Speed Test > Disk_ meria aktuálnu rýchlosť čítania a zápisu na vašom disku, alebo použite `omarchy disk speedtest` z terminálu.

## Tlačiarne a displeje

### Ako pridám tlačiareň?

Tlač je nastavená a funguje hneď od začiatku, ale tlačiarne v sieti sa samy nezobrazujú, takže každú pridávate sami:

1. Otvorte _Print Settings_ z mriežky aplikácií (`Super + Alt + Space`).
2. Vyberte _Add_ a dajte tomu chvíľu na vyhľadanie. Tlačiareň pripojenú cez USB a väčšinu sieťových tlačiarní to nájde za vás.
3. Ak vaša v zozname nie je, vyberte _Network Printer > Internet Printing Protocol (ipp)_ a zadajte jej adresu. Vlastný displej tlačiarne alebo jej webová stránka vám povie, aká to je, zvyčajne niečo ako `192.168.1.50` s frontom `ipp/print`.
4. Vyberte _Forward_ a zvoľte ovládač. Moderná tlačiareň funguje najlepšie s bezovládačovým profilom _IPP Everywhere_ a staršia chce vlastný ovládač pre daný model.

Kliknite pravým tlačidlom na tlačiareň a vyberte _Set as Default_, ak chcete určiť, po ktorej vaše aplikácie siahnu ako prvej, a _Properties_, ak chcete nastaviť veľkosť papiera, duplex a kvalitu.

Tlač do súboru PDF funguje aj bez akejkoľvek tlačiarne.

### Ako rozbehnem reproduktory + webkameru na mojom Apple Studio Display?

Človek by čakal, že to všetko bude fungovať len po zapojení cez USB-C, ale bohužiaľ to tak nie je. Riešenie, ktoré som našiel a funguje spoľahlivo, je použitie [kábla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Potom reproduktory a webkamera fungujú bezchybne.

Ovládanie jasu pre displeje Apple (Studio aj XDR) je zabudované na bežných klávesoch na ovládanie jasu klávesnice. Pozrite si [monitory](34-monitors.md#apple-displays).

## Súbory

### Ako zmením, kam sa ukladajú snímky obrazovky alebo záznamy obrazovky?

Uložené snímky obrazovky idú predvolene do `~/Pictures/Screenshots`. Ak chcete použiť iný adresár, pridajte toto do súboru v adresári `~/.config/uwsm/env.d/` (napríklad `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

To isté môžete urobiť pre záznamy obrazovky pomocou `OMARCHY_SCREENRECORD_DIR`.

Omasnap, nástroj na snímky obrazovky, si adresár pre snímky obrazovky vytvára automaticky. Adresár pre záznamy obrazovky si vytvorte sami a potom reštartujte Omarchy, aby sa ktorákoľvek zmena prejavila.
