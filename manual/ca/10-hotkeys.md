# Dreceres de teclat

Aquesta és la referència de totes les dreceres de teclat que configura Omarchy. No cal que te les aprenguis de memòria: `Super + K` mostra totes les dreceres principals a la pantalla (`Super + Alt + K` per a les de Tmux i `Super + Ctrl + K` per a les de Herdr). Si tot just comences, llegeix primer [finestres i espais de treball](08-navigation.md).

Super és la tecla Windows en un teclat de PC i la tecla Command en un de Mac.

## Com s'organitzen les dreceres de teclat

Cada drecera se situa en un pla, definit pels seus modificadors, i cada pla té una sola feina. Això és el que evita que les dreceres es confonguin entre elles, i vol dir que normalment pots endevinar on és cada cosa.

| Pla | Què hi ha | Exemples |
| --- | --- | --- |
| `Super + key` | El sistema: finestres, espais de treball, disposicions i menús principals | `Super + Space` menú d'Omarchy, `Super + W` tanca la finestra, `Super + F` pantalla completa |
| `Super + Shift + key` | Aplicacions | `Super + Shift + B` navegador, `Super + Shift + E` correu electrònic, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panells i menús del sistema | `Super + Ctrl + A` àudio, `Super + Ctrl + N` xarxa, `Super + Ctrl + C` menú de captura |
| `Super + Ctrl + Alt + key` | Accions ràpides i avisos | `Super + Ctrl + Alt + T` mostra l'hora, `Super + Ctrl + Alt + B` bateria, `Super + Ctrl + Alt + C` captura de pantalla |

Afegir `Alt` a una drecera et dona una variant de la mateixa cosa, mai una cosa sense cap relació:

- `Super + Shift + B` obre el navegador; `Super + Shift + Alt + B` obre una finestra privada
- `Super + Shift + E` obre el correu electrònic; `Super + Shift + Alt + E` en comença un de nou
- `Super + F` passa a pantalla completa; `Super + Alt + F` passa a amplada completa
- `Super + Ctrl + C` obre el menú de captura; `Super + Ctrl + Alt + C` omet el menú i fa una captura de pantalla

Quan afegeixis una drecera:

1. Tria el pla segons què fa, i després tria la tecla.
2. No moguis una drecera existent per fer-li lloc. Troba una tecla lliure al pla adequat.
3. Fes servir `Alt` només per a una variant de la drecera sense aquesta tecla.

Unes quantes dreceres trenquen aquestes regles perquè són còmodes. `Shift` amb una fletxa o `Tab` mou o inverteix en lloc d'obrir una aplicació, i `Print`, les tecles multimèdia, `Alt + Tab` i `Ctrl + Alt + Del` funcionen com ho fan a tot arreu. Són excepcions, no patrons per copiar.

Si una opció per defecte no t'escau (per exemple, vols `Super + Shift + S` per a les captures de pantalla com a Windows), reassigna-la a _Setup > Keyboard > Keybindings_ al menú d'Omarchy.

## Navegació

Consulta [finestres i espais de treball](08-navigation.md) per a una explicació detallada d'aquestes dreceres.

### Menús i ajuda

| Drecera | Funció |
| --- | --- |
| `Super + Space` | Menú d'Omarchy (aplicacions i tota la resta) |
| `Super + Alt + Space` | Graella d'aplicacions |
| `Super + Escape` | Menú del sistema (suspèn, reinicia, etc.) |
| `Super + Ctrl + L` | Bloqueja l'ordinador |
| `Super + K` | Mostra totes les dreceres de teclat |
| `Super + Alt + K` | Mostra les dreceres de teclat de tmux |
| `Super + Ctrl + K` | Mostra les dreceres de teclat de herdr |
| `Super + I` | Canvia la llengua d'entrada (amb més d'una disposició o mètode d'entrada) |
| `Super + Shift + I` | Torna a la llengua d'entrada anterior |

### Finestres i focus

| Drecera | Funció |
| --- | --- |
| `Super + W` or `Super + Q` | Tanca la finestra |
| `Ctrl + Alt + Del` | Tanca totes les finestres |
| `Super + M` | Minimitza la finestra al dock |
| `Super + T` | Commuta la finestra entre mosaic i flotant |
| `Super + J` | Commuta la posició de la finestra (horitzontal/vertical) |
| `Super + O` | Commuta la finestra emergent a sticky'n'floating |
| `Super + F` | Passa a pantalla completa |
| `Super + Alt + F` | Passa a amplada completa |
| `Super + Ctrl + F` | Passa a pantalla completa dins de la finestra |
| `Super + Arrow` | Mou el focus a la finestra en la direcció de la fletxa, i passa al monitor d'aquell costat en arribar a la vora de la pantalla |
| `Super + Shift + Arrow` | Intercanvia la finestra amb una altra en la direcció de la fletxa, inclosa una del monitor d'aquell costat |
| `Super + Left Mouse` | Arrossega la finestra |
| `Super + Right Mouse` | Redimensiona la finestra |
| `Alt + Tab` | Avança cíclicament per les finestres de l'espai de treball actiu |
| `Alt + Shift + Tab` | Retrocedeix cíclicament per les finestres de l'espai de treball actiu |

### Disposicions

| Drecera | Funció |
| --- | --- |
| `Super + L` | Recorre cíclicament les disposicions dwindle, floating i scrolling |
| `Super + Alt + L` | Recorre cíclicament les disposicions en ordre invers |

### Espais de treball

| Drecera | Funció |
| --- | --- |
| `Super + 1…9/0` | Salta a un espai de treball concret (el 0 és el 10) al monitor amb el focus |
| `Super + Tab` | Salta a l'espai de treball següent al monitor amb el focus |
| `Super + Shift + Tab` | Salta a l'espai de treball anterior al monitor amb el focus |
| `Super + Ctrl + Tab` | Salta a l'espai de treball d'abans al monitor amb el focus |
| `Super + Shift + 1…9/0` | Mou la finestra a un espai de treball al monitor amb el focus |
| `Super + Shift + Alt + 1…9/0` | Mou la finestra a un espai de treball al monitor amb el focus sense seguir-la |
| `Super + Scroll Wheel` | Desplaça't pels espais de treball al monitor amb el focus |
| `Super + S` | Activa o desactiva el scratchpad complet |
| `Super + Alt + S` | Mou la finestra al scratchpad complet |
| `Super + the key above Tab` (accent greu en les disposicions dels EUA) | Activa o desactiva la consola Quake |
| `Super + Shift + the key above Tab` (accent greu en les disposicions dels EUA) | Mou la finestra a la consola Quake |

En un panell tàctil, els lliscaments amb tres i quatre dits canvien d'espai de treball, mouen finestres i obren el menú i la consola Quake; consulta [teclat, ratolí i panell tàctil](35-keyboard-mouse-trackpad.md) per als gestos.

### Monitors i zoom

| Drecera | Funció |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Mou la finestra al monitor en aquella direcció |
| `Super + Shift + Alt + Arrows` | Mou l'espai de treball al monitor en aquella direcció |
| `Ctrl + Alt + Tab`| Avança cíclicament el focus pels monitors |
| `Ctrl + Alt + Shift + Tab`| Retrocedeix cíclicament el focus pels monitors |
| `Super + /` | Avança per les opcions d'escalat del monitor |
| `Super + Alt + /` | Retrocedeix per les opcions d'escalat del monitor |
| `Super + Ctrl + Z` | Fes zoom a la pantalla (repeteix per ampliar-lo més) |
| `Super + Ctrl + Alt + Z` | Allunya completament el zoom de la pantalla |

### Redimensió de finestres

| Drecera | Funció |
| --- | --- |
| `Super + Minus` | Eixampla la finestra cap a l'esquerra |
| `Super + Equal` | Encongeix la finestra cap a l'esquerra |
| `Super + Shift + Minus` | Encongeix la finestra cap amunt |
| `Super + Shift + Equal` | Eixampla la finestra cap avall |
| `Super + Alt + Minus/Equal` | La mateixa redimensió en passos més petits |
| `Super + Ctrl + Minus/Equal` | La mateixa redimensió en passos més grans |
| `Super + Alt + Home` | Desa l'amplada de la finestra |
| `Super + Home` | Restaura l'amplada de finestra desada |

La redimensió fa servir les dues tecles a la dreta del 0, sigui el que sigui que el teu teclat hi tingui imprès: `-` i `=` als teclats dels EUA, `+` i `´` als danesos i suecs, `+` i `\` als noruecs, `ß` i `´` als alemanys, `'` i `¡` als espanyols, i `-` i `^` als japonesos (JIS). `Super + K` les mostra tal com les imprimeix el teu teclat. Amb JIS, `Super + ^` és `Super + Equal`, mentre que `Super + Shift + -` (que escriu `=`) és `Super + Shift + Minus`. L'escalat del monitor i el gestor de contrasenyes fan servir `/`; en les disposicions que només escriuen `/` amb Shift, com la majoria de les europees, fan servir en canvi la tecla a l'esquerra de Shift dret (`-` en danès i alemany).

### Grups de finestres

| Drecera | Funció |
| --- | --- |
| `Super + G` | Activa o desactiva l'agrupació de finestres |
| `Super + Alt + G` | Treu la finestra de l'agrupació |
| `Super + Alt + Tab` | Recorre cíclicament les finestres de l'agrupació |
| `Super + Alt + Shift + Tab` | Retrocedeix cíclicament per les finestres de l'agrupació |
| `Super + Alt + Scroll Wheel` | Recorre cíclicament les finestres de l'agrupació |
| `Super + Alt + 1/2/3/4/5` | Salta a una finestra concreta de l'agrupació |
| `Super + Alt + Arrow` | Mou la finestra dins de l'agrupació en la direcció de la fletxa, inclosa una del monitor d'aquell costat |
| `Super + Ctrl + Left/Right` | Mou-te entre finestres dins d'un grup en mosaic |

## Controls del sistema

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panell d'àudio    |
| `Super + Ctrl + B`           | Panell de Bluetooth    |
| `Super + Ctrl + N`           | Panell de Wi-Fi/xarxa    |
| `Super + Ctrl + D`           | Panell de pantalla    |
| `Super + Ctrl + P`           | Panell d'energia    |
| `Super + Ctrl + X`           | Panell d'agents    |
| `Super + Ctrl + Alt + D`           | Panell del calendari    |
| `Super + Ctrl + Alt + E`           | Panell del rellotge mundial    |
| `Super + Ctrl + 1-9`           | Activa o desactiva el panell de la barra segons la posició    |
| `Super + Ctrl + S` | Menú de compartició (mitjançant LocalSend) |
| `Super + Ctrl + C` | Menú de captura (captura de pantalla, enregistrament, selector de color) |
| `Super + Ctrl + O` | Menú de commutació |
| `Super + Ctrl + H` | Menú de maquinari |
| `Super + Ctrl + E` | Selector d'emojis |
| `Super + Ctrl + .` | Transcodifica contingut multimèdia |
| `Super + Shift + Ctrl + A` | Inicia el teu agent per defecte |
| `Power` key | Menú del sistema |
| `Super + Shift + Copilot` key | Menú d'Omarchy |

## Ajustos

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Brillantor màxima de la pantalla |
| `Shift + Brightness Down` | Brillantor mínima de la pantalla |
| `Alt + Brightness Up/Down` | Canvis precisos de brillantor de l'1 % |
| `Alt + Volume Up/Down` | Canvis precisos de volum de l'1 % |
| `Keyboard Brightness Up/Down` | Retroil·luminació del teclat més brillant/més tènue |
| `Keyboard Backlight` | Recorre cíclicament els nivells de retroil·luminació del teclat |
| `Ctrl + Brightness Up/Down` | Retroil·luminació del teclat més brillant/més tènue, en teclats sense tecles pròpies per a això |
| `Mic Mute` | Silencia el micròfon |
| `Shift + Mute` | Canvia la sortida d'àudio |
| `Touchpad Toggle` | Activa o desactiva el panell tàctil |
| `Display` key | Recorre cíclicament la disposició de l'espai de treball |
| `Alt + Play` | Pista següent |
| `Alt + Shift + Play` | Pista anterior |

## Inici d'aplicacions

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal de Tmux |
| `Super + Ctrl + Return` | Herdr (gestor d'agents) |
| `Super + Shift + Return` or `Super + Shift + B`  | Navegador    |
| `Super + Shift + Alt + B`           | Navegador (privat/d'incògnit)    |
| `Super + Shift + F`           | Gestor de fitxers    |
| `Super + Shift + Alt + F`           | Gestor de fitxers al cwd del terminal    |
| `Super + Shift + M`           | Música (Spotify)    |
| `Super + Shift + Alt + M`           | Música (cliamp)    |
| `Super + Shift + /`           | Gestor de contrasenyes (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Calculadora (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, un cop instal·lat)    |
| `Super + Shift + T`           | Activitat (btop)    |
| `Super + Shift + N`           | Editor (Plain, o el que hagis triat com a predeterminat)  |
| `Super + Shift + C`           | Calendari ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Correu electrònic ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Correu electrònic nou ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | IA (ChatGPT)  |
| `Super + Shift + Alt + A`           | IA (Grok)  |
| `Super + Shift + G`           | Missatgeria (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Missatgeria (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Missatgeria (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Escriptura (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (publicació nova) |
| `Super + Shift + Y`           | YouTube |

Canvia o afegeix dreceres a _Setup > Keyboard > Keybindings_.

A l'edició per a la Xina, les dreceres per a serveis que no funcionen a la Xina continental obren els seus equivalents locals: `Super + Shift + A` obre DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap i `Super + Shift + X` Weibo. Les dreceres de Spotify, Signal, HEY, WhatsApp, Google Messages i Google Photos queden sense assignar allà.

## Porta-retalls universal

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + A`           | Selecciona-ho tot a les aplicacions que admeten `Ctrl + A`    |
| `Super + C`           | Copia    |
| `Super + X`           | Retalla (no al terminal)    |
| `Super + V`           | Enganxa    |
| `Super + Ctrl + V`           | Gestor del porta-retalls    |

Aquestes funcionen a tot arreu, inclòs el terminal. Consulta [porta-retalls](11-unified-clipboard-history.md).

## Captura

| Drecera              | Funció                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Captura de pantalla                      |
| `Super + Ctrl + Alt + C`            | Captura de pantalla (la mateixa captura, per a teclats sense tecla Print Screen) |
| `Super + Ctrl + C` | Menú de captura |
| `Alt + Print Screen`            | Enregistrament de pantalla                     |
| `Super + Shift + Ctrl + Alt + C` | Enregistrament de pantalla sense àudio, ometent el menú (prem-ho de nou per aturar-lo) |
| `Super + Print Screen` | Selector de color |
| `Super + Ctrl + Print Screen` | Extracció de text al porta-retalls |
| `Super + Alt + [` | Fes més petita la superposició de la càmera web mentre enregistres |
| `Super + Alt + ]` | Fes més gran la superposició de la càmera web mentre enregistres |
| `Alt + Shift + L` | Copia l'URL actual de l'aplicació web o del navegador |
| `Alt + Shift + D` | Descarrega el vídeo de la pàgina actual a `~/Videos` |
| `Alt + Space` | Inicia/atura el dictat (requereix _Setup > Defaults > Dictation_) |
| `Right Alt` | Mantén premuda per dictar (requereix _Setup > Defaults > Dictation_) |

Amb els enregistraments de pantalla, la drecera primer et pregunta quin àudio vols i després comença a enregistrar. Prem-la de nou per aturar-la. Consulta [captures de pantalla i enregistrament](14-screenshots-recording.md) per als detalls.

També pots accedir a totes les opcions de captura a _Trigger > Capture_ al menú d'Omarchy (`Super + Space`).

## Notificacions

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + ,` | Actua sobre la notificació més recent: obre-la o prem el seu únic botó, tria entre les seves opcions o descarta-la quan no en tingui cap  |
| `Super + Shift + ,` | Descarta totes les notificacions |
| `Super + Ctrl + ,` | Controla les notificacions amb el teclat  |
| `Super + Alt + ,` | Descarta la notificació més recent  |
| `Super + Shift + Alt + ,` | Obre l'historial de notificacions  |
| `Super + Ctrl + Alt + ,` | Activa o desactiva el silenciament de notificacions  |

## Estil

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Tria un tema nou (també `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Tria el fons del tema (també `Super + Ctrl + Space`) |
| `Super + Backspace` | Activa o desactiva la transparència en una finestra |
| `Super + Ctrl + Backspace` | Activa o desactiva la relació d'aspecte quadrada d'una sola finestra |

Afegeix les teves pròpies imatges de fons amb _Install > Style > Background_ al menú d'Omarchy.

També pots accedir a totes les opcions d'estil a _Appearance_ al menú d'Omarchy (`Super + Space`).

## Commutadors

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Activa o desactiva el bloqueig en inactivitat |
| `Super + Ctrl + Delete` | Activa o desactiva la pantalla del portàtil |
| `Super + Ctrl + Alt + Delete` | Activa o desactiva la duplicació de la pantalla del portàtil |
| `Super + Shift + Space` | Activa o desactiva la barra superior  |
| `Shift + Play` | Canvia a la font multimèdia següent |
| `Super + Shift + Backspace` | Activa o desactiva els espais entre finestres |
| `Super + Ctrl + Alt + F` | Activa o desactiva l'escriptori a pantalla completa (barra superior + espais entre finestres) |

## Recordatoris

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Estableix un recordatori  |
| `Super + Ctrl + Alt + R` | Mostra tots els recordatoris  |
| `Super + Ctrl + Shift + R` | Esborra tots els recordatoris  |

## Avisos

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Mostra l'hora com a notificació  |
| `Super + Ctrl + Alt + B` | Mostra la bateria com a notificació  |
| `Super + Ctrl + Alt + W` | Activa o desactiva el temps meteorològic com a notificació  |

## Tmux

La majoria de dreceres de Tmux comencen amb la tecla de prefix: prem-la, deixa-la anar i després prem la tecla següent. El prefix és `Ctrl + Space` (`Ctrl + B` també funciona). Pots canviar aquestes dreceres a `~/.config/tmux/tmux.conf`. Consulta [terminal](25-terminal.md#tmux) per saber què és Tmux.

### Subfinestres

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Prefix + v` | Divideix la subfinestra al costat (vertical) |
| `Prefix + h` | Divideix la subfinestra a sota (horitzontal) |
| `Prefix + x` | Elimina la subfinestra |
| `Prefix + z` | Activa o desactiva el zoom de la subfinestra (pantalla completa) |
| `Alt + Return` | Divideix la subfinestra a sota (sense prefix) |
| `Alt + Shift + Return` | Divideix la subfinestra al costat (sense prefix) |
| `Alt + Escape` | Elimina la subfinestra (sense prefix) |
| `Ctrl + Alt + Arrows` | Mou-te entre subfinestres |
| `Ctrl + Alt + Shift + Arrows` | Redimensiona les subfinestres |

### Finestres

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Prefix + c` | Finestra nova |
| `Prefix + k` | Elimina la finestra |
| `Prefix + r` | Reanomena la finestra |
| `Alt + 1-9` | Ves a una finestra concreta |
| `Alt + Arrow Left/Right` | Mou-te entre finestres |
| `Alt + Shift + Arrow Left/Right` | Mou la finestra a l'esquerra/dreta |

### Sessions

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Prefix + C` | Sessió nova |
| `Prefix + K` | Elimina la sessió |
| `Prefix + R` | Reanomena la sessió |
| `Prefix + N` | Sessió següent |
| `Prefix + P` | Sessió anterior |
| `Alt + Arrow Up/Down` | Mou-te entre sessions |
| `Prefix + s` | Llista les sessions |
| `Prefix + d` | Desconnecta't de la sessió |

### Mode de còpia (estil vi)

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Prefix + [` | Entra al mode de còpia |
| `v` | Comença la selecció (en mode de còpia) |
| `y` | Copia la selecció (en mode de còpia) |

### General

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Prefix + q` | Recarrega la configuració |
| `Prefix + ?` | Mostra les dreceres de teclat de Tmux |
| `Prefix + :` | Indicador d'ordres |

### Funcions de disposició de Tmux

Aquestes funcions s'han d'executar dins d'una sessió de Tmux. Consulta [Funcions de disposició de Tmux](25-terminal.md#tmux-layout-functions) per veure com és cadascuna.

| Ordre | Funció |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Crea una disposició de desenvolupament amb editor, IA i terminal |
| `tdlm <ai> [<second_ai>]` | Crea una disposició de desenvolupament per subdirectori |
| `tds` | Crea un quadrat de desenvolupament amb editor, observador de diff, terminal i opencode |
| `tsl <count> <command>` | Crea una disposició d'eixam amb múltiples subfinestres |

## Terminal Ghostty

Ghostty és un dels [terminals](25-terminal.md) que pots instal·lar mitjançant _Install > Terminal_ al menú d'Omarchy.

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nova divisió a sota |
| `Ctrl + Shift + O` | Nova divisió al costat |
| `Ctrl + Alt + Arrows` | Mou-te entre divisions |
| `Super + Ctrl + Shift + Arrows` | Redimensiona la divisió en 10 línies |
| `Super + Ctrl + Shift + Alt + Arrows` | Redimensiona la divisió en 100 línies |
| `Ctrl + Shift + T` | Pestanya nova  |
| `Ctrl + Shift + Arrows` | Mou-te entre pestanyes |
| `Alt + Numbers` | Ves a una pestanya concreta |
| `Shift + Pg Up/Down` | Desplaça't per l'historial |
| `Ctrl + Left mouse` | Obre l'enllaç al navegador |

## Gestor de fitxers

| Drecera              | Funció                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Ves a la ruta                     |
| `Space`               | Previsualitza el fitxer (les fletxes naveguen) |
| `Alt + Up`       | Puja a la carpeta pare        |

## Neovim (amb lazyvim)

### Navegació

| Drecera                   | Funció                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Mostra les opcions d'ordres            |
| `Space Space`              | Obre un fitxer mitjançant cerca difusa      |
| `Space E`                  | Activa o desactiva la barra lateral                  |
| `Space G G`                | Mostra els controls de git               |
| `Space S G`                | Cerca contingut de fitxers             |
| `Ctrl + W W`               | Salta entre la barra lateral i l'editor |
| `Ctrl + Left/right arrow`  | Canvia la mida de la barra lateral          |
| `Shift + H`                      | Ves a la pestanya de fitxer de l'esquerra             |
| `Shift + L`                      | Ves a la pestanya de fitxer de la dreta            |
| `Space B D`                | Tanca la pestanya de fitxer                  |

### Dins de la barra lateral

| Drecera                   | Funció                        |
| ------------------------ | ------------------------------- |
| `A`                        | Afegeix un fitxer nou al directori pare      |
| `Shift + A`                | Afegeix un subdirectori nou al directori pare    |
| `D`                        | Suprimeix el fitxer/directori destacat     |
| `M`                        | Mou el fitxer/directori destacat       |
| `R`                        | Reanomena el fitxer/directori destacat     |
| `?`                        | Mostra l'ajuda de totes les ordres      |

[Consulta totes les dreceres de teclat de Neovim configurades per LazyVim](https://www.lazyvim.org/keymaps).

## Emojis ràpids

Pots fer servir `Super + Ctrl + E` per mostrar un selector d'emojis complet que escriu la teva tria directament a l'aplicació on ets, o pots fer servir aquestes opcions d'accés ràpid. Prem `Shift + CapsLock`, deixa-la anar i després escriu les dues tecles següents.

| Drecera       | EM | Pista       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | somriure      |
| `Shift + CapsLock M C` | 😂 | plor        |
| `Shift + CapsLock M L` | 😍 | amor       |
| `Shift + CapsLock M V` | ✌️ | victòria    |
| `Shift + CapsLock M H` | ❤️ | cor      |
| `Shift + CapsLock M Y` | 👍 | sí        |
| `Shift + CapsLock M N` | 👎 | no         |
| `Shift + CapsLock M F` | 🖕 | fotre       |
| `Shift + CapsLock M W` | 🤞 | desig       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | petó       |
| `Shift + CapsLock M E` | 🙄 | ulls en blanc    |
| `Shift + CapsLock M I` | 😉 | picada d'ullet       |
| `Shift + CapsLock M P` | 🙏 | pregària |
| `Shift + CapsLock M D` | 🤤 | baveig      |
| `Shift + CapsLock M M` | 💰 | diners      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | brindis      |
| `Shift + CapsLock M O` |👌 | d'acord |
| `Shift + CapsLock M G` |👋 | salutació |
| `Shift + CapsLock M A` |💪 | braç |
| `Shift + CapsLock M B` |🤯 | explosió |

## Complecions ràpides

| Drecera       | Compleció       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (guió llarg)   |
| `Shift + CapsLock Space N` | El teu nom (tal com el vas introduir durant la configuració)  |
| `Shift + CapsLock Space E` | El teu correu electrònic (tal com el vas introduir durant la configuració)  |

Pots afegir-ne més de teves editant `~/.XCompose` i després executant `omarchy restart xcompose` al terminal perquè els canvis es recullin.
