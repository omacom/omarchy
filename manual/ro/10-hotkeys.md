# Taste rapide

Aceasta este referința pentru fiecare tastă rapidă configurată de Omarchy. Nu trebuie să o înveți pe de rost: `Super + K` afișează pe ecran toate tastele rapide principale (`Super + Alt + K` pentru cele Tmux și `Super + Ctrl + K` pentru cele Herdr). Dacă abia începi, citește mai întâi [ferestre și spații de lucru](08-navigation.md).

Super este tasta Windows pe o tastatură de PC și Command pe una de Mac.

## Cum sunt organizate tastele rapide

Fiecare tastă rapidă se află pe un plan, stabilit de modificatorii ei, și fiecare plan are o singură sarcină. Asta împiedică tastele rapide să se amestece între ele și înseamnă că, de obicei, poți ghici unde se află ceva.

| Plan | Ce se află acolo | Exemple |
| --- | --- | --- |
| `Super + key` | Sistemul: ferestre, spații de lucru, aspecte și meniuri de bază | `Super + Space` meniul Omarchy, `Super + W` închide fereastra, `Super + F` ecran complet |
| `Super + Shift + key` | Aplicații | `Super + Shift + B` browser, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panouri și meniuri de sistem | `Super + Ctrl + A` audio, `Super + Ctrl + N` rețea, `Super + Ctrl + C` meniul de captură |
| `Super + Ctrl + Alt + key` | Acțiuni rapide și notificări | `Super + Ctrl + Alt + T` afișează ora, `Super + Ctrl + Alt + B` bateria, `Super + Ctrl + Alt + C` captură de ecran |

Adăugarea tastei `Alt` la o tastă rapidă îți oferă o variantă a aceluiași lucru, niciodată ceva fără legătură:

- `Super + Shift + B` deschide browserul; `Super + Shift + Alt + B` deschide o fereastră privată
- `Super + Shift + E` deschide e-mailul; `Super + Shift + Alt + E` începe unul nou
- `Super + F` trece pe ecran complet; `Super + Alt + F` trece pe lățime completă
- `Super + Ctrl + C` deschide meniul de captură; `Super + Ctrl + Alt + C` sare peste meniu și face o captură de ecran

Când adaugi o tastă rapidă:

1. Alege planul după ce face, apoi alege tasta.
2. Nu muta o tastă rapidă existentă ca să faci loc. Găsește o tastă liberă pe planul potrivit.
3. Folosește `Alt` doar pentru o variantă a tastei rapide fără ea.

Câteva taste rapide încalcă aceste reguli pentru că sunt practice. `Shift` cu o săgeată sau `Tab` mută sau inversează în loc să deschidă o aplicație, iar `Print`, tastele media, `Alt + Tab` și `Ctrl + Alt + Del` funcționează la fel ca peste tot în altă parte. Sunt excepții, nu modele de copiat.

Dacă o setare implicită nu ți se potrivește (de exemplu vrei `Super + Shift + S` pentru capturi de ecran ca pe Windows), realoc-o în _Setup > Keyboard > Keybindings_ din meniul Omarchy.

## Navigare

Vezi [ferestre și spații de lucru](08-navigation.md) pentru o prezentare a acestora.

### Meniuri și ajutor

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + Space` | Meniul Omarchy (aplicații și tot restul) |
| `Super + Alt + Space` | Grila de aplicații |
| `Super + D` | Pornește sau oprește dialogul cu agentul (spune „stop” ca să închei) |
| `Super + Escape` | Meniul de sistem (suspendare, repornire etc.) |
| `Super + Ctrl + L` | Blochează calculatorul |
| `Super + K` | Afișează toate tastele rapide |
| `Super + Alt + K` | Afișează tastele rapide tmux |
| `Super + Ctrl + K` | Afișează tastele rapide herdr |
| `Super + I` | Schimbă limba de introducere (cu mai mult de un aspect sau o metodă de introducere) |
| `Super + Shift + I` | Schimbă limba de introducere înapoi |

### Ferestre și focalizare

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + W` sau `Super + Q` | Închide fereastra |
| `Ctrl + Alt + Del` | Închide toate ferestrele |
| `Super + M` | Minimizează fereastra în dock |
| `Super + T` | Comută fereastra între așezarea în mozaic și plutire |
| `Super + J` | Comută poziția ferestrei (orizontal și vertical) |
| `Super + O` | Comută fereastra detașată în sticky'n'floating |
| `Super + F` | Trece pe ecran complet |
| `Super + Alt + F` | Trece pe lățime completă |
| `Super + Ctrl + F` | Trece pe ecran complet în interiorul ferestrei |
| `Super + Arrow` | Mută focalizarea pe fereastra în direcția săgeții, trecând la monitorul de pe acea parte la marginea ecranului |
| `Super + Shift + Arrow` | Schimbă fereastra cu alta în direcția săgeții, inclusiv una de pe monitorul de pe acea parte |
| `Super + Left Mouse` | Trage fereastra dintr-un loc în altul |
| `Super + Right Mouse` | Redimensionează fereastra |
| `Alt + Tab` | Parcurge înainte ferestrele din spațiul de lucru activ |
| `Alt + Shift + Tab` | Parcurge înapoi ferestrele din spațiul de lucru activ |

### Aspecte

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + L` | Parcurge aspectele dwindle, floating și scrolling |
| `Super + Alt + L` | Parcurge aspectele în ordine inversă |

### Spații de lucru

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + 1…9/0` | Sari la spațiul de lucru specific (0 este 10) de pe monitorul focalizat |
| `Super + Tab` | Sari la spațiul de lucru următor de pe monitorul focalizat |
| `Super + Shift + Tab` | Sari la spațiul de lucru anterior de pe monitorul focalizat |
| `Super + Ctrl + Tab` | Sari la spațiul de lucru de dinainte de pe monitorul focalizat |
| `Super + Shift + 1…9/0` | Mută fereastra în spațiul de lucru de pe monitorul focalizat |
| `Super + Shift + Alt + 1…9/0` | Mută fereastra în spațiul de lucru de pe monitorul focalizat fără să o urmezi |
| `Super + Scroll Wheel` | Derulează prin spațiile de lucru de pe monitorul focalizat |
| `Super + S` | Comută scratchpad-ul complet |
| `Super + Alt + S` | Mută fereastra în scratchpad-ul complet |
| `Super + the key above Tab` (grave on US layouts) | Comută consola Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Mută fereastra în consola Quake |

Pe un touchpad, glisările cu trei și patru degete schimbă spațiile de lucru, mută ferestrele și deschid meniul și consola Quake; vezi [tastatură, mouse și trackpad](35-keyboard-mouse-trackpad.md) pentru gesturi.

### Monitoare și zoom

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Mută fereastra pe monitorul în acea direcție |
| `Super + Shift + Alt + Arrows` | Mută spațiul de lucru pe monitorul în acea direcție |
| `Ctrl + Alt + Tab`| Parcurge înainte focalizarea prin monitoare |
| `Ctrl + Alt + Shift + Tab`| Parcurge înapoi focalizarea prin monitoare |
| `Super + /` | Avansează prin opțiunile de scalare a monitorului |
| `Super + Alt + /` | Mergi înapoi prin opțiunile de scalare a monitorului |
| `Super + Ctrl + Z` | Mărește imaginea pe ecran (repetă pentru mai mult zoom) |
| `Super + Ctrl + Alt + Z` | Micșorează complet imaginea de pe ecran |

### Redimensionarea ferestrelor

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + Minus` | Extinde fereastra spre stânga |
| `Super + Equal` | Micșorează fereastra spre stânga |
| `Super + Shift + Minus` | Micșorează fereastra în sus |
| `Super + Shift + Equal` | Extinde fereastra în jos |
| `Super + Alt + Minus/Equal` | Aceeași redimensionare în pași mai mici |
| `Super + Ctrl + Minus/Equal` | Aceeași redimensionare în pași mai mari |
| `Super + Alt + Home` | Salvează lățimea ferestrei |
| `Super + Home` | Restabilește lățimea salvată a ferestrei |

Redimensionarea folosește cele două taste din dreapta lui 0, indiferent ce tipărește tastatura ta pe ele: `-` și `=` pe tastaturile US, `+` și `´` pe cele daneze și suedeze, `+` și `\` pe cea norvegiană, `ß` și `´` pe cea germană, `'` și `¡` pe cea spaniolă și `-` și `^` pe cea japoneză (JIS). `Super + K` le listează așa cum le tipărește tastatura ta. Pe JIS, `Super + ^` este `Super + Equal`, în timp ce `Super + Shift + -` (care tastează `=`) este `Super + Shift + Minus`. Scalarea monitorului și managerul de parole folosesc `/`; în aspectele care tastează `/` doar cu Shift, cum fac majoritatea celor europene, ele folosesc în schimb tasta din stânga lui Shift din dreapta (`-` pe daneză și germană).

### Grupuri de ferestre

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + G` | Comută gruparea ferestrelor |
| `Super + Alt + G` | Scoate fereastra din grupare |
| `Super + Alt + Tab` | Parcurge ferestrele din grupare |
| `Super + Alt + Shift + Tab` | Parcurge înapoi ferestrele din grupare |
| `Super + Alt + Scroll Wheel` | Parcurge ferestrele din grupare |
| `Super + Alt + 1/2/3/4/5` | Sari la fereastra specifică din grupare |
| `Super + Alt + Arrow` | Mută fereastra în grupare în direcția săgeții, inclusiv una de pe monitorul de pe acea parte |
| `Super + Ctrl + Left/Right` | Treci de la o fereastră la alta în interiorul unui grup în mozaic |

## Comenzi de sistem

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panoul audio    |
| `Super + Ctrl + B`           | Panoul Bluetooth    |
| `Super + Ctrl + N`           | Panoul Wi-Fi și de rețea    |
| `Super + Ctrl + D`           | Panoul de afișare    |
| `Super + Ctrl + P`           | Panoul de alimentare    |
| `Super + Ctrl + X`           | Panoul de agenți    |
| `Super + Ctrl + Alt + D`           | Panoul calendar    |
| `Super + Ctrl + Alt + E`           | Panoul ceas mondial    |
| `Super + Ctrl + 1-9`           | Comută panoul barei după poziție    |
| `Super + Ctrl + S` | Meniul de partajare (prin LocalSend) |
| `Super + Ctrl + C` | Meniul de captură (captură de ecran, înregistrare, selector de culori) |
| `Super + Ctrl + O` | Meniul de comutări |
| `Super + Ctrl + H` | Meniul hardware |
| `Super + Ctrl + E` | Selector de emoji |
| `Super + Ctrl + .` | Transcodează fișiere media |
| `Super + Shift + Ctrl + A` | Pornește agentul tău implicit |
| `Power` key | Meniul de sistem |
| `Super + Shift + Copilot` key | Meniul Omarchy |

## Reglaje

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Luminozitate maximă a ecranului |
| `Shift + Brightness Down` | Luminozitate minimă a ecranului |
| `Alt + Brightness Up/Down` | Modificări precise ale luminozității cu 1% |
| `Alt + Volume Up/Down` | Modificări precise ale volumului cu 1% |
| `Keyboard Brightness Up/Down` | Iluminarea tastaturii mai puternică sau mai slabă |
| `Keyboard Backlight` | Parcurge nivelurile de iluminare a tastaturii |
| `Ctrl + Brightness Up/Down` | Iluminarea tastaturii mai puternică sau mai slabă, pe tastaturile fără taste proprii pentru asta |
| `Mic Mute` | Pune microfonul pe mut |
| `Shift + Mute` | Schimbă ieșirea audio |
| `Touchpad Toggle` | Pornește sau oprește touchpad-ul |
| `Display` key | Parcurge aspectul spațiului de lucru |
| `Alt + Play` | Piesa următoare |
| `Alt + Shift + Play` | Piesa anterioară |

## Lansarea aplicațiilor

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (manager de agenți) |
| `Super + Shift + Return` sau `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (privat/incognito)    |
| `Super + Shift + F`           | Manager de fișiere    |
| `Super + Shift + Alt + F`           | Manager de fișiere în cwd-ul terminalului    |
| `Super + Shift + M`           | Muzică (Spotify)    |
| `Super + Shift + Alt + M`           | Muzică (cliamp)    |
| `Super + Shift + /`           | Manager de parole (1password)    |
| `Super + Shift + Q` sau `Calculator` key  | Calculator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, după instalare)    |
| `Super + Shift + T`           | Activitate (btop)    |
| `Super + Shift + N`           | Editor (Plain sau cel implicit ales de tine)  |
| `Super + Shift + C`           | Calendar ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | E-mail nou ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Messenger (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Messenger (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Messenger (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Scris (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (postare nouă) |
| `Super + Shift + Y`           | YouTube |

Schimbă sau adaugă taste rapide în _Setup > Keyboard > Keybindings_.

În ediția pentru China, tastele rapide pentru serviciile care nu funcționează în China continentală duc la înlocuitorii lor locali: `Super + Shift + A` deschide DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap și `Super + Shift + X` Weibo. Tastele rapide pentru Spotify, Signal, HEY, WhatsApp, Google Messages și Google Photos sunt lăsate nealocate acolo.

## Clipboard universal

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + A`           | Selectează tot în aplicațiile care acceptă `Ctrl + A`    |
| `Super + C`           | Copiază    |
| `Super + X`           | Taie (nu în terminal)    |
| `Super + V`           | Lipește    |
| `Super + Ctrl + V`           | Manager de clipboard    |

Acestea funcționează peste tot, inclusiv în terminal. Vezi [clipboard](11-unified-clipboard-history.md).

## Captură

| Tastă rapidă              | Funcție                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Captură de ecran                      |
| `Super + Ctrl + Alt + C`            | Captură de ecran (aceeași captură, pentru tastaturile fără tasta Print Screen) |
| `Super + Ctrl + C` | Meniul de captură |
| `Alt + Print Screen`            | Înregistrare a ecranului                     |
| `Super + Shift + Ctrl + Alt + C` | Înregistrare a ecranului fără sunet, fără meniu (apasă din nou ca să oprești) |
| `Super + Print Screen` | Selector de culori |
| `Super + Ctrl + Print Screen` | Extragere de text în clipboard |
| `Super + Alt + [` | Micșorează suprapunerea webcam în timpul înregistrării |
| `Super + Alt + ]` | Mărește suprapunerea webcam în timpul înregistrării |
| `Alt + Shift + L` | Copiază URL-ul curent din aplicația web sau din browser |
| `Alt + Shift + D` | Descarcă videoclipul de pe pagina curentă în `~/Videos` |
| `Alt + Space` | Pornește sau oprește dictarea (necesită _Setup > Defaults > Dictation_) |
| `Right Alt` | Ține apăsat ca să dictezi (necesită _Setup > Defaults > Dictation_) |

La înregistrările de ecran, tasta rapidă întreabă mai întâi ce sunet vrei, apoi începe înregistrarea. Apas-o din nou ca să oprești. Vezi [capturi de ecran și înregistrare](14-screenshots-recording.md) pentru detalii.

Toate opțiunile de captură sunt accesibile și în _Trigger > Capture_ din meniul Omarchy (`Super + Space`).

## Notificări

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + ,` | Acționează asupra celei mai recente notificări: deschide-o sau apasă singurul ei buton, alege dintre opțiunile ei sau respinge-o când nu are niciuna  |
| `Super + Shift + ,` | Respinge toate notificările |
| `Super + Ctrl + ,` | Controlează notificările cu tastatura  |
| `Super + Alt + ,` | Respinge cea mai recentă notificare  |
| `Super + Shift + Alt + ,` | Deschide istoricul notificărilor  |
| `Super + Ctrl + Alt + ,` | Comută silențierea notificărilor  |

## Stil

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Alege o temă nouă (și `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Alege fundalul temei (și `Super + Ctrl + Space`) |
| `Super + Backspace` | Comută transparența unei ferestre |
| `Super + Ctrl + Backspace` | Comută aspectul pătrat pentru o singură fereastră |

Adaugă propriile imagini de fundal cu _Install > Style > Background_ în meniul Omarchy.

Toate opțiunile de stil sunt accesibile și în _Appearance_ din meniul Omarchy (`Super + Space`).

## Comutări

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Comută blocarea la inactivitate |
| `Super + Ctrl + Delete` | Comută pornirea și oprirea ecranului laptopului |
| `Super + Ctrl + Alt + Delete` | Comută oglindirea ecranului laptopului |
| `Super + Shift + Space` | Comută bara de sus  |
| `Shift + Play` | Trece la următoarea sursă media |
| `Super + Shift + Backspace` | Comută spațiile dintre ferestre |
| `Super + Ctrl + Alt + F` | Comută desktopul pe ecran complet (bara de sus și spațiile dintre ferestre) |

## Mementouri

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Setează un memento  |
| `Super + Ctrl + Alt + R` | Vezi toate mementourile  |
| `Super + Ctrl + Shift + R` | Șterge toate mementourile  |

## Anunțuri

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Afișează ora ca notificare  |
| `Super + Ctrl + Alt + B` | Afișează bateria ca notificare  |
| `Super + Ctrl + Alt + W` | Comută vremea ca notificare  |

## Tmux

Majoritatea tastelor rapide Tmux încep cu tasta prefix: apas-o, elibereaz-o, apoi apasă tasta următoare. Prefixul este `Ctrl + Space` (`Ctrl + B` funcționează și el). Poți schimba aceste taste rapide în `~/.config/tmux/tmux.conf`. Vezi [terminal](25-terminal.md#tmux) pentru ce este Tmux.

### Panouri

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Prefix + v` | Împarte panoul alături (vertical) |
| `Prefix + h` | Împarte panoul dedesubt (orizontal) |
| `Prefix + x` | Închide panoul |
| `Prefix + z` | Comută zoom-ul panoului (ecran complet) |
| `Alt + Return` | Împarte panoul dedesubt (fără prefix) |
| `Alt + Shift + Return` | Împarte panoul alături (fără prefix) |
| `Alt + Escape` | Închide panoul (fără prefix) |
| `Ctrl + Alt + Arrows` | Treci de la un panou la altul |
| `Ctrl + Alt + Shift + Arrows` | Redimensionează panourile |

### Ferestre

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Prefix + c` | Fereastră nouă |
| `Prefix + k` | Închide fereastra |
| `Prefix + r` | Redenumește fereastra |
| `Alt + 1-9` | Mergi la fereastra specifică |
| `Alt + Arrow Left/Right` | Treci de la o fereastră la alta |
| `Alt + Shift + Arrow Left/Right` | Mută fereastra la stânga sau la dreapta |

### Sesiuni

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Prefix + C` | Sesiune nouă |
| `Prefix + K` | Închide sesiunea |
| `Prefix + R` | Redenumește sesiunea |
| `Prefix + N` | Sesiunea următoare |
| `Prefix + P` | Sesiunea anterioară |
| `Alt + Arrow Up/Down` | Treci de la o sesiune la alta |
| `Prefix + s` | Listează sesiunile |
| `Prefix + d` | Detașează-te de sesiune |

### Modul de copiere (stil vi)

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Prefix + [` | Intră în modul de copiere |
| `v` | Începe selecția (în modul de copiere) |
| `y` | Copiază selecția (în modul de copiere) |

### General

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Prefix + q` | Reîncarcă configurația |
| `Prefix + ?` | Afișează tastele rapide Tmux |
| `Prefix + :` | Prompt de comandă |

### Funcții de aspect Tmux

Aceste funcții trebuie rulate în interiorul unei sesiuni Tmux. Vezi [funcții de aspect Tmux](25-terminal.md#tmux-layout-functions) pentru cum arată fiecare.

| Comandă | Funcție |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Creează un aspect de dezvoltare cu editor, AI și terminal |
| `tdlm <ai> [<second_ai>]` | Creează un aspect de dezvoltare pentru fiecare subdirector |
| `tds` | Creează un pătrat de dezvoltare cu editor, urmăritor de diff, terminal și opencode |
| `tsl <count> <command>` | Creează un aspect swarm cu mai multe panouri |

## Terminalul Ghostty

Ghostty este unul dintre [terminale](25-terminal.md) pe care le poți instala cu _Install > Terminal_ în meniul Omarchy.

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Despărțire nouă dedesubt |
| `Ctrl + Shift + O` | Despărțire nouă alături |
| `Ctrl + Alt + Arrows` | Treci de la o despărțire la alta |
| `Super + Ctrl + Shift + Arrows` | Redimensionează despărțirea cu 10 linii |
| `Super + Ctrl + Shift + Alt + Arrows` | Redimensionează despărțirea cu 100 de linii |
| `Ctrl + Shift + T` | Filă nouă  |
| `Ctrl + Shift + Arrows` | Treci de la o filă la alta |
| `Alt + Numbers` | Mergi la fila specifică |
| `Shift + Pg Up/Down` | Derulează istoricul |
| `Ctrl + Left mouse` | Deschide linkul în browser |

## Manager de fișiere

| Tastă rapidă              | Funcție                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Mergi la cale                     |
| `Space`               | Previzualizează fișierul (săgețile navighează) |
| `Alt + Up`       | Mergi sus la dosarul părinte        |

## Neovim (cu lazyvim)

### Navigare

| Tastă rapidă                   | Funcție                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Afișează opțiunile de comandă            |
| `Space Space`              | Deschide fișierul prin căutare fuzzy      |
| `Space E`                  | Comută bara laterală                  |
| `Space G G`                | Afișează comenzile git               |
| `Space S G`                | Caută în conținutul fișierului             |
| `Ctrl + W W`               | Sari între bara laterală și editor |
| `Ctrl + Left/right arrow`  | Modifică dimensiunea barei laterale          |
| `Shift + H`                      | Mergi la fila de fișier din stânga             |
| `Shift + L`                      | Mergi la fila de fișier din dreapta            |
| `Space B D`                | Închide fila de fișier                  |

### În bara laterală

| Tastă rapidă                   | Funcție                        |
| ------------------------ | ------------------------------- |
| `A`                        | Adaugă un fișier nou în directorul părinte      |
| `Shift + A`                | Adaugă un subdirector nou în directorul părinte    |
| `D`                        | Șterge fișierul sau directorul evidențiat     |
| `M`                        | Mută fișierul sau directorul evidențiat       |
| `R`                        | Redenumește fișierul sau directorul evidențiat     |
| `?`                        | Afișează ajutorul pentru toate comenzile      |

[Vezi toate tastele rapide Neovim configurate de LazyVim](https://www.lazyvim.org/keymaps).

## Emoji rapide

Poți folosi `Super + Ctrl + E` ca să afișezi un selector complet de emoji care tastează alegerea ta direct în aplicația în care te afli sau poți folosi aceste opțiuni de acces rapid. Apasă `Shift + CapsLock`, eliberează, apoi tastează cele două taste care urmează.

| Tastă rapidă       | EM | Indiciu       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | zâmbet      |
| `Shift + CapsLock M C` | 😂 | plâns        |
| `Shift + CapsLock M L` | 😍 | dragoste       |
| `Shift + CapsLock M V` | ✌️ | victorie    |
| `Shift + CapsLock M H` | ❤️ | inimă      |
| `Shift + CapsLock M Y` | 👍 | da        |
| `Shift + CapsLock M N` | 👎 | nu         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | dorință       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | sărut       |
| `Shift + CapsLock M E` | 🙄 | dat ochii peste cap    |
| `Shift + CapsLock M I` | 😉 | clipit cu ochiul       |
| `Shift + CapsLock M P` | 🙏 | rugăciune |
| `Shift + CapsLock M D` | 🤤 | salivare      |
| `Shift + CapsLock M M` | 💰 | bani      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | toast      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | salut |
| `Shift + CapsLock M A` |💪 | braț |
| `Shift + CapsLock M B` |🤯 | explozie |

## Completări rapide

| Tastă rapidă       | Completare       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (linie de pauză)   |
| `Shift + CapsLock Space N` | Numele tău (așa cum l-ai introdus la configurare)  |
| `Shift + CapsLock Space E` | E-mailul tău (așa cum l-ai introdus la configurare)  |

Poți adăuga mai multe ale tale editând `~/.XCompose`, apoi rulând `omarchy restart xcompose` în terminal ca modificările să fie preluate.
