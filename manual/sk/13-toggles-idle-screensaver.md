# Prepínače, nečinnosť a šetrič obrazovky

Veľa z toho, čo deň čo deň meníte, vlastne nie je nastavenie. Je to režim, ktorý na hodinu zapnete a potom zase vypnete: nočné svetlo, keď pracujete dlho do noci, režim nerušiť, keď prezentujete, zostať hore, keď niečo pozeráte. Omarchy im hovorí prepínače a všetky fungujú rovnako — klávesová skratka, položka v ponuke a príkaz, všetky mieria na ten istý prepínač.

### Ponuka prepínačov

`Super + Ctrl + O` otvorí priamo _Spúšťač > Prepínače_, alebo sa tam dostanete z ponuky Omarchy (`Super + Space`). Všetko v tom zozname je prepínač, ktorý môžete prepnúť bez premýšľania o tom, kde sa stav ukladá. Prepínače toho, ako pracovná plocha vyzerá, nájdete hneď vedľa, v časti _Vzhľad_.

Z terminálu sú tie isté prepínače dostupné ako `omarchy toggle <thing>`. Spustením samotného `omarchy toggle` zobrazíte celú skupinu.

| Prepínač | Klávesová skratka | Príkaz |
| ------ | ------ | ------- |
| Nočné svetlo | — | `omarchy toggle nightlight` |
| Umlčať oznámenia | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Zostať hore (bez uzamknutia pri nečinnosti) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Zachytávanie pádov | — | `omarchy toggle crash-capture` |
| Šetrič obrazovky | — | `omarchy toggle screensaver` |
| Synchronizácia témy [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Horná lišta | `Super + Shift + Space` | `omarchy toggle bar` |
| Pracovná plocha na celú obrazovku (bez lišty, bez medzier) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animácie, rozmazanie a tiene | — | `omarchy toggle animations` |
| Touchpad | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Dotyková obrazovka | — | `omarchy device touchscreen` |
| Uspať | — | `omarchy toggle suspend` |
| Hybridná GPU | — | `omarchy device gpu hybrid` |

Prepínače touchpadu, dotykovej obrazovky a hybridnej GPU nájdete v časti _Spúšťač > Hardvér_ (`Super + Ctrl + H`) a nie v časti Prepínače, pretože sa zobrazujú len vtedy, keď taký hardvér skutočne máte. Prepínače touchpadu a dotykovej obrazovky prežijú opätovné načítanie Hyprlandu — názov vypnutého zariadenia sa uloží do malého stavového súboru, ktorý Hyprland pri spustení prečíta, aby ho znova vypol.

Vo _Vzhľade_ nájdete hornú lištu a animácie a tiež pár vecí, ktoré nie sú príkazmi `omarchy toggle`, ale správajú sa rovnako: percento batérie v lište, predvolené rozloženie pracovných plôch a v časti _Okná_ medzery medzi oknami (`Super + Shift + Backspace`) a štvorcový pomer strán pre 1 okno (`Super + Ctrl + Backspace`).

Keď Hyprland nemá GPU, pomocou ktorej by mohol kresliť, a vykresľuje namiesto toho pomocou CPU (llvmpipe), ako na Macoch, ktorých GPU ešte nie je podporovaná, vo väčšine virtuálnych počítačov alebo keď sa nepodarí načítať grafický ovládač, Omarchy na danú reláciu vypne animácie, rozmazanie a tiene a raz vám to oznámi oznámením. Cez _Vzhľad > Animácie zapnuté_ ich zapnete späť a Omarchy si to zapamätá aj pre ďalšie relácie.

Väčšina z nich je len súbor s príznakom v priečinku `~/.local/state/omarchy/toggles/`. Ak sa na niektorý chcete v skripte vetviť, `omarchy-toggle-enabled` vám poskytne návratový kód, aby ste ho nemuseli hľadať sami:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Príznaky sú pomenované podľa vypnutého stavu — `screensaver-off`, `suspend-off`, `bar-off` — takže ich prítomnosť znamená, že funkcia je vypnutá.

### Indikátory v lište

Keď je režim zapnutý, zobrazí sa vám malý symbol v strede hornej lišty vedľa hodín. To je widget indikátorov a zobrazuje nahrávanie obrazovky, čakajúce pripomienky, nočné svetlo, režim nerušiť a zostať hore a k tomu varovania, keď je zapnuté sudo bez hesla alebo prihlásenie bez hesla, alebo keď je niekto pripojený k vzdialenej relácii.

Neaktívne indikátory sú skryté. Prejdite kurzorom hneď vedľa aktívnych, tam, kde by boli skryté, a zobrazia sa stlmené, takže na niektorý môžete kliknúť a zapnúť ho bez toho, aby ste poznali jeho klávesovú skratku. Kliknutím na aktívny ho znova vypnete. Ak ich chcete radšej vidieť všetky stále, nastavte `alwaysShow` na `true` v položke `omarchy.indicators` v súbore `~/.config/omarchy/shell.json` — pozrite si [hornú lištu](05-the-top-bar.md), kde nájdete, ako sa widgety lišty konfigurujú.

### Nočné svetlo

Nočné svetlo zohreje obrazovku na 4000K a opätovným prepnutím ju vráti na 6500K. Prepnete ho z ponuky prepínačov (`Super + Ctrl + O`) alebo príkazom `omarchy toggle nightlight`. Riadi ho hyprsunset, ktorý prepínač za vás spustí, ak ešte nebeží.

V predvolenom nastavení hyprsunset s vašou obrazovkou nerobí vôbec nič. Súbor `~/.config/hypr/hyprsunset.conf` sa dodáva s profilom identity práve preto, aby displej zostal nedotknutý, kým si nezažiadate o teplo. Ak chcete radšej, aby sa prepínal podľa hodín, nahraďte ho časovým profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Potom hyprsunset spúšťajte pri prihlásení pridaním `o.launch_on_start("hyprsunset")` do súboru `~/.config/hypr/autostart.lua`. Dvojica 4000K/6500K, ktorú prepínač používa, je pevná, takže konfiguračný súbor je miestom, kam ísť, ak chcete inú teplotu.

### Nerušiť

`Super + Ctrl + Alt + ,` umlčí oznámenia. Kým je zapnutý, nevyskakujú žiadne vyskakovacie oznámenia a indikátor prečiarknutého zvončeka v lište vám pripomína, prečo pracovná plocha stíchla.

Nič sa však nestratí. Umlčané oznámenia sa zadržia: posledných pár vrátite na obrazovku pomocou `Super + Shift + Alt + ,`. Zvyšok nájdete v časti [oznámenia](10-notices.md).

Tri druhy správ sa aj tak dostanú dnu: vlastné potvrdzovacie vyskakovacie oznámenia Omarchy o niečom, čo ste práve urobili („Téma sa zmenila“, „Snímka obrazovky sa uložila“), kritické upozornenia odoslané z príkazového riadka a overovacie kódy. Chatovacie aplikácie, ktoré označujú všetko ako kritické, aby si vynútili cestu pred vás, sa nekvalifikujú.

### Nečinnosť

Správanie pri nečinnosti vlastní shell Omarchy a časovania sú najvyšším blokom `idle` v súbore `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obe čísla sú sekundy počítané od okamihu, keď ste prestali byť aktívni — nie jedno od druhého. Takže pri predvolených hodnotách sa šetrič obrazovky zobrazí po dvoch a pol minútach a uzamknutá obrazovka prevezme kontrolu po piatich minútach bez ohľadu na to, či šetrič obrazovky bežal alebo nie. Uložte súbor a shell si nové časovania prevezme okamžite.

Ak šetrič obrazovky zrušíte pred termínom uzamknutia, počíta sa to ako aktivita a čakajúce uzamknutie sa zruší. Nezostanete uzamknutí len za to, že ste sa pozreli na svoj počítač.

Ak chcete uzamykanie pri nečinnosti úplne zastaviť, `Super + Ctrl + I` — alebo `omarchy toggle idle` — zapne režim zostať hore a v lište sa zobrazí indikátor šálky kávy. Ten stlačte pred dlhou prezentáciou alebo zostavovaním, ktoré chcete sledovať. Opätovným stlačením sa vrátite do normálu. `omarchy toggle idle status` vypíše aktuálny stav ako JSON, ak ho potrebujete zo skriptu.

Toto sa týka uzamykania a šetriča obrazovky, nie napájania. Uspatie a hibernácia majú vlastné nastavenie v časti [uspanie systému](36-system-sleep.md).

### Šetrič obrazovky

Šetrič obrazovky Omarchy je ASCII art spúšťané cez náhodné textové efekty, jedna inštancia na monitor. Akýkoľvek kláves alebo pohyb myši ho ukončí.

Na požiadanie ho môžete spustiť zo _Systém > Šetrič obrazovky_ (`Super + Esc`), čo ho vynúti aj vtedy, keď ste šetrič obrazovky pri nečinnosti vypli. V predvolenom nastavení k nemu nie je priradená žiadna klávesová skratka.

`omarchy toggle screensaver` je to, čím vypnete ten pri nečinnosti, ak chcete radšej prejsť rovno z práce na uzamknutie. Akýkoľvek kláves, kliknutie, posúvanie alebo pohyb myši ho zatvorí.

Logo, ktoré kreslí, môžete zmeniť v časti _Vzhľad > Značka > Šetrič obrazovky_. Nahrajte png alebo svg a Omarchy ho prevedie do ASCII. Pozrite si [tvorbu značky](41-branding.md).

### Zamknutá obrazovka

`Super + Ctrl + L` uzamkne počítač. Spustí sa tým uzamknutá obrazovka zo shellu Omarchy, displej stmavne, rozloženie klávesnice sa resetuje na prvé, aby ste neťukali heslo v nesprávnej abecede, a — ak ho máte spustený — cestou von uzamkne 1Password.

Uzamknutá obrazovka prijíma heslo a prijme aj odtlačok prsta, keď si ho nastavíte. To a ďalšie spôsoby overovania sú popísané v časti [hardvérové overovanie](37-hardware-authentication.md).
