# Riešenie problémov

Táto kapitola je na prípad, keď je niečo pokazené. Nižšie nájdite svoj príznak. Otázky typu „ako mám...“ nájdete v [často kladených otázkach](51-faq.md).

Ak tu váš problém nie je, spustite v termináli `omarchy debug`. Vyberte _Nahrať log_ a odkaz zdieľajte v #omarchy-help na platforme [Discord](https://omarchy.org/discord). Ak ste offline, vyberte _Uložiť v aktuálnom adresári_ a log zdieľajte, keď budete znova online.

## Inštalácia a spúšťanie

### USB kľúč sa nespustí

Pred spustením z kľúča vypnite **Secure Boot** v nastaveniach UEFI (obrazovka nastavenia firmvéru, nazývaná aj BIOS), ale **TPM 2.0** nechajte zapnuté. Inštalátor sa so zapnutým Secure Boot nespustí. Po nainštalovaní Omarchy si [Secure Boot znova nastavíte](49-security.md#secure-boot). Pozrite si [Inštalácia Omarchy](02-getting-started.md).

### Nemôžem zadať heslo disku pri štarte

Pravdepodobne máte Bluetooth klávesnicu. Heslo disku sa z nej pri štarte zadať nedá, rovnako ako na PC nemôžete Bluetooth klávesnicou vstúpiť do BIOS. Použite klávesnicu s káblom alebo s 2.4GHz donglom. Pozrite si [Inštalácia Omarchy](02-getting-started.md).

### Windows zmizol z ponuky zavádzania

Spustite `omarchy boot backend` a zistíte, ktorý zavádzač máte. Pri `systemd-boot` podržte počas štartu počítača `Space`, aby sa zobrazila ponuka, a ak tam Windows nie je uvedený, vyberte radšej Windows Boot Manager z vlastnej ponuky zavádzania počítača. Pri `limine` spustite `limine-scan`, aby sa Windows pridal. Pozrite si [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows žiada kľúč na obnovenie BitLocker

To sa stáva, keď sa Windows s BitLocker spustí z ponuky zavádzania Omarchy. Spustite ho radšej z vlastnej ponuky zavádzania počítača. Pozrite si [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nastavenie Secure Boot zlyhá alebo hlási chybu

Pozrite si [tabuľku riešenia problémov so Secure Boot](49-security.md#troubleshooting).

## Aktualizácie

### Aktualizácia mi rozbila systém

Vráťte sa k snímke vytvorenej tesne pred aktualizáciou: pozrite si [snímky systému](48-system-snapshots.md). Ak to nepomôže, spustite `omarchy debug`, vyberte _Nahrať log_ a odkaz zdieľajte v #omarchy-help na platforme [Discord](https://omarchy.org/discord). Ako poslednú možnosť `omarchy reinstall` vráti všetky predvolené balíčky a konfigurácie a prepíše vaše vlastné zmeny konfigurácie. Pozrite si [obnovenie predvolených nastavení](44-dotfiles.md#resetting-to-the-defaults).

## Prihlasovanie

### Moje heslo pri prihlásení alebo pri sudo odmieta

Pravdepodobne ste ho desaťkrát zadali nesprávne a účet sa vám zablokoval. Blokovanie po dvoch minútach samo zmizne.

Ak máte iný správcovský účet, stlačte `Ctrl + Alt + F2`, prihláste sa doň v textovej konzole a spustite `sudo faillock --reset --user <your-username>`. Inak počkajte, kým blokovanie zmizne, a skúste to znova.

### Heslo mi prijme, ale vrátim sa na prihlasovaciu obrazovku

Pokazený súbor prostredia relácie môže zabrániť spusteniu pracovnej plochy, aj keď je vaše heslo správne. Toto sa oplatí skontrolovať najmä po úprave `~/.config/uwsm/env.d/`.

Stlačte `Ctrl + Alt + F2`, prihláste sa bežným používateľským menom a heslom a skontrolujte používateľský žurnál aktuálneho štartu:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Hľadajte chybu, ktorá pomenúva niektorý z vašich súborov prostredia, napríklad `bad substitution`, tesne pred správou, že sa nenašla značka výstupu prostredia. Pred ďalším pokusom o prihlásenie presuňte daný súbor preč z `env.d`. Ak chyba napríklad pomenúva `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, správca relácie, ktorý spúšťa pracovnú plochu, preskočí súbor so syntaktickou chybou, ale fatálna chyba, ktorá sa prejaví až počas behu súboru, napríklad `bad substitution`, môže spusteniu pracovnej plochy stále zabrániť. Vrátenie snímky systému tieto súbory neopraví, pretože `/home` sa nevracia.

Keď sa budete môcť prihlásiť, uloženú kópiu pred presunutím späť opravte. `sh -n` odhalí syntaktické chyby bez spustenia súboru, ale nedokáže odhaliť každú chybu, ktorá nastane pri jeho načítaní ako zdroja. Počas testovania zmien majte otvorený fungujúci terminál.

### Pracovná plocha sa nespustí alebo má stroj na ňu príliš málo pamäte

Tiny je Omarchy, z ktorého je odstránené všetko okrem správcu okien. Dostanete Hyprland s klávesovými skratkami a skutočnými oknami, malý stavový panel s pracovnými plochami, hodinami a batériou a malý spúšťač na `Super + Space`, ktorý otvára aplikácie a reštartuje alebo vypína. Horný panel, panely, oznámenia a animácie zostanú vypnuté.

Chceli by ste ho v dvoch prípadoch: ako cestu späť, keď sa úplná pracovná plocha nespustí, alebo na prevádzku stroja s veľmi malou pamäťou (2 GB notebook, Raspberry Pi), prípadne stroja, ktorý má všetku pamäť dať jednej úlohe, napríklad lokálnemu modelu.

Ak sa chcete dostať dnu na jeden štart, keď je pracovná plocha pokazená:

1. Počas štartu počítača vyvolajte ponuku zavádzania. Pri systemd-boot podržte `Space`. Pri Limine stlačte ľubovoľnú klávesu hneď, ako sa objaví. (Ktorý máte, vám povedal `omarchy boot backend` vtedy, keď ešte všetko fungovalo; ak neviete, skúste oboje.)
2. Pri systemd-boot vyberte _Tiny Omarchy_. Pri Limine stlačte `e` na položke Omarchy a na koniec príkazového riadka jadra pridajte `omarchy.tiny`.
3. Prihláste sa, otvorte terminál a opravte, čo je pokazené. Nasledujúci štart bude znova úplná pracovná plocha.

Ak chcete zostať v Tiny, kým nepoviete inak:

1. Otvorte ponuku System (`Super + Escape`), podržte `Ctrl` a _Reštartovať_ sa zmení na _Reštartovať do Tiny_. Alebo spustite `omarchy system tiny on`.
2. Na návrat spustite `omarchy system tiny off`, čím sa reštartuje do úplnej pracovnej plochy.

`omarchy system tiny status` vám povie, v ktorom ste a ktorý bude nasledujúci štart.

Niekoľko vecí funguje v Tiny inak, pretože časti, ktoré ich bežne robia, nebežia:

- Zamknutie pomocou `Super + Ctrl + L`, zatvorenie veka alebo uspávanie vás odhlási na prihlasovaciu obrazovku. Keď stroj sedí nečinne, nič sa nezamkne, ale na notebooku sa obrazovka po desiatich minútach bez písania alebo pohybu ukazovateľom vypne (samotné posúvanie, klikanie alebo dotyk sa nepočítajú) a ľubovoľná klávesa ju znova zapne. Videá a hry ju udržia zapnutú.
- Nie sú žiadne oznámenia.
- Wi-Fi a Bluetooth sa nastavujú z terminálu: `nmtui` pre Wi-Fi a `omarchy bluetooth start` na zapnutie Bluetooth pred použitím `omarchy bluetooth`.
- Všetko, čo by vyskočilo s výzvou na heslo, namiesto toho potrebuje `sudo` v termináli.
- Témy sa menia pomocou `omarchy theme set`.

## Klávesnica a displej

### Všetky moje klávesové skratky so Super prestali fungovať

Na niektorých notebookoch ASUS ROG a TUF je `Fn + Super` ľahko prehliadnuteľná kombinácia, ktorá prepína zámok klávesy Windows vo firmvéri (určený na hranie, aby ste náhodou neodišli z hry). Nič na obrazovke vám nepovie, že sa to stalo. Kým je zámok zapnutý, Super nevydáva vôbec nič, takže každá skratka Omarchy, ktorá používa Super, jednoducho prestane fungovať a vyzerá to, akoby sa pokazil Hyprland.

Stlačte raz `Fn + Super` skôr, ako sa začnete hrabať v `~/.config/hypr/`, a ak to Super nevráti, stlačte to znova, aby ste zámok nenechali zapnutý. Toto nie je Fn-lock, ktorý mení iba to, čo robí rad klávesov F.

### Niektoré aplikácie sú na mojom displeji obrovské

Aplikácie GTK a X11 sa na začiatku vykresľujú pre displej 2x. Ak máte displej 1x, vyberte preň 1x v paneli displeja (`Super + Ctrl + D`) a potom reštartujte každú aplikáciu, ktorá je príliš veľká. Pozrite si [monitory](34-monitors.md#when-some-apps-come-out-oversized).

Pri Spotify môžete používateľské rozhranie zmenšiť pomocou `Ctrl + Minus` (a zväčšiť pomocou `Ctrl + Plus`).

## Hardvér

### Funguje mi všetok hardvér?

Spustite v termináli `omarchy rollcall`. Skontroluje veci, ktoré na novom alebo nezvyčajnom hardvéri zvyknú chýbať, a pri každej povie pass, fail alebo skip spolu s dôvodom:

| Kontrola | Úspešná, keď |
| --- | --- |
| `wifi` | Adaptér Wi-Fi má ovládač a NetworkManager ho môže používať |
| `bluetooth` | Radič Bluetooth má ovládač a je napájaný |
| `audio-output` | Reproduktory alebo slúchadlá dosiahnu do zvukového systému |
| `audio-input` | Zabudovaný mikrofón tiež (notebooky) |
| `panel` | Zabudovaná obrazovka je pripojená (notebooky) |
| `backlight` | Jas zabudovanej obrazovky sa dá nastaviť (notebooky) |
| `touchpad` | Zabudovaný touchpad je rozpoznaný (notebooky) |
| `graphics` | Pracovnú plochu vykresľuje GPU, nie CPU |
| `battery` | Dá sa prečítať nabitie a stav batérie |
| `services` | Nezlyhala žiadna systémová služba |

Hardvér, ktorý váš stroj nemá, sa preskočí, rovnako aj rádio, ktoré ste sami vypli. Hardvér, ktorý tam je, ale nemá fungujúci ovládač, je zlyhanie.

Pomenujte kontroly, ak chcete spustiť len niektoré, napríklad `omarchy rollcall wifi bluetooth`. Nič to nemení a nepotrebuje to heslo.

Správa vynecháva všetko osobné, napríklad názvy sietí, sériové čísla a vaše používateľské meno, takže ju môžete vložiť priamo do [hlásenia chyby na GitHub](https://github.com/omacom/omarchy/issues) alebo do #omarchy-help na platforme Discord.

### Wi-Fi, Bluetooth, zvuk alebo trackpad práve prestali fungovať

Skôr ako reštartujete, skúste reštartovať samotný problematický kus. _Aktualizácia > Hardvér_ v ponuke Omarchy (`Super + Space`) má Wi-Fi, Bluetooth, Zvuk a Trackpad a opätovné načítanie jedného z nich vyrieši väčšinu situácií typu „pred piatimi minútami to fungovalo“: Bluetooth slúchadlá, ktoré sa nechcú znova pripojiť, trackpad, ktorý po uspávaní prestal fungovať, zvuk, ktorý zmizol, keď ste odpojili monitor.

### Moje externé reproduktory nehrajú

Pravdepodobne preto, že nie sú nastavené ako primárny výstup. Kliknite na ikonu reproduktora na pravej strane horného panela a otvorí sa panel hlasitosti, kde si môžete vybrať výstupné zariadenie (a tiež miešať hlasitosti jednotlivých aplikácií).

### Reproduktory môjho notebooku znejú čudne

Na niektorých notebookoch Omarchy automaticky použije ladenie reproduktorov, ktoré koriguje frekvenčnú odozvu zabudovaných reproduktorov. `omarchy audio tuning status` vám povie, či je nejaké na vašom stroji aktívne, a `omarchy audio tuning off` ho vypne, ak chcete reproduktory počuť radšej bez úprav.

### Uspávanie alebo hibernácia nefungujú spoľahlivo

Nie všetok hardvér dobre spí. Uspávanie môžete skryť pomocou `omarchy toggle suspend` a hibernáciu odstrániť pomocou `omarchy hibernation remove`. Pozrite si [napájanie, spánok a hibernácia](37-system-sleep.md).

### Kamera na mojom Intel Macu sa nezobrazuje

Jej firmvér sa stiahne, keď bol Mac online. Pozrite si [kameru FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikácie

### Výzvy na autorizáciu 1Password pre SSH agenta alebo CLI sa nezobrazujú

Sú dva možné dôvody:

1. Hardvérová akcelerácia je vypnutá. Aby sa zobrazila bohatá výzva na schválenie, musí byť v 1Password zapnuté _Nastavenia > Pokročilé > Use Hardware Acceleration_. Aby to začalo fungovať, je potrebný reštart.
2. Od spustenia ste 1Password nespustili. Spustite ho a výzvy sa objavia.

![Pokročilé nastavenia 1Password so začiarknutou možnosťou Use Hardware Acceleration](images/troubleshooting-1password.webp)
