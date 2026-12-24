# Cum să-ți faci propria temă

O temă este un folder în `~/.config/omarchy/themes`. Inima ei este un singur fișier de culori, `colors.toml`, pe care Omarchy îl transformă în configuri potrivite pentru fiecare aplicație pe care o tematizează. Atâta timp cât tema ta se află în acel folder, ea este inclusă în meniul de selectare a temelor.

Există trei modalități de a crea una:

- **Cu un agent.** Alege _Make something cool > Theme_ în panoul de agenți, deschide Theme Studio din lansatorul de aplicații sau rulează `omarchy studio theme` și descrie un aspect, o stare de spirit sau un loc. Theme Studio desenează tema ca un desktop în timp ce agentul tău lucrează la ea. Dă clic pe desktop ca să vezi imaginea de fundal fără ferestre, schimbă singur orice culoare sau imagine de fundal și apasă _Apply theme_ când îți place.
- **Manual.** Copiază una dintre temele existente ca bază (caută în `/usr/share/omarchy/themes`), apoi ajusteaz-o după pofta inimii.
- **Cu Aether.** Aplicația Aether inclusă îți permite să creezi o temă nouă folosind o interfață grafică plăcută ca să te joci cu culorile și să cauți fundaluri. Pornește-o din grila de aplicații cu `Super + Alt + Space`.

### Ce tematizează colors.toml

Fișierul principal pe care trebuie să-l ajustezi este `colors.toml`. Acesta definește setul de culori folosit pentru a genera configuri pentru:

- Întregul shell Omarchy (bara de sus, meniul, notificările, OSD și ecranul de blocare) și Hyprland
- Terminalul (Foot/Alacritty/Ghostty/Kitty) și btop
- Chrome și alte browsere Chromium
- Neovim, Helix, VSCode și Obsidian
- Aplicațiile Qt, pictogramele aplicațiilor, metoda de introducere a textului și selectorul pentru partajarea ecranului
- Iluminarea de fundal a tastaturii
- Mai multe instrumente AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Modul luminos

Dacă faci o temă în mod luminos, setează `mode = "light"` la începutul fișierului tău `colors.toml`. Apoi va fi asociată automat cu modul luminos pentru toate aplicațiile. (Funcționează și dacă pui un fișier gol numit `light.mode` în rădăcina temei tale.)

### Ecranele de pornire și de autentificare

Ecranul care cere parola unității la pornire și ecranul de autentificare desenează logo-ul Omarchy în culoarea `accent` a temei tale pe `background`-ul ei, cu câmpul pentru parolă în `foreground` și `red` pentru o parolă greșită. Nu trebuie să incluzi nimic în plus pentru ele, iar fișierele `unlock.png` sau `preview-unlock.png` ale unei teme nu sunt folosite. Pe Mac-urile cu Apple Silicon, ecranul pentru parola unității păstrează aspectul implicit Omarchy, indiferent de temă.

### Tematizarea aplicațiilor pe care Omarchy nu le acoperă

Dacă folosești o aplicație care nu apare în lista de mai sus, poți învăța singur Omarchy să o tematizeze cu un șablon. Pune un fișier în `~/.config/omarchy/themed/` numit după configul pe care îl generează, plus extensia `.tpl`, și scrie configul cu `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` până la `{{ color15 }}` și restul paletei ca substituenți. De fiecare dată când schimbi tema, fișierul este regenerat cu culorile temei respective.

În acel folder există un fișier `alacritty.toml.tpl.sample` complet comentat, din care poți copia. Acesta listează fiecare variabilă pe care o poți folosi, plus modificatorii `_strip` și `_rgb` pentru aplicațiile care își vor culorile fără `#` sau ca RGB zecimal. Șabloanele tale au prioritate față de cele proprii ale Omarchy, așa că poți folosi asta și ca să înlocuiești modul în care este tematizată o aplicație încorporată.

### Distribuirea temei tale

Ca să-ți partajezi tema, pune-o pe un server git public, cum ar fi GitHub. Apoi oamenii o pot instala folosind _Install > Style > Theme_ în meniul Omarchy (`Super + Space`) cu acel URL.

Denumește repo-ul `omarchy-[themename]-theme`, iar tema se va afișa corect ca doar `[themename]` în meniul de selectare a temelor după instalare. Acel `[themename]` devine numele directorului temei, așa că există reguli pentru el:

- Trebuie să înceapă cu o literă, o cifră sau un caracter de subliniere.
- Restul poate conține litere, cifre, `.`, `_`, `+` și `-`.
- Majusculele sunt transformate în minuscule pentru tine.
- Orice altceva, cum ar fi un spațiu, un ghilimeu sau un caracter non-englez, este refuzat la instalare.

Așadar, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` și `omarchy-c++-theme` se instalează toate fără probleme.

Poți adăuga tema ta pe [pagina cu teme suplimentare](https://omarchy.org/themes/) trimițând un pull request către [repo-ul omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ce poate conține o temă instalată

Instalarea temei cuiva ar trebui să schimbe cum arată desktopul tău, niciodată ce rulează pe el. Așa că Omarchy tratează cele două tipuri de teme diferit:

- **O temă pe care o scrii singur** în `~/.config/omarchy/themes` poate conține orice vrei. Este mașina ta și fișierul tău, iar Omarchy aplică totul.
- **O temă instalată din repo-ul altcuiva** cu `omarchy theme install` păstrează tot ce ține de culoare și pierde puținele fișiere care ar rula cod pe mașina ta.

Ce se elimină dintr-o temă instalată și de ce:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Tot restul funcționează în continuare exact așa cum l-a scris autorul temei: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fundalurile și previzualizările sunt toate păstrate. Doar ce a fost eliminat este regenerat din `colors.toml` pe mașina ta. Așa că, dacă distribui o temă, nu o construi în jurul acelor fișiere.

Omarchy deosebește cele două tipuri după dacă tema are propriul repo git în interiorul ei, ceea ce lasă în urmă `omarchy theme install` atunci când clonează.
