# Dreceres de teclat

Aquesta és la referència de totes les dreceres de teclat que configura Omarchy. No cal que te les aprenguis de memòria: `Super + K` mostra totes les dreceres principals a la pantalla (`Super + Alt + K` per a les de Tmux i `Super + Ctrl + K` per a les de Herdr). Si tot just comences, llegeix primer [finestres i espais de treball](08-navigation.md).

Super és la tecla Windows en un teclat de PC i Command en un de Mac.

## Com s'organitzen les dreceres de teclat

Cada drecera se situa en un pla, definit pels seus modificadors, i cada pla té una sola funció. Això és el que evita que les dreceres es confonguin entre elles, i vol dir que normalment pots endevinar on és cada cosa.

| Pla | Què hi ha | Exemples |
| --- | --- | --- |
| `Super + key` | El sistema: finestres, espais de treball, disposicions i menús principals | `Super + Space` menú d'Omarchy, `Super + W` tanca la finestra, `Super + F` pantalla completa |
| `Super + Shift + key` | Aplicacions | `Super + Shift + B` navegador, `Super + Shift + E` correu electrònic, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panells i menús del sistema | `Super + Ctrl + A` àudio, `Super + Ctrl + N` xarxa, `Super + Ctrl + C` menú de captura |
| `Super + Ctrl + Alt + key` | Accions ràpides i avisos | `Super + Ctrl + Alt + T` mostra l'hora, `Super + Ctrl + Alt + B` bateria, `Super + Ctrl + Alt + C` captura de pantalla |

Afegir `Alt` a una drecera et dona una variant de la mateixa cosa, mai una cosa que no hi tingui res a veure:

- `Super + Shift + B` obre el navegador; `Super + Shift + Alt + B` obre una finestra privada
- `Super + Shift + E` obre el correu electrònic; `Super + Shift + Alt + E` en comença un de nou
- `Super + F` passa a pantalla completa; `Super + Alt + F` passa a amplada completa
- `Super + Ctrl + C` obre el menú de captura; `Super + Ctrl + Alt + C` se salta el menú i fa una captura de pantalla

Quan afegeixis una drecera:

1. Tria el pla segons què fa, i després tria la tecla.
2. No moguis una drecera existent per fer lloc. Troba una tecla lliure al pla adequat.
3. Fes servir `Alt` només per a una variant de la drecera sense `Alt`.

Unes quantes dreceres trenquen aquestes regles perquè són còmodes. `Shift` amb una fletxa o `Tab` mou o inverteix en lloc d'obrir una aplicació, i `Print`, les tecles multimèdia, `Alt + Tab` i `Ctrl + Alt + Del` funcionen com a tot arreu. Són excepcions, no patrons per copiar.

Si una drecera predeterminada no et va bé (per exemple, si vols `Super + Shift + S` per a les captures de pantalla com a Windows), torna-la a assignar a _Setup > Keyboard > Keybindings_ al menú d'Omarchy.

## Navegació

Consulta [finestres i espais de treball](08-navigation.md) per a una explicació pas a pas d'aquestes dreceres.

### Menús i ajuda

| Drecera | Funció |
| --- | --- |
| `Super + Space` | Menú d'Omarchy (aplicacions i tota la resta) |
| `Super + Alt + Space` | Graella d'aplicacions |
| `Super + D` | Comença o deixa de parlar amb Omi (digues "stop" per acabar) |
| `Super + Escape` | Menú del sistema (suspèn, reinicia, etc.) |
| `Super + Ctrl + L` | Bloqueja l'ordinador |
| `Super + K` | Mostra totes les dreceres |
| `Super + Alt + K` | Mostra les dreceres de tmux |
| `Super + Ctrl + K` | Mostra les dreceres de herdr |
| `Super + I` | Canvia la llengua d'entrada (amb més d'una disposició o mètode d'entrada) |
| `Super + Shift + I` | Torna a la llengua d'entrada anterior |

### Finestres i enfocament

| Drecera | Funció |
| --- | --- |
| `Super + W` o `Super + Q` | Tanca la finestra |
| `Ctrl + Alt + Del` | Tanca totes les finestres |
| `Super + M` | Minimitza la finestra al dock |
| `Super + T` | Alterna la finestra entre mosaic i flotant |
| `Super + J` | Alterna la posició de la finestra (horitzontal/vertical) |
| `Super + O` | Activa o desactiva que la finestra surti en mode sticky'n'floating |
| `Super + F` | Passa a pantalla completa |
| `Super + Alt + F` | Passa a amplada completa |
| `Super + Ctrl + F` | Passa a pantalla completa dins de la finestra |
| `Super + Arrow` | Mou l'enfocament a la finestra en la direcció de la fletxa, i passa al monitor d'aquell costat en arribar a la vora de la pantalla |
| `Super + Shift + Arrow` | Intercanvia la finestra amb una altra en la direcció de la fletxa, inclosa una del monitor d'aquell costat |
| `Super + Left Mouse` | Arrossega la finestra |
| `Super + Right Mouse` | Canvia la mida de la finestra |
| `Alt + Tab` | Avança entre les finestres de l'espai de treball actiu |
| `Alt + Shift + Tab` | Retrocedeix entre les finestres de l'espai de treball actiu |

### Disposicions

| Drecera | Funció |
| --- | --- |
| `Super + L` | Recorre les disposicions dwindle, flotant i de desplaçament |
| `Super + Alt + L` | Recorre les disposicions en ordre invers |

### Espais de treball

| Drecera | Funció |
| --- | --- |
| `Super + 1…9/0` | Salta a un espai de treball concret (0 és 10) al monitor enfocat |
| `Super + Tab` | Salta a l'espai de treball següent al monitor enfocat |
| `Super + Shift + Tab` | Salta a l'espai de treball anterior al monitor enfocat |
| `Super + Ctrl + Tab` | Salta a l'espai de treball anterior en el temps al monitor enfocat |
| `Super + Shift + 1…9/0` | Mou la finestra a un espai de treball al monitor enfocat |
| `Super + Shift + Alt + 1…9/0` | Mou la finestra a un espai de treball al monitor enfocat sense seguir-la |
| `Super + Scroll Wheel` | Recorre els espais de treball al monitor enfocat |
| `Super + S` | Activa o desactiva el scratchpad complet |
| `Super + Alt + S` | Mou la finestra al scratchpad complet |
| `Super + U` | Mostra o amaga l'espai de treball dels agents, on els agents treballen sense destorbar-te |
| `Super + the key above Tab` (grave on US layouts) | Activa o desactiva la consola Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Mou la finestra a la consola Quake |

En un panell tàctil, els lliscaments amb tres i quatre dits canvien d'espai de treball, mouen finestres i obren el menú i la consola Quake; consulta [teclat, ratolí i panell tàctil](35-keyboard-mouse-trackpad.md) per als gestos.

### Monitors i zoom

| Drecera | Funció |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Mou la finestra al monitor en aquella direcció |
| `Super + Shift + Alt + Arrows` | Mou l'espai de treball al monitor en aquella direcció |
| `Ctrl + Alt + Tab`| Avança l'enfocament entre monitors |
| `Ctrl + Alt + Shift + Tab`| Retrocedeix l'enfocament entre monitors |
| `Super + /` | Avança entre les opcions d'escala del monitor |
| `Super + Alt + /` | Retrocedeix entre les opcions d'escala del monitor |
| `Super + Ctrl + Z` | Apropa la pantalla (repeteix per apropar més) |
| `Super + Ctrl + Alt + Z` | Allunya la pantalla del tot |

### Canvi de mida de les finestres

| Drecera | Funció |
| --- | --- |
| `Super + Minus` | Expandeix la finestra cap a l'esquerra |
| `Super + Equal` | Encongeix la finestra cap a l'esquerra |
| `Super + Shift + Minus` | Encongeix la finestra cap amunt |
| `Super + Shift + Equal` | Expandeix la finestra cap avall |
| `Super + Alt + Minus/Equal` | El mateix canvi de mida en passos més petits |
| `Super + Ctrl + Minus/Equal` | El mateix canvi de mida en passos més grans |
| `Super + Alt + Home` | Desa l'amplada de la finestra |
| `Super + Home` | Restaura l'amplada de finestra desada |

El canvi de mida fa servir les dues tecles a la dreta del 0, sigui el que sigui el que el teu teclat hi tingui imprès: `-` i `=` als teclats dels EUA, `+` i `´` als danesos i suecs, `+` i `\` als noruecs, `ß` i `´` als alemanys, `'` i `¡` als espanyols, i `-` i `^` als japonesos (JIS). `Super + K` les mostra tal com les imprimeix el teu teclat. Amb JIS, `Super + ^` és `Super + Equal`, mentre que `Super + Shift + -` (que escriu `=`) és `Super + Shift + Minus`. L'escala del monitor i el gestor de contrasenyes fan servir `/`; en les disposicions que només escriuen `/` amb Shift, com la majoria de les europees, fan servir en canvi la tecla a l'esquerra del Shift dret (`-` en danès i alemany).

### Grups de finestres

| Drecera | Funció |
| --- | --- |
| `Super + G` | Activa o desactiva l'agrupació de finestres |
| `Super + Alt + G` | Treu la finestra de l'agrupació |
| `Super + Alt + Tab` | Recorre les finestres de l'agrupació |
| `Super + Alt + Shift + Tab` | Recorre enrere les finestres de l'agrupació |
| `Super + Alt + Scroll Wheel` | Recorre les finestres de l'agrupació |
| `Super + Alt + 1/2/3/4/5` | Salta a una finestra concreta de l'agrupació |
| `Super + Alt + Arrow` | Mou la finestra dins de l'agrupació en la direcció de la fletxa, inclosa una del monitor d'aquell costat |
| `Super + Ctrl + Left/Right` | Es mou entre les finestres dins d'un grup en mosaic |

## Controls del sistema

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panell d'àudio    |
| `Super + Ctrl + B`           | Panell de Bluetooth    |
| `Super + Ctrl + N`           | Panell de Wi-Fi/xarxa    |
| `Super + Ctrl + D`           | Panell de pantalla    |
| `Super + Ctrl + P`           | Panell d'energia    |
| `Super + Ctrl + X`           | Panell d'agents    |
| `Super + Ctrl + Alt + D`           | Panell de calendari    |
| `Super + Ctrl + Alt + E`           | Panell de rellotge mundial    |
| `Super + Ctrl + 1-9`           | Activa o desactiva el panell de la barra segons la posició    |
| `Super + Ctrl + S` | Menú per compartir (mitjançant LocalSend) |
| `Super + Ctrl + C` | Menú de captura (captura de pantalla, gravació, selector de color) |
| `Super + Ctrl + O` | Menú de commutació |
| `Super + Ctrl + H` | Menú de maquinari |
| `Super + Ctrl + E` | Selector d'emojis |
| `Super + Ctrl + .` | Transcodifica contingut multimèdia |
| `Super + Shift + Ctrl + A` | Inicia el teu agent predeterminat |
| `Power` key | Menú del sistema |
| `Super + Shift + Copilot` key | Menú d'Omarchy |

## Ajustos

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Brillantor de pantalla màxima |
| `Shift + Brightness Down` | Brillantor de pantalla mínima |
| `Alt + Brightness Up/Down` | Canvis precisos de brillantor de l'1% |
| `Alt + Volume Up/Down` | Canvis precisos de volum de l'1% |
| `Keyboard Brightness Up/Down` | Retroil·luminació del teclat més forta/més tènue |
| `Keyboard Backlight` | Recorre els nivells de retroil·luminació del teclat |
| `Ctrl + Brightness Up/Down` | Retroil·luminació del teclat més forta/més tènue, en teclats sense tecles pròpies |
| `Mic Mute` | Silencia el micròfon |
| `Shift + Mute` | Canvia la sortida d'àudio |
| `Touchpad Toggle` | Encén o apaga el panell tàctil |
| `Display` key | Recorre la disposició de l'espai de treball |
| `Alt + Play` | Pista següent |
| `Alt + Shift + Play` | Pista anterior |

## Obertura d'aplicacions

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (gestor d'agents) |
| `Super + Shift + Return` o `Super + Shift + B`  | Navegador    |
| `Super + Shift + Alt + B`           | Navegador (privat/d'incògnit)    |
| `Super + Shift + F`           | Gestor de fitxers    |
| `Super + Shift + Alt + F`           | Gestor de fitxers al cwd del terminal    |
| `Super + Shift + M`           | Música (Spotify)    |
| `Super + Shift + Alt + M`           | Música (cliamp)    |
| `Super + Shift + /`           | Gestor de contrasenyes (1password)    |
| `Super + Shift + Q` o `Calculator` key  | Calculadora (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, un cop instal·lat)    |
| `Super + Shift + T`           | Activitat (btop)    |
| `Super + Shift + N`           | Editor (Plain, o el teu predeterminat triat)  |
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

A l'edició de la Xina, les dreceres per als serveis que no funcionen a la Xina continental apunten als seus equivalents locals: `Super + Shift + A` obre DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap i `Super + Shift + X` Weibo. Les dreceres de Spotify, Signal, HEY, WhatsApp, Google Messages i Google Photos queden sense assignar en aquella edició.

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
| `Alt + Print Screen`            | Gravació de pantalla                     |
| `Super + Shift + Ctrl + Alt + C` | Gravació de pantalla sense àudio, saltant-se el menú (torna-la a prémer per aturar-la) |
| `Super + Print Screen` | Selector de color |
| `Super + Ctrl + Print Screen` | Extracció de text al porta-retalls |
| `Super + Alt + [` | Fes més petita la superposició de la càmera web mentre graves |
| `Super + Alt + ]` | Fes més gran la superposició de la càmera web mentre graves |
| `Alt + Shift + L` | Copia l'URL actual des d'una aplicació web o del navegador |
| `Alt + Shift + D` | Descarrega el vídeo de la pàgina actual a `~/Videos` |
| `Alt + Space` | Comença/atura el dictat (requereix _Setup > Dictation > Engine_) |
| `Right Alt` | Mantén premut per dictar (requereix _Setup > Dictation > Engine_) |

Amb les gravacions de pantalla, la drecera primer et pregunta quin àudio vols i després comença a gravar. Torna-la a prémer per aturar-la. Consulta [captures de pantalla i gravació](14-screenshots-recording.md) per als detalls.

Totes les opcions de captura també són accessibles a _Trigger > Capture_ al menú d'Omarchy (`Super + Space`).

## Notificacions

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + ,` | Actua sobre l'última notificació: l'obre o prem el seu únic botó, tria entre les seves opcions o la descarta quan no en té cap  |
| `Super + Shift + ,` | Descarta totes les notificacions |
| `Super + Ctrl + ,` | Controla les notificacions amb el teclat  |
| `Super + Alt + ,` | Descarta l'última notificació  |
| `Super + Shift + Alt + ,` | Obre l'historial de notificacions  |
| `Super + Ctrl + Alt + ,` | Activa o desactiva el silenciament de notificacions  |

## Estil

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Tria un tema nou (també `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Tria el fons del tema (també `Super + Ctrl + Space`) |
| `Super + Backspace` | Activa o desactiva la transparència d'una finestra |
| `Super + Ctrl + Backspace` | Activa o desactiva la proporció quadrada d'una sola finestra |

Afegeix les teves pròpies imatges de fons amb _Appearance > Background > Install_ al menú d'Omarchy.

Totes les opcions d'estil també són accessibles a _Appearance_ al menú d'Omarchy (`Super + Space`).

## Commutacions

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Activa o desactiva el bloqueig en inactivitat |
| `Super + Ctrl + Delete` | Encén/apaga la pantalla del portàtil |
| `Super + Ctrl + Alt + Delete` | Activa o desactiva la duplicació de la pantalla del portàtil |
| `Super + Shift + Space` | Activa o desactiva la barra superior  |
| `Shift + Play` | Passa a la font multimèdia següent |
| `Super + Shift + Backspace` | Activa o desactiva els espais entre finestres |
| `Super + Ctrl + Alt + F` | Activa o desactiva l'escriptori a pantalla completa (barra superior + espais entre finestres) |

## Recordatoris

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Defineix un recordatori  |
| `Super + Ctrl + Alt + R` | Mostra tots els recordatoris  |
| `Super + Ctrl + Shift + R` | Esborra tots els recordatoris  |

## Avisos

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Mostra l'hora com a notificació  |
| `Super + Ctrl + Alt + B` | Mostra la bateria com a notificació  |
| `Super + Ctrl + Alt + W` | Activa o desactiva el temps com a notificació  |

## Tmux

La majoria de dreceres de Tmux comencen amb la tecla de prefix: prem-la, deixa-la anar i després prem la tecla següent. El prefix és `Ctrl + Space` (`Ctrl + B` també funciona). Pots canviar aquestes dreceres a `~/.config/tmux/tmux.conf`. Consulta [terminal](25-terminal.md#tmux) per saber què és Tmux.

### Panells

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Prefix + v` | Divideix el panell al costat (vertical) |
| `Prefix + h` | Divideix el panell a sota (horitzontal) |
| `Prefix + x` | Mata el panell |
| `Prefix + z` | Activa o desactiva el zoom del panell (pantalla completa) |
| `Alt + Return` | Divideix el panell a sota (sense prefix) |
| `Alt + Shift + Return` | Divideix el panell al costat (sense prefix) |
| `Alt + Escape` | Mata el panell (sense prefix) |
| `Ctrl + Alt + Arrows` | Es mou entre panells |
| `Ctrl + Alt + Shift + Arrows` | Canvia la mida dels panells |

### Finestres

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Prefix + c` | Finestra nova |
| `Prefix + k` | Mata la finestra |
| `Prefix + r` | Reanomena la finestra |
| `Alt + 1-9` | Ves a una finestra concreta |
| `Alt + Arrow Left/Right` | Es mou entre finestres |
| `Alt + Shift + Arrow Left/Right` | Mou la finestra a l'esquerra/dreta |

### Sessions

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Prefix + C` | Sessió nova |
| `Prefix + K` | Mata la sessió |
| `Prefix + R` | Reanomena la sessió |
| `Prefix + N` | Sessió següent |
| `Prefix + P` | Sessió anterior |
| `Alt + Arrow Up/Down` | Es mou entre sessions |
| `Prefix + s` | Llista les sessions |
| `Prefix + d` | Desconnecta de la sessió |

### Mode de còpia (estil vi)

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Prefix + [` | Entra en mode de còpia |
| `v` | Comença la selecció (en mode de còpia) |
| `y` | Copia la selecció (en mode de còpia) |

### General

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Prefix + q` | Torna a carregar la configuració |
| `Prefix + ?` | Mostra les dreceres de Tmux |
| `Prefix + :` | Indicador d'ordres |

### Funcions de disposició de Tmux

Aquestes funcions s'han d'executar dins d'una sessió de Tmux. Consulta [funcions de disposició de Tmux](25-terminal.md#tmux-layout-functions) per veure com és cadascuna.

| Ordre | Funció |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Crea una disposició de desenvolupament amb editor, IA i terminal |
| `tdlm <ai> [<second_ai>]` | Crea una disposició de desenvolupament per subdirectori |
| `tds` | Crea un quadrat de desenvolupament amb editor, observador de diferències, terminal i opencode |
| `tsl <count> <command>` | Crea una disposició d'eixam amb diversos panells |

## Terminal Ghostty

Ghostty és un dels [terminals](25-terminal.md) que pots instal·lar mitjançant _Install > Terminal_ al menú d'Omarchy.

| Drecera                  | Funció              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nova divisió a sota |
| `Ctrl + Shift + O` | Nova divisió al costat |
| `Ctrl + Alt + Arrows` | Es mou entre divisions |
| `Super + Ctrl + Shift + Arrows` | Canvia la mida de la divisió en 10 línies |
| `Super + Ctrl + Shift + Alt + Arrows` | Canvia la mida de la divisió en 100 línies |
| `Ctrl + Shift + T` | Pestanya nova  |
| `Ctrl + Shift + Arrows` | Es mou entre pestanyes |
| `Alt + Numbers` | Ves a una pestanya concreta |
| `Shift + Pg Up/Down` | Desplaça l'historial |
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
| `Space S G`                | Cerca el contingut del fitxer             |
| `Ctrl + W W`               | Salta entre la barra lateral i l'editor |
| `Ctrl + Left/right arrow`  | Canvia la mida de la barra lateral          |
| `Shift + H`                      | Ves a la pestanya de fitxer de l'esquerra             |
| `Shift + L`                      | Ves a la pestanya de fitxer de la dreta            |
| `Space B D`                | Tanca la pestanya de fitxer                  |

### Mentre ets a la barra lateral

| Drecera                   | Funció                        |
| ------------------------ | ------------------------------- |
| `A`                        | Afegeix un fitxer nou al directori pare      |
| `Shift + A`                | Afegeix un subdirectori nou al directori pare    |
| `D`                        | Suprimeix el fitxer/directori destacat     |
| `M`                        | Mou el fitxer/directori destacat       |
| `R`                        | Reanomena el fitxer/directori destacat     |
| `?`                        | Mostra l'ajuda per a totes les ordres      |

[Consulta totes les dreceres de Neovim configurades per LazyVim](https://www.lazyvim.org/keymaps).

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
| `Shift + CapsLock M P` | 🙏 | resar |
| `Shift + CapsLock M D` | 🤤 | bavejar      |
| `Shift + CapsLock M M` | 💰 | diners      |
| `Shift + CapsLock M X` | 🎉 | celebració |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | brindis      |
| `Shift + CapsLock M O` |👌 | d'acord |
| `Shift + CapsLock M G` |👋 | salutació |
| `Shift + CapsLock M A` |💪 | braç |
| `Shift + CapsLock M B` |🤯 | cap que explota |

## Completaments ràpids

| Drecera       | Completament       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (guió llarg)   |
| `Shift + CapsLock Space N` | El teu nom (tal com es va introduir durant la configuració)  |
| `Shift + CapsLock Space E` | El teu correu electrònic (tal com es va introduir durant la configuració)  |

Pots afegir-ne més de teus editant `~/.XCompose` i després executant `omarchy restart xcompose` al terminal perquè els canvis es recullin.
