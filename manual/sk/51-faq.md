# FAQ

Krátke odpovede na otázky, ktoré ľudia kladú počas prvých týždňov, s odkazom na kapitolu, kde nájdete celý príbeh. Ak je niečo skôr pokazené než neznáme, pozrite si [Riešenie problémov](50-troubleshooting.md).

## Prvý deň

### Ako otvorím menu alebo spustím aplikáciu?

Stlačte `Super + Space`. Tým otvoríte menu Omarchy, ktoré slúži aj ako spúšťač aplikácií: začnite písať názov aplikácie a stlačte `Enter`. `Super + Alt + Space` zobrazí všetky aplikácie ako mriežku. Pozrite si [okná a pracovné priestory](08-navigation.md).

### Ako zatvorím okno?

`Super + W`. Presúvanie, zmenu veľkosti a všetko ostatné nájdete v časti [okná a pracovné priestory](08-navigation.md).

### Ako zobrazím všetky klávesové skratky?

`Super + K` zobrazí všetky hlavné na obrazovke. Úplný prehľad nájdete v časti [klávesové skratky](10-hotkeys.md).

### Ako nainštalujem aplikáciu?

Vyberte _Inštalovať > Balík_ v menu Omarchy a zadajte jej názov. Ak tam nie je, skúste _Inštalovať > AUR_. Pozrite si [inštalácia a odstraňovanie softvéru](17-other-packages.md).

### Ako sa zbavím všetkého softvéru navyše?

Ak nechcete programy ako Obsidian alebo LibreOffice ani nič z ďalšieho predinštalovaného softvéru, veľmi jednoducho sa ho môžete zbaviť:

- **Jeden balík po druhom:** spustite _Odstrániť > Balík_, kde uvidíte každý nainštalovaný balík. Pomocou `Tab` vyberte tie, ktoré chcete odstrániť, a pomocou `Return` odstráňte všetko, čo ste vybrali.
- **Webové aplikácie:** pomocou _Odstrániť > Webová aplikácia_ odstráňte ktorúkoľvek z predinštalovaných webových aplikácií, ktorú nechcete.
- **Všetko naraz:** spustite _Odstrániť > Predinštalované_, čím jedným ťahom vymažete všetky predinštalované doplnky (webové aplikácie, TUI a voliteľné aplikácie). Klávesové skratky, ktoré ich spúšťali, zmiznú spolu s nimi, takže vám zostane čistý štít väzieb, ktorý si môžete naplniť vlastnými v časti _Nastavenie > Klávesnica > Klávesové skratky_.

### Ako vrátim späť aktualizáciu, ktorá sa nepodarila?

Zaveďte systém späť zo snímky, ktorú Omarchy vytvorilo pred aktualizáciou. Pozrite si [snímky systému](48-system-snapshots.md).

### Ako zmením svoje heslo?

_Aktualizácia > Heslo_ v menu Omarchy zmení vaše prihlasovacie heslo a heslo disku naraz. Pozrite si [zabezpečenie](49-security.md#changing-your-passwords).

### Ako spustím Omarchy popri Windowse?

Pozrite si [dual boot s Windowsom](04-dual-boot-install.md). Ak chcete Windows spúšťať vnútri Omarchy, pozrite si [Windows VM](24-windows-vm.md).

## Klávesnica, hodiny a región

### Ako prepínam medzi rozloženiami klávesnice?

Vyberte rozloženia, ktoré chcete, v časti _Nastavenie > Klávesnica > Rozloženia_ v menu Omarchy, potom stláčajte `Super + I` na prepínanie medzi nimi a `Super + Shift + I` na návrat späť. Horný panel zobrazuje vaše aktuálne rozloženie, keď máte viac než jedno, a prepnúť môžete aj kliknutím naň. Pozrite si [Klávesnica, myš, trackpad](35-keyboard-mouse-trackpad.md).

### Ako zmením formát hodín na 12-hodinový?

Kliknite pravým tlačidlom na hodiny v hornom paneli, čím budete prechádzať bežnými formátmi vrátane 12-hodinových. Formát môžete nastaviť aj priamo:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Zobrazí sa Nedeľa 10:55 AM.

### Ako zmením svoje časové pásmo?

Spustite _Nastavenie > Región > Časové pásmo_ v menu Omarchy a vyberte zo zoznamu. Keď cestujete, Omarchy si všimne, že miestny čas je iný, a ponúkne prepnutie. Ak je časové pásmo správne, ale hodiny samotné sa rozladili, _Aktualizácia > Čas_ za vás reštartuje synchronizáciu času.

## Sieť a disky

### Ako zmením DNS, zdieľam svoju Wi-Fi alebo skontrolujem rýchlosť pripojenia?

DNS nájdete v časti _Nastavenie > Sieť > DNS_, _Nastavenie > Sieť > QR kód_ zobrazí kód, ktorý môže telefón naskenovať a pripojiť sa k vašej Wi-Fi, a _Spustiť > Test rýchlosti > Sieť_ zmeria vaše pripojenie. Pozrite si [sieť](36-networking.md).

### Ako skontrolujem, aký rýchly je môj disk?

_Spustiť > Test rýchlosti > Disk_ zmeria aktuálnu rýchlosť čítania a zápisu na vašom disku, alebo `omarchy disk speedtest` z terminálu.

## Tlačiarne a displeje

### Ako pridám tlačiareň?

Tlač je nastavená a funguje hneď po vybalení, ale tlačiarne v sieti sa samy neobjavia, takže každú si pridávate sami:

1. Otvorte _Nastavenia tlače_ z mriežky aplikácií (`Super + Alt + Space`).
2. Zvoľte _Pridať_ a chvíľu počkajte, kým sa vyhľadá. Tlačiareň pripojená cez USB a väčšina sieťových tlačiarní sa nájde za vás.
3. Ak vaša v zozname nie je, vyberte _Sieťová tlačiareň > Internet Printing Protocol (ipp)_ a zadajte jej adresu. Vlastný displej tlačiarne alebo jej webová stránka vám povie, aká to je, zvyčajne niečo ako `192.168.1.50` s frontom `ipp/print`.
4. Zvoľte _Ďalej_ a vyberte ovládač. Moderná tlačiareň funguje najlepšie s bezovládačovým profilom _IPP Everywhere_ a staršia chce vlastný ovládač svojho modelu.

Kliknite pravým tlačidlom na tlačiareň a zvoľte _Nastaviť ako predvolenú_, aby ste vybrali, po ktorej vaše aplikácie siahnu ako prvej, a _Vlastnosti_, kde nastavíte veľkosť papiera, obojstrannú tlač a kvalitu.

Tlač do súboru PDF funguje aj bez akejkoľvek tlačiarne.

### Ako rozbehnem reproduktory + webkameru na mojom Apple Studio Display?

Človek by si myslel, že všetko by malo fungovať len po zapojení USB-C, ale bohužiaľ to tak nie je. Riešenie, ktoré som našiel a vďaka ktorému to funguje spoľahlivo, je použitie [kábla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Potom reproduktory a webkamera fungujú ako po masle.

Ovládanie jasu pre Apple displeje (Studio aj XDR) je vstavané, na bežných klávesoch na ovládanie jasu na klávesnici. Pozrite si [monitory](34-monitors.md#apple-displays).

## Súbory

### Ako zmením, kam sa ukladajú snímky obrazovky alebo nahrávky obrazovky?

Uložené snímky obrazovky idú predvolene do `~/Pictures/Screenshots`. Ak chcete použiť iný adresár, pridajte toto do súboru v `~/.config/uwsm/env.d/` (napríklad `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

To isté môžete urobiť pre nahrávky obrazovky pomocou `OMARCHY_SCREENRECORD_DIR`.

Omasnap, nástroj na snímky obrazovky, si adresár pre snímky obrazovky vytvára automaticky. Adresár pre nahrávky obrazovky si vytvorte sami, potom Omarchy reštartujte, aby sa ktorákoľvek z týchto zmien prejavila.
