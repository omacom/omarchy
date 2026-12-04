# Cum să-ți faci propria temă

Poți adăuga propriile teme în `~/.config/omarchy/themes`. Copiază pur și simplu una dintre cele existente ca bază (uită-te în `/usr/share/omarchy/themes`), apoi modific-o după bunul plac. Atât timp cât tema ta se află în acel folder, va fi inclusă în meniul de selectare a temelor.

Fișierul principal pe care trebuie să-l modifici este `colors.toml`. Acesta definește setul de culori folosit apoi pentru a genera configurații pentru terminal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome și alte browsere Chromium, Hyprland, Neovim, Helix, VSCode, Obsidian, aplicațiile Qt, iluminarea de fundal a tastaturii, metoda de introducere, selectorul de partajare a ecranului, pictogramele aplicațiilor, mai multe instrumente AI (Claude, Pi, Hermes, T3 Code, Herdr) și întregul shell Omarchy (bara de sus, meniul, notificările, OSD și ecranul de blocare).

Poți folosi și aplicația inclusă Aether pentru a crea o temă nouă folosind o interfață GUI plăcută în care te poți juca cu culorile și poți căuta fundaluri. Pornește-o pur și simplu din grila de aplicații cu `Super + Alt + Space`.

### Ce poate conține o temă instalată

O temă pe care o scrii singur în `~/.config/omarchy/themes` poate conține ce vrei — e mașina ta și fișierul tău, iar Omarchy aplică tot.

O temă pe care o instalezi din depozitul altcuiva cu `omarchy theme install` păstrează tot ce ține de culori și pierde puținele fișiere care ar rula cod pe mașina ta: orice fișier `.lua`, configurațiile terminalului (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) și `vscode.json`. Fișierul `hyprland.lua` al unei teme este Lua pe care compositor-ul tău îl rulează la autentificare, o configurație de terminal numește programul pe care terminalul tău îl pornește, iar `vscode.json` numește o extensie VSCode de instalat. Instalarea temei cuiva ar trebui să schimbe cum arată desktopul tău, niciodată ce rulează pe el.

Tot restul funcționează în continuare exact așa cum l-a scris autorul temei — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fundalurile și previzualizările sunt păstrate toate. Doar ce a fost eliminat este regenerat din `colors.toml` pe mașina ta.

Omarchy le distinge pe cele două după dacă tema are propriul depozit git în interiorul ei, ceea ce `omarchy theme install` lasă în urmă atunci când clonează. Așa că o temă scrisă de tine rămâne a ta, iar una luată de pe internet rămâne doar culori.

### Modul luminos

Dacă faci o temă cu mod luminos, setează `mode = "light"` la începutul fișierului tău `colors.toml`. Apoi va fi asociată automat cu modul luminos pentru toate aplicațiile. (Vechea metodă de a lăsa un fișier gol numit `light.mode` în rădăcina temei tale funcționează încă.)

### Ecranele de pornire și de autentificare

Ecranul care cere parola unității la pornire și ecranul de autentificare desenează logo-ul Omarchy în culoarea `accent` a temei tale pe `background`-ul ei, cu câmpul pentru parolă în `foreground` și `red` pentru o parolă greșită. Nu trebuie să furnizezi nimic în plus pentru ele: Omarchy nu mai folosește fișierele `unlock.png` sau `preview-unlock.png` ale unei teme. Pe Mac-urile cu Apple Silicon, ecranul pentru parola unității păstrează aspectul implicit al Omarchy, indiferent de temă.

### Tematizarea aplicațiilor pe care Omarchy nu le acoperă

Dacă folosești o aplicație care nu este în acea listă, poți învăța Omarchy să o tematizeze singur cu un șablon. Lasă un fișier în `~/.config/omarchy/themed/` numit după configurația pe care o generează plus extensia `.tpl` și scrie configurația cu `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` până la `{{ color15 }}` și restul paletei ca substituenți. De fiecare dată când schimbi temele, fișierul este regenerat cu culorile temei respective.

Există un fișier `alacritty.toml.tpl.sample` complet comentat în acel folder din care poți copia — listează fiecare variabilă pe care o poți folosi, plus modificatorii `_strip` și `_rgb` pentru aplicațiile care își vor culorile fără `#` sau ca RGB zecimal. Șabloanele tale au prioritate față de cele proprii ale Omarchy, așa că poți folosi asta și pentru a suprascrie modul în care o aplicație încorporată este tematizată.

### Distribuirea temei tale

Dacă vrei să distribui tema ta ca să o poată folosi și alții, trebuie să o pui pe un server git public, precum GitHub. Apoi oamenii o pot instala folosind _Install > Style > Theme_ în meniul Omarchy, folosind acel URL. Este recomandat să urmezi convenția de denumire `omarchy-[themename]-theme`, deoarece tema va apărea corect doar ca `[themename]` în meniul de selectare a temelor după instalare.

Acel `[themename]` rămas devine numele directorului temei, așa că trebuie să fie unul pe care Omarchy îl poate transmite în siguranță: trebuie să înceapă cu o literă, o cifră sau un underscore, iar restul poate conține litere, cifre, `.`, `_`, `+` și `-`. Majusculele sunt transformate în minuscule pentru tine, dar orice altceva — un spațiu, un ghilimel, un caracter non-englezesc — este refuzat la instalare, în loc să fie transformat într-un nume de director. Așa că `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` și `omarchy-c++-theme` se instalează toate fără probleme.

Nu uita că, odată instalată dintr-un depozit, orice fișier `.lua`, configurație de terminal sau `vscode.json` pe care o furnizează este eliminat, așa că nu construi tema în jurul acestora.

Poți adăuga tema ta pe [pagina cu teme suplimentare](https://omarchy.org/themes/) trimițând un pull request către [depozitul omarchy-site](https://github.com/omacom-io/omarchy-site).
