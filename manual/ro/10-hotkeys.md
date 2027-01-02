# Taste rapide

Acesta este ghidul de referință pentru fiecare tastă rapidă pe care o configurează Omarchy. Nu trebuie să-l înveți pe de rost: `Super + K` afișează pe ecran toate tastele rapide principale (`Super + Alt + K` pentru cele Tmux și `Super + Ctrl + K` pentru cele Herdr). Dacă abia începi, citește mai întâi [ferestre și spații de lucru](08-navigation.md).

Super este tasta Windows pe o tastatură de PC și Command pe una de Mac.

## Cum sunt organizate tastele rapide

Fiecare tastă rapidă se află pe un plan, stabilit de modificatorii ei, iar fiecare plan are o singură sarcină. Asta împiedică tastele rapide să se amestece între ele și înseamnă că de obicei poți ghici unde se află ceva.

| Plan | Ce se află acolo | Exemple |
| --- | --- | --- |
| `Super + key` | Sistemul: ferestre, spații de lucru, layout-uri și meniuri de bază | `Super + Space` meniul Omarchy, `Super + W` închide fereastra, `Super + F` ecran complet |
| `Super + Shift + key` | Aplicații | `Super + Shift + B` browser, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panouri și meniuri de sistem | `Super + Ctrl + A` audio, `Super + Ctrl + N` rețea, `Super + Ctrl + C` meniu de captură |
| `Super + Ctrl + Alt + key` | Acțiuni rapide și notificări | `Super + Ctrl + Alt + T` afișează ora, `Super + Ctrl + Alt + B` bateria, `Super + Ctrl + Alt + C` captură de ecran |

Adăugarea lui `Alt` la o tastă rapidă îți dă o variantă a aceluiași lucru, niciodată ceva fără legătură:

- `Super + Shift + B` deschide browserul; `Super + Shift + Alt + B` deschide o fereastră privată
- `Super + Shift + E` deschide e-mailul; `Super + Shift + Alt + E` începe unul nou
- `Super + F` trece pe ecran complet; `Super + Alt + F` trece pe lățime completă
- `Super + Ctrl + C` deschide meniul de captură; `Super + Ctrl + Alt + C` sare peste meniu și face o captură de ecran

Când adaugi o tastă rapidă:

1. Alege planul în funcție de ce face, apoi alege tasta.
2. Nu muta o tastă rapidă existentă ca să faci loc. Găsește o tastă liberă pe planul potrivit.
3. Folosește `Alt` doar pentru o variantă a tastei rapide fără el.

Câteva taste rapide încalcă aceste reguli pentru că sunt convenabile. `Shift` cu o săgeată sau cu `Tab` mută sau inversează în loc să deschidă o aplicație, iar `Print`, tastele media, `Alt + Tab` și `Ctrl + Alt + Del` funcționează așa cum funcționează peste tot în altă parte. Sunt excepții, nu modele de copiat.

Dacă o setare implicită nu ți se potrivește (să zicem că vrei `Super + Shift + S` pentru capturi de ecran, ca pe Windows), reasociaz-o sub _Configurare > Tastatură > Taste rapide_ în meniul Omarchy.

## Navigare

Vezi [ferestre și spații de lucru](08-navigation.md) pentru o prezentare a acestora.

### Meniuri și ajutor

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + Space` | Meniul Omarchy (aplicații și tot restul) |
| `Super + Alt + Space` | Grila de aplicații |
| `Super + D` | Începe sau oprește conversația cu Omi (spune „stop” pentru a încheia) |
| `Super + Escape` | Meniul de sistem (suspendare, repornire etc.) |
| `Super + Ctrl + L` | Blochează computerul |
| `Super + K` | Afișează toate tastele rapide |
| `Super + Alt + K` | Afișează tastele rapide tmux |
| `Super + Ctrl + K` | Afișează tastele rapide herdr |
| `Super + I` | Schimbă limba de introducere (cu mai mult de un layout sau o metodă de introducere) |
| `Super + Shift + I` | Schimbă limba de introducere înapoi |

### Ferestre și focalizare

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + W` sau `Super + Q` | Închide fereastra |
| `Ctrl + Alt + Del` | Închide toate ferestrele |
| `Super + M` | Minimizează fereastra în dock |
| `Super + T` | Comută fereastra între tiling/floating |
| `Super + J` | Comută poziția ferestrei (orizontal/vertical) |
| `Super + O` | Comută trecerea ferestrei în sticky'n'floating |
| `Super + F` | Trece pe ecran complet |
| `Super + Alt + F` | Trece pe lățime completă |
| `Super + Ctrl + F` | Trece pe ecran complet în interiorul ferestrei |
| `Super + Arrow` | Mută focalizarea la fereastra în direcția săgeții, trecând la monitorul de pe acea parte la marginea ecranului |
| `Super + Shift + Arrow` | Schimbă fereastra cu alta în direcția săgeții, inclusiv una de pe monitorul de pe acea parte |
| `Super + Left Mouse` | Trage fereastra de colo-colo |
| `Super + Right Mouse` | Redimensionează fereastra |
| `Alt + Tab` | Ciclează înainte prin ferestrele de pe spațiul de lucru activ |
| `Alt + Shift + Tab` | Ciclează înapoi prin ferestrele de pe spațiul de lucru activ |

### Layout-uri

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + L` | Ciclează prin layout-urile dwindle, floating și scrolling |
| `Super + Alt + L` | Ciclează prin layout-uri în sens invers |

### Spații de lucru

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + 1…9/0` | Sari la un anumit spațiu de lucru (0 este 10) pe monitorul focalizat |
| `Super + Tab` | Sari la următorul spațiu de lucru pe monitorul focalizat |
| `Super + Shift + Tab` | Sari la spațiul de lucru anterior pe monitorul focalizat |
| `Super + Ctrl + Tab` | Sari la fostul spațiu de lucru pe monitorul focalizat |
| `Super + Shift + 1…9/0` | Mută fereastra pe un spațiu de lucru pe monitorul focalizat |
| `Super + Shift + Alt + 1…9/0` | Mută fereastra pe un spațiu de lucru pe monitorul focalizat fără să o urmezi |
| `Super + Scroll Wheel` | Derulează prin spațiile de lucru pe monitorul focalizat |
| `Super + S` | Comută scratchpad-ul complet |
| `Super + Alt + S` | Mută fereastra pe scratchpad-ul complet |
| `Super + U` | Afișează sau ascunde spațiul de lucru al agenților, unde agenții lucrează fără să te încurce |
| `Super + the key above Tab` (accent grav pe layout-urile US) | Comută consola Quake |
| `Super + Shift + the key above Tab` (accent grav pe layout-urile US) | Mută fereastra în consola Quake |

Pe un touchpad, glisările cu trei și patru degete schimbă spațiile de lucru, mută ferestre și deschid meniul și consola Quake; vezi [tastatură, mouse și trackpad](35-keyboard-mouse-trackpad.md) pentru gesturi.

### Monitoare și zoom

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Mută fereastra pe monitorul în acea direcție |
| `Super + Shift + Alt + Arrows` | Mută spațiul de lucru pe monitorul în acea direcție |
| `Ctrl + Alt + Tab`| Ciclează focalizarea înainte prin monitoare |
| `Ctrl + Alt + Shift + Tab`| Ciclează focalizarea înapoi prin monitoare |
| `Super + /` | Avansează prin opțiunile de scalare a monitorului |
| `Super + Alt + /` | Mergi înapoi prin opțiunile de scalare a monitorului |
| `Super + Ctrl + Z` | Mărește pe ecran (repetă pentru mai mult zoom) |
| `Super + Ctrl + Alt + Z` | Micșorează complet de pe ecran |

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
| `Super + Home` | Restaurează lățimea salvată a ferestrei |

Redimensionarea folosește cele două taste din dreapta lui 0, indiferent ce tipărește tastatura ta pe ele: `-` și `=` pe tastaturile US, `+` și `´` pe daneză și suedeză, `+` și `\` pe norvegiană, `ß` și `´` pe germană, `'` și `¡` pe spaniolă și `-` și `^` pe japoneză (JIS). `Super + K` le listează așa cum le tipărește tastatura ta. Pe JIS, `Super + ^` este `Super + Equal`, în timp ce `Super + Shift + -` (care tastează `=`) este `Super + Shift + Minus`. Scalarea monitorului și managerul de parole folosesc `/`; pe layout-urile care tastează `/` doar cu Shift, cum fac majoritatea celor europene, ele folosesc în schimb tasta din stânga lui Shift dreapta (`-` pe daneză și germană).

### Grupuri de ferestre

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + G` | Comută gruparea ferestrelor |
| `Super + Alt + G` | Scoate fereastra din grupare |
| `Super + Alt + Tab` | Ciclează între ferestrele din grupare |
| `Super + Alt + Shift + Tab` | Ciclează înapoi între ferestrele din grupare |
| `Super + Alt + Scroll Wheel` | Ciclează între ferestrele din grupare |
| `Super + Alt + 1/2/3/4/5` | Sari la o anumită fereastră din grupare |
| `Super + Alt + Arrow` | Mută fereastra în grupare în direcția săgeții, inclusiv una de pe monitorul de pe acea parte |
| `Super + Ctrl + Left/Right` | Mută-te între ferestrele dintr-un grup de tiling |

## Comenzi de sistem

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panoul audio    |
| `Super + Ctrl + B`           | Panoul Bluetooth    |
| `Super + Ctrl + N`           | Panoul Wifi/rețea    |
| `Super + Ctrl + D`           | Panoul de afișare    |
| `Super + Ctrl + P`           | Panoul de alimentare    |
| `Super + Ctrl + X`           | Panoul agenților    |
| `Super + Ctrl + Alt + D`           | Panoul calendarului    |
| `Super + Ctrl + Alt + E`           | Panoul ceasului mondial    |
| `Super + Ctrl + 1-9`           | Comută panoul barei după poziție    |
| `Super + Ctrl + S` | Meniul de partajare (prin LocalSend) |
| `Super + Ctrl + C` | Meniul de captură (captură de ecran, înregistrare, selector de culoare) |
| `Super + Ctrl + O` | Meniul de comutare |
| `Super + Ctrl + H` | Meniul hardware |
| `Super + Ctrl + E` | Selectorul de emoji |
| `Super + Ctrl + .` | Transcodează media |
| `Super + Shift + Ctrl + A` | Pornește agentul tău implicit |
| `Power` key | Meniul de sistem |
| `Copilot` key | Începe sau oprește conversația cu Omi |

## Ajustări

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Luminozitate maximă a ecranului |
| `Shift + Brightness Down` | Luminozitate minimă a ecranului |
| `Alt + Brightness Up/Down` | Modificări precise de luminozitate de 1% |
| `Alt + Volume Up/Down` | Modificări precise de volum de 1% |
| `Keyboard Brightness Up/Down` | Iluminarea tastaturii mai puternică/mai slabă |
| `Keyboard Backlight` | Ciclează nivelurile de iluminare a tastaturii |
| `Ctrl + Brightness Up/Down` | Iluminarea tastaturii mai puternică/mai slabă, pe tastaturile fără taste proprii pentru asta |
| `Mic Mute` | Dezactivează sunetul microfonului |
| `Shift + Mute` | Schimbă ieșirea audio |
| `Touchpad Toggle` | Pornește sau oprește touchpad-ul |
| `Display` key | Ciclează layout-ul spațiului de lucru |
| `Alt + Play` | Următoarea piesă |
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
| `Super + Shift + N`           | Editor (Plain, sau cel implicit ales de tine)  |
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
| `Super + Shift + W`           | Scriere (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (postare nouă) |
| `Super + Shift + Y`           | YouTube |

Schimbă sau adaugă taste rapide sub _Configurare > Tastatură > Taste rapide_.

Pe ediția pentru China, tastele rapide pentru serviciile care nu funcționează în China continentală duc la înlocuitorii lor locali: `Super + Shift + A` deschide DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap și `Super + Shift + X` Weibo. Tastele rapide pentru Spotify, Signal, HEY, WhatsApp, Google Messages și Google Photos sunt lăsate neasociate acolo.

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
| `Alt + Print Screen`            | Înregistrare de ecran                     |
| `Super + Shift + Ctrl + Alt + C` | Înregistrare de ecran fără audio, sărind peste meniu (apasă din nou pentru a opri) |
| `Super + Print Screen` | Selector de culoare |
| `Super + Ctrl + Print Screen` | Extragere de text în clipboard |
| `Super + Alt + [` | Micșorează suprapunerea webcam-ului în timpul înregistrării |
| `Super + Alt + ]` | Mărește suprapunerea webcam-ului în timpul înregistrării |
| `Alt + Shift + L` | Copiază URL-ul curent dintr-o aplicație web sau din browser |
| `Alt + Shift + D` | Descarcă videoclipul de pe pagina curentă în `~/Videos` |
| `Alt + Space` | Pornește/oprește dictarea (necesită _Configurare > Dictare > Motor_) |
| `Right Alt` | Ține apăsat pentru a dicta (necesită _Configurare > Dictare > Motor_) |

La înregistrările de ecran, tasta rapidă întreabă mai întâi ce audio vrei, apoi începe înregistrarea. Apas-o din nou pentru a opri. Vezi [capturi de ecran și înregistrare](14-screenshots-recording.md) pentru detalii.

Toate opțiunile de captură sunt accesibile și sub _Declanșare > Captură_ în meniul Omarchy (`Super + Space`).

## Notificări

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + ,` | Acționează asupra celei mai recente notificări: deschide-o sau apasă singurul ei buton, alege dintre opțiunile ei sau închide-o când nu are niciunul  |
| `Super + Shift + ,` | Închide toate notificările |
| `Super + Ctrl + ,` | Controlează notificările cu tastatura  |
| `Super + Alt + ,` | Închide cea mai recentă notificare  |
| `Super + Shift + Alt + ,` | Deschide istoricul notificărilor  |
| `Super + Ctrl + Alt + ,` | Comută silențierea notificărilor  |

## Stil

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Alege o temă nouă (și `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Alege fundalul temei (și `Super + Ctrl + Space`) |
| `Super + Backspace` | Comută transparența pe o fereastră |
| `Super + Ctrl + Backspace` | Comută aspectul pătrat pentru o singură fereastră |

Adaugă propriile imagini de fundal cu _Aspect > Fundal > Instalare_ în meniul Omarchy.

Toate opțiunile de stil sunt accesibile și sub _Aspect_ în meniul Omarchy (`Super + Space`).

## Comutări

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Comută blocarea la inactivitate |
| `Super + Ctrl + Delete` | Comută pornirea/oprirea ecranului laptopului |
| `Super + Ctrl + Alt + Delete` | Comută oglindirea ecranului laptopului |
| `Super + Shift + Space` | Comută bara de sus  |
| `Shift + Play` | Trece la următoarea sursă media |
| `Super + Shift + Backspace` | Comută spațiile dintre ferestre |
| `Super + Ctrl + Alt + F` | Comută desktopul pe ecran complet (bara de sus + spațiile dintre ferestre) |

## Mementouri

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Setează un memento  |
| `Super + Ctrl + Alt + R` | Vezi toate mementourile  |
| `Super + Ctrl + Shift + R` | Șterge toate mementourile  |

## Notificări informative

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Afișează ora ca notificare  |
| `Super + Ctrl + Alt + B` | Afișează bateria ca notificare  |
| `Super + Ctrl + Alt + W` | Comută vremea ca notificare  |

## Tmux

Majoritatea tastelor rapide Tmux încep cu tasta prefix: apas-o, elibereaz-o, apoi apasă tasta următoare. Prefixul este `Ctrl + Space` (`Ctrl + B` funcționează și el). Poți schimba aceste taste rapide în `~/.config/tmux/tmux.conf`. Vezi [terminalul](25-terminal.md#tmux) pentru ce este Tmux.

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
| `Ctrl + Alt + Arrows` | Mută-te între panouri |
| `Ctrl + Alt + Shift + Arrows` | Redimensionează panourile |

### Ferestre

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Prefix + c` | Fereastră nouă |
| `Prefix + k` | Închide fereastra |
| `Prefix + r` | Redenumește fereastra |
| `Alt + 1-9` | Mergi la o anumită fereastră |
| `Alt + Arrow Left/Right` | Mută-te între ferestre |
| `Alt + Shift + Arrow Left/Right` | Mută fereastra la stânga/dreapta |

### Sesiuni

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Prefix + C` | Sesiune nouă |
| `Prefix + K` | Închide sesiunea |
| `Prefix + R` | Redenumește sesiunea |
| `Prefix + N` | Sesiunea următoare |
| `Prefix + P` | Sesiunea anterioară |
| `Alt + Arrow Up/Down` | Mută-te între sesiuni |
| `Prefix + s` | Listează sesiunile |
| `Prefix + d` | Detașează-te de sesiune |

### Mod copiere (stil vi)

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Prefix + [` | Intră în modul copiere |
| `v` | Începe selecția (în modul copiere) |
| `y` | Copiază selecția (în modul copiere) |

### General

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Prefix + q` | Reîncarcă configurația |
| `Prefix + ?` | Afișează tastele rapide Tmux |
| `Prefix + :` | Linie de comandă |

### Funcții de layout Tmux

Aceste funcții trebuie rulate în interiorul unei sesiuni Tmux. Vezi [Funcții de layout Tmux](25-terminal.md#tmux-layout-functions) pentru cum arată fiecare dintre ele.

| Comandă | Funcție |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Creează un layout de dezvoltare cu editor, AI și terminal |
| `tdlm <ai> [<second_ai>]` | Creează un layout de dezvoltare pentru fiecare subdirector |
| `tds` | Creează un pătrat de dezvoltare cu editor, urmăritor de diff, terminal și opencode |
| `tsl <count> <command>` | Creează un layout swarm cu mai multe panouri |

## Terminalul Ghostty

Ghostty este unul dintre [terminalele](25-terminal.md) pe care le poți instala folosind _Instalare > Terminal_ în meniul Omarchy.

| Tastă rapidă                  | Funcție              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Împărțire nouă dedesubt |
| `Ctrl + Shift + O` | Împărțire nouă alături |
| `Ctrl + Alt + Arrows` | Mută-te între împărțiri |
| `Super + Ctrl + Shift + Arrows` | Redimensionează împărțirea cu 10 linii |
| `Super + Ctrl + Shift + Alt + Arrows` | Redimensionează împărțirea cu 100 de linii |
| `Ctrl + Shift + T` | Filă nouă  |
| `Ctrl + Shift + Arrows` | Mută-te între file |
| `Alt + Numbers` | Mergi la o anumită filă |
| `Shift + Pg Up/Down` | Derulează istoricul |
| `Ctrl + Left mouse` | Deschide linkul în browser |

## Manager de fișiere

| Tastă rapidă              | Funcție                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Mergi la cale                     |
| `Space`               | Previzualizează fișierul (săgețile navighează) |
| `Alt + Up`       | Mergi sus la folderul părinte        |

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
| `D`                        | Șterge fișierul/directorul evidențiat     |
| `M`                        | Mută fișierul/directorul evidențiat       |
| `R`                        | Redenumește fișierul/directorul evidențiat     |
| `?`                        | Afișează ajutorul pentru toate comenzile      |

[Vezi toate tastele rapide Neovim configurate de LazyVim](https://www.lazyvim.org/keymaps).

## Emoji-uri rapide

Poți folosi `Super + Ctrl + E` pentru a afișa un selector complet de emoji care tastează alegerea ta direct în aplicația în care te afli, sau poți folosi aceste opțiuni de acces rapid. Apasă `Shift + CapsLock`, eliberează, apoi tastează cele două taste care urmează.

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
| `Shift + CapsLock M E` | 🙄 | ochi dați peste cap    |
| `Shift + CapsLock M I` | 😉 | clipit       |
| `Shift + CapsLock M P` | 🙏 | rugăciune |
| `Shift + CapsLock M D` | 🤤 | salivare      |
| `Shift + CapsLock M M` | 💰 | bani      |
| `Shift + CapsLock M X` | 🎉 | sărbătoare |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | toast      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | salut |
| `Shift + CapsLock M A` |💪 | braț |
| `Shift + CapsLock M B` |🤯 | explozie |

## Completări rapide

| Tastă rapidă       | Completare       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Numele tău (așa cum l-ai introdus la configurare)  |
| `Shift + CapsLock Space E` | E-mailul tău (așa cum l-ai introdus la configurare)  |

Poți adăuga mai multe ale tale editând `~/.XCompose`, apoi rulând `omarchy restart xcompose` în terminal pentru ca modificările să fie preluate.
