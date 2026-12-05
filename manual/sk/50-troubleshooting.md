# Riešenie problémov

Táto kapitola je pre prípady, keď niečo nefunguje. Nájdite nižšie svoj príznak. Otázky typu „ako urobiť...“ nájdete v [častých otázkach](51-faq.md).

Ak váš problém tu nie je, spustite v termináli `omarchy debug`. Vyberte _Upload log_ a zdieľajte odkaz v #omarchy-help na [Discorde](https://omarchy.org/discord). Ak ste offline, vyberte _Save in current directory_ a log zdieľajte, keď budete znova online.

## Inštalácia a spúšťanie

### USB kľúč sa nespustí

Vypnite **Secure Boot** v nastaveniach UEFI (obrazovka nastavenia firmvéru, nazývaná aj BIOS) pred spustením z kľúča, ale **TPM 2.0** nechajte zapnuté. Inštalátor sa so zapnutým Secure Boot nespustí. Po nainštalovaní Omarchy si Secure Boot znova [nastavíte](49-security.md#secure-boot). Pozrite si [Inštalácia Omarchy](02-getting-started.md).

### Nemôžem zadať heslo k disku pri spustení

Pravdepodobne používate Bluetooth klávesnicu. Heslo k disku sa z nej pri spustení zadať nedá, rovnako ako na PC nemôžete Bluetooth klávesnicu použiť na vstup do BIOS-u. Použite klávesnicu s káblom alebo s 2.4GHz donglom. Pozrite si [Inštalácia Omarchy](02-getting-started.md).

### Windows zmizol z ponuky zavádzania

Spustite `omarchy boot backend`, aby ste zistili, ktorý bootloader máte. Pri `systemd-boot` podržte počas štartu počítača `Space`, aby sa zobrazila ponuka, a ak Windows nie je v zozname, vyberte namiesto toho Windows Boot Manager z vlastnej ponuky zavádzania počítača. Pri `limine` spustite `limine-scan`, aby ste Windows pridali. Pozrite si [duálne zavádzanie systému](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows žiada kľúč na obnovenie BitLocker

Stane sa to, keď sa Windows s BitLockerom spustí z ponuky zavádzania Omarchy. Spustite ho namiesto toho z vlastnej ponuky zavádzania počítača. Pozrite si [duálne zavádzanie systému](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nastavenie Secure Boot zlyhá alebo hlási chybu

Pozrite si [tabuľku riešenia problémov so Secure Boot](49-security.md#troubleshooting).

## Aktualizácie

### Aktualizácia mi rozbila systém

Vráťte sa k snímke vytvorenej tesne pred aktualizáciou: pozrite si [snímky systému](48-system-snapshots.md). Ak to nepomôže, spustite `omarchy debug`, vyberte _Upload log_ a zdieľajte odkaz v #omarchy-help na [Discorde](https://omarchy.org/discord). Ako poslednú možnosť `omarchy reinstall` vráti všetky predvolené balíky a konfigurácie a prepíše vaše vlastné zmeny konfigurácie. Pozrite si [obnovenie predvolených nastavení](44-dotfiles.md#resetting-to-the-defaults).

## Prihlasovanie

### Moje heslo je pri prihlásení alebo pri sudo odmietnuté

Pravdepodobne ste ho desaťkrát zadali nesprávne a účet sa zablokoval. Blokovanie sa samo zruší po dvoch minútach.

Ak máte iný účet správcu, stlačte `Ctrl + Alt + F2`, prihláste sa doň v textovej konzole a spustite `sudo faillock --reset --user <your-username>`. V opačnom prípade počkajte, kým blokovanie vyprší, a skúste to znova.

### Moje heslo je prijaté, ale vrátim sa na prihlasovaciu obrazovku

Rozbitý súbor prostredia relácie môže zabrániť spusteniu pracovnej plochy, aj keď je vaše heslo správne. Toto sa oplatí skontrolovať najmä po úprave `~/.config/uwsm/env.d/`.

Stlačte `Ctrl + Alt + F2`, prihláste sa bežným používateľským menom a heslom a skontrolujte používateľský denník aktuálneho zavedenia systému:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Hľadajte chybu s názvom niektorého z vašich súborov prostredia, napríklad `bad substitution`, tesne pred správou, že sa nenašla značka výstupu prostredia. Pred ďalším pokusom o prihlásenie tento súbor presuňte z `env.d`. Napríklad ak chyba uvádza `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, správca relácie, ktorý spúšťa pracovnú plochu, súbor s chybou syntaxe preskočí, ale závažná chyba, ktorá sa prejaví až počas behu súboru, napríklad `bad substitution`, môže aj tak zabrániť spusteniu pracovnej plochy. Obnovenie snímky systému tieto súbory neopraví, pretože `/home` sa neobnovuje.

Keď sa budete môcť prihlásiť, opravte uloženú kópiu predtým, než ju presuniete späť. `sh -n` zachytí chyby syntaxe bez spustenia súboru, ale nedokáže zachytiť každú chybu, ktorá nastane pri jeho načítaní. Počas testovania zmien majte otvorený funkčný terminál.

### Pracovná plocha sa nespustí alebo má počítač na ňu príliš málo pamäte

Tiny je Omarchy bez všetkého okrem správcu okien. Získate Hyprland s klávesovými skratkami a skutočnými oknami, malý stavový panel s pracovnými plochami, hodinami a batériou a malý spúšťač na `Super + Space`, ktorý otvára aplikácie a reštartuje alebo vypína počítač. Horný panel, panely, oznámenia a animácie zostanú vypnuté.

Chceli by ste ho v dvoch prípadoch: ako cestu späť, keď sa plná pracovná plocha nespustí, alebo na prevádzku počítača s veľmi malou pamäťou (2 GB laptop, Raspberry Pi) alebo takého, ktorý má všetku pamäť venovať jednej úlohe, napríklad lokálnemu modelu.

Ako sa dostať dnu na jedno zavedenie, keď je pracovná plocha pokazená:

1. Počas štartu počítača vyvolajte ponuku zavádzania. Pri systemd-boot podržte `Space`. Pri Limine stlačte ľubovoľnú klávesu hneď, ako sa objaví. (`omarchy boot backend` vám povedal, ktorý máte, ešte keď všetko fungovalo; ak neviete, skúste oba spôsoby.)
2. Pri systemd-boot vyberte _Tiny Omarchy_. Pri Limine stlačte `e` na položke Omarchy a na koniec príkazového riadka jadra pridajte `omarchy.tiny`.
3. Prihláste sa, otvorte terminál a opravte, čo je pokazené. Pri ďalšom zavedení bude znova plná pracovná plocha.

Ako zostať v Tiny, kým nepoviete inak:

1. Otvorte ponuku System (`Super + Escape`), podržte `Ctrl` a _Reboot_ sa zmení na _Reboot into Tiny_. Alebo spustite `omarchy system tiny on`.
2. Na návrat spustite `omarchy system tiny off`, čo reštartuje do plnej pracovnej plochy.

`omarchy system tiny status` vám povie, v ktorom režime ste a ktorý bude pri ďalšom zavedení.

Niekoľko vecí funguje v Tiny inak, pretože časti, ktoré ich bežne robia, nebežia:

- Zamknutie pomocou `Super + Ctrl + L`, zatvorenie veka alebo uspanie vás odhlási na prihlasovaciu obrazovku. Keď počítač nečinne stojí, nič sa nezamkne.
- Nie sú žiadne oznámenia.
- Wi-Fi a Bluetooth sa nastavujú z terminálu: `nmtui` pre Wi-Fi a `omarchy bluetooth start` na zapnutie Bluetooth pred použitím `omarchy bluetooth`.
- Čokoľvek, čo by vyvolalo výzvu na heslo, namiesto toho potrebuje `sudo` v termináli.
- Témy sa menia pomocou `omarchy theme set`.

## Klávesnica a displej

### Všetky moje klávesové skratky so Super prestali fungovať

Na niektorých laptopoch ASUS ROG a TUF je `Fn + Super` ľahko prehliadnuteľná kombinácia, ktorá prepína firmvérový zámok klávesy Windows (určený na hranie, aby ste hru omylom neopustili). Nič na obrazovke vám nepovie, že sa to stalo. Kým je zámok zapnutý, Super nevydáva vôbec nič, takže každá skratka Omarchy používajúca Super jednoducho prestane fungovať a vyzerá to, akoby sa pokazil Hyprland.

Stlačte raz `Fn + Super`, skôr než sa začnete hrabať v `~/.config/hypr/`, a ak to Super nevráti, stlačte ju znova, aby ste zámok nenechali zapnutý. Toto nie je Fn-lock, ktorý mení len správanie radu klávesov F.

### Niektoré aplikácie sú na mojom displeji obrovské

Aplikácie GTK a X11 sa na začiatku vykresľujú pre 2x displej. Ak ste na 1x displeji, vyberte preň 1x v paneli displeja (`Super + Ctrl + D`) a potom reštartujte každú aplikáciu, ktorá je príliš veľká. Pozrite si [monitory](34-monitors.md#when-some-apps-come-out-oversized).

Pri Spotify môžete použiť `Ctrl + Minus` na zmenšenie používateľského rozhrania (a `Ctrl + Plus` na jeho zväčšenie).

## Hardvér

### Funguje všetok môj hardvér?

Spustite v termináli `omarchy rollcall`. Skontroluje veci, ktoré na novom alebo nezvyčajnom hardvéri zvyknú chýbať, a pri každej uvedie pass, fail alebo skip aj s dôvodom:

| Kontrola | Úspešná, keď |
| --- | --- |
| `wifi` | Adaptér Wi-Fi má ovládač a NetworkManager ho dokáže používať |
| `bluetooth` | Radič Bluetooth má ovládač a je zapnutý |
| `audio-output` | Reproduktory alebo slúchadlá sú dostupné zvukovému systému |
| `audio-input` | Vstavaný mikrofón tiež (laptopy) |
| `panel` | Vstavaná obrazovka je pripojená (laptopy) |
| `backlight` | Jas vstavanej obrazovky sa dá nastaviť (laptopy) |
| `touchpad` | Vstavaný touchpad je rozpoznaný (laptopy) |
| `graphics` | Pracovnú plochu vykresľuje GPU, nie CPU |
| `battery` | Stav nabitia a kondíciu batérie možno prečítať |
| `services` | Žiadna systémová služba nezlyhala |

Hardvér, ktorý váš počítač nemá, sa preskočí, a rovnako aj rádio, ktoré ste si sami vypli. Hardvér, ktorý je prítomný bez funkčného ovládača, je zlyhanie.

Pomenujte kontroly, aby ste spustili len niektoré, napríklad `omarchy rollcall wifi bluetooth`. Nič nemení a nepotrebuje heslo.

Správa vynecháva všetko osobné, ako názvy sietí, sériové čísla a vaše používateľské meno, takže ju môžete vložiť priamo do [hlásenia na GitHube](https://github.com/omacom/omarchy/issues) alebo do #omarchy-help na Discorde.

### Wi-Fi, Bluetooth, zvuk alebo trackpad práve prestali fungovať

Pred reštartom skúste reštartovať danú súčasť samostatne. _Update > Hardware_ v ponuke Omarchy (`Super + Space`) obsahuje Wi-Fi, Bluetooth, Audio a Trackpad a opätovné načítanie niektorej z nich vyrieši väčšinu situácií typu „pred piatimi minútami to fungovalo“: Bluetooth slúchadlá, ktoré sa nechcú znova pripojiť, trackpad, ktorý po uspávaní prestal reagovať, zvuk, ktorý zmizol po odpojení monitora.

### Moje externé reproduktory nehrajú

Pravdepodobne preto, že nie sú nastavené ako primárny výstup. Kliknite na ikonu reproduktora na pravej strane horného panela a otvorí sa panel hlasitosti, kde si môžete vybrať výstupné zariadenie (a miešať aj hlasitosti jednotlivých aplikácií).

### Reproduktory môjho laptopu znejú divne

Na niektorých laptopoch Omarchy automaticky použije ladenie reproduktorov, ktoré koriguje frekvenčnú odozvu vstavaných reproduktorov. `omarchy audio tuning status` vám povie, či je na vašom počítači nejaké aktívne, a `omarchy audio tuning off` ho vypne, ak chcete radšej počuť reproduktory bez úprav.

### Uspávanie alebo hibernácia nefungujú spoľahlivo

Nie všetok hardvér spí dobre. Uspávanie môžete skryť pomocou `omarchy toggle suspend` a hibernáciu odstrániť pomocou `omarchy hibernation remove`. Pozrite si [napájanie, spánok a hibernácia](37-system-sleep.md).

### Kamera na mojom Intel Macu sa nezobrazuje

Jej firmvér sa stiahne, keď bol Mac online. Pozrite si [kameru FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikácie

### Výzvy na autorizáciu 1Password pre SSH agenta alebo CLI sa nezobrazujú

Existujú dva možné dôvody:

1. Hardvérová akcelerácia je vypnutá. Aby sa zobrazila bohatá výzva na schválenie, musí byť v 1Password zapnuté _Settings > Advanced > Use Hardware Acceleration_. Aby to začalo fungovať, je potrebný reštart.
2. Od spustenia počítača ste 1Password nespustili. Spustite ho a výzvy sa objavia.

![Rozšírené nastavenia 1Password so začiarknutým Use Hardware Acceleration](images/troubleshooting-1password.webp)
