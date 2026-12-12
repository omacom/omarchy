# Bližnjice na tipkovnici

To je referenca za vsako bližnjico, ki jo nastavi Omarchy. Ni je treba znati na pamet: `Super + K` prikaže vse glavne bližnjice na zaslonu (`Super + Alt + K` za tiste za Tmux in `Super + Ctrl + K` za tiste za Herdr). Če šele začenjaš, najprej preberi [okna in delovni prostori](08-navigation.md).

Super je tipka Windows na tipkovnici za PC in Command na tipkovnici za Mac.

## Kako so bližnjice razporejene

Vsaka bližnjica je na ravni, ki jo določajo njeni modifikatorji, in vsaka raven ima eno nalogo. Zato se bližnjice ne mešajo med seboj in običajno lahko uganeš, kje kaj živi.

| Raven | Kaj živi tam | Primeri |
| --- | --- | --- |
| `Super + key` | Sistem: okna, delovni prostori, postavitve in glavni meniji | `Super + Space` meni Omarchy, `Super + W` zapri okno, `Super + F` cel zaslon |
| `Super + Shift + key` | Aplikacije | `Super + Shift + B` brskalnik, `Super + Shift + E` e-pošta, `Super + Shift + N` urejevalnik |
| `Super + Ctrl + key` | Plošče in sistemski meniji | `Super + Ctrl + A` zvok, `Super + Ctrl + N` omrežje, `Super + Ctrl + C` meni za zajem |
| `Super + Ctrl + Alt + key` | Hitra dejanja in obvestila | `Super + Ctrl + Alt + T` prikaži čas, `Super + Ctrl + Alt + B` baterija, `Super + Ctrl + Alt + C` posnetek zaslona |

Dodajanje tipke `Alt` bližnjici da različico iste stvari, nikoli nekaj nepovezanega:

- `Super + Shift + B` odpre brskalnik; `Super + Shift + Alt + B` odpre zasebno okno
- `Super + Shift + E` odpre e-pošto; `Super + Shift + Alt + E` začne novo
- `Super + F` preklopi na cel zaslon; `Super + Alt + F` preklopi na celotno širino
- `Super + Ctrl + C` odpre meni za zajem; `Super + Ctrl + Alt + C` preskoči meni in naredi posnetek zaslona

Ko dodaš bližnjico:

1. Najprej izberi raven glede na to, kaj počne, nato izberi tipko.
2. Ne premikaj obstoječe bližnjice, da bi naredil prostor. Poišči prosto tipko na pravi ravni.
3. Tipko `Alt` uporabi samo za različico bližnjice brez nje.

Nekaj bližnjic krši ta pravila, ker so priročne. `Shift` s puščico ali `Tab` premika ali obrača, namesto da bi odprla aplikacijo, tipke `Print`, predstavnostne tipke, `Alt + Tab` in `Ctrl + Alt + Del` pa delujejo tako kot povsod drugje. So izjeme, ne vzorci za kopiranje.

Če ti privzeta nastavitev ne ustreza (recimo, da želiš `Super + Shift + S` za posnetke zaslona kot v Windows), jo ponovno veži v _Setup > Keyboard > Keybindings_ v meniju Omarchy.

## Krmarjenje

Sprehod skozi te možnosti najdeš v [okna in delovni prostori](08-navigation.md).

### Meniji in pomoč

| Bližnjica | Funkcija |
| --- | --- |
| `Super + Space` | Meni Omarchy (aplikacije in vse ostalo) |
| `Super + Alt + Space` | Mreža aplikacij |
| `Super + D` | Zaženi ali ustavi pogovor z agentom (za konec reci "stop") |
| `Super + Escape` | Sistemski meni (zaustavitev, ponovni zagon itd.) |
| `Super + Ctrl + L` | Zakleni računalnik |
| `Super + K` | Prikaži vse bližnjice |
| `Super + Alt + K` | Prikaži bližnjice za tmux |
| `Super + Ctrl + K` | Prikaži bližnjice za herdr |
| `Super + I` | Preklopi jezik vnosa (če imaš več kot eno postavitev ali način vnosa) |
| `Super + Shift + I` | Preklopi jezik vnosa nazaj |

### Okna in fokus

| Bližnjica | Funkcija |
| --- | --- |
| `Super + W` or `Super + Q` | Zapri okno |
| `Ctrl + Alt + Del` | Zapri vsa okna |
| `Super + M` | Pomanjšaj okno v dok |
| `Super + T` | Preklopi okno med tlakovanjem in lebdenjem |
| `Super + J` | Preklopi položaj okna (vodoravno/navpično) |
| `Super + O` | Preklopi okno v sticky'n'floating |
| `Super + F` | Celozaslonski način |
| `Super + Alt + F` | Celotna širina |
| `Super + Ctrl + F` | Celozaslonski način znotraj okna |
| `Super + Arrow` | Pomakni fokus na okno v smeri puščice, na robu zaslona preide na monitor na tisti strani |
| `Super + Shift + Arrow` | Zamenjaj okno z drugim v smeri puščice, tudi z oknom na monitorju na tisti strani |
| `Super + Left Mouse` | Vleci okno naokrog |
| `Super + Right Mouse` | Spremeni velikost okna |
| `Alt + Tab` | Kroži naprej med okni na aktivnem delovnem prostoru |
| `Alt + Shift + Tab` | Kroži nazaj med okni na aktivnem delovnem prostoru |

### Postavitve

| Bližnjica | Funkcija |
| --- | --- |
| `Super + L` | Kroži med postavitvami dwindle, floating in scrolling |
| `Super + Alt + L` | Kroži med postavitvami v obratnem vrstnem redu |

### Delovni prostori

| Bližnjica | Funkcija |
| --- | --- |
| `Super + 1…9/0` | Skoči na določen delovni prostor (0 je 10) na monitorju v fokusu |
| `Super + Tab` | Skoči na naslednji delovni prostor na monitorju v fokusu |
| `Super + Shift + Tab` | Skoči na prejšnji delovni prostor na monitorju v fokusu |
| `Super + Ctrl + Tab` | Skoči na nekdanji delovni prostor na monitorju v fokusu |
| `Super + Shift + 1…9/0` | Premakni okno na delovni prostor na monitorju v fokusu |
| `Super + Shift + Alt + 1…9/0` | Premakni okno na delovni prostor na monitorju v fokusu, brez da mu slediš |
| `Super + Scroll Wheel` | Pomikaj se med delovnimi prostori na monitorju v fokusu |
| `Super + S` | Preklopi celotni scratchpad |
| `Super + Alt + S` | Premakni okno v celotni scratchpad |
| `Super + the key above Tab` (grave na ameriških postavitvah) | Preklopi konzolo Quake |
| `Super + Shift + the key above Tab` (grave na ameriških postavitvah) | Premakni okno v konzolo Quake |

Na sledilni ploščici poteze s tremi in štirimi prsti preklapljajo delovne prostore, premikajo okna ter odpirajo meni in konzolo Quake; geste najdeš v [tipkovnica, miška in sledilna ploščica](35-keyboard-mouse-trackpad.md).

### Monitorji in povečava

| Bližnjica | Funkcija |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Premakni okno na monitor v tisti smeri |
| `Super + Shift + Alt + Arrows` | Premakni delovni prostor na monitor v tisti smeri |
| `Ctrl + Alt + Tab`| Kroži fokus naprej med monitorji |
| `Ctrl + Alt + Shift + Tab`| Kroži fokus nazaj med monitorji |
| `Super + /` | Korak naprej med možnostmi skaliranja monitorja |
| `Super + Alt + /` | Korak nazaj med možnostmi skaliranja monitorja |
| `Super + Ctrl + Z` | Povečaj zaslon (ponovi za večjo povečavo) |
| `Super + Ctrl + Alt + Z` | Popolnoma pomanjšaj zaslon |

### Spreminjanje velikosti oken

| Bližnjica | Funkcija |
| --- | --- |
| `Super + Minus` | Razširi okno v levo |
| `Super + Equal` | Skrči okno v levo |
| `Super + Shift + Minus` | Skrči okno navzgor |
| `Super + Shift + Equal` | Razširi okno navzdol |
| `Super + Alt + Minus/Equal` | Enako spreminjanje velikosti v manjših korakih |
| `Super + Ctrl + Minus/Equal` | Enako spreminjanje velikosti v večjih korakih |
| `Super + Alt + Home` | Shrani širino okna |
| `Super + Home` | Obnovi shranjeno širino okna |

Spreminjanje velikosti uporablja dve tipki desno od 0, ne glede na to, kaj je na njiju natisnjeno na tvoji tipkovnici: `-` in `=` na ameriških tipkovnicah, `+` in `´` na danskih in švedskih, `+` in `\` na norveških, `ß` in `´` na nemških, `'` in `¡` na španskih ter `-` in `^` na japonskih (JIS). `Super + K` jih prikaže tako, kot so natisnjene na tvoji tipkovnici. Na JIS je `Super + ^` enako `Super + Equal`, medtem ko je `Super + Shift + -` (ki vtipka `=`) enako `Super + Shift + Minus`. Skaliranje monitorja in upravitelj gesel uporabljata `/`; pri postavitvah, ki `/` vtipkajo samo s Shift, kot večina evropskih, namesto tega uporabljata tipko levo od desne tipke Shift (`-` na danskih in nemških).

### Skupine oken

| Bližnjica | Funkcija |
| --- | --- |
| `Super + G` | Preklopi združevanje oken |
| `Super + Alt + G` | Premakni okno iz skupine |
| `Super + Alt + Tab` | Kroži med okni v skupini |
| `Super + Alt + Shift + Tab` | Kroži nazaj med okni v skupini |
| `Super + Alt + Scroll Wheel` | Kroži med okni v skupini |
| `Super + Alt + 1/2/3/4/5` | Skoči na določeno okno v skupini |
| `Super + Alt + Arrow` | Premakni okno v skupino v smeri puščice, tudi okno na monitorju na tisti strani |
| `Super + Ctrl + Left/Right` | Premikaj se med okni znotraj tlakovane skupine |

## Sistemski kontrolniki

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Zvočna plošča    |
| `Super + Ctrl + B`           | Plošča Bluetooth    |
| `Super + Ctrl + N`           | Plošča Wifi/omrežje    |
| `Super + Ctrl + D`           | Plošča za zaslon    |
| `Super + Ctrl + P`           | Plošča za napajanje    |
| `Super + Ctrl + X`           | Plošča agentov    |
| `Super + Ctrl + Alt + D`           | Plošča koledarja    |
| `Super + Ctrl + Alt + E`           | Plošča svetovne ure    |
| `Super + Ctrl + 1-9`           | Preklopi ploščo v vrstici po položaju    |
| `Super + Ctrl + S` | Meni za deljenje (prek LocalSend) |
| `Super + Ctrl + C` | Meni za zajem (posnetek zaslona, snemanje, izbirnik barv) |
| `Super + Ctrl + O` | Meni za preklop |
| `Super + Ctrl + H` | Meni za strojno opremo |
| `Super + Ctrl + E` | Izbirnik emodžijev |
| `Super + Ctrl + .` | Prekodiraj medije |
| `Super + Shift + Ctrl + A` | Zaženi svojega privzetega agenta |
| `Power` tipka | Sistemski meni |
| `Super + Shift + Copilot` tipka | Meni Omarchy |

## Prilagoditve

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Največja svetlost zaslona |
| `Shift + Brightness Down` | Najmanjša svetlost zaslona |
| `Alt + Brightness Up/Down` | Natančne spremembe svetlosti za 1 % |
| `Alt + Volume Up/Down` | Natančne spremembe glasnosti za 1 % |
| `Keyboard Brightness Up/Down` | Svetlejša/temnejša osvetlitev tipkovnice |
| `Keyboard Backlight` | Kroži med stopnjami osvetlitve tipkovnice |
| `Ctrl + Brightness Up/Down` | Svetlejša/temnejša osvetlitev tipkovnice na tipkovnicah brez lastnih tipk |
| `Mic Mute` | Utišaj mikrofon |
| `Shift + Mute` | Preklopi zvočni izhod |
| `Touchpad Toggle` | Vklopi ali izklopi sledilno ploščico |
| `Display` tipka | Kroži med postavitvami delovnega prostora |
| `Alt + Play` | Naslednja skladba |
| `Alt + Shift + Play` | Prejšnja skladba |

## Zagon aplikacij

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (upravitelj agentov) |
| `Super + Shift + Return` or `Super + Shift + B`  | Brskalnik    |
| `Super + Shift + Alt + B`           | Brskalnik (zasebno/anonimno)    |
| `Super + Shift + F`           | Upravitelj datotek    |
| `Super + Shift + Alt + F`           | Upravitelj datotek v cwd terminala    |
| `Super + Shift + M`           | Glasba (Spotify)    |
| `Super + Shift + Alt + M`           | Glasba (cliamp)    |
| `Super + Shift + /`           | Upravitelj gesel (1password)    |
| `Super + Shift + Q` or `Calculator` tipka  | Kalkulator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, ko je nameščen)    |
| `Super + Shift + T`           | Dejavnost (btop)    |
| `Super + Shift + N`           | Urejevalnik (Plain ali tvoj izbrani privzeti)  |
| `Super + Shift + C`           | Koledar ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-pošta ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nova e-pošta ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Sporočanje (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Sporočanje (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Sporočanje (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Pisanje (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nova objava) |
| `Super + Shift + Y`           | YouTube |

Bližnjice spremeniš ali dodaš v _Setup > Keyboard > Keybindings_.

V izdaji za Kitajsko bližnjice za storitve, ki v celinski Kitajski ne delujejo, odpirajo njihove lokalne ustreznice: `Super + Shift + A` odpre DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap in `Super + Shift + X` Weibo. Bližnjice za Spotify, Signal, HEY, WhatsApp, Google Messages in Google Photos tam niso vezane.

## Univerzalno odložišče

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + A`           | Izberi vse v aplikacijah, ki podpirajo `Ctrl + A`    |
| `Super + C`           | Kopiraj    |
| `Super + X`           | Izreži (ne v terminalu)    |
| `Super + V`           | Prilepi    |
| `Super + Ctrl + V`           | Upravitelj odložišča    |

Te delujejo povsod, tudi v terminalu. Glej [odložišče](11-unified-clipboard-history.md).

## Zajem

| Bližnjica              | Funkcija                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Posnetek zaslona                      |
| `Super + Ctrl + Alt + C`            | Posnetek zaslona (isti posnetek, za tipkovnice brez tipke Print Screen) |
| `Super + Ctrl + C` | Meni za zajem |
| `Alt + Print Screen`            | Snemanje zaslona                     |
| `Super + Shift + Ctrl + Alt + C` | Snemanje zaslona brez zvoka, brez menija (pritisni znova za ustavitev) |
| `Super + Print Screen` | Izbirnik barv |
| `Super + Ctrl + Print Screen` | Izlušči besedilo v odložišče |
| `Super + Alt + [` | Med snemanjem pomanjšaj prekrivanje spletne kamere |
| `Super + Alt + ]` | Med snemanjem povečaj prekrivanje spletne kamere |
| `Alt + Shift + L` | Kopiraj trenutni URL iz spletne aplikacije ali brskalnika |
| `Alt + Shift + D` | Prenesi videoposnetek na trenutni strani v `~/Videos` |
| `Alt + Space` | Zaženi/ustavi narekovanje (zahteva _Setup > Defaults > Dictation_) |
| `Right Alt` | Drži za narekovanje (zahteva _Setup > Defaults > Dictation_) |

Pri snemanju zaslona bližnjica najprej vpraša, kateri zvok želiš, nato začne snemati. Pritisni jo znova, da ustaviš. Podrobnosti najdeš v [posnetki zaslona in snemanje](14-screenshots-recording.md).

Vse možnosti zajema so na voljo tudi v _Trigger > Capture_ v meniju Omarchy (`Super + Space`).

## Obvestila

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + ,` | Ukrepaj ob zadnjem obvestilu: odpri ga ali pritisni njegov edini gumb, izberi med njegovimi možnostmi ali ga zavrzi, če nima nobene  |
| `Super + Shift + ,` | Zavrzi vsa obvestila |
| `Super + Ctrl + ,` | Upravljaj obvestila s tipkovnico  |
| `Super + Alt + ,` | Zavrzi zadnje obvestilo  |
| `Super + Shift + Alt + ,` | Odpri zgodovino obvestil  |
| `Super + Ctrl + Alt + ,` | Preklopi utišanje obvestil  |

## Slog

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Izberi novo temo (tudi `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Izberi ozadje teme (tudi `Super + Ctrl + Space`) |
| `Super + Backspace` | Preklopi prosojnost okna |
| `Super + Ctrl + Backspace` | Preklopi kvadratno razmerje za eno okno |

Svoje slike za ozadje dodaš z _Install > Style > Background_ v meniju Omarchy.

Vse možnosti sloga so na voljo tudi v _Appearance_ v meniju Omarchy (`Super + Space`).

## Preklopi

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Preklopi zaklepanje ob nedejavnosti |
| `Super + Ctrl + Delete` | Preklopi zaslon prenosnika vklop/izklop |
| `Super + Ctrl + Alt + Delete` | Preklopi zrcaljenje zaslona prenosnika |
| `Super + Shift + Space` | Preklopi zgornjo vrstico  |
| `Shift + Play` | Preklopi na naslednji vir medijev |
| `Super + Shift + Backspace` | Preklopi razmike med okni |
| `Super + Ctrl + Alt + F` | Preklopi celozaslonsko namizje (zgornja vrstica + razmiki med okni) |

## Opomniki

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Nastavi opomnik  |
| `Super + Ctrl + Alt + R` | Prikaži vse opomnike  |
| `Super + Ctrl + Shift + R` | Počisti vse opomnike  |

## Opomniki kot obvestila

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Prikaži čas kot obvestilo  |
| `Super + Ctrl + Alt + B` | Prikaži baterijo kot obvestilo  |
| `Super + Ctrl + Alt + W` | Preklopi vreme kot obvestilo  |

## Tmux

Večina bližnjic za Tmux se začne s tipko prefix: pritisni jo, spusti in nato pritisni naslednjo tipko. Prefix je `Ctrl + Space` (`Ctrl + B` deluje tudi). Te bližnjice lahko spremeniš v `~/.config/tmux/tmux.conf`. Kaj je Tmux, najdeš v [terminal](25-terminal.md#tmux).

### Podokna

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + v` | Razdeli podokno ob strani (navpično) |
| `Prefix + h` | Razdeli podokno spodaj (vodoravno) |
| `Prefix + x` | Uniči podokno |
| `Prefix + z` | Preklopi povečavo podokna (cel zaslon) |
| `Alt + Return` | Razdeli podokno spodaj (brez prefixa) |
| `Alt + Shift + Return` | Razdeli podokno ob strani (brez prefixa) |
| `Alt + Escape` | Uniči podokno (brez prefixa) |
| `Ctrl + Alt + Arrows` | Premikaj se med podokni |
| `Ctrl + Alt + Shift + Arrows` | Spremeni velikost podoken |

### Okna

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + c` | Novo okno |
| `Prefix + k` | Uniči okno |
| `Prefix + r` | Preimenuj okno |
| `Alt + 1-9` | Pojdi na določeno okno |
| `Alt + Arrow Left/Right` | Premikaj se med okni |
| `Alt + Shift + Arrow Left/Right` | Premakni okno levo/desno |

### Seje

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nova seja |
| `Prefix + K` | Uniči sejo |
| `Prefix + R` | Preimenuj sejo |
| `Prefix + N` | Naslednja seja |
| `Prefix + P` | Prejšnja seja |
| `Alt + Arrow Up/Down` | Premikaj se med sejami |
| `Prefix + s` | Seznam sej |
| `Prefix + d` | Odklopi se od seje |

### Način kopiranja (v slogu vi)

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + [` | Vstopi v način kopiranja |
| `v` | Začni izbiro (v načinu kopiranja) |
| `y` | Kopiraj izbiro (v načinu kopiranja) |

### Splošno

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + q` | Znova naloži konfiguracijo |
| `Prefix + ?` | Prikaži bližnjice za Tmux |
| `Prefix + :` | Ukazni poziv |

### Funkcije postavitve Tmux

Te funkcije moraš zagnati znotraj seje Tmux. Kako je videti vsaka od njih, najdeš v [funkcije postavitve Tmux](25-terminal.md#tmux-layout-functions).

| Ukaz | Funkcija |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Ustvari razvojno postavitev z urejevalnikom, AI in terminalom |
| `tdlm <ai> [<second_ai>]` | Ustvari razvojno postavitev za vsako podmapo |
| `tds` | Ustvari razvojni kvadrat z urejevalnikom, opazovalcem razlik, terminalom in opencode |
| `tsl <count> <command>` | Ustvari postavitev roja z več podokni |

## Terminal Ghostty

Ghostty je eden od [terminali](25-terminal.md), ki jih lahko namestiš z _Install > Terminal_ v meniju Omarchy.

| Bližnjica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nova razdelitev spodaj |
| `Ctrl + Shift + O` | Nova razdelitev ob strani |
| `Ctrl + Alt + Arrows` | Premikaj se med razdelitvami |
| `Super + Ctrl + Shift + Arrows` | Spremeni velikost razdelitve za 10 vrstic |
| `Super + Ctrl + Shift + Alt + Arrows` | Spremeni velikost razdelitve za 100 vrstic |
| `Ctrl + Shift + T` | Nov zavihek  |
| `Ctrl + Shift + Arrows` | Premikaj se med zavihki |
| `Alt + Numbers` | Pojdi na določen zavihek |
| `Shift + Pg Up/Down` | Pomikaj se po zgodovini |
| `Ctrl + Left mouse` | Odpri povezavo v brskalniku |

## Upravitelj datotek

| Bližnjica              | Funkcija                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Pojdi na pot                     |
| `Space`               | Predogled datoteke (krmarjenje s puščicami) |
| `Alt + Up`       | Pojdi gor v nadrejeno mapo        |

## Neovim (w/ lazyvim)

### Navigacija

| Bližnjica                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Prikaži možnosti ukazov            |
| `Space Space`              | Odpri datoteko z mehkim iskanjem      |
| `Space E`                  | Preklopi stransko vrstico                  |
| `Space G G`                | Prikaži kontrolnike git               |
| `Space S G`                | Išči po vsebini datoteke             |
| `Ctrl + W W`               | Skoči med stransko vrstico in urejevalnikom |
| `Ctrl + Left/right arrow`  | Spremeni velikost stranske vrstice          |
| `Shift + H`                      | Pojdi na levi zavihek datoteke             |
| `Shift + L`                      | Pojdi na desni zavihek datoteke            |
| `Space B D`                | Zapri zavihek datoteke                  |

### V stranski vrstici

| Bližnjica                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `A`                        | Dodaj novo datoteko v nadrejeni mapi      |
| `Shift + A`                | Dodaj novo podmapo v nadrejeni mapi    |
| `D`                        | Izbriši označeno datoteko/mapo     |
| `M`                        | Premakni označeno datoteko/mapo       |
| `R`                        | Preimenuj označeno datoteko/mapo     |
| `?`                        | Prikaži pomoč za vse ukaze      |

[Oglej si vse bližnjice za Neovim, ki jih konfigurira LazyVim](https://www.lazyvim.org/keymaps).

## Hitri emodžiji

Z `Super + Ctrl + E` lahko prikažeš celoten izbirnik emodžijev, ki tvojo izbiro vtipka naravnost v aplikacijo, v kateri si, ali pa uporabiš te možnosti za hitri dostop. Pritisni `Shift + CapsLock`, spusti in nato vtipkaj dve tipki, ki sledita.

| Bližnjica       | EM | Namig       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | nasmeh      |
| `Shift + CapsLock M C` | 😂 | jok        |
| `Shift + CapsLock M L` | 😍 | ljubezen       |
| `Shift + CapsLock M V` | ✌️ | zmaga    |
| `Shift + CapsLock M H` | ❤️ | srce      |
| `Shift + CapsLock M Y` | 👍 | da        |
| `Shift + CapsLock M N` | 👎 | ne         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | želja       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | poljub       |
| `Shift + CapsLock M E` | 🙄 | zavijanje z očmi    |
| `Shift + CapsLock M I` | 😉 | mežik       |
| `Shift + CapsLock M P` | 🙏 | molitev |
| `Shift + CapsLock M D` | 🤤 | slinjenje      |
| `Shift + CapsLock M M` | 💰 | denar      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | zdravica      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | pozdrav |
| `Shift + CapsLock M A` |💪 | roka |
| `Shift + CapsLock M B` |🤯 | pihanje |

## Hitra dopolnjevanja

| Bližnjica       | Dopolnitev       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Tvoje ime (kot je vneseno ob namestitvi)  |
| `Shift + CapsLock Space E` | Tvoj e-poštni naslov (kot je vnesen ob namestitvi)  |

Več svojih lahko dodaš z urejanjem `~/.XCompose`, nato pa v terminalu zaženeš `omarchy restart xcompose`, da spremembe začnejo veljati.
