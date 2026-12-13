# Riešenie problémov

Táto kapitola je na chvíle, keď niečo nefunguje. Nižšie nájdete svoj príznak. Otázky typu „ako mám...“ nájdete v [častých otázkach](51-faq.md).

Ak váš problém tu nie je, spustite v termináli `omarchy debug`. Vyberte _Nahrať log_ a odkaz zdieľajte v #omarchy-help na [Discord](https://omarchy.org/discord). Ak ste offline, vyberte _Uložiť do aktuálneho adresára_ a log zdieľajte, keď budete znova online.

## Inštalácia a spúšťanie

### USB kľúč sa nespustí

Pred spustením z kľúča vypnite **Secure Boot** v nastaveniach UEFI (na obrazovke nastavenia firmvéru, nazývanej aj BIOS), ale **TPM 2.0** nechajte zapnuté. Inštalátor sa so zapnutým Secure Boot nespustí. Keď bude Omarchy nainštalované, [Secure Boot znova nastavíte](49-security.md#secure-boot). Pozri [Inštalácia Omarchy](02-getting-started.md).

### Pri štarte nemôžem zadať heslo disku

Pravdepodobne používate Bluetooth klávesnicu. Heslo disku sa z nej pri štarte zadať nedá, rovnako ako na PC nemôžete Bluetooth klávesnicu použiť na vstup do BIOS. Použite klávesnicu s káblom alebo s 2.4GHz donglom. Pozri [Inštalácia Omarchy](02-getting-started.md).

### Windows zmizol zo spúšťacej ponuky

Spustite `omarchy boot backend` a zistíte, ktorý bootloader máte. Pri `systemd-boot` podržte počas štartu počítača `Space`, aby sa ponuka zobrazila, a ak Windows v zozname nie je, vyberte Windows Boot Manager z vlastnej spúšťacej ponuky počítača. Pri `limine` spustite `limine-scan` a Windows pridajte. Pozri [duálne bootovanie](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows žiada kľúč na obnovenie BitLocker

To sa stane, keď sa Windows s BitLocker spustí zo spúšťacej ponuky Omarchy. Namiesto toho ho spustite z vlastnej spúšťacej ponuky počítača. Pozri [duálne bootovanie](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nastavenie Secure Boot zlyhá alebo hlási chybu

Pozri [tabuľku na riešenie problémov so Secure Boot](49-security.md#troubleshooting).

## Aktualizácie

### Aktualizácia mi rozbila systém

Vráťte sa k snímke vytvorenej tesne pred aktualizáciou: pozri [snímky systému](48-system-snapshots.md). Ak to nepomôže, spustite `omarchy debug`, vyberte _Nahrať log_ a odkaz zdieľajte v #omarchy-help na [Discord](https://omarchy.org/discord). Ako poslednú možnosť použite `omarchy reinstall`, ktoré vráti všetky predvolené balíky a konfigurácie a prepíše vaše vlastné zmeny konfigurácie. Pozri [obnovenie predvolených nastavení](44-dotfiles.md#resetting-to-the-defaults).

## Prihlasovanie

### Pri prihlásení alebo pri sudo mi odmieta heslo

Pravdepodobne ste ho desaťkrát zadali nesprávne a účet sa uzamkol. Uzamknutie po dvoch minútach samo zmizne.

Ak máte iný správcovský účet, stlačte `Ctrl + Alt + F2`, prihláste sa doň v textovej konzole a spustite `sudo faillock --reset --user <your-username>`. Inak počkajte, kým uzamknutie zmizne, a skúste to znova.

### Heslo prijme, ale vrátim sa na prihlasovaciu obrazovku

Poškodený súbor prostredia relácie môže zabrániť spusteniu desktopu, aj keď je vaše heslo správne. Toto sa obzvlášť oplatí skontrolovať po úprave `~/.config/uwsm/env.d/`.

Stlačte `Ctrl + Alt + F2`, prihláste sa svojím bežným používateľským menom a heslom a skontrolujte používateľský denník aktuálneho štartu:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Hľadajte chybu, ktorá uvádza jeden z vašich súborov prostredia, a tento súbor pred ďalším pokusom o prihlásenie presuňte z `env.d` preč. Napríklad ak chyba uvádza `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Fatálna chyba počas spustenia prepísania môže zabrániť spusteniu desktopu. Obnovenie systémovej snímky nechá tieto súbory v `/home` tak, ako sú.

Keď sa budete môcť prihlásiť, uloženú kópiu pred presunutím späť opravte. `bash -n` zachytí syntaktické chyby bez spustenia súboru. Počas testovania zmien majte otvorený funkčný terminál.

### Desktop sa nespustí alebo má stroj naň príliš málo pamäte

Tiny je Omarchy, z ktorého je odstránené všetko okrem správcu okien. Dostanete Hyprland so svojimi klávesovými skratkami a skutočnými oknami, malý stavový panel s pracovnými plochami, hodinami a batériou a malý spúšťač na `Super + Space`, ktorý otvára aplikácie a reštartuje alebo vypína systém. Horný panel, panely, oznámenia a animácie zostanú vypnuté.

Budete ho chcieť v dvoch prípadoch: ako cestu späť, keď sa úplný desktop nespustí, alebo na prevádzku stroja s veľmi malým množstvom pamäte (2 GB laptop, Raspberry Pi) alebo stroja, ktorý má všetku svoju pamäť poskytnúť jednej úlohe, napríklad lokálnemu modelu.

Ako sa dostať dnu na jeden štart, keď je desktop pokazený:

1. Počas štartu počítača vyvolajte spúšťaciu ponuku. Pri systemd-boot podržte `Space`. Pri Limine stlačte ľubovoľnú klávesu hneď, ako sa objaví. (`omarchy boot backend` vám povedalo, ktorý máte, ešte keď všetko fungovalo; ak neviete, skúste oboje.)
2. Pri systemd-boot vyberte _Tiny Omarchy_. Pri Limine stlačte na položke Omarchy `e` a na koniec príkazového riadku jadra pridajte `omarchy.tiny`.
3. Prihláste sa, otvorte terminál a opravte, čo je pokazené. Pri ďalšom štarte bude znova úplný desktop.

Ako zostať v Tiny, kým nepoviete inak:

1. Otvorte ponuku System (`Super + Escape`), podržte `Ctrl` a _Reboot_ sa zmení na _Reboot into Tiny_. Alebo spustite `omarchy system tiny on`.
2. Ak sa chcete vrátiť, spustite `omarchy system tiny off`, čím sa systém reštartuje do úplného desktopu.

`omarchy system tiny status` vám povie, v ktorom režime ste a ktorý bude pri ďalšom štarte.

Niekoľko vecí v Tiny funguje inak, pretože časti, ktoré ich bežne robia, nebežia:

- Uzamknutie pomocou `Super + Ctrl + L`, zatvorenie veka alebo uspatie vás odhlási na prihlasovaciu obrazovku. Keď stroj nečinne stojí, nič sa neuzamkne, ale na laptope sa obrazovka po desiatich minútach bez písania alebo pohybu ukazovateľom vypne (samotné posúvanie, klikanie alebo dotyk sa nepočítajú) a ľubovoľná klávesa ju znova zapne. Videá a hry ju udržia zapnutú.
- Nie sú žiadne oznámenia.
- Wi-Fi a Bluetooth sa nastavujú z terminálu: `nmtui` pre Wi-Fi a `omarchy bluetooth start` na zapnutie Bluetooth pred použitím `omarchy bluetooth`.
- Všetko, čo by vyvolalo výzvu na zadanie hesla, namiesto toho potrebuje `sudo` v termináli.
- Témy sa menia pomocou `omarchy theme set`.

## Klávesnica a displej

### Všetky moje klávesové skratky so Super prestali fungovať

Na niektorých laptopoch ASUS ROG a TUF je `Fn + Super` ľahko prehliadnuteľná kombinácia, ktorá prepína firmvérový zámok klávesy Windows (určený na hranie, aby ste hru omylom neopustili). Na obrazovke vám nič nepovie, že sa to stalo. Kým je zámok zapnutý, Super nevysiela vôbec nič, takže každá klávesová skratka Omarchy, ktorá používa Super, jednoducho prestane fungovať a vyzerá to, akoby sa pokazil Hyprland.

Stlačte `Fn + Super` raz, skôr než sa začnete hrabať v `~/.config/hypr/`, a ak to Super nevráti, stlačte ho znova, aby ste zámok nenechali zapnutý. Toto nie je Fn-lock, ktorý mení iba to, čo robí rad F kláves.

### Niektoré aplikácie sú na mojom displeji obrovské

Aplikácie GTK a X11 sa na začiatku vykresľujú pre displej 2x. Ak máte displej 1x, vyberte preň 1x v paneli displeja (`Super + Ctrl + D`) a potom reštartujte každú aplikáciu, ktorá je príliš veľká. Pozri [monitory](34-monitors.md#when-some-apps-come-out-oversized).

Pri Spotify môžete použiť `Ctrl + Minus` na zmenšenie používateľského rozhrania (a `Ctrl + Plus` na jeho zväčšenie).

## Hardvér

### Funguje všetok môj hardvér?

Spustite v termináli `omarchy rollcall`. Skontroluje veci, ktoré na novom alebo nezvyčajnom hardvéri zvyknú chýbať, a pri každej povie prešla, zlyhala alebo preskočená, aj s dôvodom:

| Kontrola | Prejde, keď |
| --- | --- |
| `wifi` | Adaptér Wi-Fi má ovládač a NetworkManager ho môže používať |
| `bluetooth` | Ovládač Bluetooth má ovládač a je zapnutý |
| `audio-output` | Reproduktory alebo slúchadlá dosiahnu zvukový systém |
| `audio-input` | Zabudovaný mikrofón tiež (laptopy) |
| `panel` | Zabudovaná obrazovka je pripojená (laptopy) |
| `backlight` | Jas zabudovanej obrazovky sa dá nastaviť (laptopy) |
| `touchpad` | Zabudovaný touchpad je zistený (laptopy) |
| `graphics` | Desktop vykresľuje GPU, nie CPU |
| `battery` | Dá sa prečítať nabitie a stav batérie |
| `services` | Žiadna systémová služba nezlyhala |

Hardvér, ktorý váš stroj nemá, sa preskočí, rovnako ako rádio, ktoré ste si sami vypli. Hardvér, ktorý je prítomný bez funkčného ovládača, je zlyhanie.

Uveďte kontroly, aby sa spustili iba niektoré, napríklad `omarchy rollcall wifi bluetooth`. Nič to nezmení a nepotrebujete heslo.

Správa vynecháva všetko osobné, ako sú názvy sietí, sériové čísla a vaše používateľské meno, takže ju môžete vložiť priamo do [hlásenia na GitHub](https://github.com/omacom/omarchy/issues) alebo do #omarchy-help na Discord.

### Wi-Fi, Bluetooth, zvuk alebo trackpad práve prestali fungovať

Skôr než reštartujete, skúste reštartovať iba príslušnú časť samotnú. _Update > Hardware_ v ponuke Omarchy (`Super + Space`) obsahuje Wi-Fi, Bluetooth, Audio a Trackpad a opätovné nahratie jednej z nich vyrieši väčšinu situácií typu „pred piatimi minútami to fungovalo“: Bluetooth slúchadlá, ktoré sa nechcú znova pripojiť, trackpad, ktorý po uspatí prestal fungovať, zvuk, ktorý zmizol, keď ste odpojili monitor.

### Moje externé reproduktory nehrajú

Pravdepodobne preto, že nie sú nastavené ako primárny výstup. Kliknite na ikonu reproduktora na pravej strane horného panela a otvorí sa panel hlasitosti, kde si môžete vybrať výstupné zariadenie (a tiež miešať hlasitosti jednotlivých aplikácií).

### Reproduktory môjho laptopu znejú čudne

Na niektorých laptopoch Omarchy automaticky použije ladenie reproduktorov, ktoré koriguje frekvenčnú odozvu zabudovaných reproduktorov. `omarchy audio tuning status` vám povie, či je na vašom stroji aktívne, a `omarchy audio tuning off` ho vypne, ak chcete radšej počuť reproduktory bez úprav.

### Uspatie alebo hibernácia nefungujú spoľahlivo

Nie všetok hardvér spí dobre. Uspatie môžete skryť pomocou `omarchy toggle suspend` a hibernáciu odstrániť pomocou `omarchy hibernation remove`. Pozri [napájanie, spánok a hibernácia](37-system-sleep.md).

### Kamera na mojom Intel Macu sa nezobrazuje

Jej firmvér sa stiahne, keď bude Mac online. Pozri [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikácie

### Autorizačné výzvy 1Password pre SSH agenta alebo CLI sa nezobrazujú

Sú dva možné dôvody:

1. Hardvérová akcelerácia je vypnutá. Aby sa zobrazila bohatá výzva na schválenie, musí byť v 1Password zapnuté _Settings > Advanced > Use Hardware Acceleration_. Aby to začalo fungovať, je potrebný reštart.
2. Od spustenia systému ste 1Password nespustili. Spustite ho a výzvy sa zobrazia.

![Rozšírené nastavenia 1Password so začiarknutým Use Hardware Acceleration](images/troubleshooting-1password.webp)
