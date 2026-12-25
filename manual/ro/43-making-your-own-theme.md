# Crearea propriei teme

O temă este un folder în `~/.config/omarchy/themes`. Inima ei este un singur fișier de culori, `colors.toml`, pe care Omarchy îl transformă în configurații potrivite pentru fiecare aplicație căreia îi aplică tema. Atâta timp cât tema ta se află în acel folder, ea este inclusă în meniul de selectare a temei.

Există trei moduri de a crea una:

- **Cu un agent.** Alege _Creează ceva fain > Temă_ în panoul agenților, deschide Theme Studio din lansatorul de aplicații sau rulează `omarchy studio theme` și descrie un aspect, o stare de spirit sau un loc. Theme Studio desenează tema ca un desktop în timp ce agentul tău lucrează la ea. Dă clic pe desktop ca să vezi imaginea de fundal fără ferestre, schimbă singur orice culoare sau imagine de fundal și apasă _Aplică tema_ când îți place.
- **De mână.** Copiază una dintre temele existente ca bază (uită-te în `/usr/share/omarchy/themes`), apoi ajusteaz-o după pofta inimii.
- **Cu Aether.** Aplicația Aether inclusă îți permite să creezi o temă nouă folosind o interfață grafică plăcută ca să te joci cu culorile și să cauți imagini de fundal. Pornește-o din grila de aplicații cu `Super + Alt + Space`.

### Ce acoperă colors.toml

Fișierul principal pe care trebuie să-l ajustezi este `colors.toml`. El definește setul de culori folosit pentru a genera configurații pentru:

- Întregul shell Omarchy (bara de sus, meniul, notificările, OSD-ul și ecranul de blocare) și Hyprland
- Terminalul (Foot/Alacritty/Ghostty/Kitty) și btop
- Chrome și alte browsere Chromium
- Neovim, Helix, VSCode și Obsidian
- Aplicațiile Qt, pictogramele aplicațiilor, metoda de introducere a textului și selectorul pentru partajarea ecranului
- Iluminarea de fundal a tastaturii
- Mai multe instrumente AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Modul luminos

Dacă faci o temă cu mod luminos, setează `mode = "light"` la începutul fișierului tău `colors.toml`. Apoi va fi asociată automat cu modul luminos pentru toate aplicațiile. (Funcționează și dacă lași un fișier gol numit `light.mode` în rădăcina temei tale.)

### Ecranele de pornire și de autentificare

Ecranul care cere parola discului la pornire și ecranul de autentificare desenează sigla Omarchy în culoarea `accent` a temei tale pe `background`-ul ei, cu câmpul pentru parolă în `foreground` și `red` pentru o parolă greșită. Nu trebuie să incluzi nimic în plus pentru ele, iar fișierele `unlock.png` sau `preview-unlock.png` ale unei teme nu sunt folosite. Pe Mac-urile Apple Silicon, ecranul pentru parola discului păstrează aspectul implicit Omarchy indiferent de temă.

### Tematizarea aplicațiilor pe care Omarchy nu le acoperă

Dacă folosești o aplicație care nu apare în lista de mai sus, poți învăța singur Omarchy să-i aplice o temă cu un șablon. Lasă un fișier în `~/.config/omarchy/themed/` numit după configurația pe care o generează plus extensia `.tpl` și scrie configurația cu `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` până la `{{ color15 }}` și cu restul paletei ca substituenți. De fiecare dată când schimbi tema, fișierul este regenerat cu culorile temei respective.

În acel folder există un fișier `alacritty.toml.tpl.sample` complet comentat, din care poți copia. El listează fiecare variabilă pe care o poți folosi, plus modificatorii `_strip` și `_rgb` pentru aplicațiile care își vor culorile fără `#` sau ca RGB zecimal. Șabloanele tale au prioritate față de cele proprii ale Omarchy, așa că poți folosi asta și ca să suprascrii modul în care o aplicație integrată primește tema.

### Distribuirea temei tale

Ca să-ți partajezi tema, pune-o pe un server git public, cum ar fi GitHub. Apoi oamenii o pot instala folosind _Aspect > Temă > Instalează_ în meniul Omarchy (`Super + Space`) cu acel URL.

Denumește repo-ul `omarchy-[themename]-theme`, iar tema se afișează corect ca doar `[themename]` în meniul de selectare a temei după instalare. Acel `[themename]` devine numele directorului temei, așa că există reguli pentru el:

- Trebuie să înceapă cu o literă, o cifră sau un caracter de subliniere.
- Restul poate conține litere, cifre, `.`, `_`, `+` și `-`.
- Majusculele sunt transformate în minuscule pentru tine.
- Orice altceva, ca un spațiu, un semn de citare sau un caracter din afara limbii engleze, este refuzat în momentul instalării.

Așa că `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` și `omarchy-c++-theme` se instalează toate fără probleme.

Tema ta poate fi adăugată la [pagina cu teme suplimentare](https://omarchy.org/themes/) dacă trimiți un pull request către [repo-ul omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ce poate conține o temă instalată

Instalarea temei cuiva ar trebui să schimbe cum arată desktopul tău, niciodată ce rulează el. Așa că Omarchy tratează cele două tipuri de teme diferit:

- **O temă pe care o scrii tu însuți** în `~/.config/omarchy/themes` poate conține orice vrei. Este mașina ta și fișierul tău, iar Omarchy aplică totul.
- **O temă instalată din repo-ul altcuiva** cu `omarchy theme install` păstrează tot ce ține de culoare și pierde puținele fișiere care ar rula cod pe mașina ta.

Ce este eliminat dintr-o temă instalată și de ce:

| Fișier | De ce este eliminat |
| --- | --- |
| Orice fișier `.lua` | `hyprland.lua` al unei teme este cod Lua pe care compositorul tău îl rulează la autentificare |
| Configurațiile terminalului (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | O configurație de terminal numește programul pe care îl pornește terminalul tău |
| `vscode.json` | Numește o extensie VSCode de instalat |

Tot restul funcționează în continuare exact cum a scris autorul temei: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, imaginile de fundal și previzualizările sunt toate păstrate. Doar ce a fost eliminat este regenerat din `colors.toml` pe mașina ta. Așa că, dacă distribui o temă, nu o construi în jurul acelor fișiere.

Omarchy deosebește cele două tipuri după faptul dacă tema are propriul ei repo git în interior, ceea ce `omarchy theme install` lasă în urmă atunci când clonează.
