# Cum îți creezi propria temă

O temă este un folder în `~/.config/omarchy/themes`. Inima ei este un singur fișier de culori, `colors.toml`, pe care Omarchy îl transformă în configurații potrivite pentru fiecare aplicație pe care o tematizează. Atâta timp cât tema ta se află în acel folder, ea este inclusă în meniul de selectare a temelor.

Există trei moduri de a crea una:

- **Cu un agent.** Alege _Vibe Studios > Theme_ în panoul de agenți, deschide Theme Studio din lansatorul de aplicații sau rulează `omarchy studio theme` și descrie un aspect, o stare de spirit sau un loc. Theme Studio desenează tema ca un desktop în timp ce agentul tău lucrează la ea. Dă clic pe desktop ca să vezi imaginea de fundal fără ferestre, schimbă singur orice culoare sau imagine de fundal și apasă _Aplică tema_ când îți place.
- **Manual.** Copiază una dintre temele existente ca bază (caută în `/usr/share/omarchy/themes`), apoi ajusteaz-o cum îți place.
- **Cu Aether.** Aplicația Aether inclusă îți permite să creezi o temă nouă folosind o interfață grafică plăcută, ca să te joci cu culorile și să cauți imagini de fundal. Pornește-o din grila de aplicații cu `Super + Alt + Space`.

### Ce tematizează colors.toml

Fișierul principal pe care trebuie să îl ajustezi este `colors.toml`. El definește setul de culori folosit pentru a genera configurații pentru:

- Întreaga interfață Omarchy (bara de sus, meniul, notificările, OSD și ecranul de blocare) și Hyprland
- Terminalul (Foot/Alacritty/Ghostty/Kitty) și btop
- Chrome și alte browsere Chromium
- Neovim, Helix, VSCode și Obsidian
- Aplicațiile Qt, pictogramele aplicațiilor, metoda de introducere a textului și selectorul de partajare a ecranului
- Iluminarea de fundal a tastaturii
- Mai multe instrumente AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Modul luminos

Dacă creezi o temă cu mod luminos, setează `mode = "light"` la începutul fișierului tău `colors.toml`. Apoi va fi asociată automat cu modul luminos pentru toate aplicațiile. (Funcționează și dacă lași un fișier gol numit `light.mode` în rădăcina temei tale.)

### Ecranele de pornire și de autentificare

Ecranul care cere parola discului la pornire și ecranul de autentificare desenează sigla Omarchy în culoarea `accent` a temei tale pe `background`-ul ei, cu câmpul pentru parolă în `foreground` și `red` pentru o parolă greșită. Nu trebuie să furnizezi nimic în plus pentru ele, iar un fișier `unlock.png` sau `preview-unlock.png` al unei teme nu este folosit. Pe Mac-urile Apple Silicon, ecranul pentru parola discului păstrează aspectul implicit Omarchy, indiferent de temă.

### Tematizarea aplicațiilor pe care Omarchy nu le acoperă

Dacă folosești o aplicație care nu se află în lista de mai sus, poți învăța singur Omarchy să o tematizeze cu un șablon. Lasă un fișier în `~/.config/omarchy/themed/` numit după configurația pe care o generează plus extensia `.tpl` și scrie configurația cu `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` până la `{{ color15 }}` și restul paletei ca substituenți. De fiecare dată când schimbi tema, fișierul este regenerat cu culorile acelei teme.

Există un fișier `alacritty.toml.tpl.sample` complet comentat în acel folder, din care poți copia. El enumeră fiecare variabilă pe care o poți folosi, plus modificatorii `_strip` și `_rgb` pentru aplicațiile care își vor culorile fără `#` sau ca RGB zecimal. Șabloanele tale au prioritate față de cele proprii ale Omarchy, așa că poți folosi acest lucru și ca să înlocuiești modul în care este tematizată o aplicație încorporată.

### Distribuirea temei tale

Ca să îți partajezi tema, pune-o pe un server git public, cum ar fi GitHub. Apoi oamenii o pot instala folosind _Aspect > Temă > Instalare_ în meniul Omarchy (`Super + Space`) cu acel URL.

Denumește depozitul `omarchy-[themename]-theme`, iar tema se afișează corect ca doar `[themename]` în meniul de selectare a temelor după instalare. Acel `[themename]` devine numele directorului temei, așa că există reguli pentru el:

- Trebuie să înceapă cu o literă, o cifră sau o linie de subliniere.
- Restul poate conține litere, cifre, `.`, `_`, `+` și `-`.
- Majusculele sunt transformate pentru tine în minuscule.
- Orice altceva, cum ar fi un spațiu, o ghilimea sau un caracter non-englezesc, este refuzat în momentul instalării.

Așa că `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` și `omarchy-c++-theme` se instalează toate fără probleme.

Îți poți adăuga tema pe [pagina cu teme suplimentare](https://omarchy.org/themes/) trimițând un pull request către [depozitul omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ce poate conține o temă instalată

Instalarea temei cuiva ar trebui să schimbe cum arată desktopul tău, niciodată ce rulează el. Așa că Omarchy tratează cele două tipuri de temă diferit:

- **O temă pe care o scrii tu însuți** în `~/.config/omarchy/themes` poate conține orice dorești. Este calculatorul tău și fișierul tău, iar Omarchy aplică totul.
- **O temă instalată din depozitul altcuiva** cu `omarchy theme install` păstrează tot ce ține de culori și pierde puținele fișiere care ar rula cod pe calculatorul tău.

Ce este eliminat dintr-o temă instalată și de ce:

| Fișier | De ce este eliminat |
| --- | --- |
| Orice fișier `.lua` | `hyprland.lua` al unei teme este cod Lua pe care compozitorul tău îl rulează la autentificare |
| Configurațiile terminalului (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | O configurație de terminal numește programul pe care îl pornește terminalul tău |
| `vscode.json` | Numește o extensie VSCode de instalat |

Tot restul funcționează în continuare exact cum a scris autorul temei: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, imaginile de fundal și previzualizările sunt toate păstrate. Doar ceea ce a fost eliminat este regenerat din `colors.toml` pe calculatorul tău. Așadar, dacă distribui o temă, nu o construi în jurul acelor fișiere.

Omarchy distinge cele două tipuri după faptul dacă tema are propriul depozit git în interiorul ei, adică ceea ce lasă în urmă `omarchy theme install` când clonează.
