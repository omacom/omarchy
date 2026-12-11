# Crearea propriei teme

O temă este un folder în `~/.config/omarchy/themes`. Inima ei este un singur fișier de culori, `colors.toml`, pe care Omarchy îl transformă în configuri potrivite pentru fiecare aplicație pe care o tematizează. Atâta timp cât tema ta se află în acel folder, este inclusă în meniul de selectare a temei.

Există două moduri de a crea una:

- **Manual.** Copiază una dintre temele existente ca bază (caută în `/usr/share/omarchy/themes`), apoi ajusteaz-o după pofta inimii.
- **Cu Aether.** Aplicația Aether inclusă îți permite să creezi o temă nouă folosind o interfață grafică plăcută pentru a te juca cu culorile și a căuta fundaluri. Pornește-o din grila de aplicații cu `Super + Alt + Space`.

### Ce tematizează colors.toml

Fișierul principal pe care trebuie să-l ajustezi este `colors.toml`. Acesta definește setul de culori folosit pentru a genera configuri pentru:

- Întregul shell Omarchy (bara de sus, meniul, notificările, OSD și ecranul de blocare) și Hyprland
- Terminalul (Foot/Alacritty/Ghostty/Kitty) și btop
- Chrome și alte browsere Chromium
- Neovim, Helix, VSCode și Obsidian
- Aplicațiile Qt, pictogramele aplicațiilor, metoda de introducere și selectorul de partajare a ecranului
- Iluminarea de fundal a tastaturii
- Mai multe instrumente AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Modul luminos

Dacă faci o temă în mod luminos, setează `mode = "light"` la începutul fișierului tău `colors.toml`. Apoi va fi asociată automat cu modul luminos pentru toate aplicațiile. (Funcționează și dacă lași un fișier gol numit `light.mode` în rădăcina temei tale.)

### Ecranele de pornire și de autentificare

Ecranul care cere parola unității la pornire și ecranul de autentificare desenează logo-ul Omarchy în culoarea `accent` a temei tale pe `background`-ul ei, cu câmpul pentru parolă în `foreground` și `red` pentru o parolă greșită. Nu trebuie să livrezi nimic în plus pentru ele, iar fișierele `unlock.png` sau `preview-unlock.png` ale unei teme nu sunt folosite. Pe Mac-urile cu Apple Silicon, ecranul pentru parola unității păstrează aspectul implicit Omarchy, indiferent de temă.

### Tematizarea aplicațiilor pe care Omarchy nu le acoperă

Dacă folosești o aplicație care nu este în lista de mai sus, poți învăța Omarchy să o tematizeze singur cu un șablon. Lasă un fișier în `~/.config/omarchy/themed/` numit după configul pe care îl generează plus extensia `.tpl` și scrie configul cu `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` până la `{{ color15 }}` și restul paletei ca substituenți. De fiecare dată când schimbi tema, fișierul este regenerat cu culorile acelei teme.

În acel folder există un `alacritty.toml.tpl.sample` complet comentat, din care te poți inspira. Acesta listează fiecare variabilă pe care o poți folosi, plus modificatorii `_strip` și `_rgb` pentru aplicațiile care își vor culorile fără `#` sau ca RGB zecimal. Șabloanele tale au prioritate față de cele proprii ale Omarchy, așa că poți folosi asta și pentru a suprascrie modul în care este tematizată o aplicație încorporată.

### Distribuirea temei tale

Ca să-ți partajezi tema, pune-o pe un server git public, precum GitHub. Apoi oamenii o pot instala folosind _Install > Style > Theme_ în meniul Omarchy (`Super + Space`) cu acel URL.

Denumește repo-ul `omarchy-[themename]-theme`, iar tema va fi afișată corect ca doar `[themename]` în meniul de selectare a temei după instalare. Acel `[themename]` devine numele directorului temei, așa că există reguli pentru el:

- Trebuie să înceapă cu o literă, o cifră sau un underscore.
- Restul poate conține litere, cifre, `.`, `_`, `+` și `-`.
- Majusculele sunt convertite în minuscule pentru tine.
- Orice altceva, precum un spațiu, o ghilimea sau un caracter non-englezesc, este refuzat la instalare.

Așa că `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` și `omarchy-c++-theme` se instalează toate fără probleme.

Poți adăuga tema ta pe [pagina cu teme suplimentare](https://omarchy.org/themes/) trimițând un pull request către [repo-ul omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ce poate conține o temă instalată

Instalarea temei cuiva ar trebui să schimbe cum arată desktopul tău, niciodată ce rulează el. Așa că Omarchy tratează cele două tipuri de teme diferit:

- **O temă pe care o scrii tu însuți** în `~/.config/omarchy/themes` poate conține orice vrei. Este mașina ta și fișierul tău, iar Omarchy aplică tot.
- **O temă instalată din repo-ul altcuiva** cu `omarchy theme install` păstrează tot ce ține de culoare și pierde puținele fișiere care ar rula cod pe mașina ta.

Ce este eliminat dintr-o temă instalată și de ce:

| Fișier | De ce este eliminat |
| --- | --- |
| Orice fișier `.lua` | `hyprland.lua` al unei teme este Lua pe care compositorul tău îl rulează la autentificare |
| Configurile terminalului (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Un config de terminal numește programul pe care îl pornește terminalul tău |
| `vscode.json` | Numește o extensie VSCode de instalat |

Orice altceva funcționează în continuare exact cum a scris autorul temei: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fundalurile și previzualizările sunt toate păstrate. Doar ce a fost eliminat este regenerat din `colors.toml` pe mașina ta. Așa că, dacă distribui o temă, nu o construi în jurul acelor fișiere.

Omarchy distinge cele două tipuri după dacă tema are propriul său repo git în interiorul ei, ceea ce lasă în urmă `omarchy theme install` atunci când clonează.
