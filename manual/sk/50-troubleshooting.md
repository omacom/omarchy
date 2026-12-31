# Riešenie problémov

Táto kapitola je na chvíle, keď je niečo pokazené. Nižšie nájdete svoj príznak. Otázky typu „ako mám...“ nájdete v časti [Časté otázky](51-faq.md).

Ak tu váš problém nie je, spustite v termináli `omarchy debug`. Vyberte _Upload log_ a zdieľajte odkaz v kanáli #omarchy-help na [Discorde](https://omarchy.org/discord). Ak ste offline, vyberte _Save in current directory_ a log zdieľajte, keď budete zase online.

## Inštalácia a spúšťanie

### USB kľúč sa nespustí

Pred spustením z kľúča vypnite v nastaveniach UEFI (obrazovka nastavenia firmvéru, nazývaná aj BIOS) **Secure Boot**, ale **TPM 2.0** nechajte zapnuté. S zapnutým Secure Boot sa inštalátor nespustí. Po nainštalovaní Omarchy si [Secure Boot opäť nastavíte](49-security.md#secure-boot). Pozrite si [Inštalácia Omarchy](02-getting-started.md).

### Pri štarte nemôžem zadať heslo k disku

Pravdepodobne máte Bluetooth klávesnicu. Heslo k disku sa z nej pri štarte zadať nedá, rovnako ako na PC nemôžete Bluetooth klávesnicu použiť na vstup do BIOS-u. Použite klávesnicu s káblom alebo s 2.4GHz donglom. Pozrite si [Inštalácia Omarchy](02-getting-started.md).

### Windows zmizol z ponuky zavádzania

Spustite `omarchy boot backend`, aby ste videli, aký zavádzač máte. Pri `systemd-boot` počas štartu počítača podržte `Space`, aby sa zobrazila ponuka, a ak Windows nie je v zozname, vyberte namiesto toho Windows Boot Manager z vlastnej ponuky zavádzania počítača. Pri `limine` spustite `limine-scan`, aby sa Windows pridal. Pozrite si [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows žiada kľúč na obnovenie BitLockera

To sa stane, keď sa Windows s BitLockerom spustí z ponuky zavádzania Omarchy. Spustite ho namiesto toho z vlastnej ponuky zavádzania počítača. Pozrite si [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nastavenie Secure Boot zlyhá alebo hlási chybu

Pozrite si [tabuľku riešenia problémov so Secure Boot](49-security.md#troubleshooting).

## Aktualizácie

### Aktualizácia mi rozbila systém

Vráťte sa k snímke vytvorenej tesne pred aktualizáciou: pozrite si [snímky systému](48-system-snapshots.md). Ak to nepomôže, spustite `omarchy debug`, vyberte _Upload log_ a zdieľajte odkaz v kanáli #omarchy-help na [Discorde](https://omarchy.org/discord). Ako posledná možnosť `omarchy reinstall` vráti všetky predvolené balíky a konfigurácie a prepíše vaše vlastné zmeny konfigurácie. Pozrite si [návrat k predvoleným nastaveniam](44-dotfiles.md#resetting-to-the-defaults).

## Prihlasovanie

### Moje heslo je pri prihlásení alebo sudo odmietnuté

Pravdepodobne ste ho desaťkrát zadali nesprávne a zablokovali ste sa. Blokovanie po dvoch minútach samo zmizne.

Ak máte iný správcovský účet, stlačte `Ctrl + Alt + F2`, prihláste sa doň v textovej konzole a spustite `sudo faillock --reset --user <your-username>`. Inak počkajte, kým blokovanie zmizne, a skúste to znova.

### Heslo je prijaté, ale vrátim sa na prihlasovaciu obrazovku

Pokazený súbor prostredia relácie môže zabrániť spusteniu pracovnej plochy, aj keď je vaše heslo správne. Toto sa oplatí skontrolovať najmä po úprave `~/.config/uwsm/env.d/`.

Stlačte `Ctrl + Alt + F2`, prihláste sa bežným používateľským menom a heslom a skontrolujte používateľský denník aktuálneho spustenia:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Hľadajte chybu, ktorá menuje niektorý z vašich súborov prostredia, a pred ďalším pokusom o prihlásenie tento súbor presuňte z `env.d` preč. Napríklad ak chyba menuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Závažná chyba počas behu prepísania môže zabrániť spusteniu pracovnej plochy. Obnovenie snímky systému nechá tieto súbory v `/home` tak, ako sú.

Keď sa dokážete prihlásiť, uloženú kópiu najprv opravte, až potom ju presuňte späť. `bash -n` zachytí syntaktické chyby bez spustenia súboru. Počas testovania zmien majte otvorený funkčný terminál.

### Pracovná plocha sa nespustí alebo má počítač na ňu málo pamäte

Tiny je Omarchy, z ktorého je odstránené všetko okrem správcu okien. Dostanete Hyprland s klávesovými skratkami a skutočnými oknami, malý stavový panel s pracovnými plochami, hodinami a batériou a malý spúšťač na `Super + Space`, ktorý otvára aplikácie a reštartuje alebo vypína počítač. Horný panel, panely, oznámenia a animácie zostanú vypnuté.

Chceli by ste ho v dvoch prípadoch: ako cestu späť, keď sa úplná pracovná plocha nespustí, alebo na prevádzku počítača s veľmi malou pamäťou (notebook s 2 GB, Raspberry Pi), prípadne počítača, ktorý má všetku pamäť venovať jednej úlohe, napríklad lokálnemu modelu.

Ako sa dostať dnu na jedno spustenie, keď je pracovná plocha pokazená:

1. Pri štarte počítača vyvolajte ponuku zavádzania. Pri systemd-boot podržte `Space`. Pri Limine stlačte ľubovoľnú klávesu hneď, ako sa objaví. (`omarchy boot backend` vám povedalo, ktorý máte, ešte keď všetko fungovalo; ak neviete, skúste oboje.)
2. Pri systemd-boot vyberte _Tiny Omarchy_. Pri Limine stlačte `e` pri položke Omarchy a na koniec príkazového riadka jadra pridajte `omarchy.tiny`.
3. Prihláste sa, otvorte terminál a opravte, čo je pokazené. Pri ďalšom spustení sa vráti úplná pracovná plocha.

Ako zostať v Tiny, kým nepoviete inak:

1. Otvorte ponuku System (`Super + Escape`), podržte `Ctrl` a _Reboot_ sa zmení na _Reboot into Tiny_. Alebo spustite `omarchy system tiny on`.
2. Ak sa chcete vrátiť, spustite `omarchy system tiny off`, čo reštartuje do úplnej pracovnej plochy.

`omarchy system tiny status` vám povie, v ktorom režime ste a ktorý sa spustí nabudúce.

Niekoľko vecí funguje v Tiny inak, pretože časti, ktoré ich bežne robia, nebežia:

- Zamknutie pomocou `Super + Ctrl + L`, zatvorenie veka alebo uspatie vás odhlási na prihlasovaciu obrazovku. Keď počítač nečinne stojí, nič sa nezamkne, ale na notebooku sa obrazovka po desiatich minútach bez písania alebo pohybu ukazovateľom vypne (samotné posúvanie, klikanie alebo dotyk sa nepočítajú) a ľubovoľná klávesa ju znova zapne. Videá a hry ju udržia zapnutú.
- Neexistujú žiadne oznámenia.
- Wi-Fi a Bluetooth sa nastavujú z terminálu: `nmtui` pre Wi-Fi a `omarchy bluetooth start` na zapnutie Bluetooth pred použitím `omarchy bluetooth`.
- Všetko, čo by inak vyvolalo výzvu na zadanie hesla, namiesto toho potrebuje `sudo` v termináli.
- Témy sa menia pomocou `omarchy theme set`.

## Klávesnica a displej

### Všetky moje klávesové skratky so Super prestali fungovať

Na niektorých notebookoch ASUS ROG a TUF je `Fn + Super` ľahko prehliadnuteľná kombinácia, ktorá prepína firmvérový zámok klávesy Windows (určený na hranie, aby ste náhodou neodišli z hry). Nič na obrazovke vám nepovie, že sa to stalo. Kým je zámok zapnutý, Super vôbec nič nevysiela, takže každá skratka Omarchy, ktorá používa Super, jednoducho prestane fungovať a vyzerá to, akoby sa pokazil Hyprland.

Skôr, než sa začnete hrabať v `~/.config/hypr/`, stlačte raz `Fn + Super`, a ak to Super nevráti späť, stlačte to znova, aby ste zámok nenechali zapnutý. Toto nie je Fn-lock, ktorý mení iba to, čo robí rad klávesov F.

### Niektoré aplikácie sú na mojom displeji príliš veľké alebo príliš malé

Aplikácie GTK a X11 zdieľajú jedno meradlo na všetkých displejoch. Pri pripojení viacerých obrazoviek môžu aplikácie na tej hustejšej vyzerať malé. Ak sú aplikácie príliš veľké, skontrolujte prepísanie `GDK_SCALE` v `~/.config/hypr/monitors.lua`. V paneli displeja (`Super + Ctrl + D`) vyberte meradlo pre svoj displej a dotknuté aplikácie reštartujte. Pozrite si [monitory](34-monitors.md#when-some-apps-come-out-oversized).

Pri Spotify môžete používateľské rozhranie zmenšiť pomocou `Ctrl + Minus` (a zväčšiť pomocou `Ctrl + Plus`).

## Hardvér

### Funguje všetok môj hardvér?

Spustite v termináli `omarchy rollcall`. Skontroluje veci, ktoré na novom alebo nezvyčajnom hardvéri zvyknú chýbať, a pri každej povie pass, fail alebo skip spolu s dôvodom:

| Kontrola | Prejde, keď |
| --- | --- |
| `wifi` | Adaptér Wi-Fi má ovládač a NetworkManager ho dokáže použiť |
| `bluetooth` | Ovládač Bluetooth má ovládač a je zapnutý |
| `audio-output` | Reproduktory alebo slúchadlá sa dostanú k zvukovému systému |
| `audio-input` | Vstavaný mikrofón tiež (notebooky) |
| `panel` | Vstavaná obrazovka je pripojená (notebooky) |
| `backlight` | Dá sa nastaviť jas vstavanej obrazovky (notebooky) |
| `touchpad` | Vstavaný touchpad je rozpoznaný (notebooky) |
| `graphics` | Pracovnú plochu kreslí GPU, nie CPU |
| `battery` | Dá sa čítať nabitie a stav batérie |
| `services` | Žiadna systémová služba nezlyhala |

Hardvér, ktorý váš počítač nemá, sa preskočí, a rovnako aj rádio, ktoré ste si sami vypli. Hardvér, ktorý tam je, ale nemá funkčný ovládač, je zlyhanie.

Pomenujte kontroly, ak chcete spustiť len niektoré, napríklad `omarchy rollcall wifi bluetooth`. Nič to nemení a nepotrebuje to heslo.

Správa vynecháva všetko osobné, ako sú názvy sietí, sériové čísla a vaše používateľské meno, takže ju môžete vložiť rovno do [hlásenia na GitHube](https://github.com/omacom/omarchy/issues) alebo do kanála #omarchy-help na Discorde.

### Wi-Fi, Bluetooth, zvuk alebo trackpad práve prestali fungovať

Skôr než reštartujete, skúste reštartovať len vinnú časť osve. _Update > Hardware_ v ponuke Omarchy (`Super + Space`) obsahuje Wi-Fi, Bluetooth, Audio a Trackpad a opätovné nahratie niektorej z nich vyrieši väčšinu situácií typu „pred piatimi minútami to fungovalo“: Bluetooth slúchadlá, ktoré sa nechcú znova pripojiť, trackpad, ktorý po uspatí prestal fungovať, zvuk, ktorý zmizol, keď ste odpojili monitor.

### Moje externé reproduktory nehrajú

Pravdepodobne preto, že nie sú nastavené ako primárny výstup. Kliknite na ikonu reproduktora na pravej strane horného panela a otvorí sa panel hlasitosti, kde si môžete vybrať výstupné zariadenie (a mixovať aj hlasitosti jednotlivých aplikácií).

### Reproduktory môjho notebooku znejú divne

Na niektorých notebookoch Omarchy automaticky použije ladenie reproduktorov, ktoré koriguje frekvenčnú odozvu vstavaných reproduktorov. `omarchy audio tuning status` vám povie, či je na vašom počítači nejaké aktívne, a `omarchy audio tuning off` ho vypne, ak radšej chcete počuť reproduktory bez úprav.

### Uspatie alebo hibernácia nefungujú spoľahlivo

Nie všetok hardvér spí dobre. Uspatie môžete skryť pomocou `omarchy toggle suspend` a hibernáciu odstrániť pomocou `omarchy hibernation remove`. Pozrite si [napájanie, spánok a hibernácia](37-system-sleep.md).

### Kamera na mojom Intel Macu sa nezobrazuje

Jej firmvér sa stiahne, keď bol Mac online. Pozrite si [kameru FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikácie

### Autorizačné výzvy 1Password pre SSH agenta alebo CLI sa nezobrazujú

Sú dva možné dôvody:

1. Hardvérová akcelerácia je vypnutá. Aby sa zobrazila bohatá výzva na schválenie, musí byť v 1Password zapnuté _Settings > Advanced > Use Hardware Acceleration_. Aby to začalo fungovať, je potrebný reštart.
2. Od spustenia počítača ste 1Password nespustili. Spustite ho a výzvy sa objavia.

![Rozšírené nastavenia 1Password so začiarknutou možnosťou Use Hardware Acceleration](images/troubleshooting-1password.webp)
