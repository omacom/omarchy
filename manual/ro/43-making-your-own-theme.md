# Cum îți faci propria temă

O temă este un folder în `~/.config/omarchy/themes`. Inima ei este un singur fișier de culori, `colors.toml`, pe care Omarchy îl transformă în configurații potrivite pentru fiecare aplicație pe care o tematizează. Atâta timp cât tema ta se află în acel folder, ea este inclusă în meniul de selectare a temelor.

Există trei modalități prin care poți crea una:

- **Cu un agent.** Alege _Vibe Studios > Theme_ în panoul de agenți, deschide Theme Studio din lansatorul de aplicații sau rulează `omarchy studio theme` și descrie un aspect, o stare de spirit sau un loc. Theme Studio desenează tema ca un desktop în timp ce agentul tău lucrează la ea. Dă clic pe desktop pentru a vedea meniul și panourile, și din nou pentru a vedea doar imaginea de fundal, schimbă singur orice culoare sau imagine de fundal și apasă _Apply theme_ atunci când îți place. Bifează _A full theme_ pentru a obține una cu tot ce poate conține o temă: mod deschis și întunecat, colțuri ale ferestrelor, spații și margini, animații, terminale transparente, meniuri, cursori și logo-uri. _In this theme_ arată ce are o temă și adaugă ce îi lipsește, astfel încât una simplă poate crește mai târziu.
- **Manual.** Copiază una dintre temele existente ca bază (uită-te în `/usr/share/omarchy/themes`), apoi ajusteaz-o după pofta inimii.
- **Cu Aether.** Aplicația Aether inclusă îți permite să creezi o temă nouă folosind o interfață grafică (GUI) plăcută, ca să te joci cu culorile și să cauți imagini de fundal. Pornește-o din grila de aplicații cu `Super + Alt + Space`.

### Ce tematizează colors.toml

Fișierul principal pe care trebuie să îl ajustezi este `colors.toml`. El definește setul de culori folosit pentru a genera configurații pentru:

- Întregul shell Omarchy (bara de sus, meniul, notificările, OSD și ecranul de blocare) și Hyprland
- Terminalul (Foot/Alacritty/Ghostty/Kitty) și btop
- Chrome și alte browsere Chromium
- Neovim, Helix, VSCode și Obsidian
- Aplicațiile Qt, pictogramele aplicațiilor, metoda de introducere și selectorul pentru partajarea ecranului
- Iluminarea de fundal a tastaturii
- Mai multe instrumente AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Modul deschis

Dacă realizezi o temă cu mod deschis, setează `mode = "light"` la începutul fișierului tău `colors.toml`. Apoi, ea va fi asociată automat cu modul deschis pentru toate aplicațiile. (Funcționează și dacă lași un fișier gol numit `light.mode` în rădăcina temei tale.)

### Ecranele de pornire și de autentificare

Ecranul care îți cere parola unității la pornire și ecranul de autentificare desenează logo-ul Omarchy în culoarea `accent` a temei tale, pe fundalul ei `background`, cu câmpul pentru parolă în culoarea `foreground` și cu `red` pentru o parolă greșită. Nu trebuie să incluzi nimic suplimentar pentru ele, dar o temă poate: un fișier `splash/unlock.png` ia locul logo-ului, iar un `splash/shutdown.png` ia locul pictogramei de pe ecranul de oprire. Imaginile mici, de până la 320 pe 200 de pixeli, sunt tratate ca pixel art și mărite în pași întregi; imaginile mai mari sunt redate lin la rezoluție completă (până la 1920 pe 1200 pentru deblocare și 960 pe 540 pentru oprire). Un fișier `unlock.png` sau `preview-unlock.png` aflat lângă `colors.toml` nu este utilizat. Pe Mac-urile cu Apple Silicon, ecranul pentru parola unității păstrează aspectul implicit Omarchy, indiferent de temă.

### Sunetul de pornire

O temă te poate întâmpina cu un sunet atunci când te autentifici. Adaugă un fișier `startup.mp3`, `startup.ogg` sau `startup.wav` de circa două secunde în rădăcina temei tale; orice depășește două secunde și jumătate este tăiat. Sunetele de pornire sunt dezactivate până când le activezi din _Appearance > Sounds > Startup_, unde se redă și sunetul temei curente, ca să îl poți auzi. Pentru a-l auzi din nou, rulează `omarchy theme startup sound play`.

### Pictograme, cursori, un screensaver și fonturi

O temă poate depăși culorile și poate aduce propriile elemente de fiecare tip. Ele se afișează cât timp tema ta este activă, iar ceea ce oamenii își aleseseră singuri revine odată cu următoarea temă:

- `icons/` conține pictograme pentru aplicații, organizate ca [un set de pictograme](39-themes.md).
- `cursors/` conține cursori pentru mouse, organizați ca un set de cursori.
- `screensaver/` conține un fișier `screensaver.mp4` care se repetă în buclă sau un shader `screensaver.frag` pe care să îl deseneze placa grafică.
- `fonts/` conține fonturi pentru bară, meniuri și notificări. `family`, numele fontului, și `file`, fișierul său din folder, aleg unul: sub `[font]` în `shell.toml` pentru o temă cu un `colors.toml`, sau sub `[shell.font]` pentru una cu un `theme.toml`, care conține întreaga temă și ia locul fișierului `colors.toml`. Terminalul păstrează fontul pe care oamenii l-au ales, cu excepția cazului în care un `theme.toml` are un `font` sub `[terminal]`.

### Tematizarea aplicațiilor pe care Omarchy nu le acoperă

Dacă folosești o aplicație care nu se află în lista de mai sus, poți învăța singur Omarchy să o tematizeze cu ajutorul unui șablon. Lasă un fișier în `~/.config/omarchy/themed/`, numit după configurația pe care o generează plus extensia `.tpl`, și scrie configurația folosind `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` până la `{{ color15 }}` și restul paletei ca substituenți. De fiecare dată când schimbi temele, fișierul este regenerat cu culorile acelei teme.

În acel folder există un fișier `alacritty.toml.tpl.sample` complet comentat, din care poți copia. El listează fiecare variabilă pe care o poți folosi, plus modificatorii `_strip` și `_rgb` pentru aplicațiile care își vor culorile fără `#` sau ca valori RGB zecimale. Șabloanele tale au prioritate față de cele proprii ale Omarchy, astfel încât poți folosi această metodă și pentru a suprascrie modul în care este tematizată o aplicație încorporată.

### Distribuirea temei tale

Pentru a-ți partaja tema, pune-o pe un server git public, cum ar fi GitHub. Apoi, oamenii o pot instala folosind _Appearance > Theme > Install_ în meniul Omarchy (`Super + Space`), cu acel URL.

Denumește repo-ul `omarchy-[themename]-theme`, iar tema se va afișa corect ca doar `[themename]` în meniul de selectare a temelor după instalare. Acel `[themename]` devine numele directorului temei, așa că există reguli pentru el:

- Trebuie să înceapă cu o literă, o cifră sau un caracter de subliniere.
- Restul poate conține litere, cifre, `.`, `_`, `+` și `-`.
- Majusculele sunt transformate în litere mici pentru tine.
- Orice altceva, cum ar fi un spațiu, un ghilimea sau un caracter non-englez, este refuzat în momentul instalării.

Prin urmare, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` și `omarchy-c++-theme` se instalează toate fără probleme.

Poți adăuga tema ta pe [pagina cu teme suplimentare](https://omarchy.org/themes/) trimițând un pull request către [repo-ul omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ce poate conține o temă instalată

Instalarea temei cuiva ar trebui să schimbe felul în care arată desktopul tău, niciodată ceea ce rulează el. Așa că Omarchy tratează cele două tipuri de teme în mod diferit:

- **O temă pe care o scrii tu însuți** în `~/.config/omarchy/themes` poate conține orice dorești. Este mașina ta și fișierul tău, iar Omarchy aplică totul.
- **O temă instalată din repo-ul altcuiva** cu `omarchy theme install` păstrează tot ce ține de culoare și pierde puținele fișiere care ar rula cod pe mașina ta.

Ce este eliminat dintr-o temă instalată și de ce:

| Fișier | De ce este eliminat |
| --- | --- |
| Orice fișier `.lua` | Fișierul `hyprland.lua` al unei teme este cod Lua pe care compositorul tău îl rulează la autentificare |
| Configurațiile terminalului (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | O configurație de terminal numește programul pe care îl pornește terminalul tău |
| `vscode.json` | Numește o extensie VSCode care trebuie instalată |

Dacă tema nu are un `theme.toml`, orice altceva funcționează în continuare exact așa cum a scris autorul temei: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fundalurile, previzualizările și orice pictograme, cursori, screensaver și fonturi sunt păstrate toate. Doar ceea ce a fost eliminat este regenerat din `colors.toml` pe mașina ta. Așadar, dacă distribui o temă, nu o construi în jurul acelor fișiere. Pune aceleași aspecte într-un `theme.toml`, în schimb, și ele vor funcționa pentru toți cei care o instalează.

Omarchy deosebește cele două tipuri după faptul dacă tema are propriul repo git în interiorul ei, ceea ce lasă în urmă `omarchy theme install` atunci când clonează.

## Un singur fișier pentru întreaga temă

Un `theme.toml` poate conține totul: culorile, cât de transparente sunt terminalele, aspectul ferestrelor, spațiile, colțurile, umbrele, animațiile, barele de titlu și ramele pentru imagini, bara, meniul și panourile, cursorii mouse-ului și logo-ul din About. De asemenea, poate aranja bara, dock-ul și pictogramele de pe desktop, iar ale tale revin atunci când treci la altă temă. Apoi, doar imaginile stau lângă el, iar fișierele mai vechi sunt ignorate. Poate conține și o versiune deschisă și una întunecată a temei:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Treci de la una la alta cu `omarchy theme mode light` și `omarchy theme mode dark`. [Fiecare setare este listată aici](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
