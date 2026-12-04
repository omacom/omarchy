# Riešenie problémov

### Aktualizáciou som si rozbil systém!

Najprv skúste [vrátiť systém](47-system-snapshots.md) do verzie pred vašou nedávnou aktualizáciou. Ak to nepomôže, použite `omarchy-debug` na zdieľanie svojho problému v kanáli #omarchy-help na Discorde. A ak zlyhá aj to, môžete preinštalovať predvolené konfigurácie a balíky pomocou `omarchy-reinstall`.

### Prečo sú niektoré aplikácie na mojom displeji také veľké?

Omarchy predpokladá pre aplikácie GTK a X11 displej s vysokým rozlíšením a mierkou 2x, takže nastavuje `GDK_SCALE` na 2, kým si v paneli displeja (`Super + Ctrl + D`) nevyberiete mierku. Ak ste na displeji s mierkou 1x a aplikácie GTK alebo X11 vychádzajú príliš veľké, vyberte preň v paneli displeja 1x, alebo pridajte `hl.env("GDK_SCALE", "1")` do `~/.config/hypr/monitors.lua` (a potom reštartujte každú aplikáciu, ktorá je príliš veľká). Pozrite si [príručku o monitoroch](33-monitors.md).

Pri Spotify môžete použiť `Ctrl + Minus` na zmenšenie používateľského rozhrania (a `Ctrl + Plus` na jeho zväčšenie).

### Prečo mi prestali fungovať všetky klávesové skratky s klávesom Super?

Na niektorých notebookoch ASUS ROG a TUF je `Fn + Super` ľahko prehliadnuteľná kombinácia, ktorá prepína firmvérový zámok klávesu Windows (určený na hranie, aby ste omylom neopustili hru). Nič na obrazovke vám nepovie, že sa to stalo. Kým je zámok zapnutý, Super nevysiela vôbec nič — takže každá skratka Omarchy, ktorá používa Super, jednoducho prestane fungovať a vyzerá to, akoby sa pokazil Hyprland.

Stlačte raz `Fn + Super`, skôr než sa začnete hrabať v `~/.config/hypr/`, a ak to Super nevráti späť, stlačte ho znova, aby ste nenechali zámok zapnutý. Toto nie je Fn-lock, ktorý mení iba to, čo robí rad F-klávesov.

### Moje Wi-Fi, Bluetooth, audio alebo trackpad práve prestali fungovať

Skôr než reštartujete, skúste reštartovať len problematický subsystém samostatne. _Update > Hardware_ v menu Omarchy má Wi-Fi, Bluetooth, Audio a Trackpad a opätovné načítanie jedného z nich vyrieši väčšinu situácií typu „pred piatimi minútami to fungovalo“ — Bluetooth headset, ktorý sa nechce znova pripojiť, trackpad, ktorý po uspávaní prestal reagovať, zvuk, ktorý zmizol, keď ste odpojili monitor.

### Prečo moje externé reproduktory nehrajú?

Pravdepodobne preto, že nie sú nastavené ako primárny výstup. Kliknite na ikonu reproduktora na pravej strane panela a otvorí sa vyskakovacie okno hlasitosti, kde si môžete vybrať výstupné zariadenie (a tiež miešať hlasitosti jednotlivých aplikácií).

### Reproduktory môjho notebooku znejú divne

Na niektorých notebookoch Omarchy automaticky použije ladenie reproduktorov, ktoré koriguje frekvenčnú odozvu vstavaných reproduktorov. `omarchy audio tuning status` vám povie, či je nejaké na vašom počítači aktívne, a `omarchy audio tuning off` ho vypne, ak chcete reproduktory počuť bez úprav.

### Prečo sa nemôžem prihlásiť ani použiť sudo so svojím heslom?

Pravdepodobne ste ho desaťkrát zadali nesprávne a zablokovali ste sa. Blokovanie sa po dvoch minútach samo zruší. Ak nemôžete čakať a deje sa to na uzamknutej obrazovke, môžete stlačiť `CTRL + ALT + F2` na spustenie nového TTY, kde sa môžete prihlásiť ako root, a potom spustiť `faillock --reset --user [your-username]`. Tým sa blokovanie resetuje a môžete pokračovať.

### Heslo je prijaté, ale vrátim sa na prihlasovaciu obrazovku

Poškodený súbor prostredia relácie môže zabrániť spusteniu pracovnej plochy, aj keď je vaše heslo správne. Toto sa obzvlášť oplatí skontrolovať po úprave `~/.config/uwsm/env.d/`.

Stlačte `Ctrl + Alt + F2`, prihláste sa svojím bežným používateľským menom a heslom a skontrolujte používateľský denník aktuálneho spustenia systému:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Hľadajte chybu, ktorá menuje jeden z vašich súborov prostredia, napríklad `bad substitution`, tesne pred správou, že sa nenašla značka výstupu prostredia. Skôr než sa znova pokúsite prihlásiť, presuňte ten súbor preč z `env.d`. Napríklad ak chyba menuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM preskočí súbor s chybou syntaxe, ale závažná chyba, ktorá sa prejaví až počas behu súboru, ako napríklad `bad substitution`, môže stále zabrániť spusteniu pracovnej plochy. Vrátenie systémového snapshotu tieto súbory neopraví, pretože `/home` sa nevracia späť.

Keď sa budete môcť prihlásiť, opravte uloženú kópiu, skôr než ju presuniete späť. `sh -n` zachytí chyby syntaxe bez spustenia súboru, ale nedokáže zachytiť každú chybu, ktorá nastane pri jeho načítaní. Pri testovaní zmien majte otvorený funkčný terminál.

### Prečo sa mi nezobrazujú autorizačné výzvy 1Password pre 1Password SSH Agent / CLI?

Môže sa to stať z 2 dôvodov:

Aby sa zobrazila bohatá výzva na schválenie, musí byť zapnuté Settings > Advanced > Use Hardware Acceleration. _Poznámka: Aby to začalo fungovať, je potrebný reštart._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Alebo ak ste od spustenia systému nespustili 1Password, výzva sa nezobrazí.
