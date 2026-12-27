# Spartieji klavišai

Tai visų Omarchy nustatytų sparčiųjų klavišų žinynas. Jums nereikia jo išmokti mintinai: `Super + K` ekrane parodo visus pagrindinius sparčiuosius klavišus (`Super + Alt + K` – Tmux, o `Super + Ctrl + K` – Herdr). Jei tik pradedate, pirmiausia perskaitykite [langai ir darbo sritys](08-navigation.md).

Super yra Windows klavišas PC klaviatūroje ir Command – Mac klaviatūroje.

## Kaip išdėstyti spartieji klavišai

Kiekvienas spartusis klavišas yra plokštumoje, kurią nustato jo modifikatoriai, ir kiekviena plokštuma turi vieną paskirtį. Dėl to spartieji klavišai nesimaišo tarpusavyje, ir paprastai galite atspėti, kur kas yra.

| Plokštuma | Kas joje yra | Pavyzdžiai |
| --- | --- | --- |
| `Super + key` | Sistema: langai, darbo sritys, išdėstymai ir pagrindiniai meniu | `Super + Space` Omarchy meniu, `Super + W` uždaryti langą, `Super + F` visas ekranas |
| `Super + Shift + key` | Programos | `Super + Shift + B` naršyklė, `Super + Shift + E` el. paštas, `Super + Shift + N` redaktorius |
| `Super + Ctrl + key` | Skydeliai ir sistemos meniu | `Super + Ctrl + A` garsas, `Super + Ctrl + N` tinklas, `Super + Ctrl + C` fiksavimo meniu |
| `Super + Ctrl + Alt + key` | Greiti veiksmai ir pranešimai | `Super + Ctrl + Alt + T` rodyti laiką, `Super + Ctrl + Alt + B` akumuliatorius, `Super + Ctrl + Alt + C` ekrano kopija |

Pridėjus `Alt` prie sparčiojo klavišo, gaunamas to paties dalyko variantas, niekada kažkas nesusijusio:

- `Super + Shift + B` atidaro naršyklę; `Super + Shift + Alt + B` atidaro privatų langą
- `Super + Shift + E` atidaro el. paštą; `Super + Shift + Alt + E` pradeda naują laišką
- `Super + F` įjungia visą ekraną; `Super + Alt + F` įjungia visą plotį
- `Super + Ctrl + C` atidaro fiksavimo meniu; `Super + Ctrl + Alt + C` praleidžia meniu ir padaro ekrano kopiją

Pridėdami spartųjį klavišą:

1. Pagal tai, ką jis daro, pasirinkite plokštumą, tada pasirinkite klavišą.
2. Neperkelkite esamo sparčiojo klavišo, kad atlaisvintumėte vietos. Raskite laisvą klavišą tinkamoje plokštumoje.
3. `Alt` naudokite tik to paties sparčiojo klavišo be jo variantui.

Keli spartieji klavišai laužo šias taisykles, nes taip patogu. `Shift` su rodykle arba `Tab` perkelia arba veikia atvirkščiai, o ne atidaro programą, o `Print`, medijos klavišai, `Alt + Tab` ir `Ctrl + Alt + Del` veikia taip, kaip visur kitur. Tai išimtys, o ne pavyzdžiai, kuriuos reikia kopijuoti.

Jei numatytasis variantas jums netinka (tarkime, norite `Super + Shift + S` ekrano kopijoms, kaip Windows), susiekite jį iš naujo Omarchy meniu dalyje _Setup > Keyboard > Keybindings_.

## Naršymas

Šių klavišų apžvalgą žr. [langai ir darbo sritys](08-navigation.md).

### Meniu ir žinynas

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + Space` | Omarchy meniu (programos ir visa kita) |
| `Super + Alt + Space` | Programų tinklelis |
| `Super + D` | Pradėti arba nustoti kalbėti su Omavoice (pasakykite „stop“, kad baigtumėte) |
| `Super + Escape` | Sistemos meniu (pristabdyti, paleisti iš naujo ir t. t.) |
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
| `Super + T` | Perjungti langą tarp plytelių ir slankiojo režimo |
| `Super + J` | Perjungti lango padėtį (horizontali / vertikali) |
| `Super + O` | Perjungti lango iššokimą į sticky'n'floating |
| `Super + F` | Įjungti visą ekraną |
| `Super + Alt + F` | Įjungti visą plotį |
| `Super + Ctrl + F` | Įjungti visą ekraną lango viduje |
| `Super + Arrow` | Perkelti fokusą į langą rodyklės kryptimi, ekrano krašte pereinant į tos pusės monitorių |
| `Super + Shift + Arrow` | Sukeisti langą su kitu rodyklės kryptimi, įskaitant esantį tos pusės monitoriuje |
| `Super + Left Mouse` | Vilkti langą |
| `Super + Right Mouse` | Keisti lango dydį |
| `Alt + Tab` | Pereiti pirmyn per langus aktyvioje darbo srityje |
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
| `Super + Shift + Alt + 1…9/0` | Perkelti langą į darbo sritį fokusuotame monitoriuje nesekant paskui jį |
| `Super + Scroll Wheel` | Slinkti per darbo sritis fokusuotame monitoriuje |
| `Super + S` | Perjungti visą scratchpad |
| `Super + Alt + S` | Perkelti langą į visą scratchpad |
| `Super + U` | Rodyti arba slėpti agentų darbo sritį, kurioje agentai dirba jums netrukdydami |
| `Super + the key above Tab` (grave on US layouts) | Perjungti Quake konsolę |
| `Super + Shift + the key above Tab` (grave on US layouts) | Perkelti langą į Quake konsolę |

Jutikliniame kilimėlyje braukimai trimis ir keturiais pirštais perjungia darbo sritis, perkelia langus ir atidaro meniu bei Quake konsolę; gestus žr. [klaviatūra, pelė ir jutiklinis kilimėlis](35-keyboard-mouse-trackpad.md).

### Monitoriai ir priartinimas

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Perkelti langą į monitorių ta kryptimi |
| `Super + Shift + Alt + Arrows` | Perkelti darbo sritį į monitorių ta kryptimi |
| `Ctrl + Alt + Tab`| Pereiti fokusuojant pirmyn per monitorius |
| `Ctrl + Alt + Shift + Tab`| Pereiti fokusuojant atgal per monitorius |
| `Super + /` | Žingsniuoti pirmyn per monitoriaus mastelio parinktis |
| `Super + Alt + /` | Žingsniuoti atgal per monitoriaus mastelio parinktis |
| `Super + Ctrl + Z` | Priartinti ekraną (kartokite, kad priartintumėte daugiau) |
| `Super + Ctrl + Alt + Z` | Visiškai atitolinti ekraną |

### Langų dydžio keitimas

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + Minus` | Išplėsti langą į kairę |
| `Super + Equal` | Susiaurinti langą iš kairės |
| `Super + Shift + Minus` | Susiaurinti langą iš viršaus |
| `Super + Shift + Equal` | Išplėsti langą žemyn |
| `Super + Alt + Minus/Equal` | Tas pats dydžio keitimas mažesniais žingsniais |
| `Super + Ctrl + Minus/Equal` | Tas pats dydžio keitimas didesniais žingsniais |
| `Super + Alt + Home` | Išsaugoti lango plotį |
| `Super + Home` | Atkurti išsaugotą lango plotį |

Dydžiui keisti naudojami du klavišai dešinėje nuo 0, kad ir kas ant jų būtų atspausdinta jūsų klaviatūroje: `-` ir `=` JAV klaviatūrose, `+` ir `´` danų ir švedų, `+` ir `\` norvegų, `ß` ir `´` vokiečių, `'` ir `¡` ispanų, o `-` ir `^` japonų (JIS). `Super + K` juos išvardija taip, kaip atspausdinta jūsų klaviatūroje. JIS klaviatūroje `Super + ^` yra `Super + Equal`, o `Super + Shift + -` (kuriuo įvedama `=`) yra `Super + Shift + Minus`. Monitoriaus mastelis ir slaptažodžių tvarkytuvė naudoja `/`; išdėstymuose, kuriuose `/` įvedamas tik su Shift, kaip daugumoje europietiškų, jie vietoj to naudoja klavišą kairėje nuo dešiniojo Shift (`-` danų ir vokiečių).

### Langų grupės

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + G` | Perjungti langų grupavimą |
| `Super + Alt + G` | Perkelti langą iš grupės |
| `Super + Alt + Tab` | Pereiti tarp langų grupėje |
| `Super + Alt + Shift + Tab` | Pereiti atgal tarp langų grupėje |
| `Super + Alt + Scroll Wheel` | Pereiti tarp langų grupėje |
| `Super + Alt + 1/2/3/4/5` | Pereiti į konkretų langą grupėje |
| `Super + Alt + Arrow` | Perkelti langą į grupę rodyklės kryptimi, įskaitant esantį tos pusės monitoriuje |
| `Super + Ctrl + Left/Right` | Judėti tarp langų plytelių grupės viduje |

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

## Reguliavimas

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimalus ekrano ryškumas |
| `Shift + Brightness Down` | Minimalus ekrano ryškumas |
| `Alt + Brightness Up/Down` | Tikslūs 1 % ryškumo pakeitimai |
| `Alt + Volume Up/Down` | Tikslūs 1 % garsumo pakeitimai |
| `Keyboard Brightness Up/Down` | Klaviatūros apšvietimas ryškesnis / blankesnis |
| `Keyboard Backlight` | Pereiti per klaviatūros apšvietimo lygius |
| `Ctrl + Brightness Up/Down` | Klaviatūros apšvietimas ryškesnis / blankesnis klaviatūrose be tam skirtų klavišų |
| `Mic Mute` | Nutildyti mikrofoną |
| `Shift + Mute` | Perjungti garso išvestį |
| `Touchpad Toggle` | Įjungti arba išjungti jutiklinį kilimėlį |
| `Display` key | Pereiti per darbo srities išdėstymą |
| `Alt + Play` | Kitas takelis |
| `Alt + Shift + Play` | Ankstesnis takelis |

## Programų paleidimas

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminalas    |
| `Super + Alt + Return` | Tmux terminalas |
| `Super + Ctrl + Return` | Herdr (agentų tvarkytuvė) |
| `Super + Shift + Return` or `Super + Shift + B`  | Naršyklė    |
| `Super + Shift + Alt + B`           | Naršyklė (privatus / inkognito)    |
| `Super + Shift + F`           | Failų tvarkytuvė    |
| `Super + Shift + Alt + F`           | Failų tvarkytuvė terminalo cwd    |
| `Super + Shift + M`           | Muzika (Spotify)    |
| `Super + Shift + Alt + M`           | Muzika (cliamp)    |
| `Super + Shift + /`           | Slaptažodžių tvarkytuvė (1password)    |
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

Keiskite arba pridėkite sparčiuosius klavišus dalyje _Setup > Keyboard > Keybindings_.

Kinijos leidime spartieji klavišai paslaugoms, kurios neveikia žemyninėje Kinijoje, atveria jų vietinius pakaitalus: `Super + Shift + A` atidaro DeepSeek, `Super + Shift + Alt + A` – Qwen, `Super + Shift + Y` – Bilibili, `Super + Shift + S` – Amap, o `Super + Shift + X` – Weibo. Spotify, Signal, HEY, WhatsApp, Google Messages ir Google Photos spartieji klavišai ten palikti nesusieti.

## Universali iškarpinė

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + A`           | Pažymėti viską programose, palaikančiose `Ctrl + A`    |
| `Super + C`           | Kopijuoti    |
| `Super + X`           | Iškirpti (ne terminale)    |
| `Super + V`           | Įklijuoti    |
| `Super + Ctrl + V`           | Iškarpinės tvarkytuvė    |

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
| `Super + Ctrl + Print Screen` | Teksto išgavimas į iškarpinę |
| `Super + Alt + [` | Sumažinti internetinės kameros perdangą įrašant |
| `Super + Alt + ]` | Padidinti internetinės kameros perdangą įrašant |
| `Alt + Shift + L` | Kopijuoti dabartinį URL iš žiniatinklio programos arba naršyklės |
| `Alt + Shift + D` | Atsisiųsti dabartinio puslapio vaizdo įrašą į `~/Videos` |
| `Alt + Space` | Pradėti / sustabdyti diktavimą (reikia _Setup > Defaults > Dictation_) |
| `Right Alt` | Laikyti, kad diktuotumėte (reikia _Setup > Defaults > Dictation_) |

Įrašant ekraną, spartusis klavišas pirmiausia paklausia, kurio garso norite, tada pradeda įrašyti. Paspauskite jį dar kartą, kad sustabdytumėte. Išsamesnės informacijos žr. [ekrano kopijos ir įrašymas](14-screenshots-recording.md).

Visos fiksavimo parinktys taip pat pasiekiamos Omarchy meniu (`Super + Space`) dalyje _Trigger > Capture_.

## Pranešimai

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + ,` | Veikti su naujausiu pranešimu: atidaryti jį arba paspausti vienintelį jo mygtuką, pasirinkti iš jo parinkčių arba atmesti jį, kai jis jų neturi  |
| `Super + Shift + ,` | Atmesti visus pranešimus |
| `Super + Ctrl + ,` | Valdyti pranešimus klaviatūra  |
| `Super + Alt + ,` | Atmesti naujausią pranešimą  |
| `Super + Shift + Alt + ,` | Atidaryti pranešimų istoriją  |
| `Super + Ctrl + Alt + ,` | Perjungti pranešimų nutildymą  |

## Stilius

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Pasirinkti naują temą (taip pat `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Pasirinkti temos foną (taip pat `Super + Ctrl + Space`) |
| `Super + Backspace` | Perjungti lango skaidrumą |
| `Super + Ctrl + Backspace` | Perjungti vieno lango kvadratinį kraštinių santykį |

Pridėkite savo fono vaizdų Omarchy meniu dalyje _Appearance > Background > Install_.

Visos stiliaus parinktys taip pat pasiekiamos Omarchy meniu (`Super + Space`) dalyje _Appearance_.

## Perjungimai

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Perjungti užrakinimą esant neveiklai |
| `Super + Ctrl + Delete` | Perjungti nešiojamojo kompiuterio ekraną įjungta / išjungta |
| `Super + Ctrl + Alt + Delete` | Perjungti nešiojamojo kompiuterio ekrano veidrodinį atspindėjimą |
| `Super + Shift + Space` | Perjungti viršutinę juostą  |
| `Shift + Play` | Perjungti į kitą medijos šaltinį |
| `Super + Shift + Backspace` | Perjungti langų tarpus |
| `Super + Ctrl + Alt + F` | Perjungti viso ekrano darbalaukį (viršutinė juosta + langų tarpai) |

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
| `Super + Ctrl + Alt + B` | Rodyti akumuliatorių kaip pranešimą  |
| `Super + Ctrl + Alt + W` | Perjungti orus kaip pranešimą  |

## Tmux

Dauguma Tmux sparčiųjų klavišų prasideda prefikso klavišu: paspauskite jį, atleiskite, tada paspauskite kitą klavišą. Prefiksas yra `Ctrl + Space` (taip pat veikia `Ctrl + B`). Šiuos sparčiuosius klavišus galite keisti faile `~/.config/tmux/tmux.conf`. Kas yra Tmux, žr. [terminalas](25-terminal.md#tmux).

### Skydeliai

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + v` | Padalyti skydelį šalia (vertikaliai) |
| `Prefix + h` | Padalyti skydelį apačioje (horizontaliai) |
| `Prefix + x` | Uždaryti skydelį |
| `Prefix + z` | Perjungti skydelio priartinimą (visas ekranas) |
| `Alt + Return` | Padalyti skydelį apačioje (be prefikso) |
| `Alt + Shift + Return` | Padalyti skydelį šalia (be prefikso) |
| `Alt + Escape` | Uždaryti skydelį (be prefikso) |
| `Ctrl + Alt + Arrows` | Judėti tarp skydelių |
| `Ctrl + Alt + Shift + Arrows` | Keisti skydelių dydį |

### Langai

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + c` | Naujas langas |
| `Prefix + k` | Uždaryti langą |
| `Prefix + r` | Pervadinti langą |
| `Alt + 1-9` | Eiti į konkretų langą |
| `Alt + Arrow Left/Right` | Judėti tarp langų |
| `Alt + Shift + Arrow Left/Right` | Perkelti langą į kairę / dešinę |

### Seansai

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + C` | Naujas seansas |
| `Prefix + K` | Uždaryti seansą |
| `Prefix + R` | Pervadinti seansą |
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

### Bendrieji

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + q` | Iš naujo įkelti konfigūraciją |
| `Prefix + ?` | Rodyti Tmux sparčiuosius klavišus |
| `Prefix + :` | Komandų eilutė |

### Tmux išdėstymo funkcijos

Šias funkcijas būtina paleisti Tmux seanso viduje. Kaip atrodo kiekviena iš jų, žr. [Tmux išdėstymo funkcijos](25-terminal.md#tmux-layout-functions).

| Komanda | Funkcija |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Sukurti kūrimo išdėstymą su redaktoriumi, DI ir terminalu |
| `tdlm <ai> [<second_ai>]` | Sukurti kūrimo išdėstymą kiekvienam pakatalogiui |
| `tds` | Sukurti kūrimo kvadratą su redaktoriumi, skirtumų stebėtoju, terminalu ir opencode |
| `tsl <count> <command>` | Sukurti kelių skydelių swarm išdėstymą |

## Ghostty terminalas

Ghostty yra vienas iš [terminalų](25-terminal.md), kurį galite įdiegti Omarchy meniu naudodami _Install > Terminal_.

| Spartusis klavišas                  | Funkcija              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Naujas padalijimas apačioje |
| `Ctrl + Shift + O` | Naujas padalijimas šalia |
| `Ctrl + Alt + Arrows` | Judėti tarp padalijimų |
| `Super + Ctrl + Shift + Arrows` | Keisti padalijimo dydį 10 eilučių |
| `Super + Ctrl + Shift + Alt + Arrows` | Keisti padalijimo dydį 100 eilučių |
| `Ctrl + Shift + T` | Naujas skirtukas  |
| `Ctrl + Shift + Arrows` | Judėti tarp skirtukų |
| `Alt + Numbers` | Eiti į konkretų skirtuką |
| `Shift + Pg Up/Down` | Slinkti istoriją |
| `Ctrl + Left mouse` | Atidaryti nuorodą naršyklėje |

## Failų tvarkytuvė

| Spartusis klavišas              | Funkcija                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Eiti į kelią                     |
| `Space`               | Peržiūrėti failą (rodyklės naršo) |
| `Alt + Up`       | Eiti į pirminį aplanką        |

## Neovim (w/ lazyvim)

### Naršymas

| Spartusis klavišas                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Rodyti komandų parinktis            |
| `Space Space`              | Atidaryti failą per neaiškiąją paiešką      |
| `Space E`                  | Perjungti šoninę juostą                  |
| `Space G G`                | Rodyti git valdiklius               |
| `Space S G`                | Ieškoti failo turinio             |
| `Ctrl + W W`               | Šokti tarp šoninės juostos ir redaktoriaus |
| `Ctrl + Left/right arrow`  | Keisti šoninės juostos dydį          |
| `Shift + H`                      | Eiti į kairįjį failo skirtuką             |
| `Shift + L`                      | Eiti į dešinįjį failo skirtuką            |
| `Space B D`                | Uždaryti failo skirtuką                  |

### Esant šoninėje juostoje

| Spartusis klavišas                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `A`                        | Pridėti naują failą pirminiame kataloge      |
| `Shift + A`                | Pridėti naują pakatalogį pirminiame kataloge    |
| `D`                        | Ištrinti pažymėtą failą / katalogą     |
| `M`                        | Perkelti pažymėtą failą / katalogą       |
| `R`                        | Pervadinti pažymėtą failą / katalogą     |
| `?`                        | Rodyti visų komandų žinyną      |

[Žiūrėti visus Neovim sparčiuosius klavišus, sukonfigūruotus LazyVim](https://www.lazyvim.org/keymaps).

## Greitieji jaustukai

Galite naudoti `Super + Ctrl + E`, kad būtų parodytas visas jaustukų parinkiklis, kuris jūsų pasirinkimą įveda tiesiai į programą, kurioje esate, arba galite naudoti šias greitosios prieigos parinktis. Paspauskite `Shift + CapsLock`, atleiskite, tada įveskite du tolesnius klavišus.

| Spartusis klavišas       | EM | Užuomina       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | šypsena      |
| `Shift + CapsLock M C` | 😂 | verksmas        |
| `Shift + CapsLock M L` | 😍 | meilė       |
| `Shift + CapsLock M V` | ✌️ | pergalė    |
| `Shift + CapsLock M H` | ❤️ | širdis      |
| `Shift + CapsLock M Y` | 👍 | taip        |
| `Shift + CapsLock M N` | 👎 | ne         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | noras       |
| `Shift + CapsLock M R` | 🤘 | rokas       |
| `Shift + CapsLock M K` | 😘 | bučinys       |
| `Shift + CapsLock M E` | 🙄 | akių vartymas    |
| `Shift + CapsLock M I` | 😉 | mirktelėjimas       |
| `Shift + CapsLock M P` | 🙏 | malda |
| `Shift + CapsLock M D` | 🤤 | seilėjimasis      |
| `Shift + CapsLock M M` | 💰 | pinigai      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | tostas      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | pasisveikinimas |
| `Shift + CapsLock M A` |💪 | ranka |
| `Shift + CapsLock M B` |🤯 | sprogimas |

## Greitieji užbaigimai

| Spartusis klavišas       | Užbaigimas       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Jūsų vardas (kaip įvesta sąrankos metu)  |
| `Shift + CapsLock Space E` | Jūsų el. paštas (kaip įvesta sąrankos metu)  |

Galite pridėti daugiau savų redaguodami `~/.XCompose`, tada terminale paleisdami `omarchy restart xcompose`, kad pakeitimai būtų pritaikyti.
