# Spartieji klavišai

Visus pagrindinius klavišų susiejimus galite pamatyti paspaudę `Super + K` (Tmux susiejimus su `Super + Alt + K` ir Herdr susiejimus su `Super + Ctrl + K`).

## Kaip išdėstyti spartieji klavišai

Kiekvienas spartusis klavišas yra tam tikroje plokštumoje, kurią nustato jo modifikatoriai, ir kiekviena plokštuma turi vieną paskirtį. Dėl to spartieji klavišai nesusilieja, o jūs paprastai galite atspėti, kur kas yra.

| Plokštuma | Kas joje yra | Pavyzdžiai |
| --- | --- | --- |
| `Super + key` | Sistema: langai, darbo erdvės, išdėstymai ir pagrindiniai meniu | `Super + Space` Omarchy meniu, `Super + W` uždaryti langą, `Super + F` per visą ekraną |
| `Super + Shift + key` | Programos | `Super + Shift + B` naršyklė, `Super + Shift + E` el. paštas, `Super + Shift + N` redaktorius |
| `Super + Ctrl + key` | Skydeliai ir sistemos meniu | `Super + Ctrl + A` garsas, `Super + Ctrl + N` tinklas, `Super + Ctrl + C` fiksavimo meniu |
| `Super + Ctrl + Alt + key` | Greiti veiksmai ir pranešimai | `Super + Ctrl + Alt + T` rodyti laiką, `Super + Ctrl + Alt + B` baterija, `Super + Ctrl + Alt + C` ekrano kopija |

Pridėjus `Alt` prie sparčiojo klavišo gaunate to paties dalyko variantą, niekada nieko nesusijusio:

- `Super + Shift + B` atidaro naršyklę; `Super + Shift + Alt + B` atidaro privatų langą
- `Super + Shift + E` atidaro el. paštą; `Super + Shift + Alt + E` pradeda naują laišką
- `Super + F` įjungia visą ekraną; `Super + Alt + F` įjungia visą plotį
- `Super + Ctrl + C` atidaro fiksavimo meniu; `Super + Ctrl + Alt + C` praleidžia meniu ir padaro ekrano kopiją

Kai pridedate spartųjį klavišą:

1. Pasirinkite plokštumą pagal tai, ką jis daro, tada pasirinkite klavišą.
2. Neperkeldinėkite esamo sparčiojo klavišo, kad atlaisvintumėte vietą. Raskite laisvą klavišą tinkamoje plokštumoje.
3. `Alt` naudokite tik sparčiojo klavišo be jo variantui.

Keletas sparčiųjų klavišų pažeidžia šias taisykles, nes taip patogu. `Shift` su rodykle arba `Tab` perkelia arba apgręžia, o ne atidaro programą, o `Print`, medijos klavišai, `Alt + Tab` ir `Ctrl + Alt + Del` veikia taip pat, kaip visur kitur. Tai išimtys, o ne pavyzdžiai, kuriuos reikia kopijuoti.

Jei numatytasis susiejimas jums netinka (tarkime, norite `Super + Shift + S` ekrano kopijoms, kaip Windows), pakeiskite jį faile `~/.config/hypr/bindings.lua`.

## Naršymas

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Super + Space` | Omarchy meniu (programos ir visa kita) |
| `Super + Alt + Space` | Programų tinklelis |
| `Super + Escape` | Sistemos meniu (pristabdymas, paleidimas iš naujo ir kt.) |
| `Super + Ctrl + L` | Užrakinti kompiuterį |
| `Super + W` or `Super + Q` | Uždaryti langą |
| `Ctrl + Alt + Del` | Uždaryti visus langus |
| `Super + K` | Rodyti visus sparčiuosius klavišus |
| `Super + Alt + K` | Rodyti tmux sparčiuosius klavišus |
| `Super + Ctrl + K` | Rodyti herdr sparčiuosius klavišus |
| `Super + M` | Sumažinti langą į doką |
| `Super + T` | Perjungti lango dėliojimo / slankųjį režimą |
| `Super + J` | Perjungti lango padėtį (horizontali / vertikali) |
| `Super + O` | Perjungti lango pavertimą prilipusiu ir slankiuoju |
| `Super + L` | Cikliškai pereiti dwindle, slankųjį ir slenkantį išdėstymus |
| `Super + Alt + L` | Cikliškai pereiti išdėstymus atvirkštine tvarka |
| `Super + F` | Per visą ekraną |
| `Super + Alt + F` | Per visą plotį |
| `Super + Ctrl + F` | Per visą ekraną lango viduje |
| `Super + 1…9/0` | Pereiti į konkrečią darbo erdvę (0 yra 10) sutelktame monitoriuje |
| `Super + Tab` | Pereiti į kitą darbo erdvę sutelktame monitoriuje |
| `Super + Shift + Tab` | Pereiti į ankstesnę darbo erdvę sutelktame monitoriuje |
| `Super + Ctrl + Tab` | Pereiti į buvusią darbo erdvę sutelktame monitoriuje |
| `Super + Shift + 1…9/0` | Perkelti langą į darbo erdvę sutelktame monitoriuje |
| `Super + Shift + Alt + 1…9/0` | Perkelti langą į darbo erdvę sutelktame monitoriuje, bet nesekti paskui jį |
| `Super + S` | Perjungti visą scratchpad |
| `Super + Alt + S` | Perkelti langą į visą scratchpad |
| `Super + the key above Tab` (grave JAV išdėstymuose) | Perjungti Quake konsolę |
| `Super + Shift + the key above Tab` (grave JAV išdėstymuose) | Perkelti langą į Quake konsolę |
| `Super + Shift + Ctrl + Arrows` | Perkelti langą į monitorių ta kryptimi |
| `Super + Shift + Alt + Arrows` | Perkelti darbo erdvę į monitorių ta kryptimi |
| `Super + Arrow` | Perkelti židinį į langą rodyklės kryptimi, ekrano krašte pereinant į toje pusėje esantį monitorių |
| `Super + Shift + Arrow` | Sukeisti langą su kitu rodyklės kryptimi, įskaitant esantį toje pusėje esančiame monitoriuje |
| `Super + Minus` | Išplėsti langą į kairę |
| `Super + Equal` | Sutraukti langą iš kairės |
| `Super + Shift + Minus` | Sutraukti langą iš viršaus |
| `Super + Shift + Equal` | Išplėsti langą žemyn |
| `Super + Alt + Minus/Equal` | Tas pats dydžio keitimas mažesniais žingsniais |
| `Super + Ctrl + Minus/Equal` | Tas pats dydžio keitimas didesniais žingsniais |
| `Super + Alt + Home` | Išsaugoti lango plotį |
| `Super + Home` | Atkurti išsaugotą lango plotį |
| `Super + Left Mouse` | Vilkti langą |
| `Super + Right Mouse` | Keisti lango dydį |
| `Super + Scroll Wheel` | Slinkti per darbo erdves sutelktame monitoriuje |
| `Super + G` | Perjungti langų grupavimą |
| `Super + Alt + G` | Iškelti langą iš grupės |
| `Super + Alt + Tab` | Cikliškai pereiti langus grupėje |
| `Super + Alt + Shift + Tab` | Cikliškai pereiti langus grupėje atgaline tvarka |
| `Super + Alt + Scroll Wheel` | Cikliškai pereiti langus grupėje |
| `Super + Alt + 1/2/3/4/5` | Pereiti į konkretų langą grupėje |
| `Super + Alt + Arrow` | Perkelti langą į grupę rodyklės kryptimi, įskaitant esantį toje pusėje esančiame monitoriuje |
| `Super + Ctrl + Left/Right` | Pereiti tarp langų dėliojimo grupės viduje |
| `Super + Ctrl + Z` | Priartinti ekraną (kartokite, kad priartintumėte daugiau) |
| `Super + Ctrl + Alt + Z` | Visiškai atitolinti ekraną |
| `Super + /` | Pereiti į priekį per monitoriaus mastelio parinktis |
| `Super + Alt + /` | Pereiti atgal per monitoriaus mastelio parinktis |
| `Alt + Tab` | Cikliškai pereiti langus aktyvioje darbo erdvėje į priekį |
| `Alt + Shift + Tab` | Cikliškai pereiti langus aktyvioje darbo erdvėje atgal |
| `Ctrl + Alt + Tab` | Cikliškai perkelti židinį per monitorius į priekį |
| `Ctrl + Alt + Shift + Tab` | Cikliškai perkelti židinį per monitorius atgal |
| `Super + I` | Perjungti įvesties kalbą (kai yra daugiau nei vienas išdėstymas arba įvesties metodas) |
| `Super + Shift + I` | Perjungti įvesties kalbą atgal |

Jutikliniame kilimėlyje perbraukimai trimis ir keturiais pirštais perjungia darbo erdves, perkelia langus ir atidaro meniu bei Quake konsolę; gestus žr. [klaviatūra, pelė ir jutiklinis kilimėlis](34-keyboard-mouse-trackpad.md).

Dydis keičiamas dviem klavišais dešinėje nuo 0, kad ir kas ant jų būtų atspausdinta jūsų klaviatūroje: `-` ir `=` JAV klaviatūrose, `+` ir `´` daniškose ir švediškose, `+` ir `\` norvegiškose, `ß` ir `´` vokiškose, `'` ir `¡` ispaniškose ir `-` ir `^` japoniškose (JIS). `Super + K` juos išvardija taip, kaip atspausdinta jūsų klaviatūroje. JIS išdėstyme `Super + ^` yra `Super + Equal`, o `Super + Shift + -` (kuriuo įvedama `=`) yra `Super + Shift + Minus`. Monitoriaus mastelis ir slaptažodžių tvarkyklė naudoja `/`; išdėstymuose, kuriuose `/` įvedamas tik su Shift, kaip daugumoje europietiškų, jie naudoja klavišą kairėje nuo dešiniojo Shift (`-` daniškame ir vokiškame).

## Sistemos valdikliai

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | Garso skydelis |
| `Super + Ctrl + B` | Bluetooth skydelis |
| `Super + Ctrl + N` | Wifi / tinklo skydelis |
| `Super + Ctrl + D` | Ekrano skydelis |
| `Super + Ctrl + P` | Maitinimo skydelis |
| `Super + Ctrl + X` | Agentų skydelis |
| `Super + Ctrl + Alt + D` | Kalendoriaus skydelis |
| `Super + Ctrl + Alt + E` | Pasaulio laikrodžio skydelis |
| `Super + Ctrl + 1-9` | Perjungti juostos skydelį pagal padėtį |
| `Super + Ctrl + S` | Bendrinimo meniu (per LocalSend) |
| `Super + Ctrl + C` | Fiksavimo valdikliai (ekrano kopija / įrašymas / parinkiklis) |
| `Super + Ctrl + O` | Perjungti meniu |
| `Super + Ctrl + H` | Aparatūros meniu |
| `Super + Ctrl + E` | Jaustukų parinkiklis |
| `Super + Ctrl + .` | Perkoduoti mediją |
| `Super + Shift + Ctrl + A` | Paleisti numatytąjį agentą |
| `Power` key | Sistemos meniu |
| `Super + Shift + Copilot` key | Omarchy meniu |

## Koregavimai

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Didžiausias ekrano ryškumas |
| `Shift + Brightness Down` | Mažiausias ekrano ryškumas |
| `Alt + Brightness Up/Down` | Tikslūs 1% ryškumo pakeitimai |
| `Alt + Volume Up/Down` | Tikslūs 1% garsumo pakeitimai |
| `Keyboard Brightness Up/Down` | Klaviatūros apšvietimas ryškesnis / blankesnis |
| `Keyboard Backlight` | Cikliškai pereiti klaviatūros apšvietimo lygius |
| `Ctrl + Brightness Up/Down` | Klaviatūros apšvietimas ryškesnis / blankesnis klaviatūrose, kurios neturi tam skirtų klavišų |
| `Mic Mute` | Nutildyti mikrofoną |
| `Shift + Mute` | Perjungti garso išvestį |
| `Touchpad Toggle` | Įjungti arba išjungti jutiklinį kilimėlį |
| `Display` key | Cikliškai keisti darbo erdvės išdėstymą |
| `Alt + Play` | Kitas takelis |
| `Alt + Shift + Play` | Ankstesnis takelis |

## Programų paleidimas

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Super + Return` | Terminalas |
| `Super + Alt + Return` | Tmux terminalas |
| `Super + Ctrl + Return` | Herdr (agentų tvarkyklė) |
| `Super + Shift + Return` or `Super + Shift + B` | Naršyklė |
| `Super + Shift + Alt + B` | Naršyklė (privatus / inkognito režimas) |
| `Super + Shift + F` | Failų tvarkyklė |
| `Super + Shift + Alt + F` | Failų tvarkyklė terminalo cwd kataloge |
| `Super + Shift + M` | Muzika (Spotify) |
| `Super + Shift + Alt + M` | Muzika (cliamp) |
| `Super + Shift + /` | Slaptažodžių tvarkyklė (1password) |
| `Super + Shift + Q` or `Calculator` key | Skaičiuotuvas (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, kai įdiegtas) |
| `Super + Shift + T` | Veikla (btop) |
| `Super + Shift + N` | Redaktorius (Plain arba jūsų pasirinktas numatytasis) |
| `Super + Shift + C` | Kalendorius ([HEY](https://hey.com/)) |
| `Super + Shift + E` | El. paštas ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Naujas el. laiškas ([HEY](https://hey.com/)) |
| `Super + Shift + A` | DI (ChatGPT) |
| `Super + Shift + Alt + A` | DI (Grok) |
| `Super + Shift + G` | Susirašinėjimo programa (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Susirašinėjimo programa (WhatsApp) |
| `Super + Shift + Ctrl + G` | Susirašinėjimo programa (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Rašymas (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (naujas įrašas) |
| `Super + Shift + Y` | YouTube |

Keiskite / pridėkite susiejimus faile `~/.config/hypr/bindings.lua`.

## Universali iškarpinė

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Super + A` | Pažymėti viską programose, kurios palaiko `Ctrl + A` |
| `Super + C` | Kopijuoti |
| `Super + X` | Iškirpti (ne terminale) |
| `Super + V` | Įklijuoti |
| `Super + Ctrl + V` | Iškarpinės tvarkyklė |

Paprastai Linux sistemoje terminale kopijuoti ir įklijuoti reikia `Ctrl + Shift + C/V`, o visur kitur – `Ctrl + C/V`. Šie Omarchy suvienodinti iškarpinės spartieji klavišai veikia visur.

## Fiksavimas

| Spartusis klavišas | Funkcija |
| ------------------- | ------------------------------ |
| `Print Screen` | Ekrano kopija |
| `Super + Ctrl + Alt + C` | Ekrano kopija (tas pats kadras, klaviatūroms be Print Screen klavišo) |
| `Super + Ctrl + C` | Fiksavimo meniu |
| `Alt + Print Screen` | Ekrano įrašymas |
| `Super + Shift + Ctrl + Alt + C` | Ekrano įrašymas be garso, praleidžiant meniu (paspauskite dar kartą, kad sustabdytumėte) |
| `Super + Print Screen` | Spalvų parinkiklis |
| `Super + Ctrl + Print Screen` | Teksto išskyrimas į iškarpinę |
| `Super + Alt + [` | Sumažinti internetinės kameros perdangą įrašymo metu |
| `Super + Alt + ]` | Padidinti internetinės kameros perdangą įrašymo metu |
| `Alt + Shift + L` | Kopijuoti dabartinį URL iš žiniatinklio programos arba naršyklės |
| `Alt + Shift + D` | Atsisiųsti dabartinio puslapio vaizdo įrašą į `~/Videos` |
| `Alt + Space` | Pradėti / sustabdyti diktavimą (reikia _Setup > Defaults > Dictation_) |
| `Right Alt` | Laikyti nuspaudus, kad diktuotumėte (reikia _Setup > Defaults > Dictation_) |

Įrašant ekraną, spartusis klavišas pirmiausia paklausia, kokio garso norite, tada pradeda įrašyti. Paspauskite jį dar kartą, kad sustabdytumėte. Išsamesnės informacijos žr. [ekrano kopijos ir įrašymas](12-screenshots-recording.md).

Visos fiksavimo parinktys taip pat pasiekiamos Omarchy meniu (`Super + Space`) skiltyje _Trigger > Capture_.

## Pranešimai

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Super + ,` | Veikti su naujausiu pranešimu: atidaryti jį arba paspausti vienintelį jo mygtuką, pasirinkti iš jo parinkčių arba atmesti jį, kai jis jų neturi |
| `Super + Shift + ,` | Atmesti visus pranešimus |
| `Super + Ctrl + ,` | Valdyti pranešimus klaviatūra |
| `Super + Alt + ,` | Atmesti naujausią pranešimą |
| `Super + Shift + Alt + ,` | Atidaryti pranešimų istoriją |
| `Super + Ctrl + Alt + ,` | Perjungti pranešimų nutildymą |

## Stilius

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Pasirinkti naują temą (taip pat `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Pasirinkti temos foną (taip pat `Super + Ctrl + Space`) |
| `Super + Backspace` | Perjungti lango skaidrumą |
| `Super + Ctrl + Backspace` | Perjungti vieno lango kvadrato kraštinių santykį |

Papildomi fono paveikslėliai yra `~/.config/omarchy/backgrounds/<theme name>`. Taip pat pasiekiama Omarchy meniu per _Install > Style > Background_.

Visos stiliaus parinktys taip pat pasiekiamos Omarchy meniu (`Super + Space`) skiltyje _Appearance_.

## Perjungikliai

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Perjungti užrakinimą esant neaktyvumui |
| `Super + Ctrl + Delete` | Įjungti / išjungti nešiojamojo kompiuterio ekraną |
| `Super + Ctrl + Alt + Delete` | Perjungti nešiojamojo kompiuterio ekrano veidrodinį atspindėjimą |
| `Super + Shift + Space` | Perjungti viršutinę juostą |
| `Shift + Mute` | Perjungti į kitą garso išvestį |
| `Shift + Play` | Perjungti į kitą medijos šaltinį |
| `Super + Shift + Backspace` | Perjungti langų tarpus |
| `Super + Ctrl + Alt + F` | Perjungti viso ekrano darbalaukį (viršutinė juosta + langų tarpai) |

## Priminimai

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Nustatyti priminimą |
| `Super + Ctrl + Alt + R` | Žiūrėti visus priminimus |
| `Super + Ctrl + Shift + R` | Išvalyti visus priminimus |

## Žinutės

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Rodyti laiką kaip pranešimą |
| `Super + Ctrl + Alt + B` | Rodyti bateriją kaip pranešimą |
| `Super + Ctrl + Alt + W` | Perjungti orų rodymą kaip pranešimą |

## Tmux

Priešdėlio klavišas yra `Ctrl + Space` (`Ctrl + B` taip pat veikia). Šiuos susiejimus galite keisti faile `~/.config/tmux/tmux.conf`.

### Sritys

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + v` | Padalyti sritį šalia (vertikaliai) |
| `Prefix + h` | Padalyti sritį apačioje (horizontaliai) |
| `Prefix + x` | Užmušti sritį |
| `Prefix + z` | Perjungti srities priartinimą (per visą ekraną) |
| `Alt + Enter` | Padalyti sritį apačioje (be priešdėlio) |
| `Alt + Shift + Enter` | Padalyti sritį šalia (be priešdėlio) |
| `Alt + Escape` | Užmušti sritį (be priešdėlio) |
| `Ctrl + Alt + Arrows` | Pereiti tarp sričių |
| `Ctrl + Alt + Shift + Arrows` | Keisti sričių dydį |

### Langai

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + c` | Naujas langas |
| `Prefix + k` | Užmušti langą |
| `Prefix + r` | Pervadinti langą |
| `Alt + 1-9` | Eiti į konkretų langą |
| `Alt + Arrow Left/Right` | Pereiti tarp langų |
| `Alt + Shift + Arrow Left/Right` | Perkelti langą į kairę / dešinę |

### Seansai

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + C` | Naujas seansas |
| `Prefix + K` | Užmušti seansą |
| `Prefix + R` | Pervadinti seansą |
| `Prefix + N` | Kitas seansas |
| `Prefix + P` | Ankstesnis seansas |
| `Alt + Arrow Up/Down` | Pereiti tarp seansų |
| `Prefix + s` | Išvardyti seansus |
| `Prefix + d` | Atsijungti nuo seanso |

### Kopijavimo režimas (vi stiliaus)

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + [` | Įjungti kopijavimo režimą |
| `v` | Pradėti žymėjimą (kopijavimo režime) |
| `y` | Kopijuoti žymėjimą (kopijavimo režime) |

### Bendra

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + q` | Iš naujo įkelti konfigūraciją |
| `Prefix + ?` | Rodyti Tmux klavišų susiejimus |
| `Prefix + :` | Komandų eilutė |

### Tmux išdėstymo funkcijos

Šias funkcijas reikia vykdyti Tmux seanso viduje.

| Komanda | Funkcija |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Sukurti kūrimo išdėstymą su redaktoriumi, DI ir terminalu |
| `tdlm <ai> [<second_ai>]` | Sukurti kūrimo išdėstymą kiekvienam pakatalogiui |
| `tsl <count> <command>` | Sukurti kelių sričių spiečiaus išdėstymą |

## Ghostty Terminal

Ghostty terminalas įdiegiamas Omarchy meniu per _Install > Terminal_.

| Spartusis klavišas | Funkcija |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Naujas padalijimas apačioje |
| `Ctrl + Shift + O` | Naujas padalijimas šalia |
| `Ctrl + Alt + Arrows` | Pereiti tarp padalijimų |
| `Super + Ctrl + Shift + Arrows` | Keisti padalijimo dydį 10 eilučių |
| `Super + Ctrl + Shift + Alt + Arrows` | Keisti padalijimo dydį 100 eilučių |
| `Ctrl + Shift + T` | Naujas skirtukas |
| `Ctrl + Shift + Arrows` | Pereiti tarp skirtukų |
| `Alt + Numbers` | Eiti į konkretų skirtuką |
| `Shift + Pg Up/Down` | Slinkti istoriją |
| `Ctrl + Left mouse` | Atidaryti nuorodą naršyklėje |

## File Manager

| Spartusis klavišas | Funkcija |
| ------------------- | ------------------------------ |
| `Ctrl + L` | Eiti į kelią |
| `Space` | Peržiūrėti failą (rodyklėmis naršoma) |
| `Alt + Up` | Eiti į tėvinį aplanką |

## Neovim (su lazyvim)

### Naršymas

| Spartusis klavišas | Funkcija |
| ------------------------ | ------------------------------- |
| `Space` | Rodyti komandų parinktis |
| `Space Space` | Atidaryti failą naudojant apytikslę paiešką |
| `Space E` | Perjungti šoninę juostą |
| `Space G G` | Rodyti git valdiklius |
| `Space S G` | Ieškoti failo turinyje |
| `Ctrl + W W` | Pereiti tarp šoninės juostos ir redaktoriaus |
| `Ctrl + Left/right arrow` | Keisti šoninės juostos dydį |
| `Shift + H` | Eiti į kairįjį failo skirtuką |
| `Shift + L` | Eiti į dešinįjį failo skirtuką |
| `Space B D` | Uždaryti failo skirtuką |

### Esant šoninėje juostoje

| Spartusis klavišas | Funkcija |
| ------------------------ | ------------------------------- |
| `A` | Pridėti naują failą tėviniame kataloge |
| `Shift + A` | Pridėti naują pakatalogį tėviniame kataloge |
| `D` | Ištrinti pažymėtą failą / katalogą |
| `M` | Perkelti pažymėtą failą / katalogą |
| `R` | Pervadinti pažymėtą failą / katalogą |
| `?` | Rodyti visų komandų pagalbą |

[Žr. visus Neovim sparčiuosius klavišus, kuriuos sukonfigūravo LazyVim](https://www.lazyvim.org/keymaps).

## Greitieji jaustukai

Galite naudoti `Super + Ctrl + E`, kad būtų parodytas visas jaustukų parinkiklis, kuris įdės pasirinkimą į iškarpinę, arba galite naudoti šias greitosios prieigos parinktis.

| Spartusis klavišas | EM | Užuomina |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | šypsena |
| `Shift + CapsLock M C` | 😂 | verksmas |
| `Shift + CapsLock M L` | 😍 | meilė |
| `Shift + CapsLock M V` | ✌️ | pergalė |
| `Shift + CapsLock M H` | ❤️ | širdis |
| `Shift + CapsLock M Y` | 👍 | taip |
| `Shift + CapsLock M N` | 👎 | ne |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | noras |
| `Shift + CapsLock M R` | 🤘 | rokas |
| `Shift + CapsLock M K` | 😘 | bučinys |
| `Shift + CapsLock M E` | 🙄 | akių vartymas |
| `Shift + CapsLock M I` | 😉 | mirktelėjimas |
| `Shift + CapsLock M P` | 🙏 | malda |
| `Shift + CapsLock M D` | 🤤 | seilėtekis |
| `Shift + CapsLock M M` | 💰 | pinigai |
| `Shift + CapsLock M X` | 🎉 | šventė |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | tostas |
| `Shift + CapsLock M O` |👌 | gerai |
| `Shift + CapsLock M G` |👋 | pasisveikinimas |
| `Shift + CapsLock M A` |💪 | ranka |
| `Shift + CapsLock M B` |🤯 | sprogimas |

## Greitieji užbaigimai

| Spartusis klavišas | Užbaigimas |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | Jūsų vardas (kaip įvesta sąrankos metu) |
| `Shift + CapsLock Space E` | Jūsų el. paštas (kaip įvesta sąrankos metu) |

Galite pridėti daugiau savų redaguodami `~/.XCompose`, tada terminale paleiskite `omarchy restart xcompose`, kad pakeitimai būtų pritaikyti.
