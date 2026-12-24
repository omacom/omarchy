# Taste rapide

Aceasta este referința pentru fiecare comandă rapidă pe care Omarchy o configurează. Nu trebuie să o înveți pe de rost: `Super + K` afișează toate comenzile rapide principale pe ecran (`Super + Alt + K` pentru cele Tmux și `Super + Ctrl + K` pentru cele Herdr). Dacă abia începi, citește mai întâi [ferestre și spații de lucru](08-navigation.md).

Super este tasta Windows pe o tastatură de PC și Command pe una de Mac.

## Cum sunt organizate comenzile rapide

Fiecare comandă rapidă se află pe un plan, stabilit de modificatorii ei, și fiecare plan are un singur rol. Asta împiedică comenzile rapide să se amestece între ele și înseamnă că de obicei poți ghici unde se află ceva.

| Plan | Ce se află acolo | Exemple |
| --- | --- | --- |
| `Super + key` | Sistemul: ferestre, spații de lucru, aspecte și meniuri de bază | `Super + Space` meniul Omarchy, `Super + W` închide fereastra, `Super + F` ecran complet |
| `Super + Shift + key` | Aplicații | `Super + Shift + B` browser, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panouri și meniuri de sistem | `Super + Ctrl + A` audio, `Super + Ctrl + N` rețea, `Super + Ctrl + C` meniul de captură |
| `Super + Ctrl + Alt + key` | Acțiuni rapide și anunțuri | `Super + Ctrl + Alt + T` afișează ora, `Super + Ctrl + Alt + B` bateria, `Super + Ctrl + Alt + C` captură de ecran |

Adăugarea lui `Alt` la o comandă rapidă îți dă o variantă a aceluiași lucru, niciodată ceva fără legătură:

- `Super + Shift + B` deschide browserul; `Super + Shift + Alt + B` deschide o fereastră privată
- `Super + Shift + E` deschide e-mailul; `Super + Shift + Alt + E` începe unul nou
- `Super + F` trece pe ecran complet; `Super + Alt + F` trece pe lățime completă
- `Super + Ctrl + C` deschide meniul de captură; `Super + Ctrl + Alt + C` sare peste meniu și face o captură de ecran

Când adaugi o comandă rapidă:

1. Alege planul după ce face, apoi alege tasta.
2. Nu muta o comandă rapidă existentă ca să faci loc. Găsește o tastă liberă pe planul potrivit.
3. Folosește `Alt` numai pentru o variantă a comenzii rapide fără el.

Câteva comenzi rapide încalcă aceste reguli pentru că sunt convenabile. `Shift` cu o săgeată sau cu `Tab` mută sau inversează în loc să deschidă o aplicație, iar `Print`, tastele media, `Alt + Tab` și `Ctrl + Alt + Del` funcționează așa cum funcționează peste tot în altă parte. Sunt excepții, nu modele de copiat.

Dacă o setare implicită nu ți se potrivește (să zicem că vrei `Super + Shift + S` pentru capturi de ecran ca pe Windows), reatribuie-o din _Setup > Keyboard > Keybindings_ în meniul Omarchy.

## Navigare

Vezi [ferestre și spații de lucru](08-navigation.md) pentru o prezentare a acestora.

### Meniuri și ajutor

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + Space` | Meniul Omarchy (aplicații și tot restul) |
| `Super + Alt + Space` | Grila de aplicații |
| `Super + D` | Pornește sau oprește conversația cu Omavoice (spune „stop” ca să închei) |
| `Super + Escape` | Meniul de sistem (suspendare, repornire etc.) |
| `Super + Ctrl + L` | Blochează computerul |
| `Super + K` | Afișează toate comenzile rapide |
| `Super + Alt + K` | Afișează comenzile rapide tmux |
| `Super + Ctrl + K` | Afișează comenzile rapide herdr |
| `Super + I` | Schimbă limba de introducere (cu mai multe aspecte sau metode de introducere) |
| `Super + Shift + I` | Revine la limba de introducere anterioară |

### Ferestre și focalizare

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + W` or `Super + Q` | Închide fereastra |
| `Ctrl + Alt + Del` | Închide toate ferestrele |
| `Super + M` | Minimizează fereastra în dock |
| `Super + T` | Comută fereastra între tiling/floating |
| `Super + J` | Comută poziția ferestrei (orizontal/vertical) |
| `Super + O` | Comută transformarea ferestrei în sticky'n'floating |
| `Super + F` | Intră pe ecran complet |
| `Super + Alt + F` | Intră pe lățime completă |
| `Super + Ctrl + F` | Intră pe ecran complet în interiorul ferestrei |
| `Super + Arrow` | Mută focalizarea la fereastra în direcția săgeții, trecând la monitorul de pe acea parte la marginea ecranului |
| `Super + Shift + Arrow` | Schimbă fereastra cu alta în direcția săgeții, inclusiv cu una de pe monitorul de pe acea parte |
| `Super + Left Mouse` | Trage fereastra de colo colo |
| `Super + Right Mouse` | Redimensionează fereastra |
| `Alt + Tab` | Parcurge înainte ferestrele de pe spațiul de lucru activ |
| `Alt + Shift + Tab` | Parcurge înapoi ferestrele de pe spațiul de lucru activ |

### Aspecte

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + L` | Parcurge aspectele dwindle, floating și scrolling |
| `Super + Alt + L` | Parcurge aspectele în ordine inversă |

### Spații de lucru

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + 1…9/0` | Sari la un anumit spațiu de lucru (0 este 10) pe monitorul focalizat |
| `Super + Tab` | Sari la următorul spațiu de lucru pe monitorul focalizat |
| `Super + Shift + Tab` | Sari la spațiul de lucru anterior pe monitorul focalizat |
| `Super + Ctrl + Tab` | Sari la spațiul de lucru folosit anterior pe monitorul focalizat |
| `Super + Shift + 1…9/0` | Mută fereastra în spațiul de lucru de pe monitorul focalizat |
| `Super + Shift + Alt + 1…9/0` | Mută fereastra în spațiul de lucru de pe monitorul focalizat fără să o urmezi |
| `Super + Scroll Wheel` | Derulează prin spațiile de lucru de pe monitorul focalizat |
| `Super + S` | Comută scratchpad-ul complet |
| `Super + Alt + S` | Mută fereastra în scratchpad-ul complet |
| `Super + U` | Afișează sau ascunde spațiul de lucru al agenților, unde agenții lucrează fără să te încurce |
| `Super + the key above Tab` (grave pe aspectele US) | Comută consola Quake |
| `Super + Shift + the key above Tab` (grave pe aspectele US) | Mută fereastra în consola Quake |

Pe touchpad, glisările cu trei și patru degete schimbă spațiile de lucru, mută ferestrele și deschid meniul și consola Quake; vezi [tastatură, mouse și trackpad](35-keyboard-mouse-trackpad.md) pentru gesturi.

### Monitoare și zoom

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Mută fereastra pe monitorul în acea direcție |
| `Super + Shift + Alt + Arrows` | Mută spațiul de lucru pe monitorul în acea direcție |
| `Ctrl + Alt + Tab`| Parcurge înainte focalizarea prin monitoare |
| `Ctrl + Alt + Shift + Tab`| Parcurge înapoi focalizarea prin monitoare |
| `Super + /` | Avansează prin opțiunile de scalare a monitorului |
| `Super + Alt + /` | Mergi înapoi prin opțiunile de scalare a monitorului |
| `Super + Ctrl + Z` | Mărește imaginea pe ecran (repetă pentru mai mult zoom) |
| `Super + Ctrl + Alt + Z` | Micșorează complet imaginea pe ecran |

### Redimensionarea ferestrelor

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + Minus` | Extinde fereastra spre stânga |
| `Super + Equal` | Micșorează fereastra spre stânga |
| `Super + Shift + Minus` | Micșorează fereastra în sus |
| `Super + Shift + Equal` | Extinde fereastra în jos |
| `Super + Alt + Minus/Equal` | Aceeași redimensionare în pași mai mici |
| `Super + Ctrl + Minus/Equal` | Aceeași redimensionare în pași mai mari |
| `Super + Alt + Home` | Salvează lățimea ferestrei |
| `Super + Home` | Restabilește lățimea salvată a ferestrei |

Redimensionarea folosește cele două taste din dreapta lui 0, orice ar imprima tastatura ta pe ele: `-` și `=` pe tastaturile US, `+` și `´` pe cele daneze și suedeze, `+` și `\` pe cele norvegiene, `ß` și `´` pe cele germane, `'` și `¡` pe cele spaniole și `-` și `^` pe cele japoneze (JIS). `Super + K` le afișează așa cum le imprimă tastatura ta. Pe JIS, `Super + ^` este `Super + Equal`, în timp ce `Super + Shift + -` (care tastează `=`) este `Super + Shift + Minus`. Scalarea monitorului și managerul de parole folosesc `/`; pe aspectele care tastează `/` numai cu Shift, cum fac majoritatea celor europene, folosesc în schimb tasta din stânga lui Shift din dreapta (`-` pe daneză și germană).

### Grupuri de ferestre

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + G` | Comută gruparea ferestrelor |
| `Super + Alt + G` | Scoate fereastra din grupare |
| `Super + Alt + Tab` | Parcurge ferestrele din grupare |
| `Super + Alt + Shift + Tab` | Parcurge înapoi ferestrele din grupare |
| `Super + Alt + Scroll Wheel` | Parcurge ferestrele din grupare |
| `Super + Alt + 1/2/3/4/5` | Sari la o anumită fereastră din grupare |
| `Super + Alt + Arrow` | Mută fereastra în grupare în direcția săgeții, inclusiv una de pe monitorul de pe acea parte |
| `Super + Ctrl + Left/Right` | Navighează între ferestrele dintr-un grup tiling |

## Comenzi de sistem

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + Ctrl + A` | Panoul audio |
| `Super + Ctrl + B` | Panoul Bluetooth |
| `Super + Ctrl + N` | Panoul Wi-Fi/rețea |
| `Super + Ctrl + D` | Panoul de afișaj |
| `Super + Ctrl + P` | Panoul de alimentare |
| `Super + Ctrl + X` | Panoul agenților |
| `Super + Ctrl + Alt + D` | Panoul calendar |
| `Super + Ctrl + Alt + E` | Panoul ceas mondial |
| `Super + Ctrl + 1-9` | Comută panoul barei după poziție |
| `Super + Ctrl + S` | Meniul de partajare (prin LocalSend) |
| `Super + Ctrl + C` | Meniul de captură (captură de ecran, înregistrare, selector de culori) |
| `Super + Ctrl + O` | Meniul de comutări |
| `Super + Ctrl + H` | Meniul hardware |
| `Super + Ctrl + E` | Selectorul de emoji |
| `Super + Ctrl + .` | Transcodare media |
| `Super + Shift + Ctrl + A` | Pornește agentul tău implicit |
| `Power` key | Meniul de sistem |
| `Super + Shift + Copilot` key | Meniul Omarchy |

## Ajustări

| Comandă rapidă | Funcție |
| --- | --- |
| `Shift + Brightness Up` | Luminozitate maximă a ecranului |
| `Shift + Brightness Down` | Luminozitate minimă a ecranului |
| `Alt + Brightness Up/Down` | Modificări precise ale luminozității cu 1% |
| `Alt + Volume Up/Down` | Modificări precise ale volumului cu 1% |
| `Keyboard Brightness Up/Down` | Iluminarea tastaturii mai puternică/mai slabă |
| `Keyboard Backlight` | Parcurge nivelurile de iluminare a tastaturii |
| `Ctrl + Brightness Up/Down` | Iluminarea tastaturii mai puternică/mai slabă, pe tastaturile fără taste proprii pentru asta |
| `Mic Mute` | Pune microfonul pe mut |
| `Shift + Mute` | Schimbă ieșirea audio |
| `Touchpad Toggle` | Pornește sau oprește touchpadul |
| `Display` key | Parcurge aspectele spațiului de lucru |
| `Alt + Play` | Piesa următoare |
| `Alt + Shift + Play` | Piesa anterioară |

## Lansarea aplicațiilor

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (manager de agenți) |
| `Super + Shift + Return` or `Super + Shift + B` | Browser |
| `Super + Shift + Alt + B` | Browser (privat/incognito) |
| `Super + Shift + F` | Manager de fișiere |
| `Super + Shift + Alt + F` | Manager de fișiere în cwd-ul terminalului |
| `Super + Shift + M` | Muzică (Spotify) |
| `Super + Shift + Alt + M` | Muzică (cliamp) |
| `Super + Shift + /` | Manager de parole (1password) |
| `Super + Shift + Q` or `Calculator` key | Calculator (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, după instalare) |
| `Super + Shift + T` | Activitate (btop) |
| `Super + Shift + N` | Editor (Plain sau editorul implicit ales de tine) |
| `Super + Shift + C` | Calendar ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-mail ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | E-mail nou ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Messenger (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Messenger (WhatsApp) |
| `Super + Shift + Ctrl + G` | Messenger (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Scris (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (postare nouă) |
| `Super + Shift + Y` | YouTube |

Schimbă sau adaugă comenzi rapide din _Setup > Keyboard > Keybindings_.

În ediția pentru China, comenzile rapide pentru serviciile care nu funcționează în China continentală duc la înlocuitorii lor locali: `Super + Shift + A` deschide DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap și `Super + Shift + X` Weibo. Comenzile rapide pentru Spotify, Signal, HEY, WhatsApp, Google Messages și Google Photos rămân neasociate acolo.

## Clipboard universal

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + A` | Selectează tot în aplicațiile care acceptă `Ctrl + A` |
| `Super + C` | Copiază |
| `Super + X` | Taie (nu în terminal) |
| `Super + V` | Lipește |
| `Super + Ctrl + V` | Managerul clipboardului |

Acestea funcționează peste tot, inclusiv în terminal. Vezi [clipboard](11-unified-clipboard-history.md).

## Captură

| Comandă rapidă | Funcție |
| --- | --- |
| `Print Screen` | Captură de ecran |
| `Super + Ctrl + Alt + C` | Captură de ecran (aceeași captură, pentru tastaturile fără tasta Print Screen) |
| `Super + Ctrl + C` | Meniul de captură |
| `Alt + Print Screen` | Înregistrare a ecranului |
| `Super + Shift + Ctrl + Alt + C` | Înregistrare a ecranului fără sunet, fără meniu (apasă din nou ca să oprești) |
| `Super + Print Screen` | Selector de culori |
| `Super + Ctrl + Print Screen` | Extragerea textului în clipboard |
| `Super + Alt + [` | Micșorează suprapunerea webcamului în timpul înregistrării |
| `Super + Alt + ]` | Mărește suprapunerea webcamului în timpul înregistrării |
| `Alt + Shift + L` | Copiază URL-ul curent din aplicația web sau din browser |
| `Alt + Shift + D` | Descarcă videoclipul de pe pagina curentă în `~/Videos` |
| `Alt + Space` | Pornește/oprește dictarea (necesită _Setup > Defaults > Dictation_) |
| `Right Alt` | Ține apăsat ca să dictezi (necesită _Setup > Defaults > Dictation_) |

La înregistrările de ecran, comanda rapidă te întreabă mai întâi ce sunet vrei, apoi începe înregistrarea. Apas-o din nou ca să oprești. Vezi [capturi de ecran și înregistrare](14-screenshots-recording.md) pentru detalii.

Toate opțiunile de captură sunt accesibile și din _Trigger > Capture_ în meniul Omarchy (`Super + Space`).

## Notificări

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + ,` | Acționează asupra celei mai recente notificări: deschide-o sau apasă singurul ei buton, alege dintre opțiunile ei sau închide-o când nu are niciuna |
| `Super + Shift + ,` | Închide toate notificările |
| `Super + Ctrl + ,` | Controlează notificările cu tastatura |
| `Super + Alt + ,` | Închide cea mai recentă notificare |
| `Super + Shift + Alt + ,` | Deschide istoricul notificărilor |
| `Super + Ctrl + Alt + ,` | Comută silențierea notificărilor |

## Stil

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + Ctrl + T` | Alege o temă nouă (și `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Alege fundalul temei (și `Super + Ctrl + Space`) |
| `Super + Backspace` | Comută transparența unei ferestre |
| `Super + Ctrl + Backspace` | Comută aspectul pătrat pentru o singură fereastră |

Adaugă propriile imagini de fundal cu _Install > Style > Background_ în meniul Omarchy.

Toate opțiunile de stil sunt accesibile și din _Appearance_ în meniul Omarchy (`Super + Space`).

## Comutări

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + Ctrl + I` | Comută blocarea la inactivitate |
| `Super + Ctrl + Delete` | Comută pornirea/oprirea ecranului laptopului |
| `Super + Ctrl + Alt + Delete` | Comută oglindirea ecranului laptopului |
| `Super + Shift + Space` | Comută bara de sus |
| `Shift + Play` | Trece la următoarea sursă media |
| `Super + Shift + Backspace` | Comută spațiile dintre ferestre |
| `Super + Ctrl + Alt + F` | Comută desktopul pe ecran complet (bara de sus + spațiile dintre ferestre) |

## Mementouri

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + Ctrl + R` | Setează un memento |
| `Super + Ctrl + Alt + R` | Vezi toate mementourile |
| `Super + Ctrl + Shift + R` | Șterge toate mementourile |

## Anunțuri

| Comandă rapidă | Funcție |
| --- | --- |
| `Super + Ctrl + Alt + T` | Afișează ora ca notificare |
| `Super + Ctrl + Alt + B` | Afișează bateria ca notificare |
| `Super + Ctrl + Alt + W` | Comută vremea ca notificare |

## Tmux

Majoritatea comenzilor rapide Tmux încep cu tasta prefix: apas-o, elibereaz-o, apoi apasă tasta următoare. Prefixul este `Ctrl + Space` (`Ctrl + B` funcționează și el). Poți schimba aceste comenzi rapide în `~/.config/tmux/tmux.conf`. Vezi [terminal](25-terminal.md#tmux) ca să afli ce este Tmux.

### Panouri

| Comandă rapidă | Funcție |
| --- | --- |
| `Prefix + v` | Împarte panoul alături (vertical) |
| `Prefix + h` | Împarte panoul dedesubt (orizontal) |
| `Prefix + x` | Închide panoul |
| `Prefix + z` | Comută zoomul panoului (ecran complet) |
| `Alt + Return` | Împarte panoul dedesubt (fără prefix) |
| `Alt + Shift + Return` | Împarte panoul alături (fără prefix) |
| `Alt + Escape` | Închide panoul (fără prefix) |
| `Ctrl + Alt + Arrows` | Navighează între panouri |
| `Ctrl + Alt + Shift + Arrows` | Redimensionează panourile |

### Ferestre

| Comandă rapidă | Funcție |
| --- | --- |
| `Prefix + c` | Fereastră nouă |
| `Prefix + k` | Închide fereastra |
| `Prefix + r` | Redenumește fereastra |
| `Alt + 1-9` | Mergi la o anumită fereastră |
| `Alt + Arrow Left/Right` | Navighează între ferestre |
| `Alt + Shift + Arrow Left/Right` | Mută fereastra la stânga/dreapta |

### Sesiuni

| Comandă rapidă | Funcție |
| --- | --- |
| `Prefix + C` | Sesiune nouă |
| `Prefix + K` | Închide sesiunea |
| `Prefix + R` | Redenumește sesiunea |
| `Prefix + N` | Sesiunea următoare |
| `Prefix + P` | Sesiunea anterioară |
| `Alt + Arrow Up/Down` | Navighează între sesiuni |
| `Prefix + s` | Listează sesiunile |
| `Prefix + d` | Detașează-te de sesiune |

### Modul de copiere (stil vi)

| Comandă rapidă | Funcție |
| --- | --- |
| `Prefix + [` | Intră în modul de copiere |
| `v` | Începe selecția (în modul de copiere) |
| `y` | Copiază selecția (în modul de copiere) |

### Generale

| Comandă rapidă | Funcție |
| --- | --- |
| `Prefix + q` | Reîncarcă configurația |
| `Prefix + ?` | Afișează comenzile rapide Tmux |
| `Prefix + :` | Prompt de comandă |

### Funcții de aspect Tmux

Aceste funcții trebuie rulate în interiorul unei sesiuni Tmux. Vezi [funcții de aspect Tmux](25-terminal.md#tmux-layout-functions) ca să vezi cum arată fiecare.

| Comandă | Funcție |
| --- | --- |
| `tdl <ai> [<second_ai>]` | Creează un aspect de dezvoltare cu editor, AI și terminal |
| `tdlm <ai> [<second_ai>]` | Creează un aspect de dezvoltare pentru fiecare subdirector |
| `tds` | Creează un pătrat de dezvoltare cu editor, urmăritor de diff, terminal și opencode |
| `tsl <count> <command>` | Creează un aspect swarm cu mai multe panouri |

## Terminalul Ghostty

Ghostty este unul dintre [terminale](25-terminal.md) pe care le poți instala folosind _Install > Terminal_ în meniul Omarchy.

| Comandă rapidă | Funcție |
| --- | --- |
| `Ctrl + Shift + E` | Împărțire nouă dedesubt |
| `Ctrl + Shift + O` | Împărțire nouă alături |
| `Ctrl + Alt + Arrows` | Navighează între împărțiri |
| `Super + Ctrl + Shift + Arrows` | Redimensionează împărțirea cu 10 linii |
| `Super + Ctrl + Shift + Alt + Arrows` | Redimensionează împărțirea cu 100 de linii |
| `Ctrl + Shift + T` | Filă nouă |
| `Ctrl + Shift + Arrows` | Navighează între file |
| `Alt + Numbers` | Mergi la o anumită filă |
| `Shift + Pg Up/Down` | Derulează istoricul |
| `Ctrl + Left mouse` | Deschide linkul în browser |

## Managerul de fișiere

| Comandă rapidă | Funcție |
| --- | --- |
| `Ctrl + L` | Mergi la cale |
| `Space` | Previzualizează fișierul (săgețile navighează) |
| `Alt + Up` | Mergi sus la folderul părinte |

## Neovim (cu lazyvim)

### Navigare

| Comandă rapidă | Funcție |
| --- | --- |
| `Space` | Afișează opțiunile de comandă |
| `Space Space` | Deschide fișierul prin căutare fuzzy |
| `Space E` | Comută bara laterală |
| `Space G G` | Afișează controalele git |
| `Space S G` | Caută în conținutul fișierului |
| `Ctrl + W W` | Sari între bara laterală și editor |
| `Ctrl + Left/right arrow` | Modifică dimensiunea barei laterale |
| `Shift + H` | Mergi la fila de fișier din stânga |
| `Shift + L` | Mergi la fila de fișier din dreapta |
| `Space B D` | Închide fila de fișier |

### În bara laterală

| Comandă rapidă | Funcție |
| --- | --- |
| `A` | Adaugă un fișier nou în directorul părinte |
| `Shift + A` | Adaugă un subdirector nou în directorul părinte |
| `D` | Șterge fișierul/directorul evidențiat |
| `M` | Mută fișierul/directorul evidențiat |
| `R` | Redenumește fișierul/directorul evidențiat |
| `?` | Afișează ajutorul pentru toate comenzile |

[Vezi toate comenzile rapide Neovim configurate de LazyVim](https://www.lazyvim.org/keymaps).

## Emoji rapide

Poți folosi `Super + Ctrl + E` ca să afișezi un selector complet de emoji care tastează alegerea ta direct în aplicația în care te afli sau poți folosi aceste opțiuni de acces rapid. Apasă `Shift + CapsLock`, eliberează, apoi tastează cele două taste care urmează.

| Comandă rapidă | EM | Indiciu |
| --- | --- | --- |
| `Shift + CapsLock M S` | 😄 | zâmbet |
| `Shift + CapsLock M C` | 😂 | plâns |
| `Shift + CapsLock M L` | 😍 | iubire |
| `Shift + CapsLock M V` | ✌️ | victorie |
| `Shift + CapsLock M H` | ❤️ | inimă |
| `Shift + CapsLock M Y` | 👍 | da |
| `Shift + CapsLock M N` | 👎 | nu |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | dorință |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | sărut |
| `Shift + CapsLock M E` | 🙄 | dat ochii peste cap |
| `Shift + CapsLock M I` | 😉 | clipit |
| `Shift + CapsLock M P` | 🙏 | rugăciune |
| `Shift + CapsLock M D` | 🤤 | salivat |
| `Shift + CapsLock M M` | 💰 | bani |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | toast |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | salut |
| `Shift + CapsLock M A` |💪 | braț |
| `Shift + CapsLock M B` |🤯 | explozie |

## Completări rapide

| Comandă rapidă | Completare |
| --- | --- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | Numele tău (așa cum a fost introdus la configurare) |
| `Shift + CapsLock Space E` | E-mailul tău (așa cum a fost introdus la configurare) |

Poți adăuga mai multe ale tale editând `~/.XCompose`, apoi rulând `omarchy restart xcompose` în terminal ca modificările să fie preluate.
