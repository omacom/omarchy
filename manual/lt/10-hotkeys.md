# Spartieji klavišai

Tai yra visų Omarchy nustatytų sparčiųjų klavišų žinynas. Jums nereikia jo išmokti mintinai: `Super + K` ekrane parodo visus pagrindinius sparčiuosius klavišus (`Super + Alt + K` — Tmux, o `Super + Ctrl + K` — Herdr). Jei tik pradedate, pirmiausia perskaitykite [langai ir darbo sritys](08-navigation.md).

Super yra Windows klavišas PC klaviatūroje ir Command klavišas Mac klaviatūroje.

## Kaip išdėstyti spartieji klavišai

Kiekvienas spartusis klavišas yra tam tikroje plokštumoje, kurią nustato jo modifikatoriai, ir kiekviena plokštuma turi vieną paskirtį. Būtent tai neleidžia spartiesiems klavišams susilieti tarpusavyje, todėl paprastai galite atspėti, kur kas yra.

| Plokštuma | Kas joje yra | Pavyzdžiai |
| --- | --- | --- |
| `Super + key` | Sistema: langai, darbo sritys, išdėstymai ir pagrindiniai meniu | `Super + Space` Omarchy meniu, `Super + W` uždaryti langą, `Super + F` visas ekranas |
| `Super + Shift + key` | Programos | `Super + Shift + B` naršyklė, `Super + Shift + E` el. paštas, `Super + Shift + N` redaktorius |
| `Super + Ctrl + key` | Skydeliai ir sistemos meniu | `Super + Ctrl + A` garsas, `Super + Ctrl + N` tinklas, `Super + Ctrl + C` fiksavimo meniu |
| `Super + Ctrl + Alt + key` | Greiti veiksmai ir pranešimai | `Super + Ctrl + Alt + T` rodyti laiką, `Super + Ctrl + Alt + B` baterija, `Super + Ctrl + Alt + C` ekrano kopija |

Pridėjus `Alt` prie sparčiojo klavišo, gaunamas to paties dalyko variantas, niekada kažkas nesusijusio:

- `Super + Shift + B` atidaro naršyklę; `Super + Shift + Alt + B` atidaro privatų langą
- `Super + Shift + E` atidaro el. paštą; `Super + Shift + Alt + E` pradeda naują laišką
- `Super + F` įjungia visą ekraną; `Super + Alt + F` išplečia per visą plotį
- `Super + Ctrl + C` atidaro fiksavimo meniu; `Super + Ctrl + Alt + C` praleidžia meniu ir padaro ekrano kopiją

Pridėdami spartųjį klavišą:

1. Pagal tai, ką jis daro, pasirinkite plokštumą, tada pasirinkite klavišą.
2. Neperkelkite esamo sparčiojo klavišo, kad atlaisvintumėte vietos. Raskite laisvą klavišą tinkamoje plokštumoje.
3. `Alt` naudokite tik to paties sparčiojo klavišo be jo variantui.

Keletas sparčiųjų klavišų pažeidžia šias taisykles, nes taip patogu. `Shift` su rodykle arba `Tab` perkelia arba apgręžia, užuot atidaręs programą, o `Print`, medijos klavišai, `Alt + Tab` ir `Ctrl + Alt + Del` veikia taip, kaip visur kitur. Tai išimtys, o ne pavyzdžiai, kuriuos reikėtų kopijuoti.

Jei numatytasis variantas jums netinka (tarkime, norite `Super + Shift + S` ekrano kopijoms kaip Windows), perriškite jį Omarchy meniu skiltyje _Sąranka > Klaviatūra > Klavišų susiejimai_.

## Naršymas

Šių klavišų apžvalgą žr. [langai ir darbo sritys](08-navigation.md).

### Meniu ir pagalba

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + Space` | Omarchy meniu (programos ir visa kita) |
| `Super + Alt + Space` | Programų tinklelis |
| `Super + D` | Pradėti arba baigti kalbėti su Omavoice (pasakykite „stop“, kad baigtumėte) |
| `Super + Escape` | Sistemos meniu (pristabdyti, paleisti iš naujo ir kt.) |
| `Super + Ctrl + L` | Užrakinti kompiuterį |
| `Super + K` | Rodyti visus sparčiuosius klavišus |
| `Super + Alt + K` | Rodyti tmux sparčiuosius klavišus |
| `Super + Ctrl + K` | Rodyti herdr sparčiuosius klavišus |
| `Super + I` | Perjungti įvesties kalbą (kai yra daugiau nei vienas išdėstymas arba įvesties metodas) |
| `Super + Shift + I` | Perjungti įvesties kalbą atgal |

### Langai ir fokusas

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + W` or `Super + Q` | Uždaryti langą |
| `Ctrl + Alt + Del` | Uždaryti visus langus |
| `Super + M` | Suskleisti langą į doką |
| `Super + T` | Perjungti langą tarp išdėstymo plytelėmis / slankiojo režimo |
| `Super + J` | Perjungti lango padėtį (horizontali / vertikali) |
| `Super + O` | Perjungti langą į prisegtą ir slankųjį iššokantį režimą |
| `Super + F` | Įjungti visą ekraną |
| `Super + Alt + F` | Išplėsti per visą plotį |
| `Super + Ctrl + F` | Įjungti visą ekraną lango viduje |
| `Super + Arrow` | Perkelti fokusą į langą rodyklės kryptimi, ekrano krašte pereinant į tos pusės monitorių |
| `Super + Shift + Arrow` | Sukeisti langą su kitu rodyklės kryptimi, įskaitant langą tos pusės monitoriuje |
| `Super + Left Mouse` | Vilkti langą |
| `Super + Right Mouse` | Keisti lango dydį |
| `Alt + Tab` | Pereiti į priekį per langus aktyvioje darbo srityje |
| `Alt + Shift + Tab` | Pereiti atgal per langus aktyvioje darbo srityje |

### Išdėstymai

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + L` | Pereiti per dwindle, floating ir scrolling išdėstymus |
| `Super + Alt + L` | Pereiti per išdėstymus atvirkštine tvarka |

### Darbo sritys

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + 1…9/0` | Pereiti į konkrečią darbo sritį (0 yra 10) fokusuotame monitoriuje |
| `Super + Tab` | Pereiti į kitą darbo sritį fokusuotame monitoriuje |
| `Super + Shift + Tab` | Pereiti į ankstesnę darbo sritį fokusuotame monitoriuje |
| `Super + Ctrl + Tab` | Pereiti į buvusią darbo sritį fokusuotame monitoriuje |
| `Super + Shift + 1…9/0` | Perkelti langą į darbo sritį fokusuotame monitoriuje |
| `Super + Shift + Alt + 1…9/0` | Perkelti langą į darbo sritį fokusuotame monitoriuje nesekant paskui |
| `Super + Scroll Wheel` | Slinkti per darbo sritis fokusuotame monitoriuje |
| `Super + S` | Įjungti / išjungti visos apimties scratchpad |
| `Super + Alt + S` | Perkelti langą į visos apimties scratchpad |
| `Super + U` | Rodyti arba slėpti agentų darbo sritį, kurioje agentai dirba jums netrukdydami |
| `Super + the key above Tab` (grave on US layouts) | Įjungti / išjungti Quake konsolę |
| `Super + Shift + the key above Tab` (grave on US layouts) | Perkelti langą į Quake konsolę |

Jutikliniame kilimėlyje trijų ir keturių pirštų perbraukimai perjungia darbo sritis, perkelia langus ir atidaro meniu bei Quake konsolę; gestus žr. [klaviatūra, pelė ir jutiklinis kilimėlis](35-keyboard-mouse-trackpad.md).

### Monitoriai ir mastelis

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Perkelti langą į monitorių ta kryptimi |
| `Super + Shift + Alt + Arrows` | Perkelti darbo sritį į monitorių ta kryptimi |
| `Ctrl + Alt + Tab`| Pereiti fokusu į priekį per monitorius |
| `Ctrl + Alt + Shift + Tab`| Pereiti fokusu atgal per monitorius |
| `Super + /` | Pereiti į priekį per monitoriaus mastelio parinktis |
| `Super + Alt + /` | Pereiti atgal per monitoriaus mastelio parinktis |
| `Super + Ctrl + Z` | Priartinti ekraną (kartokite, kad priartintumėte dar labiau) |
| `Super + Ctrl + Alt + Z` | Visiškai atitolinti ekraną |

### Langų dydžio keitimas

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + Minus` | Išplėsti langą į kairę |
| `Super + Equal` | Susiaurinti langą į kairę |
| `Super + Shift + Minus` | Susiaurinti langą į viršų |
| `Super + Shift + Equal` | Išplėsti langą žemyn |
| `Super + Alt + Minus/Equal` | Tas pats dydžio keitimas mažesniais žingsniais |
| `Super + Ctrl + Minus/Equal` | Tas pats dydžio keitimas didesniais žingsniais |
| `Super + Alt + Home` | Išsaugoti lango plotį |
| `Super + Home` | Atkurti išsaugotą lango plotį |

Dydžiui keisti naudojami du klavišai dešinėje nuo 0, kad ir kas ant jų būtų atspausdinta jūsų klaviatūroje: `-` ir `=` JAV klaviatūrose, `+` ir `´` danų ir švedų, `+` ir `\` norvegų, `ß` ir `´` vokiečių, `'` ir `¡` ispanų, o `-` ir `^` japonų (JIS). `Super + K` juos išvardija taip, kaip atspausdinta jūsų klaviatūroje. JIS atveju `Super + ^` yra `Super + Equal`, o `Super + Shift + -` (kuriuo įvedama `=`) yra `Super + Shift + Minus`. Monitoriaus mastelis ir slaptažodžių tvarkyklė naudoja `/`; išdėstymuose, kuriuose `/` įvedamas tik su Shift, kaip daugumoje europinių, jie vietoj to naudoja klavišą kairėje nuo dešiniojo Shift (`-` danų ir vokiečių).

### Langų grupės

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + G` | Įjungti / išjungti langų grupavimą |
| `Super + Alt + G` | Iškelti langą iš grupės |
| `Super + Alt + Tab` | Pereiti per langus grupėje |
| `Super + Alt + Shift + Tab` | Pereiti atgal per langus grupėje |
| `Super + Alt + Scroll Wheel` | Pereiti per langus grupėje |
| `Super + Alt + 1/2/3/4/5` | Pereiti į konkretų langą grupėje |
| `Super + Alt + Arrow` | Perkelti langą į grupę rodyklės kryptimi, įskaitant langą tos pusės monitoriuje |
| `Super + Ctrl + Left/Right` | Judėti tarp langų išdėstymo plytelėmis grupėje |

## Sistemos valdikliai

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Garso skydelis    |
| `Super + Ctrl + B`           | Bluetooth skydelis    |
| `Super + Ctrl + N`           | Wi-Fi / tinklo skydelis    |
| `Super + Ctrl + D`           | Ekrano skydelis    |
| `Super + Ctrl + P`           | Maitinimo skydelis    |
| `Super + Ctrl + X`           | Agentų skydelis    |
| `Super + Ctrl + Alt + D`           | Kalendoriaus skydelis    |
| `Super + Ctrl + Alt + E`           | Pasaulio laikrodžio skydelis    |
| `Super + Ctrl + 1-9`           | Perjungti juostos skydelį pagal padėtį    |
| `Super + Ctrl + S` | Bendrinimo meniu (per LocalSend) |
| `Super + Ctrl + C` | Fiksavimo meniu (ekrano kopija, įrašymas, spalvos parinkiklis) |
| `Super + Ctrl + O` | Perjungimų meniu |
| `Super + Ctrl + H` | Aparatūros meniu |
| `Super + Ctrl + E` | Jaustukų parinkiklis |
| `Super + Ctrl + .` | Transkoduoti mediją |
| `Super + Shift + Ctrl + A` | Paleisti numatytąjį agentą |
| `Power` key | Sistemos meniu |
| `Super + Shift + Copilot` key | Omarchy meniu |

## Reguliavimai

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Didžiausias ekrano ryškumas |
| `Shift + Brightness Down` | Mažiausias ekrano ryškumas |
| `Alt + Brightness Up/Down` | Tikslūs 1% ryškumo pakeitimai |
| `Alt + Volume Up/Down` | Tikslūs 1% garsumo pakeitimai |
| `Keyboard Brightness Up/Down` | Klaviatūros apšvietimas ryškesnis / blankesnis |
| `Keyboard Backlight` | Pereiti per klaviatūros apšvietimo lygius |
| `Ctrl + Brightness Up/Down` | Klaviatūros apšvietimas ryškesnis / blankesnis klaviatūrose, neturinčiose savo klavišų |
| `Mic Mute` | Nutildyti mikrofoną |
| `Shift + Mute` | Perjungti garso išvestį |
| `Touchpad Toggle` | Įjungti arba išjungti jutiklinį kilimėlį |
| `Display` key | Keisti darbo srities išdėstymą ciklu |
| `Alt + Play` | Kitas takelis |
| `Alt + Shift + Play` | Ankstesnis takelis |

## Programų paleidimas

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminalas    |
| `Super + Alt + Return` | Tmux terminalas |
| `Super + Ctrl + Return` | Herdr (agentų tvarkyklė) |
| `Super + Shift + Return` or `Super + Shift + B`  | Naršyklė    |
| `Super + Shift + Alt + B`           | Naršyklė (privati / inkognito)    |
| `Super + Shift + F`           | Failų tvarkyklė    |
| `Super + Shift + Alt + F`           | Failų tvarkyklė terminalo cwd kataloge    |
| `Super + Shift + M`           | Muzika (Spotify)    |
| `Super + Shift + Alt + M`           | Muzika (cliamp)    |
| `Super + Shift + /`           | Slaptažodžių tvarkyklė (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Skaičiuotuvas (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, kai įdiegta)    |
| `Super + Shift + T`           | Veikla (btop)    |
| `Super + Shift + N`           | Redaktorius (Plain arba jūsų pasirinktas numatytasis)  |
| `Super + Shift + C`           | Kalendorius ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | El. paštas ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Naujas el. laiškas ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | DI (ChatGPT)  |
| `Super + Shift + Alt + A`           | DI (Grok)  |
| `Super + Shift + G`           | Susirašinėjimo programa (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Susirašinėjimo programa (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Susirašinėjimo programa (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Rašymas (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (naujas įrašas) |
| `Super + Shift + Y`           | YouTube |

Sparčiuosius klavišus keiskite arba pridėkite skiltyje _Sąranka > Klaviatūra > Klavišų susiejimai_.

Kinijos leidime spartieji klavišai paslaugoms, kurios neveikia žemyninėje Kinijoje, nukreipia į vietinius jų atitikmenis: `Super + Shift + A` atidaro DeepSeek, `Super + Shift + Alt + A` — Qwen, `Super + Shift + Y` — Bilibili, `Super + Shift + S` — Amap, o `Super + Shift + X` — Weibo. Spotify, Signal, HEY, WhatsApp, Google Messages ir Google Photos spartieji klavišai ten palikti nesusieti.

## Universali iškarpinė

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + A`           | Pažymėti viską programose, kurios palaiko `Ctrl + A`    |
| `Super + C`           | Kopijuoti    |
| `Super + X`           | Iškirpti (ne terminale)    |
| `Super + V`           | Įklijuoti    |
| `Super + Ctrl + V`           | Iškarpinės tvarkyklė    |

Jie veikia visur, įskaitant terminalą. Žr. [iškarpinė](11-unified-clipboard-history.md).

## Fiksavimas

| Spartusis klavišas              | Funkcija                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Ekrano kopija                      |
| `Super + Ctrl + Alt + C`            | Ekrano kopija (tas pats kadras, klaviatūroms be Print Screen klavišo) |
| `Super + Ctrl + C` | Fiksavimo meniu |
| `Alt + Print Screen`            | Ekrano įrašymas                     |
| `Super + Shift + Ctrl + Alt + C` | Ekrano įrašymas be garso, praleidžiant meniu (paspauskite dar kartą, kad sustabdytumėte) |
| `Super + Print Screen` | Spalvos parinkiklis |
| `Super + Ctrl + Print Screen` | Teksto ištraukimas į iškarpinę |
| `Super + Alt + [` | Sumažinti internetinės kameros perdangą įrašymo metu |
| `Super + Alt + ]` | Padidinti internetinės kameros perdangą įrašymo metu |
| `Alt + Shift + L` | Kopijuoti dabartinį URL iš žiniatinklio programos arba naršyklės |
| `Alt + Shift + D` | Atsisiųsti dabartinio puslapio vaizdo įrašą į `~/Videos` |
| `Alt + Space` | Paleisti / sustabdyti diktavimą (reikia _Sąranka > Numatytosios nuostatos > Diktavimas_) |
| `Right Alt` | Laikykite, kad diktuotumėte (reikia _Sąranka > Numatytosios nuostatos > Diktavimas_) |

Ekrano įrašymo atveju spartusis klavišas pirmiausia paklausia, kokio garso norite, tada pradeda įrašyti. Paspauskite jį dar kartą, kad sustabdytumėte. Išsamesnės informacijos žr. [ekrano kopijos ir įrašymas](14-screenshots-recording.md).

Visos fiksavimo parinktys taip pat pasiekiamos Omarchy meniu (`Super + Space`) skiltyje _Suaktyvinimas > Fiksavimas_.

## Pranešimai

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + ,` | Atlikti veiksmą su naujausiu pranešimu: atidaryti jį arba paspausti vienintelį jo mygtuką, pasirinkti iš jo parinkčių arba atmesti jį, kai parinkčių nėra  |
| `Super + Shift + ,` | Atmesti visus pranešimus |
| `Super + Ctrl + ,` | Valdyti pranešimus klaviatūra  |
| `Super + Alt + ,` | Atmesti naujausią pranešimą  |
| `Super + Shift + Alt + ,` | Atidaryti pranešimų istoriją  |
| `Super + Ctrl + Alt + ,` | Įjungti / išjungti pranešimų nutildymą  |

## Stilius

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Pasirinkti naują temą (taip pat `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Pasirinkti temos foną (taip pat `Super + Ctrl + Space`) |
| `Super + Backspace` | Įjungti / išjungti lango skaidrumą |
| `Super + Ctrl + Backspace` | Įjungti / išjungti vieno lango kvadrato formatą |

Savo fono vaizdų pridėkite Omarchy meniu skiltyje _Diegimas > Stilius > Fonas_.

Visos stiliaus parinktys taip pat pasiekiamos Omarchy meniu (`Super + Space`) skiltyje _Išvaizda_.

## Perjungikliai

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Įjungti / išjungti užrakinimą esant neveiklai |
| `Super + Ctrl + Delete` | Įjungti / išjungti nešiojamojo kompiuterio ekraną |
| `Super + Ctrl + Alt + Delete` | Įjungti / išjungti nešiojamojo kompiuterio ekrano veidrodinį atspindėjimą |
| `Super + Shift + Space` | Įjungti / išjungti viršutinę juostą  |
| `Shift + Play` | Perjungti į kitą medijos šaltinį |
| `Super + Shift + Backspace` | Įjungti / išjungti langų tarpus |
| `Super + Ctrl + Alt + F` | Įjungti / išjungti viso ekrano darbalaukį (viršutinė juosta + langų tarpai) |

## Priminimai

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Nustatyti priminimą  |
| `Super + Ctrl + Alt + R` | Žiūrėti visus priminimus  |
| `Super + Ctrl + Shift + R` | Išvalyti visus priminimus  |

## Informaciniai pranešimai

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Rodyti laiką kaip pranešimą  |
| `Super + Ctrl + Alt + B` | Rodyti bateriją kaip pranešimą  |
| `Super + Ctrl + Alt + W` | Įjungti / išjungti orus kaip pranešimą  |

## Tmux

Dauguma Tmux sparčiųjų klavišų prasideda priešdėlio klavišu: paspauskite jį, atleiskite, tada paspauskite kitą klavišą. Priešdėlis yra `Ctrl + Space` (`Ctrl + B` taip pat veikia). Šiuos sparčiuosius klavišus galite keisti faile `~/.config/tmux/tmux.conf`. Kas yra Tmux, žr. [terminalas](25-terminal.md#tmux).

### Sritys

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + v` | Padalyti sritį šalia (vertikaliai) |
| `Prefix + h` | Padalyti sritį žemiau (horizontaliai) |
| `Prefix + x` | Uždaryti sritį |
| `Prefix + z` | Įjungti / išjungti srities priartinimą (visas ekranas) |
| `Alt + Return` | Padalyti sritį žemiau (be priešdėlio) |
| `Alt + Shift + Return` | Padalyti sritį šalia (be priešdėlio) |
| `Alt + Escape` | Uždaryti sritį (be priešdėlio) |
| `Ctrl + Alt + Arrows` | Judėti tarp sričių |
| `Ctrl + Alt + Shift + Arrows` | Keisti sričių dydį |

### Langai

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + c` | Naujas langas |
| `Prefix + k` | Uždaryti langą |
| `Prefix + r` | Pervardyti langą |
| `Alt + 1-9` | Pereiti į konkretų langą |
| `Alt + Arrow Left/Right` | Judėti tarp langų |
| `Alt + Shift + Arrow Left/Right` | Perkelti langą į kairę / dešinę |

### Seansai

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + C` | Naujas seansas |
| `Prefix + K` | Uždaryti seansą |
| `Prefix + R` | Pervardyti seansą |
| `Prefix + N` | Kitas seansas |
| `Prefix + P` | Ankstesnis seansas |
| `Alt + Arrow Up/Down` | Judėti tarp seansų |
| `Prefix + s` | Išvardyti seansus |
| `Prefix + d` | Atsijungti nuo seanso |

### Kopijavimo režimas (vi stiliaus)

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + [` | Įjungti kopijavimo režimą |
| `v` | Pradėti žymėjimą (kopijavimo režime) |
| `y` | Kopijuoti žymėjimą (kopijavimo režime) |

### Bendra

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + q` | Įkelti konfigūraciją iš naujo |
| `Prefix + ?` | Rodyti Tmux sparčiuosius klavišus |
| `Prefix + :` | Komandų eilutė |

### Tmux išdėstymo funkcijos

Šios funkcijos turi būti vykdomos Tmux seanso viduje. Kaip kiekviena jų atrodo, žr. [Tmux išdėstymo funkcijos](25-terminal.md#tmux-layout-functions).

| Komanda | Funkcija |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Sukurti kūrimo išdėstymą su redaktoriumi, DI ir terminalu |
| `tdlm <ai> [<second_ai>]` | Sukurti kūrimo išdėstymą kiekvienam pakatalogiui |
| `tds` | Sukurti kūrimo kvadratą su redaktoriumi, diff stebėtoju, terminalu ir opencode |
| `tsl <count> <command>` | Sukurti kelių sričių spiečiaus išdėstymą |

## Ghostty terminalas

Ghostty yra vienas iš [terminalų](25-terminal.md), kurį galite įdiegti Omarchy meniu skiltyje _Diegimas > Terminalas_.

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Naujas padalijimas žemiau |
| `Ctrl + Shift + O` | Naujas padalijimas šalia |
| `Ctrl + Alt + Arrows` | Judėti tarp padalijimų |
| `Super + Ctrl + Shift + Arrows` | Keisti padalijimo dydį 10 eilučių |
| `Super + Ctrl + Shift + Alt + Arrows` | Keisti padalijimo dydį 100 eilučių |
| `Ctrl + Shift + T` | Nauja kortelė  |
| `Ctrl + Shift + Arrows` | Judėti tarp kortelių |
| `Alt + Numbers` | Pereiti į konkrečią kortelę |
| `Shift + Pg Up/Down` | Slinkti per istoriją |
| `Ctrl + Left mouse` | Atidaryti nuorodą naršyklėje |

## Failų tvarkyklė

| Spartusis klavišas              | Funkcija                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Eiti į kelią                     |
| `Space`               | Peržiūrėti failą (rodyklės naršo) |
| `Alt + Up`       | Eiti į tėvinį aplanką        |

## Neovim (su lazyvim)

### Naršymas

| Spartusis klavišas                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Rodyti komandų parinktis            |
| `Space Space`              | Atidaryti failą naudojant apytikslę paiešką      |
| `Space E`                  | Įjungti / išjungti šoninę juostą                  |
| `Space G G`                | Rodyti git valdiklius               |
| `Space S G`                | Ieškoti failo turinio             |
| `Ctrl + W W`               | Šokinėti tarp šoninės juostos ir redaktoriaus |
| `Ctrl + Left/right arrow`  | Keisti šoninės juostos dydį          |
| `Shift + H`                      | Eiti į kairę failo kortelę             |
| `Shift + L`                      | Eiti į dešinę failo kortelę            |
| `Space B D`                | Uždaryti failo kortelę                  |

### Esant šoninėje juostoje

| Spartusis klavišas                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `A`                        | Pridėti naują failą tėviniame kataloge      |
| `Shift + A`                | Pridėti naują pakatalogį tėviniame kataloge    |
| `D`                        | Ištrinti pažymėtą failą / katalogą     |
| `M`                        | Perkelti pažymėtą failą / katalogą       |
| `R`                        | Pervardyti pažymėtą failą / katalogą     |
| `?`                        | Rodyti visų komandų pagalbą      |

[Žiūrėti visus Neovim sparčiuosius klavišus, sukonfigūruotus LazyVim](https://www.lazyvim.org/keymaps).

## Greitieji jaustukai

Galite naudoti `Super + Ctrl + E`, kad būtų parodytas išsamus jaustukų parinkiklis, kuris jūsų pasirinkimą įrašo tiesiai į programą, kurioje esate, arba galite naudoti šias greitosios prieigos parinktis. Paspauskite `Shift + CapsLock`, atleiskite, tada įveskite du tolesnius klavišus.

| Spartusis klavišas       | EM | Užuomina       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | šypsena      |
| `Shift + CapsLock M C` | 😂 | ašaros        |
| `Shift + CapsLock M L` | 😍 | meilė       |
| `Shift + CapsLock M V` | ✌️ | pergalė    |
| `Shift + CapsLock M H` | ❤️ | širdis      |
| `Shift + CapsLock M Y` | 👍 | taip        |
| `Shift + CapsLock M N` | 👎 | ne         |
| `Shift + CapsLock M F` | 🖕 | keiksmas       |
| `Shift + CapsLock M W` | 🤞 | linkėjimas       |
| `Shift + CapsLock M R` | 🤘 | rokas       |
| `Shift + CapsLock M K` | 😘 | bučinys       |
| `Shift + CapsLock M E` | 🙄 | akių vartymas    |
| `Shift + CapsLock M I` | 😉 | mirktelėjimas       |
| `Shift + CapsLock M P` | 🙏 | malda |
| `Shift + CapsLock M D` | 🤤 | seilėtekis      |
| `Shift + CapsLock M M` | 💰 | pinigai      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | tostas      |
| `Shift + CapsLock M O` |👌 | gerai |
| `Shift + CapsLock M G` |👋 | pasisveikinimas |
| `Shift + CapsLock M A` |💪 | ranka |
| `Shift + CapsLock M B` |🤯 | sprogimas |

## Greitieji užbaigimai

| Spartusis klavišas       | Užbaigimas       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (ilgas brūkšnys)   |
| `Shift + CapsLock Space N` | Jūsų vardas (kaip įvesta sąrankos metu)  |
| `Shift + CapsLock Space E` | Jūsų el. paštas (kaip įvesta sąrankos metu)  |

Daugiau savo galite pridėti redaguodami `~/.XCompose`, tada terminale paleidę `omarchy restart xcompose`, kad pakeitimai būtų pritaikyti.
