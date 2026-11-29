# Dreceres de teclat

Pots veure totes les dreceres de teclat principals amb `Super + K` (les dreceres de Tmux amb `Super + Alt + K` i les dreceres de Herdr amb `Super + Ctrl + K`).

## Com s'organitzen les dreceres de teclat

Cada drecera de teclat se situa en un pla, definit pels seus modificadors, i cada pla té una sola funció. Això és el que evita que les dreceres es confonguin entre si, i vol dir que normalment pots endevinar on es troba cada cosa.

| Pla | Què hi ha | Exemples |
| --- | --- | --- |
| `Super + key` | El sistema: finestres, espais de treball, disposicions i menús principals | `Super + Space` menú d'Omarchy, `Super + W` tanca la finestra, `Super + F` pantalla completa |
| `Super + Shift + key` | Aplicacions | `Super + Shift + B` navegador, `Super + Shift + E` correu electrònic, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panells i menús del sistema | `Super + Ctrl + A` àudio, `Super + Ctrl + N` xarxa, `Super + Ctrl + C` menú de captura |
| `Super + Ctrl + Alt + key` | Accions ràpides i avisos | `Super + Ctrl + Alt + T` mostra l'hora, `Super + Ctrl + Alt + B` bateria, `Super + Ctrl + Alt + C` captura de pantalla |

Afegir `Alt` a una drecera et dona una variant de la mateixa cosa, mai una cosa sense relació:

- `Super + Shift + B` obre el navegador; `Super + Shift + Alt + B` obre una finestra privada
- `Super + Shift + E` obre el correu electrònic; `Super + Shift + Alt + E` en comença un de nou
- `Super + F` passa a pantalla completa; `Super + Alt + F` passa a amplada completa
- `Super + Ctrl + C` obre el menú de captura; `Super + Ctrl + Alt + C` se salta el menú i fa una captura de pantalla

Quan afegeixis una drecera:

1. Tria el pla segons el que fa, i després tria la tecla.
2. No moguis una drecera existent per fer lloc. Troba una tecla lliure al pla correcte.
3. Fes servir `Alt` només per a una variant de la drecera sense `Alt`.

Unes quantes dreceres trenquen aquestes regles perquè són còmodes. `Shift` amb una fletxa o `Tab` mou o inverteix en lloc d'obrir una aplicació, i `Print`, les tecles multimèdia, `Alt + Tab` i `Ctrl + Alt + Del` funcionen com a tot arreu. Són excepcions, no patrons per copiar.

Si una opció per defecte no et va bé (per exemple, vols `Super + Shift + S` per a les captures de pantalla com a Windows), reassigna-la a `~/.config/hypr/bindings.lua`.

## Navegació

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Space`           | Menú d'Omarchy (aplicacions i tota la resta)    |
| `Super + Alt + Space` | Graella d'aplicacions |
| `Super + Escape` | Menú del sistema (suspèn, reinicia, etc.)  |
| `Super + Ctrl + L` | Bloqueja l'ordinador |
| `Super + W` o `Super + Q` | Tanca la finestra             |
| `Ctrl + Alt + Del` | Tanca totes les finestres |
| `Super + K` | Mostra totes les dreceres de teclat |
| `Super + Alt + K` | Mostra les dreceres de tmux |
| `Super + Ctrl + K` | Mostra les dreceres de herdr |
| `Super + M` | Minimitza la finestra al dock |
| `Super + T`               | Alterna la finestra entre mosaic i flotant             |
| `Super + J` | Alterna la posició de la finestra (horitzontal/vertical) |
| `Super + O`               | Activa o desactiva que la finestra quedi fixa i flotant |
| `Super + L`               | Recorre les disposicions dwindle, flotant i de desplaçament |
| `Super + Alt + L`         | Recorre les disposicions en ordre invers |
| `Super + P`               | Alterna l'estil de finestra pseudo (natural o estirat) |
| `Super + F`                 | Passa a pantalla completa              |
| `Super + Alt + F`                 | Passa a amplada completa              |
| `Super + Ctrl + F`                 | Passa a pantalla completa dins de la finestra              |
| `Super + 1…9/0`         | Salta a l'espai de treball concret (0 és 10) al monitor enfocat |
| `Super + Tab` | Salta a l'espai de treball següent al monitor enfocat |
| `Super + Shift + Tab` | Salta a l'espai de treball anterior al monitor enfocat |
| `Super + Ctrl + Tab` | Salta a l'espai de treball on eres abans al monitor enfocat |
| `Super + Shift + 1…9/0` | Mou la finestra a l'espai de treball al monitor enfocat |
| `Super + Shift + Alt + 1…9/0` | Mou la finestra a l'espai de treball al monitor enfocat sense seguir-la |
| `Super + S` | Activa o desactiva el scratchpad complet |
| `Super + Alt + S` | Mou la finestra al scratchpad complet |
| `Super + the key above Tab` (accent greu en les disposicions dels EUA) | Alterna la consola Quake |
| `Super + Shift + the key above Tab` (accent greu en les disposicions dels EUA) | Mou la finestra a la consola Quake |
| `Super + Shift + Ctrl + Arrows` | Mou la finestra al monitor en aquella direcció |
| `Super + Shift + Alt + Arrows` | Mou l'espai de treball al monitor en aquella direcció |
| `Super + Arrow`  | Mou el focus a la finestra en la direcció de la fletxa, i passa al monitor d'aquell costat en arribar a la vora de la pantalla |
| `Super + Shift + Arrow`  | Intercanvia la finestra amb una altra en la direcció de la fletxa, inclosa una del monitor d'aquell costat |
| `Super + Minus` | Eixampla la finestra cap a l'esquerra |
| `Super + Equal` | Encongeix la finestra cap a l'esquerra |
| `Super + Shift + Minus` | Encongeix la finestra cap amunt |
| `Super + Shift + Equal` | Eixampla la finestra cap avall |
| `Super + Alt + Minus/Equal` | El mateix redimensionament en passos més petits |
| `Super + Ctrl + Minus/Equal` | El mateix redimensionament en passos més grans |
| `Super + Alt + Home` | Desa l'amplada de la finestra |
| `Super + Home` | Restaura l'amplada de finestra desada |
| `Super + Left Mouse` | Arrossega la finestra |
| `Super + Right Mouse` | Redimensiona la finestra |
| `Super + Scroll Wheel` | Recorre els espais de treball al monitor enfocat |
| `Super + G`               | Activa o desactiva l'agrupació de finestres      |
| `Super + Alt + G`               | Treu la finestra de l'agrupació      |
| `Super + Alt + Tab`               | Recorre les finestres de l'agrupació      |
| `Super + Alt + Shift + Tab`               | Recorre les finestres de l'agrupació cap enrere      |
| `Super + Alt + Scroll Wheel` | Recorre les finestres de l'agrupació |
| `Super + Alt + 1/2/3/4/5`               | Salta a una finestra concreta de l'agrupació      |
| `Super + Alt + Arrow`  | Mou la finestra dins de l'agrupació en la direcció de la fletxa, inclosa una del monitor d'aquell costat |
| `Super + Ctrl + Left/Right`  | Mou-te entre les finestres dins d'un grup en mosaic |
| `Super + Ctrl + Z` | Amplia la pantalla (repeteix per ampliar més) |
| `Super + Ctrl + Alt + Z` | Redueix la pantalla del tot |
| `Super + /` | Avança per les opcions d'escala del monitor |
| `Super + Alt + /` | Retrocedeix per les opcions d'escala del monitor |
| `Alt + Tab` | Recorre cap endavant les finestres de l'espai de treball actiu |
| `Alt + Shift + Tab` | Recorre cap enrere les finestres de l'espai de treball actiu |
| `Ctrl + Alt + Tab`| Recorre el focus cap endavant pels monitors |
| `Ctrl + Alt + Shift + Tab`| Recorre el focus cap enrere pels monitors |
| `Super + I` | Canvia la llengua d'entrada (amb més d'una disposició o mètode d'entrada) |
| `Super + Shift + I` | Torna a la llengua d'entrada anterior |

En un touchpad, els lliscaments amb tres i quatre dits canvien d'espai de treball, mouen finestres i obren el menú i la consola Quake; consulta [teclat, ratolí i trackpad](34-keyboard-mouse-trackpad.md) per als gestos.

El redimensionament fa servir les dues tecles a la dreta del 0, sigui el que sigui el que el teu teclat hi tingui imprès: `-` i `=` als teclats dels EUA, `+` i `´` en danès i suec, `+` i `\` en noruec, `ß` i `´` en alemany, `'` i `¡` en espanyol, i `-` i `^` en japonès (JIS). `Super + K` les mostra tal com les imprimeix el teu teclat. En JIS, `Super + ^` és `Super + Equal`, mentre que `Super + Shift + -` (que escriu `=`) és `Super + Shift + Minus`. L'escala del monitor i el gestor de contrasenyes fan servir `/`; en les disposicions que només escriuen `/` amb Shift, com la majoria de les europees, fan servir la tecla a l'esquerra de Shift dret (`-` en danès i alemany).

## Controls del sistema

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panell d'àudio    |
| `Super + Ctrl + B`           | Panell de Bluetooth    |
| `Super + Ctrl + N`           | Panell de Wifi/xarxa    |
| `Super + Ctrl + D`           | Panell de pantalla    |
| `Super + Ctrl + P`           | Panell d'energia    |
| `Super + Ctrl + X`           | Panell d'agents    |
| `Super + Ctrl + Alt + D`           | Panell del calendari    |
| `Super + Ctrl + Alt + E`           | Panell del rellotge mundial    |
| `Super + Ctrl + 1-9`           | Alterna el panell de la barra segons la posició    |
| `Super + Ctrl + S` | Menú de compartir (via LocalSend) |
| `Super + Ctrl + C` | Controls de captura (captura de pantalla/-gravació/selector) |
| `Super + Ctrl + O` | Alterna el menú |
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
| `Alt + Brightness Up/Down` | Canvis precisos de brillantor de l'1% |
| `Alt + Volume Up/Down` | Canvis precisos de volum de l'1% |
| `Keyboard Brightness Up/Down` | Retroil·luminació del teclat més/menys brillant |
| `Keyboard Backlight` | Recorre els nivells de retroil·luminació del teclat |
| `Ctrl + Brightness Up/Down` | Retroil·luminació del teclat més/menys brillant, en teclats sense tecles pròpies |
| `Mic Mute` | Silencia el micròfon |
| `Shift + Mute` | Canvia la sortida d'àudio |
| `Touchpad Toggle` | Activa o desactiva el touchpad |
| `Display` key | Recorre la disposició de l'espai de treball |
| `Alt + Play` | Pista següent |
| `Alt + Shift + Play` | Pista anterior |

## Obrir aplicacions

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal de Tmux |
| `Super + Ctrl + Return` | Herdr (gestor d'agents) |
| `Super + Shift + Return` o `Super + Shift + B`  | Navegador    |
| `Super + Shift + Alt + B`           | Navegador (privat/incògnit)    |
| `Super + Shift + F`           | Gestor de fitxers    |
| `Super + Shift + Alt + F`           | Gestor de fitxers al cwd del terminal    |
| `Super + Shift + M`           | Música (Spotify)    |
| `Super + Shift + Alt + M`           | Música (cliamp)    |
| `Super + Shift + /`           | Gestor de contrasenyes (1password)    |
| `Super + Shift + Q` o `Calculator` key  | Calculadora (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, un cop instal·lat)    |
| `Super + Shift + T`           | Activitat (btop)    |
| `Super + Shift + N`           | Editor (Plain, o el que hagis triat per defecte)  |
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

Canvia/afegeix dreceres a `~/.config/hypr/bindings.lua`.

## Portapapers universal

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + A`           | Selecciona-ho tot a les aplicacions que admeten `Ctrl + A`    |
| `Super + C`           | Copia    |
| `Super + X`           | Retalla (no al terminal)    |
| `Super + V`           | Enganxa    |
| `Super + Ctrl + V`           | Gestor del portapapers    |

Normalment a Linux, necessites `Ctrl + Shift + C/V` per copiar i enganxar al terminal i `Ctrl + C/V` per fer-ho a tot arreu. Aquestes dreceres de portapapers unificades d'Omarchy funcionen a tot arreu.

## Captura

| Drecera              | Funció                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Captura de pantalla                      |
| `Super + Ctrl + Alt + C`            | Captura de pantalla (la mateixa captura, per a teclats sense tecla Print Screen) |
| `Super + Ctrl + C` | Menú de captura |
| `Alt + Print Screen`            | Gravació de pantalla                     |
| `Super + Shift + Ctrl + Alt + C` | Gravació de pantalla sense àudio, sense passar pel menú (torna-la a prémer per aturar-la) |
| `Super + Print Screen` | Selector de color |
| `Super + Ctrl + Print Screen` | Extracció de text al portapapers |
| `Super + Alt + [` | Fes més petita la superposició de la webcam mentre graves |
| `Super + Alt + ]` | Fes més gran la superposició de la webcam mentre graves |
| `Alt + Shift + L` | Copia l'URL actual de la webapp o del navegador |
| `Alt + Shift + D` | Descarrega el vídeo de la pàgina actual a `~/Videos` |
| `Alt + Space` | Inicia/atura el dictat (requereix _Setup > Defaults > Dictation_) |
| `Right Alt` | Mantén-la premuda per dictar (requereix _Setup > Defaults > Dictation_) |

Amb les gravacions de pantalla, la drecera primer pregunta quin àudio vols, i després comença a gravar. Torna-la a prémer per aturar-la. Consulta [captures de pantalla i gravació](12-screenshots-recording.md) per als detalls.

Totes les opcions de captura també són accessibles a _Trigger > Capture_ al menú d'Omarchy (`Super + Space`).

## Notificacions

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + ,` | Actua sobre la notificació més recent: obre-la o prem el seu únic botó, tria entre les seves opcions, o descarta-la quan no en tingui cap  |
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

Les imatges de fons addicionals són a `~/.config/omarchy/backgrounds/<theme name>`. També disponibles via _Install > Style > Background_ al menú d'Omarchy.

Totes les opcions d'estil també són accessibles a _Appearance_ al menú d'Omarchy (`Super + Space`).

## Commutadors

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Activa o desactiva el bloqueig en inactivitat |
| `Super + Ctrl + Delete` | Activa o desactiva la pantalla del portàtil |
| `Super + Ctrl + Alt + Delete` | Activa o desactiva la duplicació de la pantalla del portàtil |
| `Super + Shift + Space` | Mostra o amaga la barra superior  |
| `Shift + Mute` | Canvia a la sortida d'àudio següent |
| `Shift + Play` | Canvia a la font multimèdia següent |
| `Super + Shift + Backspace` | Activa o desactiva els espais entre finestres |
| `Super + Ctrl + Alt + F` | Activa o desactiva l'escriptori a pantalla completa (barra superior + espais entre finestres) |

## Recordatoris

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Posa un recordatori  |
| `Super + Ctrl + Alt + R` | Mostra tots els recordatoris  |
| `Super + Ctrl + Shift + R` | Esborra tots els recordatoris  |

## Avisos

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Mostra l'hora com a notificació  |
| `Super + Ctrl + Alt + B` | Mostra la bateria com a notificació  |
| `Super + Ctrl + Alt + W` | Mostra o amaga el temps com a notificació  |

## Tmux

La tecla de prefix és `Ctrl + Space` (`Ctrl + B` també funciona). Pots canviar aquestes dreceres a `~/.config/tmux/tmux.conf`.

### Subfinestres

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Prefix + v` | Divideix la subfinestra al costat (vertical) |
| `Prefix + h` | Divideix la subfinestra a sota (horitzontal) |
| `Prefix + x` | Mata la subfinestra |
| `Prefix + z` | Activa o desactiva el zoom de la subfinestra (pantalla completa) |
| `Alt + Enter` | Divideix la subfinestra a sota (sense prefix) |
| `Alt + Shift + Enter` | Divideix la subfinestra al costat (sense prefix) |
| `Alt + Escape` | Mata la subfinestra (sense prefix) |
| `Ctrl + Alt + Arrows` | Mou-te entre subfinestres |
| `Ctrl + Alt + Shift + Arrows` | Redimensiona les subfinestres |

### Finestres

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Prefix + c` | Finestra nova |
| `Prefix + k` | Mata la finestra |
| `Prefix + r` | Reanomena la finestra |
| `Alt + 1-9` | Vés a una finestra concreta |
| `Alt + Arrow Left/Right` | Mou-te entre finestres |
| `Alt + Shift + Arrow Left/Right` | Mou la finestra a l'esquerra/dreta |

### Sessions

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Prefix + C` | Sessió nova |
| `Prefix + K` | Mata la sessió |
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
| `Prefix + ?` | Mostra les dreceres de Tmux |
| `Prefix + :` | Indicador d'ordres |

### Funcions de disposició de Tmux

Aquestes funcions s'han d'executar dins d'una sessió de Tmux.

| Ordre | Funció |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Crea una disposició de desenvolupament amb editor, IA i terminal |
| `tdlm <ai> [<second_ai>]` | Crea una disposició de desenvolupament per subdirectori |
| `tsl <count> <command>` | Crea una disposició en eixam amb diverses subfinestres |

## Terminal Ghostty

El terminal Ghostty s'instal·la amb _Install > Terminal_ via el menú d'Omarchy.

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nova divisió a sota |
| `Ctrl + Shift + O` | Nova divisió al costat |
| `Ctrl + Alt + Arrows` | Mou-te entre divisions |
| `Super + Ctrl + Shift + Arrows` | Redimensiona la divisió en 10 línies |
| `Super + Ctrl + Shift + Alt + Arrows` | Redimensiona la divisió en 100 línies |
| `Ctrl + Shift + T` | Pestanya nova  |
| `Ctrl + Shift + Arrows` | Mou-te entre pestanyes |
| `Alt + Numbers` | Vés a una pestanya concreta |
| `Shift + Pg Up/Down` | Desplaça't per l'historial |
| `Ctrl + Left mouse` | Obre l'enllaç al navegador |

## Gestor de fitxers

| Drecera              | Funció                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Vés a la ruta                     |
| `Space`               | Previsualitza el fitxer (les fletxes naveguen) |
| `Alt + Up`       | Puja a la carpeta pare        |

## Neovim (amb lazyvim)

### Navegació

| Drecera                   | Funció                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Mostra les opcions d'ordres            |
| `Space Space`              | Obre un fitxer amb cerca difusa      |
| `Space E`                  | Mostra o amaga la barra lateral                  |
| `Space G G`                | Mostra els controls de git               |
| `Space S G`                | Cerca contingut de fitxers             |
| `Ctrl + W W`               | Salta entre la barra lateral i l'editor |
| `Ctrl + Left/right arrow`  | Canvia la mida de la barra lateral          |
| `Shift + H`                      | Vés a la pestanya de fitxer de l'esquerra             |
| `Shift + L`                      | Vés a la pestanya de fitxer de la dreta            |
| `Space B D`                | Tanca la pestanya de fitxer                  |

### A la barra lateral

| Drecera                   | Funció                        |
| ------------------------ | ------------------------------- |
| `A`                        | Afegeix un fitxer nou al directori pare      |
| `Shift + A`                | Afegeix un subdirectori nou al directori pare    |
| `D`                        | Suprimeix el fitxer/directori destacat     |
| `M`                        | Mou el fitxer/directori destacat       |
| `R`                        | Reanomena el fitxer/directori destacat     |
| `?`                        | Mostra l'ajuda de totes les ordres      |

[Consulta totes les dreceres de Neovim configurades per LazyVim](https://www.lazyvim.org/keymaps).

## Emojis ràpids

Pots fer servir `Super + Ctrl + E` per mostrar un selector d'emojis complet que posarà la selecció al portapapers, o pots fer servir aquestes opcions d'accés ràpid.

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
| `Shift + CapsLock M P` | 🙏 | resar |
| `Shift + CapsLock M D` | 🤤 | bavejar      |
| `Shift + CapsLock M M` | 💰 | diners      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | brindis      |
| `Shift + CapsLock M O` |👌 | d'acord |
| `Shift + CapsLock M G` |👋 | salutació |
| `Shift + CapsLock M A` |💪 | braç |
| `Shift + CapsLock M B` |🤯 | explosió mental |

## Completacions ràpides

| Drecera       | Completació       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (guió llarg)   |
| `Shift + CapsLock Space N` | El teu nom (tal com el vas introduir a la configuració)  |
| `Shift + CapsLock Space E` | El teu correu electrònic (tal com el vas introduir a la configuració)  |

Pots afegir-ne més de teves editant `~/.XCompose`, i després executant `omarchy restart xcompose` al terminal perquè els canvis s'apliquin.
